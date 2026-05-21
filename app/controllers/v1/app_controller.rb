# frozen_string_literal: true

module V1
  class AppController < BillingCore::V1::AppController
    # Use API Guard methods to authenticate endpoints, except GET endpoints that handle redirects,
    # as a bearer token cannot be set on redirects
    before_action :authenticate_and_set_app,
                  except: %i[get_customer subscribe header_test pin_subscribe_start
                             pin_subscribe_complete pin_request pin_verify]

    # Manually authenticate GET endpoints that handle redirects by checking for the token in query parameters
    before_action :authenticate_and_set_app_from_query_params,
                  only: %i[get_customer subscribe pin_subscribe_start pin_subscribe_complete]

    #  Verify that the page parameter is set
    before_action :verify_page, only: %i[get_customer subscribe]

    # Skip authenticity token verification
    skip_before_action :verify_authenticity_token, only: %i[customer_info unsubscribe pin_request pin_verify]

    #
    # GET /v1/app/header_test
    #
    def header_test
      raise 'Not implemented'
    end

    #
    # GET /v1/app/get_customer
    #
    # Tries to retrieve network and customer id and redirects to page
    # with the customer id and network appended. Expects query params to be set.
    #
    # @param [String] token The authentication token
    # @param [UUID] page The page code to redirect to
    #
    def get_customer
      raise 'Not implemented'
    end

    #
    # POST /v1/app/customer_info
    #
    # Checks the customer's subscriptions status with the customer's network.
    # If customer is not set on params, returns a JSON error.
    #
    # @param [UUID] customer The customer's ID
    # @param [UUID] msisdn (Optional) The customer's MSISDN
    # @param [UUID] network (Optional) The customer's network
    #
    # @return [JSON] The customer's subscription status, with fields customer, subscribed, user_status and request_time
    #
    def customer_info
      raise 'Not implemented'
    end

    #
    # GET /v1/app/subscribe
    #
    # Subscribes a customer to a given package id on the customer's network,
    # by performing the subscription routine defined by the network.
    # Expects query params to be set.
    #
    # @param [String] token The authentication token
    # @param [UUID] package The package id to subscribe the customer to
    # @param [UUID] page The page to redirect to after subscription
    # @param [UUID] customer (Optional) The customer ID to subscribe
    # @param [UUID] flow (Optional) The subscription flow
    # @param [String] click (Optional) A unique click identifier
    # @param [String] publisher (Optional) A publisher identifier
    #
    def subscribe
      raise 'Not implemented'
    end

    #
    # POST /v1/app/pin_subscribe_start
    #
    # Start the pin subscription flow for user.
    #
    # @param [String] token An app token
    # @param [String] msisdn A customer mobile number
    # @param [String] package_id A package ID
    # @param [String] page_id (Optional) A page ID
    # @param [String] click_id (Optional) A unique click identifier
    # @param [String] publisher_id (Optional) A publisher identifier
    #
    def pin_subscribe_start
      raise 'Not implemented'
    end

    #
    # POST /v1/app/pin_subscribe_complete
    #
    # Complete pin subscription flow for user.
    #
    # @param [String] token An app token
    # @param [String] msisdn A customer mobile number
    # @param [String] pin Pin entered by customer
    # @param [String] package_id A package ID
    # @param [String] reference A unique reference for this request
    # @param [String] page_id (Optional) A page ID
    # @param [String] click_id (Optional) A unique click identifier
    # @param [String] publisher_id (Optional) A publisher identifier
    #
    def pin_subscribe_complete
      raise 'Not implemented'
    end

    #
    # POST /v1/app/unsubscribe
    #
    # Unsubscribes a customer
    #
    # @param [UUID] customer The customer ID to unsubscribe
    #
    def unsubscribe
      raise 'Not implemented'
    end

    #
    # GET /v1/app/pin_request
    # POST /v1/app/pin_request
    #
    # @param [String] msisdn A customer MSISDN
    # @param [String] click A unique click identifier
    # @param [String] publisher A publisher identifier
    # @param [String] key An ad network api key
    # @param [String] operator A network code
    # @param [String] package A package code
    #
    def pin_request
      raise 'Not implemented'
    end

    #
    # GET /v1/app/pin_verify
    # POST /v1/app/pin_verify
    #
    # @param [String] msisdn A customer MSISDN
    # @param [String] click A unique click identifier
    # @param [String] publisher A publisher identifier
    # @param [String] key An ad network app api key
    # @param [String] operator A network code
    # @param [String] otp A pin code entered by the customer
    # @param [String] reference A unique reference for this request from the previous step
    # @param [String] package (Optional) A package code
    #
    def pin_verify
      raise 'Not implemented'
    end
  end
end
