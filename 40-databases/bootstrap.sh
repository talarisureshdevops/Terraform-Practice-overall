# #!/bin/bash

# component =$1
# environment =$2

# dnf install ansible -y

# cd home/ec2-user
# git clone https://github.com/daws-88s/ansible-roboshop-roles-tf.git

# cd ansible-roboshop-roles-tf

# git pull 

# ansible-playbbok -e component=$component -e env =$environment roboshop.yaml


#!/bin/bash

component=$1
environment=$2

echo "Component: $component"
echo "Environment: $environment"

sudo dnf install ansible git -y

cd /home/ec2-user

if [ ! -d "ansible-roboshop-roles-tf" ]; then
    git https://github.com/daws-88s/ansible-roboshop-roles-tf.git
fi

cd /home/ec2-user/ansible-roboshop-roles-tf

# Correct spelling
ansible-playbook roboshop.yaml -e "component=$component environment=$environment"



