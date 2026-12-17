#!/bin/bash

prikaz=$(id -u)

if [ "$prikaz" -ne  0 ];then
	echo Niesi spravca takze nemozes pouzit tento prikaz !
	exit
fi


#vytvorenie skupin

groupadd WEB_DEV
groupadd GAME_DEV
groupadd APP_DEV
groupadd DEV


for i in $(seq 1 20);do

	riadok=$(cat /home/osoby.txt | grep "^$i:")
	meno=$(echo $riadok | cut -d ":" -f 4)
	priezvisko=$(echo $riadok | cut -d ":" -f 5)
	#meno s malym zaicatocnym a bez diakritiky
	login=$(echo $riadok | cut -d ":" -f 4)
	heslo=$(echo $riadok | cut -d ":" -f 5)
	skupiny=$(echo $riadok | cut -d ":" -f 6)

	nahodneCislo=$(cat /dev/random | tr -dc "0-9" | head -c 4)
	finalneMeno="$login$nahodneCislo"



	useradd -c "$meno $priezvisko" "$finalneMeno" -m -s /bin/bash -G $skupiny
	echo "$finalneMeno:$heslo" | sudo chpasswd
	chmod 700 /home/"$finalneMeno"

done


mkdir -p  /home/Projekty/WEB_Group
chgrp WEB_DEV /home/Projekty/WEB_Group
chmod 2770 /home/Projekty/WEB_Group
mkdir -p  /home/Projekty/APP_Group
chgrp APP_DEV /home/Projekty/APP_Group
chmod 2770 /home/Projekty/APP_Group
mkdir -p  /home/Projekty/GAME_Group
chgrp GAME_DEV /home/Projekty/GAME_Group
chmod 2770 /home/Projekty/GAME_Group
mkdir -p  /home/Projekty/DEV_Group
chgrp DEV /home/Projekty/DEV_Group
chmod 2770 /home/Projekty/DEV_Group

sudo apt update && sudo apt upgrade -y && \
sudo snap install --classic code && \
sudo snap install intellij-idea-community --classic && \
sudo apt install git -y && \
sudo snap install discord && \
sudo apt install python3 python3-pip -y && \
sudo apt install openjdk-21-jdk -y && \
sudo apt install libreoffice -y && \
sudo snap install trello-desktop && echo "Inštalacia prebehla úspešne"


