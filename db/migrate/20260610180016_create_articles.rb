class CreateArticles < ActiveRecord::Migration[8.1]
  def change
    create_table :articles do |t|
      t.string :title
      t.string :content
      t.boolean :public
      t.references :user, null: false, foreign_key: true
      t.integer :reports_count

      t.timestamps
    end
  end
end
