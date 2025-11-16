class CreateBeans < ActiveRecord::Migration[7.2]
  def change
    create_table :beans do |t|
      t.string :beans_name
      t.string :shop_name
      t.integer :price
      t.string :roast_level
      t.string :origin
      t.string :process
      t.text :about

      t.timestamps
    end
  end
end
