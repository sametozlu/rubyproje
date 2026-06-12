class CreateEmployees < ActiveRecord::Migration[8.1]
  def change
    create_table :employees do |t|
      t.references :user, null: false, foreign_key: true, index: { unique: true }
      t.string :employee_number, null: false
      t.references :department, foreign_key: true
      t.references :position, foreign_key: true
      t.references :manager, foreign_key: { to_table: :employees }
      t.date :hire_date, null: false
      t.string :phone
      t.decimal :salary, precision: 12, scale: 2
      t.integer :status, null: false, default: 0

      t.timestamps
    end

    add_index :employees, :employee_number, unique: true
  end
end
