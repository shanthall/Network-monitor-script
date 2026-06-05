#!/bin/bash
while true
do

echo "1. To check internet connectivity"
echo "2. To show your local IP"
echo "3. To show your public IP"
echo "4. To log everything into a file"
echo "5. To timestamp each run"
echo "Enter what do you want"
read choice

if [ "$choice" -eq 1 ]; then
	echo "you have selected 1"
	ping -c 2 www.google.com
	temp=$(ping -c 2 www.google.com)
	echo "$temp"
	echo "$temp" >> network.log
	echo " do you want to contiue '(y/n)'"
	read answer
	if [ "$answer" = "n" ]; then
		break
	fi

	
elif [ "$choice" -eq 2 ]; then
	echo "you have selected 2"
	hostname -I	
	echo " do you want to continue '(y/n)'"
	read answer
	if [ "$answer" = "n" ]; then
		break
	fi
 

elif [ "$choice" -eq 3 ]; then
	echo "you have selected 3"
	curl ifconfig.me
	variable=$(curl ifconfig.me)
	echo " do you want to contiue '(y/n)"
	read answer
	if [ "$answer" = "n" ]; then
		break
	fi

elif [ "$choice" -eq 4 ]; then
	echo "you have selected 4"
	
	echo "$variable" >> network.log
	echo "network log stored in network.log"

	echo " do you want to contiue '(y/n)"
	read answer
	if [ "$answer" = "n" ]; then
		break
	fi


elif [ "$choice" -eq 5 ]; then
	echo "you have selected 5"
	date
	var=$(date)
	echo "$var" >> network.log
        echo "timestamp stored in network.log"

	echo " do you want to contiue '(y/n)"
	read answer
	if [ "$answer" = "n" ]; then
	break
	fi	

fi
done
