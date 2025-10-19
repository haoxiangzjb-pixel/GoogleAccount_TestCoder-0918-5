defmodule Greeting do
  def hello(name) do
    IO.puts "Hello, #{name}!"
  end

  def hello do
    IO.puts "Hello, World!"
  end
end
