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

  context "secondary stats" do
    before do
      @character = create(:character)
    end
    
    it "calculates willpower" do
      expect(@character.willpower).to eq(((@character.health + @character.influence * 2) / 3.0).round)
    end

    it "calculates max_spirit" do
      expect(@character.max_spirit).to eq(@character.intellect + @character.reason + @character.creativity + @character.health + @character.willpower)
    end

    it "calculates perception" do
      expect(@character.perception).to eq(((@character.intellect + @character.reason + @character.creativity) / 3.0).round)
    end
  end
end