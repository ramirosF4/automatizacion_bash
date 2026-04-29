#!/bin/bash/

touch logs.txt
echo "Actualizando sistema..."

apt update && apt upgrade -y
#hacemos la instalacuion de las dependencias basicas mediante una tupla como en python 
paquetes=(
  git
  curl
  wget
  vim
  htop
  net-tools
)
#recorremos la tupla mediante  un for para poder obtener cada dependencia
echo "Instalando paquetes.."
for paquete in "${paquetes[@]}"
do
  apt install -y $paquete
done
echo "Actualizacion de sistema" >> logs.txt

#aqui  hacemos la configuracion basica de git 
read -p "Ingresa tu nombre: " nombre
read -p "Ingresa tu correo: " correo

git config --global user.name "$nombre"
git config --global user.email "$correo"

#aqui va creando los alias para cada accion en este caso comandos
echo "alias ll='ls -la'" >> ~/.bashrc
echo "alias gs='git status'" >> ~/.bashrc
echo "alias update='apt update && apt upgrade -y'" >> ~/.bashrc

source ~/.bashrc
echo "Creacion de alias y tambien inicializacion de configuracion basica de git" >> logs.txt

#esta es una capa de seguridad para activar el cortafuegos 
apt install -y ufw
ufw enable
ufw allow ssh
echo "Activacion del cortafuegos" >> logs.txt

echo "Limepiza del sistema..."
apt autoremove -y
apt autoclean
echo "Limpieza del sistema" >> logs.txt


echo "instalacion de nvm"
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.5/install.sh | bash
source ~/.bashrc
nvm --version
echo "Instalacion de nvm..." >> logs.txt


echo "Inicializando instalacion de lamp........."
apt install apache2
systemctl status apache2
systemctl start apache2
apache2 -v
#abilitamos el cortafuegos
ufw allow http
ufw allow https
echo "Instalacion de apache2" >> logs.txt


echo "Instalacion de Maria DB..." 
apt install mariadb-server mariadb-client mariadb-client-compat -y
systemctl status mariadb
systemctl star mariadb
system enable mariadb
mysql_secure_installation
mariadb -u root -p 
exit
mariadb --version
echo "Instalacion de mariaDB..." >> logs.txt

echo "Instalacion de php........."
apt install php libapache2-mod-php php-mysql php-common php-cli php-common php-json php-opcache php-readline php-mbstring php-gd php-dom php-zip php-curl
a2enmod php8.4
systemctl restart apache2
php --version
echo "Instalacion de php..." >> logs.txt

cat logs.txt
