class CreatePaymentsTransactions < ActiveRecord::Migration[8.0]
  def change
    create_table :payments_transactions do |t|
      t.decimal :amount
      t.string :description
      t.timestamps
    end
  end
end
