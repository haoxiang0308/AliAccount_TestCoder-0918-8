defmodule GreetingModule do
  @moduledoc """
  A simple module with a greeting function.
  """

  @doc """
  Returns a greeting message.
  """
  def greet(name) do
    "Hello, #{name}! Welcome to Elixir."
  end

  @doc """
  Returns a generic greeting message.
  """
  def greet do
    "Hello! Welcome to Elixir."
  end
end