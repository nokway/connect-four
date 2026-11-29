# frozen_string_literal: true

# Module for populating empty array with required format
module Populate_board
  def nil_converted
    new_arr = []
    other_new_arr = []
    (1..7).each do |_v|
      other_new_arr = []
      (1..6).each do |_v|
        other_new_arr.push(nil)
      end
      new_arr.push(other_new_arr)
    end
    new_arr
  end
end
