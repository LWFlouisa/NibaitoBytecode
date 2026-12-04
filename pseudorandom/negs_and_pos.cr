def gennums(iv)
  iv.times do
    numbers = [-9, -8, -7, -6, -5, -4, -3, -2, -1, -0,
                0,  1,  2,  3,  4,  5,  6,  7,  8,  9]

    new_number = numbers.sample

    new_number
  end
end

## Working within the limitations of -9 to 9 for pseudorandom values.
file_name = statement[1].to_i
iv        = statement[2].tr ")", ""

File.open(file_name, "w") { |f|
  f.puts "zstack"
  f.puts "istack"
  f.puts gennums(17)
  f.puts "zstack"
}
