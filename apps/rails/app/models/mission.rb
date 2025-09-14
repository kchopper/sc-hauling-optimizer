class Mission < ApplicationRecord
  belongs_to :upload
  has_many :mission_legs, dependent: :destroy
end

