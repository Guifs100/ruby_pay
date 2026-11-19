require 'rails_helper'

RSpec.describe User, type: :model do
  describe 'validations' do
    subject { build(:user) }

    it { is_expected.to validate_presence_of(:name) }
    it { is_expected.to validate_presence_of(:email) }
    it { is_expected.to validate_uniqueness_of(:email).case_insensitive }
  end

  describe 'enums' do
    it { is_expected.to define_enum_for(:role).with_values(customer: 0, seller: 1, admin: 2) }
  end

  describe 'JWT JTI generation' do
    it 'automatically populates jti upon creation' do
      user = create(:user)
      expect(user.jti).to be_present
    end
  end
end
