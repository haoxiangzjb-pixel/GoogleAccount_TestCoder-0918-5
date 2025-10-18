defmodule Greeting do
  @doc """
  Prints a greeting message
  """
  def hello(name) do
    "Hello, #{name}!"
  end

  @doc """
  Prints a generic greeting
  """
  def hello do
    "Hello, World!"
  end
end