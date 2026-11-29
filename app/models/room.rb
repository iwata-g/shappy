class Room < ApplicationRecord
  before_validation :set_token, on: :create

  validates :token, presence: true, uniqueness: true

  def to_param
    token
  end

  private

  def set_token
    self.token ||= SecureRandom.uuid
  end
end
