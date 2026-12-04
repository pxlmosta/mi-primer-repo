#!/bin/bash

# Copiado de archivos csv desde el home directory del usuario luism hacia el home directory de un usuario

if [ $# -ne 1 ]; then
	echo "Uso de script: $0 usuario"
	exit 1
fi

# Creación de carpeta en HDFS
hdfs dfs -mkdir /user/$1 

# Copiado de archivos de home directory a HDFS
hdfs dfs -put /home/luism/*.csv /user/$1

# Listado de archivos en HDFS
hdfs dfs -ls /user/$1
