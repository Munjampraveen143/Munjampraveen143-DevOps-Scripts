```bash
#!/bin/bash

# Install Java 17
sudo yum install java-17-amazon-corretto -y

# Verify Java installation
java -version

# Download Nexus package
wget https://download.sonatype.com/nexus/3/nexus-unix-x86-64-3.79.0-09.tar.gz

# Extract Nexus package
tar -zxvf nexus-unix-x86-64-3.79.0-09.tar.gz

# Create Nexus user
sudo useradd -r -m -s /bin/bash nexus

# Change ownership
sudo chown -R nexus:nexus nexus-3.79.0-09
sudo chown -R nexus:nexus sonatype-work

# Configure Nexus to run as nexus user
echo 'run_as_user="nexus"' | sudo tee nexus-3.79.0-09/bin/nexus.rc

# Start Nexus
sudo -u nexus sh nexus-3.79.0-09/bin/nexus start

# Check Nexus process
ps -ef | grep nexus
```
