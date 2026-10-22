# 1. Find which application is using a specific port (e.g., 5432)
sudo \       # Execute the command with administrator (root) privileges
  lsof \     # 'List Open Files' (the core command to find active processes)
  -i \       # Filter the results to show only internet/network connections
  :5432      # Specify the exact port number you want to check

# 2. Forcefully terminate the application using its Process ID (PID)
sudo \       # Execute the command with administrator (root) privileges
  kill \     # The command used to send a termination signal to a process
  -9 \       # Send the SIGKILL signal to forcefully and immediately terminate it
  905        # The specific Process ID (PID) found from the lsof output
