# frozen_string_literal: true

module Api
  class TodoListsController < BaseController
    before_action :ensure_json_request

    # GET /api/todolists
    def index
      todo_lists = TodoList.select(:id, :name)
      render json: todo_lists, status: :ok
    end

    private

    def ensure_json_request
      raise ActionController::UnknownFormat unless request.format.json?
    end
  end
end
