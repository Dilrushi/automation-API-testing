# frozen_string_literal: true

class ApplicationRecord < BillingCore::ApplicationRecord
  self.abstract_class = true

  connects_to database: { writing: :primary, reading: :primary_replica }
end
