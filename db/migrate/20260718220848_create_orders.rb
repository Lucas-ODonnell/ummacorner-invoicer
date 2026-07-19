class CreateOrders < ActiveRecord::Migration[7.1]
  def change
    create_table :orders do |t|
      t.references :customer, null: false, foreign_key: true
      t.datetime :placed_at, null: false, default: -> { "CURRENT_TIMESTAMP" }
      t.integer :status, null: false, default: 0
      t.string :notes

      t.timestamps
    end
  end
end
