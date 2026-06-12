class AddDepartmentManagerForeignKey < ActiveRecord::Migration[8.1]
  def change
    add_reference :departments, :manager, foreign_key: { to_table: :employees }
  end
end
