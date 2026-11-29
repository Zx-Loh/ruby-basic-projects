def stock_picker(prices)
  max_profit = 0
  index = [0, 0]

  # Iterate through everyday in prices array
  for i in (0 ... prices.length)
    # For each day, find the highest profit day to sell at 
    for j in (i ... prices.length)
      profit = prices[j] - prices[i]
      if profit > max_profit
        max_profit = profit
        index[0] = i
        index[1] = j
      end
    end
  end

  return index
end

puts stock_picker([17,3,6,9,15,8,6,1,10])