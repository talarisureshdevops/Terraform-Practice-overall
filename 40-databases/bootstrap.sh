
#!/bin/bash

component=$1
environment=$2

echo "Component: $component"
echo "Environment: $environment"

sudo dnf install ansible git -y

cd /home/ec2-user

if [ ! -d "ansible-roboshop-roles-tf" ]; then
    git clone https://github.com/daws-88s/ansible-roboshop-roles-tf.git
fi

cd /home/ec2-user/ansible-roboshop-roles-tf || exit 1

ansible-playbook roboshop.yaml -e "component=$component environment=$environment"
