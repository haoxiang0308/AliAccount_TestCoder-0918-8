#!/usr/bin/env elixir

defmodule ConcurrentProcesses do
  @moduledoc """
  Demonstrates concurrency in Elixir using processes.
  """

  def start do
    IO.puts("Starting concurrent processes example...")

    # Create a list of tasks to run concurrently
    tasks = for i <- 1..5 do
      Task.async(fn -> 
        process_work(i)
      end)
    end

    # Wait for all tasks to complete
    results = Task.await_many(tasks, 10000)
    
    IO.puts("All tasks completed. Results: #{inspect(results)}")
    
    # Demonstrate spawning processes directly
    spawn_processes()
  end

  defp process_work(id) do
    # Simulate some work with random delay
    delay = :rand.uniform(2000) + 500  # Random delay between 500-2500ms
    :timer.sleep(delay)
    
    result = id * id  # Simple calculation
    IO.puts("Process #{id} completed after #{delay}ms, result: #{result}")
    
    {id, result, delay}
  end

  defp spawn_processes do
    IO.puts("\nDemonstrating direct process spawning...")
    
    # Spawn processes that send messages
    parent = self()
    
    processes = for i <- 1..3 do
      spawn(fn -> 
        # Simulate work
        :timer.sleep(:rand.uniform(1000))
        
        # Send message back to parent
        send(parent, {:result, i, "Hello from process #{i}"})
      end)
    end
    
    # Collect messages from spawned processes
    for _i <- 1..3 do
      receive do
        {:result, id, message} ->
          IO.puts("Received: #{message}")
      after
        2000 -> 
          IO.puts("Timeout waiting for message")
      end
    end
    
    IO.puts("Direct process spawning example completed.")
  end
end

# Alternative approach using spawn and message passing
defmodule MessagePassingExample do
  def run do
    IO.puts("\nMessage passing example:")
    
    # Spawn a process that will receive messages
    receiver_pid = spawn(__MODULE__, :receiver, [])
    
    # Send messages to the receiver process
    send(receiver_pid, {:greeting, "Hello!"})
    send(receiver_pid, {:calculation, 10, 20})
    send(receiver_pid, {:exit, "Done"})
  end
  
  def receiver do
    receive do
      {:greeting, message} ->
        IO.puts("Received greeting: #{message}")
        receiver()  # Recursively wait for more messages
        
      {:calculation, a, b} ->
        result = a + b
        IO.puts("Calculation result: #{a} + #{b} = #{result}")
        receiver()  # Recursively wait for more messages
        
      {:exit, reason} ->
        IO.puts("Receiver process exiting: #{reason}")
    end
  end
end

# Run the examples
ConcurrentProcesses.start()
MessagePassingExample.run()

# Show process information
IO.puts("\nCurrent process count: #{length(Process.list())}")
IO.puts("Demonstration complete!")