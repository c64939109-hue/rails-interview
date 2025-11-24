# frozen_string_literal: true

require 'rails_helper'

RSpec.describe Api::TodoItemsController, type: :controller, api: true do
  render_views

  let(:todo_list) { create(:todo_list) }
  let(:todo_item) { create(:todo_item, todo_list: todo_list) }

  describe 'GET #show' do
    it 'returns the todo_item with status 200' do
      get :show, params: { id: todo_item.id, todo_list_id: todo_list.id }

      expect(response).to have_http_status(:ok)

      json = JSON.parse(response.body)

      aggregate_failures 'response JSON' do
        expect(json['id']).to eq(todo_item.id)
        expect(json['name']).to eq(todo_item.name)
        expect(json['description']).to eq(todo_item.description)
        expect(json['todo_list_id']).to eq(todo_list.id)
      end
    end

    it 'returns 404 when the todo_item does not exist' do
      expect do
        get :show, params: { id: -1, todo_list_id: todo_list.id }
      end.to raise_error(ActiveRecord::RecordNotFound)
    end

    it 'raises 404 if the todo_list does not exist' do
      expect do
        get :show, params: { id: todo_item.id, todo_list_id: -1 }
      end.to raise_error(ActiveRecord::RecordNotFound)
    end

    it 'raises 404 if the item does not belong to the list' do
      other_list = create(:todo_list)
      expect do
        get :show, params: { id: todo_item.id, todo_list_id: other_list.id }
      end.to raise_error(ActiveRecord::RecordNotFound)
    end
  end

  describe 'POST #create' do
    it 'creates a todoItem and returns JSON with 201' do
      todo_item_attrs = attributes_for(:todo_item)

      post :create,
           params: {
             todo_list_id: todo_list.id,
             todo_item: todo_item_attrs
           }

      expect(response).to have_http_status(:created)
      expect(TodoItem.count).to eq(1)

      todo_item = JSON.parse(response.body)
      aggregate_failures 'todo_item response validations' do
        expect(todo_item['id']).not_to be_nil
        expect(todo_item['name']).to eq(todo_item_attrs[:name])
        expect(todo_item['description']).to eq(todo_item_attrs[:description])
        expect(todo_item['completed']).to be_falsey
        expect(todo_item['todo_list_id']).to eq(todo_list.id)
      end
    end

    it 'returns 422 and error messages when validation fails' do
      post :create,
           params: {
             todo_list_id: todo_list.id,
             todo_item: { name: '' }
           }

      expect(response).to have_http_status(:unprocessable_entity)

      json = JSON.parse(response.body)

      aggregate_failures 'error response' do
        expect(json).to have_key('name')
        expect(json['name']).to include("can't be blank")
      end

      expect(TodoItem.count).to eq(0)
    end

    it 'returns 404 when todo_list not found' do
      expect do
        post :create,
             params: {
               todo_list_id: -1,
               todo_item: attributes_for(:todo_item)
             }
      end.to raise_error(ActiveRecord::RecordNotFound)
    end
  end

  describe 'PATCH #update' do
    it 'updates the todo_item and returns 200 with JSON' do
      patch :update, params: {
        todo_list_id: todo_list.id,
        id: todo_item.id,
        todo_item: { name: 'Updated name',
                     completed: true }
      }

      expect(response).to have_http_status(:ok)

      todo_item.reload
      aggregate_failures 'updated todo_item' do
        expect(todo_item.name).to eq('Updated name')
        expect(todo_item.completed).to eq(true)
      end
    end

    it 'returns 422 when validation fails' do
      patch :update,
            params: {
              id: todo_item.id,
              todo_list_id: todo_list.id,
              todo_item: { name: '' }
            }

      expect(response).to have_http_status(:unprocessable_entity)

      json = JSON.parse(response.body)

      aggregate_failures 'errors JSON' do
        expect(json).to have_key('name')
        expect(json['name']).to include("can't be blank")
      end
    end

    it 'raises 404 if the todo_item does not exist' do
      expect do
        patch :update, params: { id: -1, todo_list_id: todo_list.id, todo_item: { name: 'x' } }
      end.to raise_error(ActiveRecord::RecordNotFound)
    end

    it 'raises 404 if the todo_list does not exist' do
      expect do
        patch :update, params: { id: todo_item.id, todo_list_id: -1, todo_item: { name: 'x' } }
      end.to raise_error(ActiveRecord::RecordNotFound)
    end

    it 'raises 404 if the item does not belong to the list' do
      other_list = create(:todo_list)
      expect do
        patch :update, params: { id: todo_item.id, todo_list_id: other_list.id, todo_item: { name: 'x' } }
      end.to raise_error(ActiveRecord::RecordNotFound)
    end
  end

  describe 'DELETE #destroy' do
    it 'destroys the todo_item and returns 204' do
      item = create(:todo_item, todo_list_id: todo_list.id, todo_list: todo_list)

      expect do
        delete :destroy, params: { id: item.id, todo_list_id: todo_list.id }
      end.to change(TodoItem, :count).by(-1)

      expect(response).to have_http_status(:no_content)
      expect(response.body).to be_empty
    end

    it 'raises 404 when the todo_item does not exist' do
      expect do
        delete :destroy, params: { id: -1, todo_list_id: todo_list.id }
      end.to raise_error(ActiveRecord::RecordNotFound)
    end

    it 'raises 404 if the todo_list does not exist' do
      expect do
        delete :destroy, params: { id: todo_item.id, todo_list_id: -1 }
      end.to raise_error(ActiveRecord::RecordNotFound)
    end

    it 'raises 404 if the item does not belong to the list' do
      other_list = create(:todo_list)
      expect do
        delete :destroy, params: { id: todo_item.id, todo_list_id: other_list.id }
      end.to raise_error(ActiveRecord::RecordNotFound)
    end
  end
end
