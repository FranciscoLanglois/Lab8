class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  def self.find_for_database_authentication(warden_conditions)
    conditions = warden_conditions.dup
    first_name = conditions.delete(:first_name)
    last_name = conditions.delete(:last_name)
    
    if first_name.present? && last_name.present?
      where(conditions).where("first_name = ? AND last_name = ?", first_name, last_name).first
    else
      nil
    end
  end

  def email_required?
    false
  end

  def email_changed?
    false
  end

  def self.required_fields
    super + [:first_name, :last_name]
  end

  attribute :role, :integer
  enum :role, {owner: 0, vet: 1, admin: 2}
  validates :first_name, presence: true, uniqueness: true
  validates :last_name, presence: true
end
