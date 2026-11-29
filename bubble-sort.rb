def bubble_sort(array)
  loop do
    swapped = false
    for i in (0 ... array.length - 1)
      if array[i] > array[i + 1] 
        tmp = array[i]
        array[i] = array[i + 1]
        array[i + 1] = tmp
        swapped = true
      end
    end

    if swapped == false
      break
    end
  end

  return array
end

p bubble_sort([4,3,78,2,0,2])
