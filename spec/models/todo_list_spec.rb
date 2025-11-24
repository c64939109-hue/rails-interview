require 'rails_helper'

RSpec.describe TodoList, type: :model do
  describe "associations" do
    it { should have_many(:todo_items).dependent(:destroy) }
  end

  describe "#all_completed?" do
    let(:todo_list) { create(:todo_list) }

    context "when the list has no todo_items" do
      it "returns false" do
        expect(todo_list.all_completed?).to eq(false)
      end
    end

    context "when the list has items and all are completed" do
      before do
        create_list(:todo_item, 3, todo_list: todo_list, completed: true)
      end

      it "returns true" do
        expect(todo_list.all_completed?).to eq(true)
      end
    end

    context "when at least one item is not completed" do
      before do
        create(:todo_item, todo_list: todo_list, completed: true)
        create(:todo_item, todo_list: todo_list, completed: false)
      end

      it "returns false" do
        expect(todo_list.all_completed?).to eq(false)
      end
    end
  end

  describe "dependent destroy" do
    it "destroys associated todo_items when deleted" do
      todo_list = create(:todo_list)
      create(:todo_item, todo_list: todo_list)

      expect { todo_list.destroy }.to change { TodoItem.count }.by(-1)
    end
  end
end
