# frozen_string_literal: true

class LandingPagesController < ApplicationController
  include BillingCore::ResponseConcern
  include BillingCore::NetworkInfoConcern
  include BillingCore::CustomerConcern
  include ApiGuard::JwtAuth::Authentication

  attr_reader :device, :os, :browser, :ip, :landing_page,
              :network, :package, :app, :ad_network, :customer, :subscription, :msisdn

  layout 'landing_page'

  around_action :switch_locale, only: :show
  before_action :find_landing_page
  before_action :validate_landing_page,
                only: %i[show subscribe]
  before_action :validate_customer, only: %i[show subscribe]

  #
  # GET /landing/:id
  #
  # Show landing page. Expects Ad Network specific query parameters to be set.
  #
  def show
    raise 'Not implemented'
  end

  #
  # GET /landing/:id/subscribe
  #
  # Subscribe a customer.
  #
  # @param [String] click_id A unique click identifier
  # @param [String] publisher_id A publisher identifier
  #
  def subscribe
    raise 'Not implemented'
  end

  private

  def find_landing_page
    ActiveRecord::Base.connected_to(role: :reading) do
      @landing_page = LandingPage.friendly.find(params[:id], allow_nil: true)
    end
    routing_error unless @landing_page&.active
  end

  def validate_landing_page
    network_code = client_network

    ActiveRecord::Base.connected_to(role: :reading) do
      # Prefer landing page network so that we can use wifi flows when available
      @network = @landing_page.network || Network.find_by(code: network_code)
      @app = @landing_page.app
      @package = @landing_page.package
      @ad_network = landing_page.ad_network
      @device = client_device
      @os = client_os
      @browser = client_browser
      @ip = client_ip
    end

    # Show error page for blacklisted IPs
    return unless network.ip_blacklisted?(ip)

    Rails.logger.error "LandingPagesController.validate_landing_page : #{display_response_for_code(2003)}"
    flash[:error] = display_response_for_code(2003)
    redirect_to(root_path)
  end

  #
  # Validate customer based on Network specifications
  #
  def validate_customer
    network_customer_id = params[:msisdn]

    return if network_customer_id.blank?

    Rails.logger.info "LandingPagesController.validate_customer : Retrieved network customer ID #{network_customer_id}"

    # Find or create customer
    @customer = find_or_create_customer(network, network_customer_id)

    customer.update(creatable: landing_page) if customer.previously_new_record?

    customer.update_sign_in(
      ip:,
      browser:,
      os:,
      device:
    )

    # Redirect customer to Google if they are blacklisted
    if customer.blacklisted_by_app?(app)
      Rails.logger.warn 'LandingPagesController.validate_landing_page : Customer blacklisted'
      redirect_to 'https://google.com', allow_other_host: true
    end

    # Return if customer is already subscribed to app
    return unless customer&.subscribed_to_app?(app)

    Rails.logger.info "LandingPagesController.subscribe : #{display_response_for_code(1013)}"
    flash.now[:error] = display_response_for_code(1013)
    redirect_to(app.pages.default.url, allow_other_host: true)
  end
end
