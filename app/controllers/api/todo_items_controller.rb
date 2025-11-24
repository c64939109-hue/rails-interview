# frozen_string_literal: true

module Api
  class TodoItemsController < BaseController
    # GET /api/todo_items/:id
    def show
      todo_item
    end

    #  POST /api/todo_items
    def create
      @todo_item = todo_list.todo_items.new(todo_item_params)

      if @todo_item.save
        render status: :created
      else
        render_unprocessable(@todo_item)
      end
    end

    # PATCH/PUT /api/todo_items/:id
    def update
      return if todo_item.update(todo_item_params)

      render_unprocessable(todo_item)
    end

    # DELETE /api/todo_items/:id
    def destroy
      todo_item.destroy
      head :no_content
    end

    private

    def todo_item_params
      params.require(:todo_item).permit(:name, :description, :completed)
    end

    def todo_list
      @todo_list ||= TodoList.find(params[:todo_list_id])
    end

    def todo_item
      @todo_item ||= todo_list.todo_items.find(params[:id])
    end

    def render_unprocessable(resource)
      render json: resource.errors, status: :unprocessable_entity
    end
  end
end
