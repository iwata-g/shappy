class CreateVideos < ActiveRecord::Migration[7.1]
  def change
    create_table :videos do |t|
      t.references :room, null: false, foreign_key: true
      t.string :url, null: false
      t.integer :category_tag, null: false, default: 0

      t.timestamps
    end

    add_index :videos, %i[room_id url], unique: true
  end
end
