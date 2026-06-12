class CreateAttendances < ActiveRecord::Migration[8.1]
  def change
    create_table :attendances do |t|
      t.references :employee, null: false, foreign_key: true
      t.date :work_date, null: false
      t.time :check_in
      t.time :check_out
      t.integer :status, null: false, default: 0
      t.text :notes

      t.timestamps
    end

    add_index :attendances, [ :employee_id, :work_date ], unique: true
  end
end
