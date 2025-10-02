# Start from the official Playwright base image
FROM mcr.microsoft.com/playwright:v1.53.2-jammy

# Set the working directory inside the container
WORKDIR /app

# Copy your custom script into the container's working directory
COPY run_tests.sh .

# Make the script executable (a crucial and often missed step)
RUN chmod +x run_tests.sh

# Set the default command to run when the container starts.
# This tells the container to execute your script.
CMD ["./run_tests.sh"]
