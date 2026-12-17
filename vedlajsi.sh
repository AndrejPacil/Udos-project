#!/bin/bash

prikaz=$(id -u)

if [ "$prikaz" -ne  0 ];then
	echo Nie si správca takže nemožeš použiť tento príkaz !
	exit
fi

if [ $# -ne 2  ];then
	echo Nezadal si spravny počet argumentov, meno použivateľa a skupinu
	exit
fi



prikaz=$(cat /etc/passwd | grep "^$1" | wc -l)




if [ "$prikaz" -eq 0 ];then
	echo Tento použivateľ neexistuje!
	exit
fi

prikaz=$(cat /etc/group | grep "^$2" | wc -l )
if [ "$prikaz" -eq 0 ];then
	echo Táto skupina neexistuje!
	exit
fi

usermod -aG $2 $1
echo "$1 bol pridany do skupiny $2"







