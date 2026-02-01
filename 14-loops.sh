# #!/bin/bash

# USERID=$(id -u)
# LOGS_FOLDER="/var/log/shell-script"
# LOGS_FILE="/var/log/shell-script/$0.log"

# if [ $USERID -ne 0 ]; then
#     echo "Please run this script with root user access" | tee -a $LOGS_FILE
#     exit 1
# fi

# mkdir -p $LOGS_FOLDER

# VALIDATE(){
#     if [ $1 -ne 0 ]; then
#         echo "$2 ... FAILURE" | tee -a $LOGS_FILE
#         exit 1
#     else
#         echo "$2 ... SUCCESS" | tee -a $LOGS_FILE
#     fi
# }

# for package in $@ # sudo sh 14-loops.sh nginx mysql nodejs
# do
#     dnf install $package -y &>>$LOGS_FILE
#     VALIDATE $? "$package installation"
# done


userid=$(id -u)

logfolder=/var/log/shell-practise

logfile="/var/log/shell-practise/$0.log"

if [ $userid -ne 0 ]; then
 echo "run the script with sudo"
else
  echo "you are having the sudo access"
fi

mkdir -p sudo $logfolder

#sudo apt install nginx -y

VALIDATE() {
    if [ $1 -ne 0 ]; then
      echo "the $2 was installed" | tee -a $logfile
      exit 1
    else
      echo "the $2 was not installed" | tee -a $logfile
    fi
}

for package in "$@";
do
    apt install $package -y | tee -a $logfile
    VALIDATE $? $package
done


VALIDATE $? $package