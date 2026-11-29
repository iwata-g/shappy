class CreateRooms < ActiveRecord::Migration[7.1]
  def change
    create_table :rooms do |t|
      t.string :token, null: false

      t.timestamps
    end
    add_index :rooms, :token, unique: true
  end
end
