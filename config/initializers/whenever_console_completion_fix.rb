# frozen_string_literal: true

# Monkey patch to fix issue with Whenever gem
# See https://github.com/javan/whenever/issues/831
module Whenever
  class JobList
    attr_reader :roles

    def self.respond_to?(name, include_private = false)
      @set_variables&.has_key?(name) || super
    end
  end
end
