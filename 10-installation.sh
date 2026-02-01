# #!/bin/bash

# USERID=$(id -u)

# if [ $USERID -ne 0 ]; then
#     echo "Please run this script with root user access"
#     exit 1
# fi

# echo "Installing Nginx"
# dnf install nginx -y

# if [ $? -ne 0 ]; then
#     echo "Installing Nginx ... FAILURE"
#     exit 1
# else
#     echo "Installing Nginx ... SUCCESS"
# fi

# dnf install mysql -y

# if [ $? -ne 0 ]; then
#     echo "Installing MySQL ... FAILURE"
#     exit 1
# else
#     echo "Installing MySQL ... SUCCESS"
# fi

# dnf install nodejs -y

# if [ $? -ne 0 ]; then
#     echo "Installing nodejs ... FAILURE"
#     exit 1
# else
#     echo "Installing nodejs ... SUCCESS"
# fi


userid=$(id -u)


if [ $userid -ne 0 ]; then
 echo "run the script with sudo"
else
  echo "you are having the sudo access"
fi

sudo apt install nginx -y

if [ $? -ne 0 ]; then
  echo "the wget was installed"
else
  echo "the wget was not installed"
fi