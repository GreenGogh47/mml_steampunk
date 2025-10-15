require 'rails_helper'

RSpec.describe Character, type: :model do
  describe "relationships" do
    # None Yet
  end

  describe "validations" do
    it { should validate_presence_of :name }
  end
end