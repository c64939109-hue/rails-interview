# frozen_string_literal: true
require "rails_helper"

RSpec.describe TodoListsController, type: :controller do
  let!(:todo_list) { create(:todo_list) }
  let!(:item)      { create(:todo_item, todo_list:) }

  describe "GET #index" do
    it "assigns all todo lists" do
      get :index
      expect(assigns(:todo_lists)).to eq([todo_list])
    end

    it "responds successfully" do
      get :index
      expect(response).to have_http_status(:ok)
    end
  end


  describe "GET #new" do
    it "assigns a new TodoList" do
      get :new
      expect(assigns(:todo_list)).to be_a_new(TodoList)
    end

    it "responds successfully" do
      get :new
      expect(response).to have_http_status(:ok)
    end
  end


  describe "GET #show" do
    it "assigns the requested todo_list" do
      get :show, params: { id: todo_list.id }
      expect(assigns(:todo_list)).to eq(todo_list)
    end

    it "responds successfully" do
      get :show, params: { id: todo_list.id }
      expect(response).to have_http_status(:ok)
    end
  end


  describe "POST #complete_all" do
    context "HTML format" do
      it "calls the service" do
        expect(TodoItems::CompleteAllService)
          .to receive(:new).with(todo_list)
          .and_call_original

        post :complete_all, params: { todo_list_id: todo_list.id }, format: :html
      end

      it "marks items as completed" do
        post :complete_all, params: { todo_list_id: todo_list.id }, format: :html
        expect(item.reload.completed).to eq(true)
      end

      it "redirects to the list" do
        post :complete_all, params: { todo_list_id: todo_list.id }, format: :html
        expect(response).to redirect_to(todo_list)
      end
    end

    context "Turbo Stream format" do
      it "responds with turbo_stream" do
        post :complete_all, params: { todo_list_id: todo_list.id }, format: :turbo_stream
        expect(response.media_type).to eq("text/vnd.turbo-stream.html")
      end
    end
  end
end
