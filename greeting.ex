defmodule Greeting do
  @doc """
  A simple greeting function that returns a friendly message.
  """
  def hello(name) do
    "Hello, #{name}!"
  end

  @doc """
  A default greeting function that returns a generic message.
  """
  def hello do
    "Hello, world!"
  end
end