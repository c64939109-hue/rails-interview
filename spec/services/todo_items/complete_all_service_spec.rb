require 'rails_helper'

RSpec.describe TodoItems::CompleteAllService do
  let(:todo_list) { TodoList.create!(name: "Groceries") }

  let!(:item1) { create(:todo_item, todo_list: todo_list) }
  let!(:item2) { create(:todo_item, todo_list: todo_list) }

  describe "#call" do
    it "marks all items in the list as completed" do
      described_class.new(todo_list).call

      expect(item1.reload.completed).to eq(true)
      expect(item2.reload.completed).to eq(true)
    end

    it "updates the updated_at timestamp" do
      old_timestamp = item1.updated_at

      described_class.new(todo_list).call

      expect(item1.reload.updated_at).not_to eq(old_timestamp)
    end
  end
end
