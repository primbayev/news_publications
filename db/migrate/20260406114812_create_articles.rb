class CreateArticles < ActiveRecord::Migration[8.0]
  def change
    create_table :articles do |t|
      t.string :title, null: false
      t.string :text, null: false
      t.integer :status
      t.references :autor_id, null: false
      t.references :moderator_id

      t.timestamps
    end

    add_foreign_key :articles, :users, column: :autor_id
    add_foreign_key :articles, :users, column: :moderator_id
  end
end
