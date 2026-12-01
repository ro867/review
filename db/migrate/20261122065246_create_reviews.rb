class CreateReviews < ActiveRecord::Migration[7.2]
  def change
    create_table :reviews do |t|
      t.boolean :evaluation, null: false
      t.references :user, null: false, foreign_key: true
      t.references :shop, null: false, foreign_key: true
      t.text :comment
      t.timestamps
    end
  end
end
