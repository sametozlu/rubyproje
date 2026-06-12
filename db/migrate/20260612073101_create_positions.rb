class CreatePositions < ActiveRecord::Migration[8.1]
  def change
    create_table :positions do |t|
      t.string :title, null: false
      t.text :description
      t.string :level
      t.references :department, null: false, foreign_key: true

      t.timestamps
    end

    add_index :positions, [ :department_id, :title ], unique: true
  end
end
