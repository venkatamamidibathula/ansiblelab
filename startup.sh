
#!/bin/bash
# Start the first worker node
docker-compose up -d worker-node1

# Start the second worker node
docker-compose up -d worker-node2


#Build the ansible-master
docker-compose build ansible-master

#Run the ansible master
docker-compose run ansible-master
