defmodule ConcurrencyExample do
  @moduledoc """
  Example of using processes for concurrency in Elixir
  """

  # Function to simulate work in a process
  def work(name, times) do
    Enum.each(1..times, fn i ->
      IO.puts("Process #{name}: Working #{i}...")
      :timer.sleep(500)  # Simulate work with a delay
    end)
    IO.puts("Process #{name} finished!")
  end

  # Function to spawn multiple processes concurrently
  def run_concurrent_processes do
    IO.puts("Starting concurrent processes...")

    # Spawn multiple processes
    processes = [
      Task.async(fn -> work("A", 3) end),
      Task.async(fn -> work("B", 2) end),
      Task.async(fn -> work("C", 4) end)
    ]

    # Wait for all processes to complete
    Task.await_many(processes, :infinity)
    IO.puts("All processes completed!")
  end

  # Example of using spawn/1 to create processes
  def run_with_spawn do
    IO.puts("Starting processes with spawn...")

    # Spawn processes using spawn/1
    spawn(fn -> work("Spawned-1", 2) end)
    spawn(fn -> work("Spawned-2", 3) end)
    
    # Wait a bit for processes to finish
    :timer.sleep(5000)
  end

  # Example of message passing between processes
  def message_passing_example do
    IO.puts("Starting message passing example...")

    parent = self()

    # Spawn a process that sends a message back
    spawn(fn ->
      :timer.sleep(1000)
      send(parent, {:result, "Hello from spawned process!"})
    end)

    # Receive the message
    receive do
      {:result, message} ->
        IO.puts("Received message: #{message}")
    after
      5000 ->
        IO.puts("No message received within timeout")
    end
  end

  # Main function to demonstrate all examples
  def main do
    IO.puts("=== Concurrency Example in Elixir ===\n")
    
    IO.puts("--- Example 1: Using Task.async/await ---")
    run_concurrent_processes()
    
    IO.puts("\n--- Example 2: Using spawn ---")
    run_with_spawn()
    
    IO.puts("\n--- Example 3: Message Passing ---")
    message_passing_example()
    
    IO.puts("\nAll examples completed!")
  end
end

# Run the example if this file is executed directly
if __MODULE__ == :code.ensure_loaded(__FILE__) || __MODULE__ == :elixir_compiler_file do
  ConcurrencyExample.main()
end