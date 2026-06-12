class CreateCompaniesAndExtensions < ActiveRecord::Migration[8.1]
  def change
    create_table :companies do |t|
      t.string :name, null: false
      t.string :slug, null: false
      t.text :description

      t.timestamps
    end
    add_index :companies, :slug, unique: true

    add_reference :users, :company, foreign_key: true
    add_reference :departments, :company, foreign_key: true

    change_table :employees do |t|
      t.integer :annual_leave_allowance, null: false, default: 14
      t.string :address
      t.string :city
      t.string :emergency_contact_name
      t.string :emergency_contact_phone
    end

    create_table :notifications do |t|
      t.references :user, null: false, foreign_key: true
      t.string :title, null: false
      t.text :body
      t.string :link
      t.boolean :read, null: false, default: false

      t.timestamps
    end
    add_index :notifications, [ :user_id, :read ]

    create_table :performance_reviews do |t|
      t.references :employee, null: false, foreign_key: true
      t.references :reviewer, null: false, foreign_key: { to_table: :users }
      t.integer :year, null: false
      t.integer :quarter
      t.integer :score
      t.text :goals
      t.text :feedback
      t.integer :status, null: false, default: 0

      t.timestamps
    end

    create_table :job_postings do |t|
      t.references :company, null: false, foreign_key: true
      t.references :department, foreign_key: true
      t.references :position, foreign_key: true
      t.references :created_by, null: false, foreign_key: { to_table: :users }
      t.string :title, null: false
      t.text :description
      t.integer :status, null: false, default: 0
      t.date :closes_on

      t.timestamps
    end

    create_table :job_applications do |t|
      t.references :job_posting, null: false, foreign_key: true
      t.string :full_name, null: false
      t.string :email, null: false
      t.string :phone
      t.text :cover_letter
      t.integer :status, null: false, default: 0
      t.text :notes

      t.timestamps
    end

    create_table :onboarding_templates do |t|
      t.references :company, null: false, foreign_key: true
      t.string :name, null: false
      t.text :description

      t.timestamps
    end

    create_table :onboarding_tasks do |t|
      t.references :onboarding_template, null: false, foreign_key: true
      t.string :title, null: false
      t.text :description
      t.integer :position, null: false, default: 0

      t.timestamps
    end

    create_table :employee_onboarding_tasks do |t|
      t.references :employee, null: false, foreign_key: true
      t.references :onboarding_task, null: false, foreign_key: true
      t.integer :status, null: false, default: 0
      t.datetime :completed_at

      t.timestamps
    end

    create_table :shifts do |t|
      t.references :company, null: false, foreign_key: true
      t.string :name, null: false
      t.time :start_time, null: false
      t.time :end_time, null: false
      t.string :color, default: "#6366f1"

      t.timestamps
    end

    create_table :shift_assignments do |t|
      t.references :employee, null: false, foreign_key: true
      t.references :shift, null: false, foreign_key: true
      t.date :work_date, null: false
      t.text :notes

      t.timestamps
    end
    add_index :shift_assignments, [ :employee_id, :work_date ], unique: true

    create_table :overtime_records do |t|
      t.references :employee, null: false, foreign_key: true
      t.date :work_date, null: false
      t.decimal :hours, precision: 4, scale: 1, null: false
      t.text :reason
      t.integer :status, null: false, default: 0

      t.timestamps
    end

    create_table :profile_change_requests do |t|
      t.references :employee, null: false, foreign_key: true
      t.string :field_name, null: false
      t.string :old_value
      t.string :new_value, null: false
      t.integer :status, null: false, default: 0
      t.references :reviewer, foreign_key: { to_table: :users }
      t.datetime :reviewed_at

      t.timestamps
    end
  end
end
