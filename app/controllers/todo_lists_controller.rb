# frozen_string_literal: true

class TodoListsController < ApplicationController
  # GET /todolists
  def index
    @todo_lists = TodoList.all

    respond_to :html
  end

  # GET /todolists/new
  def new
    @todo_list = TodoList.new

    respond_to :html
  end

  # GET /todolists/:id
  def show
   @todo_list = TodoList.find(params[:id])
  
    respond_to :html
  end

  # POST /todolists/:id/complete_all
  def complete_all
    @todo_list = TodoList.find(params[:todo_list_id])
  
    TodoItems::CompleteAllService.new(@todo_list).call
  
    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to @todo_list }
    end
  end 
end
