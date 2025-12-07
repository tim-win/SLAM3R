#!/bin/bash

# Start SLAM3R Gradio interface in Docker

echo "Starting SLAM3R Gradio interface..."
echo "This will mount the Replica dataset from ../Replica"
echo "The interface will be available at http://localhost:7862"
echo ""

# Stop any existing SLAM3R containers
docker ps -q --filter "label=slam3r" | xargs -r docker stop
docker ps -aq --filter "label=slam3r" | xargs -r docker rm

# Start using docker-compose
docker-compose up -d

# Wait a moment for startup
sleep 3

# Check if running
if docker-compose ps | grep -q "Up"; then
    echo ""
    echo "✓ SLAM3R is running!"
    echo "✓ Access the Gradio interface at: http://localhost:7862"
    echo ""
    echo "To view logs: docker-compose logs -f"
    echo "To stop: docker-compose down"
else
    echo "❌ Failed to start SLAM3R. Check logs with: docker-compose logs"
fi