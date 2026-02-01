# #!/bin/bash

# NUMBER=$1

# # -gt -> greater than
# # -lt -> less than
# # -eq -> equal
# # -ne -> not equal
# if [ $NUMBER -gt 20 ]; then
#     echo "Given number: $NUMBER is greater than 20"
# elif [ $NUMBER -eq 20 ]; then
#     echo "Given number: $NUMBER is equal to 20"
# else
#     echo "Given number: $NUMBER is less than 20"
# fi


number=$1


if [ $number -gt 100 ]; then
   echo "print the value is greater than $number"

elif [ $number -lt 50 ]; then
   echo "print the value is less than $number"
else
   echo "the value is less than $number"
fi
  