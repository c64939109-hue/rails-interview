# frozen_string_literal: true

class TodoList < ApplicationRecord
  has_many :todo_items, dependent: :destroy

  def all_completed?
    todo_items.exists? && todo_items.where(completed: false).none?
  end
end
