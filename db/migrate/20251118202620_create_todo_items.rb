# frozen_string_literal: true

class CreateTodoItems < ActiveRecord::Migration[7.0]
  def change
    create_table :todo_items do |t|
      t.string :name
      t.text :description
      t.boolean :completed, default: false
      t.references :todo_list, null: false, foreign_key: true
      # foreign_key adds an actual SQL foreign key constraint that the todo_list with that id actually exists in the todo_lists table
      # it also prevents orphan records if a todo_list is deleted

      t.timestamps
    end
  end
end
