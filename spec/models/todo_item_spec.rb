require 'rails_helper'

RSpec.describe TodoItem, type: :model do
  describe 'associations' do
    it { should belong_to(:todo_list) }
  end

  describe 'validations' do
    it { should validate_presence_of(:name) }
  end

  describe 'factories' do
    it 'has a valid factory' do
      expect(build(:todo_item)).to be_valid
    end
  end

  describe 'behaviors' do
    it 'is invalid without a name' do
      todo_item = build(:todo_item, name: nil)
      expect(todo_item).not_to be_valid
      expect(todo_item.errors[:name]).to include("can't be blank")
    end
  end
end
