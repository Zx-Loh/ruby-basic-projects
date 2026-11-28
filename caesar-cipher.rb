def caesar_cipher(message, shift_value)
  chars = message.split("")

  shifted_message = ""

  chars.each do |char|
    ascii = char.ord
    # If character is uppercase
    if ascii <= 90 && ascii >= 65
      ascii = ascii - 65 + shift_value
      ascii = (ascii % 26) + 65
      shifted_char = ascii.chr
      shifted_message << shifted_char
    # If character is lowercase
    elsif ascii <= 122 && ascii >= 97
      ascii = ascii - 97 + shift_value
      ascii = (ascii % 26) + 97
      shifted_char = ascii.chr
      shifted_message << shifted_char
    # If character is non-alphabetical
    else
      shifted_message << char
    end
  end

  puts shifted_message
end

caesar_cipher("What a string!", 5)