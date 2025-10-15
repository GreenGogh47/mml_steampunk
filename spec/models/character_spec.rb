require 'rails_helper'

RSpec.describe Character, type: :model do
  describe "relationships" do
    # None Yet
  end

  describe "validations" do
    it { should validate_presence_of :name }
    it { should validate_presence_of :description }
    it { should validate_presence_of :strength }
    it { should validate_presence_of :coordination }
    it { should validate_presence_of :intellect }
    it { should validate_presence_of :reason }
    it { should validate_presence_of :creativity }
    it { should validate_presence_of :influence }
  end
end