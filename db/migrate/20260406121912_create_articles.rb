class CreateArticles < ActiveRecord::Migration[8.0]
  def change
    create_table :articles do |t|
      t.string :title, null: false
      t.string :text, null: false
      t.integer :status
      t.references :author, null: false, foreign_key: { to_table: :users }, index: { name: "articles_to_author_index" }
      t.references :moderator, foreign_key: { to_table: :users }, index: { name: "articles_to_moderator_index" }

      t.timestamps
    end
  end
end
