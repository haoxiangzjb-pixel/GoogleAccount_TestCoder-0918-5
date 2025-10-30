#!/usr/bin/env elixir

defmodule ConcurrentProcesses do
  @moduledoc """
  Demonstrates Elixir's concurrency with processes
  """

  # Function to run in a process
  def worker(name, delay) do
    Process.sleep(delay)
    IO.puts("Worker #{name} finished after #{delay}ms")
    {:ok, name, delay}
  end

  # Function to send messages between processes
  def message_sender(receiver_pid, message, delay) do
    Process.sleep(delay)
    send(receiver_pid, {:message, message})
  end

  # Function to receive messages
  def message_receiver do
    receive do
      {:message, content} ->
        IO.puts("Received message: #{content}")
        {:ok, content}
    after
      5000 -> 
        IO.puts("No message received within 5 seconds")
        {:error, :timeout}
    end
  end

  # Function to create multiple concurrent processes
  def run_concurrent_workers do
    # Start multiple processes concurrently
    processes = [
      spawn(ConcurrentProcesses, :worker, ["A", 1000]),
      spawn(ConcurrentProcesses, :worker, ["B", 1500]),
      spawn(ConcurrentProcesses, :worker, ["C", 800]),
      spawn(ConcurrentProcesses, :worker, ["D", 2000])
    ]

    # Wait for all processes to complete
    Enum.each(processes, fn pid ->
      ref = Process.monitor(pid)
      receive do
        {:DOWN, ^ref, :process, ^pid, _reason} ->
          :ok
      end
    end)
    
    IO.puts("All workers completed!")
  end

  # Function demonstrating process registry
  def with_registry do
    # Start a named process
    pid = spawn(fn -> 
      receive do
        {:ping, sender} -> send(sender, :pong)
      end
    end)
    
    # Register the process with a name
    Process.register(pid, :ping_server)
    
    # Send message to the registered process
    send(:ping_server, {:ping, self()})
    
    receive do
      :pong ->
        IO.puts("Received pong from registered process!")
    after
      1000 ->
        IO.puts("No response from ping server")
    end
  end

  # Main function to demonstrate all concepts
  def main do
    IO.puts("Starting Elixir concurrency demonstration...")
    IO.puts("\n1. Running concurrent workers:")
    run_concurrent_workers()
    
    IO.puts("\n2. Demonstrating message passing:")
    receiver = spawn(ConcurrentProcesses, :message_receiver, [])
    sender = spawn(ConcurrentProcesses, :message_sender, [receiver, "Hello from another process!", 500])
    
    # Wait for message to be sent and received
    Process.sleep(1000)
    
    IO.puts("\n3. Demonstrating process registry:")
    with_registry()
    
    IO.puts("\n4. Demonstrating process monitoring:")
    # Create a process that will exit
    dying_process = spawn(fn -> 
      Process.sleep(500)
      exit(:normal)
    end)
    
    # Monitor the process
    ref = Process.monitor(dying_process)
    IO.puts("Monitoring process #{inspect(dying_process)}...")
    
    receive do
      {:DOWN, ^ref, :process, ^dying_process, reason} ->
        IO.puts("Process #{inspect(dying_process)} terminated with reason: #{reason}")
    end
    
    IO.puts("\nElixir concurrency demonstration completed!")
  end
end

# Run the demonstration
ConcurrentProcesses.main()