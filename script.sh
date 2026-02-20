#!/bin/bash 

#Aqui que se coloca as variáveis.
info=$(neofetch --stdout)
sn=$(sudo dmidecode -s system-serial-number) #serial number
usuario=$1
hostname=$(hostname)
userhost=$2
hostproduct=$(sudo dmidecode -s system-product-name)
hostmanufacturer=$(sudo dmidecode -s system-manufacturer)
OS=$( cat /etc/os-release | grep "PRETTY_NAME" | sed 's/PRETTY_NAME=//')

host=$(echo "$hostmanufacturer" "$hostproduct")


if [[ $1 == "-r" ]]; then
	sudo apt reinstall ubuntu-wallpapers
	echo "Wallpaper redefinido para a versão padrão"
else

if [[ $2 = "-e" ]]; then
	userhost="emissao"
fi

output=$(echo -e " "Usuário: "$usuario \n \
 "Nome do pc: " $hostname \n \
 "Nome da conta: "$userhost \n \
 "OS: "$OS \n \
 "Host: "$host \n \
 "Serial Number: "$sn " ) #nessa linha você acrescenta novas variaves


echo -e "$output"
read -p "confirmar dados? (y/n) " choice

if [[ $choice == "y" ]]; then

caminho=$(gsettings get org.gnome.desktop.background picture-uri \
| tr -d "'" \
| sed 's|file://||') #caminho default do wallpaper no gnome. 

convert "$caminho" \
  -font DejaVu-Sans \
  -pointsize 50 \
  -fill white \
  -gravity NorthEast \
  -annotate +20+100 "$output" \
  "$caminho"

gsettings set org.gnome.desktop.background picture-uri "file://$caminho"

echo -e "$output5" >> "$usuario".txt

else
	exit 0
fi
	
fi
