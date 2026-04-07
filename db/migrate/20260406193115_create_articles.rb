class CreateArticles < ActiveRecord::Migration[8.0]
  def change
    create_table :articles do |t|
      t.string :title, null: false
      t.string :text, null: false
      t.integer :status
      t.references :user
      t.string :comment

      t.timestamps
    end
  end
end
