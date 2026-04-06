#!/bin/bash

# --- CONFIGURACIÓN ---
BUCKET_NAME="respaldo-s3-hugo-brihuega-2026" 
SOURCE_DIR="$HOME/respaldo_hugo"
BACKUP_FILE="backup_$(date +%F).tar.gz"
LOG_FILE="backup.log"

# --- PROCESO ---
echo "--- Intento de respaldo: $(date) ---" >> $LOG_FILE

# Validación (Punto 5.b de tu actividad)
if [ ! -d "$SOURCE_DIR" ]; then
    echo "ERROR: El directorio $SOURCE_DIR no existe." >> $LOG_FILE
    exit 1
fi

echo "Comprimiendo..." >> $LOG_FILE
tar -czf $BACKUP_FILE "$SOURCE_DIR" >> $LOG_FILE 2>&1

echo "Subiendo a S3..." >> $LOG_FILE
if aws s3 cp $BACKUP_FILE s3://$BUCKET_NAME/ >> $LOG_FILE 2>&1; then
    echo "Respaldo subido exitosamente." >> $LOG_FILE
else
    echo "Error en la subida a S3." >> $LOG_FILE
fi

