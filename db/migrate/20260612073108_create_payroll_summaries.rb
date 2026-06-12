class CreatePayrollSummaries < ActiveRecord::Migration[8.1]
  def change
    create_table :payroll_summaries do |t|
      t.references :employee, null: false, foreign_key: true
      t.integer :year, null: false
      t.integer :month, null: false
      t.decimal :gross_salary, precision: 12, scale: 2, null: false
      t.decimal :tax_deduction, precision: 12, scale: 2, default: 0
      t.decimal :insurance_deduction, precision: 12, scale: 2, default: 0
      t.decimal :other_deduction, precision: 12, scale: 2, default: 0
      t.decimal :net_salary, precision: 12, scale: 2, null: false
      t.text :notes

      t.timestamps
    end

    add_index :payroll_summaries, [ :employee_id, :year, :month ], unique: true
  end
end
