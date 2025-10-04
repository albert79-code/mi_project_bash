#!/bin/bash

Mensajes(){
	if [ $# -eq 1 ]
	then
		mensaje=$1
		case $mensaje in
		0)
			echo
			echo -n "Introduce una direccion IP:"
			;;

		1)
			echo
			echo -n "Introduce un puerto o rango de puertos, ej.80; ej2. 20-500:"
			;;
		2)
			echo
			echo -n "Introduce puertos a escanear, ej.80,100,250:"
			;;
		3)
			echo
			echo -n "Introduce varias direcciones IP para el decoy:"
			;;
		6)	
			echo
			echo "Saliendo.."
			sleep 1
			;;
		*)
			;;
		esac
	else
		echo "Error en los argumentos"

	fi

}
LeerIP(){
	read ip
	echo $ip
}
LeerPuerto(){
	read puerto
	echo $puerto
}
LeerIPfake(){
	read ipf
	echo $ipf
}
if [ $# -eq 0 ]
then
	salida=0
	while [ $salida -ne 23 ]
	do
		echo "nmap scripts beginners"
		echo "**********************"
		echo
		echo "1) nmap basic excecution"
		echo "2) nmap discovery host based on ARP"
		echo "3) nmap discovery ping sweep (Not ARP)"
		echo "4) nmap portscan (SYN Scan)"
		echo "5) nmap -A (all functions)"
		echo "6) nmap TCP connect scan"
		echo "7) nmap UDP scan"
		echo "8) nmap TCP+UDP combined scan"
		echo "9) nmap OS detection"
		echo "10) nmap service/version detection"
		echo "11) nmap full ports scan"
		echo "12) nmap specific ports scan"
		echo "13) nmap top 100 ports"
		echo "14) nmap stealthy scan"
		echo "15) nmap fast scan"
		echo "16) nmap NSE vuln scripts"
		echo "17) nmap NSE HTTP enum script"
		echo "18) nmap export results"
		echo "19) nmap decoy scan"
		echo "20) nmap fragmented packets scan"
		echo "21) nmap traceroute"
		echo "22) nmap scan without ping"
		echo "23) exit"
		echo
		echo -n "Introduzca una opcion:"
		read opcion
# Mostramos el menu y en funcion de la opcion se ejecuta nmap de diferente forma
	case $opcion in
		1)
			Mensajes 0
			ip=$(LeerIP)
			nmap $ip
			;;
# Escanea la IP indicada con las configuraciones por defecto (1000 puertos mas comunes)
		2) 
			Mensajes 0
			ip=$(LeerIP)
			nmap -PR -sn $ip
			;;
# Realiza un ping sweep para ver que hosts estan activos en la red, no hace escaneo de puertos
# solo descubre maquinas vivas.
		3)
			Mensajes 0
			ip=$(LeerIP)
			nmap -sP $ip --disable-arp-ping
			;;

		4)
			Mensajes 0
			ip=$(LeerIP)
			Mensajes 1
			puerto=$(LeerPuerto)
			nmap -p $puerto -sS $ip
			;;
# 
		5)
			Mensajes 0
			ip=$(LeerIP)
			nmap -A $ip
			;;
# Realiza escaneo que incluye: deteccion de SO (sistema Operativo),versiones,scripts,
# NSE y traceroute. Muy completo pero ruidoso.
		6)
			Mensajes 0
			ip=$(LeerIP)
			nmap -sT $ip
			;;
# Escanea "connect" que establece conexiones completas con cada puerto, mas ruidoso.
		7)
			Mensajes 0
			ip=$(LeerIP)
			nmap -sU $ip
			;;
# Escanea puertos UDP. Mucho  mas lento que TCP pero necesario para servicios como 
# DNS, SNMP, DHCP
		8) 	Mensajes 0
			ip=$(LeerIP)
			nmap -sT -sU $ip
			;;
#  Realiza un escaneo mixto (TCP,UDP) para no dejar servicios sin revisar
		9)
			Mensajes 0
			ip=$(LeerIP)
			nmap -O $ip
			;;
# Intenta verificar el sistema operativo del host  objetivo mediante fingerprinting.
		10)	
			Mensajes 0
			ip=$(LeerIP)
			nmap -sV $ip
   			;;
# Descubre la version exacta de los servicios que corren en cada puerto.
		11)
			Mensajes 0
			ip=$(LeerIP)
			Mensajes 1
			puerto=$(LeerPuerto)
			nmap -p- $ip
			;;
# Escanea los 65535 puertos de la maquina
		12)
			Mensajes 0
			ip=$(LeerIP)
			Mensajes 2
			puerto=$(LeerPuerto)
			nmap -p $puerto $ip
			;;
# Escanea solo los puertos indicados
		13)
			Mensajes 0
			ip=$(LeerIP)
			nmap --top-ports 100 $ip
			;;
# Escanea los 100 puertos mas usados segun estadisticas de Nmap.
		14)	
			Mensajes 0
			ip=$(LeerIP)
			nmap -sS -T0 $ip
			;;
# Usa timing lento (-T0) para intentar evadir IDS/IPS
		15)	
			Mensajes 0
			ip=$(LeerIP)
			nmap -sS -T4 $ip
			;;
# Da resultados rapidos pero es mas ruidoso, ideal para redes grandes
		16)
			Mensajes 0
			ip=$(LeerIP)
			nmap --script vuln $ip
			;;
# Usa los Nmap Scripting Engine para comprobar vulnerabilidades comunes
		17)
			Mensajes 0
			ip=$(LeerIP)
			Mensajes 1
			puerto=$(LeerPuerto)
			nmap --script http-enum $puerto $ip
			;;

		18)
			Mensajes 0
			ip=$(LeerIP)
			nmap -oN resultado.txt $ip
			nmap -oX resultado.xml $ip
			;;
# Guarda los resultados en formatos legibles (.txt,.xml) para su analisis posterior
		19)
			Mensajes 0
			ip=$(LeerIP)
			Mensajes 3
			ipf=$(LeerIPfake)
			nmap -D $ipf $ip
			;;
# Usa todas las direcciones falsas (decoys) junto con la tuya para confundir al objetivo
# sobre quien hace el escaneo
		20)
			Mensajes 0
			ip=$(LeerIP)
			nmap -f $ip
			;;
# Fragmenta los paquetes para intentar evadir firewalls/IDS
		21)	
			Mensajes 0
			ip=$(LeerIP)
			nmap --traceroute $ip
			;;	
# Muestra la ruta que siguen los paquetes hasta el objetivo 
		22)
			Mensajes 0
			ip=$(LeerIP)
			nmap -Pn -p- $ip
			;;
# Escanea todos los puertos sin comprobar si la maquina responde al ping

		23)
			Mensajes 6
			salida=23
			;;
	esac	
	done
else
 	echo "Usage: $0"
fi
