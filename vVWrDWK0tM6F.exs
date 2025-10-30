#!/usr/bin/env elixir

defmodule AdvancedConcurrency do
  @moduledoc """
  Advanced concurrency examples in Elixir using processes.
  """

  def run do
    IO.puts("=== Advanced Concurrency Examples ===\n")

    # Example 1: Producer-Consumer pattern
    producer_consumer_example()

    # Example 2: Process registry and monitoring
    registry_example()

    # Example 3: GenServer example
    genserver_example()
  end

  defp producer_consumer_example do
    IO.puts("1. Producer-Consumer Pattern:")

    # Create a consumer process
    consumer_pid = spawn_link(fn -> consumer_loop([]) end)

    # Producer sends items to consumer
    items = ["item1", "item2", "item3", "item4", "item5"]
    
    Enum.each(items, fn item ->
      send(consumer_pid, {:produce, self(), item})
      
      receive do
        {:consumed, ^item} ->
          IO.puts("Producer: #{item} was consumed")
      after
        1000 -> 
          IO.puts("Producer: Timeout waiting for #{item} to be consumed")
      end
    end)

    send(consumer_pid, :finish)
    IO.puts("")
  end

  defp consumer_loop(acc) do
    receive do
      {:produce, producer_pid, item} ->
        # Simulate processing time
        :timer.sleep(:rand.uniform(500))
        IO.puts("Consumer: Processing #{item}")
        send(producer_pid, {:consumed, item})
        consumer_loop([item | acc])
      
      :finish ->
        IO.puts("Consumer: Processed #{length(acc)} items: #{inspect(Enum.reverse(acc))}")
    after
      2000 ->
        IO.puts("Consumer: No messages received, exiting")
    end
  end

  defp registry_example do
    IO.puts("2. Process Registry and Monitoring:")

    # Start a named process using the Process.register/2 function
    worker_pid = spawn(fn -> 
      Process.sleep(5000)  # Simulate long-running work
      IO.puts("Background worker completed its task")
    end)
    
    Process.register(worker_pid, :background_worker)
    IO.puts("Registered worker process as :background_worker")
    
    # Check if process exists
    case Process.whereis(:background_worker) do
      nil -> IO.puts("Worker process not found")
      pid -> IO.puts("Worker process found with PID: #{inspect(pid)}")
    end

    # Spawn a monitor process
    monitor_pid = spawn(fn -> 
      ref = Process.monitor(worker_pid)
      receive do
        {:DOWN, ^ref, :process, _object, reason} ->
          IO.puts("Monitor: Worker process died with reason: #{reason}")
      end
    end)

    # Kill the worker after some time to demonstrate monitoring
    spawn(fn -> 
      Process.sleep(2000)
      Process.exit(worker_pid, :normal)
    end)

    Process.sleep(2500)  # Wait for monitor to receive message
    IO.puts("")
  end

  defp genserver_example do
    IO.puts("3. GenServer-like behavior with processes:")

    # Simulate a counter process using spawn
    counter_pid = spawn(fn -> counter_loop(0) end)
    
    # Send messages to increment the counter
    send(counter_pid, {:increment, self()})
    send(counter_pid, {:increment, self()})
    send(counter_pid, {:get_value, self()})
    
    # Receive responses
    receive do
      {:value, val} -> IO.puts("Counter value is: #{val}")
    after
      1000 -> IO.puts("Timeout getting counter value")
    end
    
    send(counter_pid, :stop)
  end

  defp counter_loop(count) do
    receive do
      {:increment, sender} ->
        send(sender, {:value, count + 1})
        counter_loop(count + 1)
      
      {:get_value, sender} ->
        send(sender, {:value, count})
        counter_loop(count)
      
      :stop ->
        IO.puts("Counter process stopping")
        :ok
    end
  end
end

defmodule ParallelMap do
  @moduledoc """
  Demonstrates parallel mapping using processes.
  """

  def pmap(collection, func) do
    # Spawn a process for each item
    collection
    |> Enum.map(fn item -> 
      Task.async(fn -> func.(item) end)
    end)
    |> Enum.map(&Task.await/1)
  end

  def run_example do
    IO.puts("\n4. Parallel Mapping Example:")
    
    numbers = [1, 2, 3, 4, 5, 6]
    IO.puts("Processing #{inspect(numbers)} in parallel...")
    
    results = pmap(numbers, fn n ->
      :timer.sleep(:rand.uniform(500))  # Simulate work
      n * n
    end)
    
    IO.puts("Results: #{inspect(results)}")
  end
end

# Run all examples
AdvancedConcurrency.run()
ParallelMap.run_example()

IO.puts("\n=== All concurrency examples completed ===")