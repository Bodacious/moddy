module Payments
  def self.domain_root_path
    Rails.root.join('app', 'domains', 'payments')
  end

  def self.safely_call_tranasction_foo
    Transaction.new.foo
  end
end
