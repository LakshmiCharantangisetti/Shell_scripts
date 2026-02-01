# #!/bin/bash

# USERID=$(id -u)

# if [ $USERID -ne 0 ]; then
#     echo "Please run this script with root user access"
#     exit 1
# fi

# VALIDATE(){
#     if [ $1 -ne 0 ]; then
#         echo "$2 ... FAILURE"
#         exit 1
#     else
#         echo "$2 ... SUCCESS"
#     fi
# }

# dnf install nginx -y
# VALIDATE $? "Installing Nginx"

# dnf install mysql -y
# VALIDATE $? "Installing Mysql"

# dnf install nodejs -y
# VALIDATE $? "Installing nodejs"


userid=$(id -u)

if [ $userid -ne 0 ]; then
 echo "run the script with sudo"
else
  echo "you are having the sudo access"
fi

sudo apt install nginx -y
VALIDATE() {
    if [ $1 -ne 0 ]; then
      echo "the $2 was installed"
      exit 1
    else
      echo "the $2 was not installed"
    fi
}

VALIDATE $? nginx
