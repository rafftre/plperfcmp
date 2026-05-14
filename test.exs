defmodule Counter do
  def count_down(0), do: IO.puts("Done")
  def count_down(i) when i > 0, do: count_down(i - 1)
end

Counter.count_down(100000000)
