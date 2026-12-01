class CreateShops < ActiveRecord::Migration[7.2]
  def change
    create_table :shops do |t|
      t.string :name
      t.string :prefecture
      t.text :address

      t.timestamps
    end
  end
end
