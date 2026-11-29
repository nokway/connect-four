# frozen_string_literal: true

# Module for populating empty array with required format
module Populate_board
  def nil_converted
    new_arr = []
    other_new_arr = []
    (0..6).each do |x|
      other_new_arr = []
      (0..5).each do |v|
        other_new_arr.push(v)
      end
      new_arr.push(other_new_arr)
    end
    new_arr
  end
end
