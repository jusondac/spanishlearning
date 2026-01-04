class Category < ApplicationRecord
  has_many :parts, dependent: :destroy
  has_many :words, through: :parts
end
