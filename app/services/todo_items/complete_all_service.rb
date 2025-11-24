module TodoItems
  class CompleteAllService
    def initialize(todo_list)
      @todo_list = todo_list
    end

    def call
      @todo_list.todo_items.update_all(completed: true, updated_at: Time.current)
    end
  end
end
