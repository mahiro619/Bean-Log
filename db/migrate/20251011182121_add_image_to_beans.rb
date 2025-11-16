class AddImageToBeans < ActiveRecord::Migration[7.2]
  def change
    add_column :beans, :image, :string
  end
end
