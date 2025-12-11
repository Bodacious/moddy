module Payments
  class Settlement
    def self.domain_root_path
      Payments.domain_root_path
    end
    def foo
      Payments::Transaction.new.foo
    end
  end
end
