# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_06_12_100000) do
  create_table "active_storage_attachments", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.bigint "record_id", null: false
    t.string "record_type", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.string "content_type"
    t.datetime "created_at", null: false
    t.string "filename", null: false
    t.string "key", null: false
    t.text "metadata"
    t.string "service_name", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "announcements", force: :cascade do |t|
    t.integer "author_id", null: false
    t.text "body", null: false
    t.datetime "created_at", null: false
    t.boolean "pinned", default: false, null: false
    t.datetime "published_at"
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.index ["author_id"], name: "index_announcements_on_author_id"
  end

  create_table "attendances", force: :cascade do |t|
    t.time "check_in"
    t.time "check_out"
    t.datetime "created_at", null: false
    t.integer "employee_id", null: false
    t.text "notes"
    t.integer "status", default: 0, null: false
    t.datetime "updated_at", null: false
    t.date "work_date", null: false
    t.index ["employee_id", "work_date"], name: "index_attendances_on_employee_id_and_work_date", unique: true
    t.index ["employee_id"], name: "index_attendances_on_employee_id"
  end

  create_table "audit_logs", force: :cascade do |t|
    t.string "action", null: false
    t.bigint "auditable_id"
    t.string "auditable_type"
    t.datetime "created_at", null: false
    t.string "ip_address"
    t.json "metadata", default: {}
    t.datetime "updated_at", null: false
    t.integer "user_id"
    t.index ["auditable_type", "auditable_id"], name: "index_audit_logs_on_auditable_type_and_auditable_id"
    t.index ["created_at"], name: "index_audit_logs_on_created_at"
    t.index ["user_id"], name: "index_audit_logs_on_user_id"
  end

  create_table "companies", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.string "name", null: false
    t.string "slug", null: false
    t.datetime "updated_at", null: false
    t.index ["slug"], name: "index_companies_on_slug", unique: true
  end

  create_table "departments", force: :cascade do |t|
    t.integer "company_id"
    t.datetime "created_at", null: false
    t.text "description"
    t.integer "manager_id"
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["company_id"], name: "index_departments_on_company_id"
    t.index ["manager_id"], name: "index_departments_on_manager_id"
    t.index ["name"], name: "index_departments_on_name", unique: true
  end

  create_table "documents", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.integer "document_type", default: 0, null: false
    t.integer "employee_id", null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.integer "uploaded_by_id", null: false
    t.index ["employee_id"], name: "index_documents_on_employee_id"
    t.index ["uploaded_by_id"], name: "index_documents_on_uploaded_by_id"
  end

  create_table "employee_onboarding_tasks", force: :cascade do |t|
    t.datetime "completed_at"
    t.datetime "created_at", null: false
    t.integer "employee_id", null: false
    t.integer "onboarding_task_id", null: false
    t.integer "status", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["employee_id"], name: "index_employee_onboarding_tasks_on_employee_id"
    t.index ["onboarding_task_id"], name: "index_employee_onboarding_tasks_on_onboarding_task_id"
  end

  create_table "employees", force: :cascade do |t|
    t.string "address"
    t.integer "annual_leave_allowance", default: 14, null: false
    t.string "city"
    t.datetime "created_at", null: false
    t.integer "department_id"
    t.string "emergency_contact_name"
    t.string "emergency_contact_phone"
    t.string "employee_number", null: false
    t.date "hire_date", null: false
    t.integer "manager_id"
    t.string "phone"
    t.integer "position_id"
    t.decimal "salary", precision: 12, scale: 2
    t.integer "status", default: 0, null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["department_id"], name: "index_employees_on_department_id"
    t.index ["employee_number"], name: "index_employees_on_employee_number", unique: true
    t.index ["manager_id"], name: "index_employees_on_manager_id"
    t.index ["position_id"], name: "index_employees_on_position_id"
    t.index ["user_id"], name: "index_employees_on_user_id", unique: true
  end

  create_table "job_applications", force: :cascade do |t|
    t.text "cover_letter"
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.string "full_name", null: false
    t.integer "job_posting_id", null: false
    t.text "notes"
    t.string "phone"
    t.integer "status", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["job_posting_id"], name: "index_job_applications_on_job_posting_id"
  end

  create_table "job_postings", force: :cascade do |t|
    t.date "closes_on"
    t.integer "company_id", null: false
    t.datetime "created_at", null: false
    t.integer "created_by_id", null: false
    t.integer "department_id"
    t.text "description"
    t.integer "position_id"
    t.integer "status", default: 0, null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.index ["company_id"], name: "index_job_postings_on_company_id"
    t.index ["created_by_id"], name: "index_job_postings_on_created_by_id"
    t.index ["department_id"], name: "index_job_postings_on_department_id"
    t.index ["position_id"], name: "index_job_postings_on_position_id"
  end

  create_table "leave_requests", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "days_count", null: false
    t.integer "employee_id", null: false
    t.date "end_date", null: false
    t.integer "leave_type", default: 0, null: false
    t.text "reason"
    t.text "review_note"
    t.datetime "reviewed_at"
    t.integer "reviewer_id"
    t.date "start_date", null: false
    t.integer "status", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["employee_id"], name: "index_leave_requests_on_employee_id"
    t.index ["reviewer_id"], name: "index_leave_requests_on_reviewer_id"
  end

  create_table "notifications", force: :cascade do |t|
    t.text "body"
    t.datetime "created_at", null: false
    t.string "link"
    t.boolean "read", default: false, null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["user_id", "read"], name: "index_notifications_on_user_id_and_read"
    t.index ["user_id"], name: "index_notifications_on_user_id"
  end

  create_table "onboarding_tasks", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.integer "onboarding_template_id", null: false
    t.integer "position", default: 0, null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.index ["onboarding_template_id"], name: "index_onboarding_tasks_on_onboarding_template_id"
  end

  create_table "onboarding_templates", force: :cascade do |t|
    t.integer "company_id", null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["company_id"], name: "index_onboarding_templates_on_company_id"
  end

  create_table "overtime_records", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "employee_id", null: false
    t.decimal "hours", precision: 4, scale: 1, null: false
    t.text "reason"
    t.integer "status", default: 0, null: false
    t.datetime "updated_at", null: false
    t.date "work_date", null: false
    t.index ["employee_id"], name: "index_overtime_records_on_employee_id"
  end

  create_table "payroll_summaries", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "employee_id", null: false
    t.decimal "gross_salary", precision: 12, scale: 2, null: false
    t.decimal "insurance_deduction", precision: 12, scale: 2, default: "0.0"
    t.integer "month", null: false
    t.decimal "net_salary", precision: 12, scale: 2, null: false
    t.text "notes"
    t.decimal "other_deduction", precision: 12, scale: 2, default: "0.0"
    t.decimal "tax_deduction", precision: 12, scale: 2, default: "0.0"
    t.datetime "updated_at", null: false
    t.integer "year", null: false
    t.index ["employee_id", "year", "month"], name: "index_payroll_summaries_on_employee_id_and_year_and_month", unique: true
    t.index ["employee_id"], name: "index_payroll_summaries_on_employee_id"
  end

  create_table "performance_reviews", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "employee_id", null: false
    t.text "feedback"
    t.text "goals"
    t.integer "quarter"
    t.integer "reviewer_id", null: false
    t.integer "score"
    t.integer "status", default: 0, null: false
    t.datetime "updated_at", null: false
    t.integer "year", null: false
    t.index ["employee_id"], name: "index_performance_reviews_on_employee_id"
    t.index ["reviewer_id"], name: "index_performance_reviews_on_reviewer_id"
  end

  create_table "positions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "department_id", null: false
    t.text "description"
    t.string "level"
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.index ["department_id", "title"], name: "index_positions_on_department_id_and_title", unique: true
    t.index ["department_id"], name: "index_positions_on_department_id"
  end

  create_table "profile_change_requests", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "employee_id", null: false
    t.string "field_name", null: false
    t.string "new_value", null: false
    t.string "old_value"
    t.datetime "reviewed_at"
    t.integer "reviewer_id"
    t.integer "status", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["employee_id"], name: "index_profile_change_requests_on_employee_id"
    t.index ["reviewer_id"], name: "index_profile_change_requests_on_reviewer_id"
  end

  create_table "sessions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "ip_address"
    t.datetime "updated_at", null: false
    t.string "user_agent"
    t.integer "user_id", null: false
    t.index ["user_id"], name: "index_sessions_on_user_id"
  end

  create_table "shift_assignments", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "employee_id", null: false
    t.text "notes"
    t.integer "shift_id", null: false
    t.datetime "updated_at", null: false
    t.date "work_date", null: false
    t.index ["employee_id", "work_date"], name: "index_shift_assignments_on_employee_id_and_work_date", unique: true
    t.index ["employee_id"], name: "index_shift_assignments_on_employee_id"
    t.index ["shift_id"], name: "index_shift_assignments_on_shift_id"
  end

  create_table "shifts", force: :cascade do |t|
    t.string "color", default: "#6366f1"
    t.integer "company_id", null: false
    t.datetime "created_at", null: false
    t.time "end_time", null: false
    t.string "name", null: false
    t.time "start_time", null: false
    t.datetime "updated_at", null: false
    t.index ["company_id"], name: "index_shifts_on_company_id"
  end

  create_table "users", force: :cascade do |t|
    t.integer "company_id"
    t.datetime "created_at", null: false
    t.string "email_address", null: false
    t.string "first_name", null: false
    t.string "last_name", null: false
    t.string "password_digest", null: false
    t.integer "role", default: 2, null: false
    t.datetime "updated_at", null: false
    t.index ["company_id"], name: "index_users_on_company_id"
    t.index ["email_address"], name: "index_users_on_email_address", unique: true
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "announcements", "users", column: "author_id"
  add_foreign_key "attendances", "employees"
  add_foreign_key "audit_logs", "users"
  add_foreign_key "departments", "companies"
  add_foreign_key "departments", "employees", column: "manager_id"
  add_foreign_key "documents", "employees"
  add_foreign_key "documents", "users", column: "uploaded_by_id"
  add_foreign_key "employee_onboarding_tasks", "employees"
  add_foreign_key "employee_onboarding_tasks", "onboarding_tasks"
  add_foreign_key "employees", "departments"
  add_foreign_key "employees", "employees", column: "manager_id"
  add_foreign_key "employees", "positions"
  add_foreign_key "employees", "users"
  add_foreign_key "job_applications", "job_postings"
  add_foreign_key "job_postings", "companies"
  add_foreign_key "job_postings", "departments"
  add_foreign_key "job_postings", "positions"
  add_foreign_key "job_postings", "users", column: "created_by_id"
  add_foreign_key "leave_requests", "employees"
  add_foreign_key "leave_requests", "users", column: "reviewer_id"
  add_foreign_key "notifications", "users"
  add_foreign_key "onboarding_tasks", "onboarding_templates"
  add_foreign_key "onboarding_templates", "companies"
  add_foreign_key "overtime_records", "employees"
  add_foreign_key "payroll_summaries", "employees"
  add_foreign_key "performance_reviews", "employees"
  add_foreign_key "performance_reviews", "users", column: "reviewer_id"
  add_foreign_key "positions", "departments"
  add_foreign_key "profile_change_requests", "employees"
  add_foreign_key "profile_change_requests", "users", column: "reviewer_id"
  add_foreign_key "sessions", "users"
  add_foreign_key "shift_assignments", "employees"
  add_foreign_key "shift_assignments", "shifts"
  add_foreign_key "shifts", "companies"
  add_foreign_key "users", "companies"
end
