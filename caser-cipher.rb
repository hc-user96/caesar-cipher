# upcase ascii values:     65 - 90
# lowercase ascii values : 97 - 122


def caesar_cipher(string, shift_factor)
  ascii_val_arr = string.split("").map {|char| char.ord}

  shifted_arr = ascii_val_arr.map do |val|
    if val in (65..90)
      val += shift_factor
      val = wrap_around_range(65, 90, val)
    elsif val in (97..122)
      val += shift_factor
      val = wrap_around_range(97, 122, val)
    else
      val
    end
  end

  result_arr = shifted_arr.map {|num| num.chr}
  result_arr.join 
end

def wrap_around_range(first, last, value)
  if value > last
    value = (value % (last + 1) ) + first 
  elsif value < first
    value = (last + 1) - (first - value) 
  else
    value
  end
end

p caesar_cipher("Hello World, 123!", 1)