class AddRatingToBeans < ActiveRecord::Migration[7.2]
  def change
    add_column :beans, :rating, :integer
  end
end
