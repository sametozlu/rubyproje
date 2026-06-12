class CreateLeaveRequests < ActiveRecord::Migration[8.1]
  def change
    create_table :leave_requests do |t|
      t.references :employee, null: false, foreign_key: true
      t.integer :leave_type, null: false, default: 0
      t.date :start_date, null: false
      t.date :end_date, null: false
      t.integer :days_count, null: false
      t.text :reason
      t.integer :status, null: false, default: 0
      t.references :reviewer, foreign_key: { to_table: :users }
      t.datetime :reviewed_at
      t.text :review_note

      t.timestamps
    end
  end
end
