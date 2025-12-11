class User < ApplicationRecord
  def violate_domain_boundary
    Payments::Transaction.new.foo
  end

  def call_domain_boundary
    Payments.safely_call_tranasction_foo
  end
end
