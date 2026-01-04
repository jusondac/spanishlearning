class Part < ApplicationRecord
  belongs_to :category
  has_many :words, dependent: :destroy
end
