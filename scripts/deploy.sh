
#!/bin/bash

echo "Starting deployment..."

IMAGE="ghcr.io/Aarohij26/exp-10:latest"

sudo docker pull $IMAGE

sudo docker stop cicd-lab-container || true
sudo docker rm cicd-lab-container || true

sudo docker run -d \
  --name cicd-lab-container \
  -p 80:3000 \
  --restart unless-stopped \
  $IMAGE

echo "Deployment completed successfully!"
