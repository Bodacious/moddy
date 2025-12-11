module Payments
  class Transaction < ApplicationRecord

    self.table_name = "payments_transactions"

    def self.domain_root_path
      Payments.domain_root_path
    end

    def foo
      bar
    end

    def bar
      puts "bar"
    end
  end
end
