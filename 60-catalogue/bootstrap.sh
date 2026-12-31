
#!/bin/bash

component=$1
environment=$2

echo "Component: $component"
echo "Environment: $environment"

sudo dnf install ansible git -y

cd /home/ec2-user

if [ ! -d "Terraform-files-tf" ]; then
    git clone https://github.com/talarisureshdevops/Terraform-files-tf.git
fi

cd /home/ec2-user/Terraform-files-tf || exit 1

ansible-playbook roboshop.yaml -e "component=$component env=$environment"   