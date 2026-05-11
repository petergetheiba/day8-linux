#!/bin/bash

# ─── CONFIGURATION VARIABLES ───────────────────
CLINIC_NAME="Kamanda Veterinary Clinic"
LOCATION="Nairobi, Kenya"
VERSION="1.0"
TODAY=$(date +%Y-%m-%d)
TIME_NOW=$(date +%H:%M)
INPUT_DIR="data"
OUTPUT_DIR="output"
LOG_DIR="logs"
TIMESTAMP=$(date +%Y-%m-%d_%H-%M-%S)
LOG_FILE="${LOG_DIR}/pipeline_${TIMESTAMP}.log"

# ─── CREATE DIRECTORIES ─────────────────────────
mkdir -p records $INPUT_DIR $OUTPUT_DIR $LOG_DIR

# ─── PIPELINE LOG START ─────────────────────────
echo "Pipeline : $CLINIC_NAME v$VERSION" > $LOG_FILE
echo "Started  : $TIMESTAMP" >> $LOG_FILE
echo "Operator : $USER" >> $LOG_FILE
echo "" >> $LOG_FILE

# ─── CLINIC HEADER ──────────────────────────────
echo "========================================"
echo "  $CLINIC_NAME"
echo "  Location : $LOCATION"
echo "  Version  : $VERSION"
echo "  Date     : $TODAY  Time: $TIME_NOW"
echo "  Operator : $USER"
echo "========================================"
echo ""

# ─── PATIENT INTAKE ─────────────────────────────
echo "--- PATIENT INTAKE FORM ---"
echo ""
read -p "Enter patient name: " patient_name
read -p "Enter species (dog/cat/cattle/goat): " species
read -p "Enter breed: " breed
read -p "Enter age (years): " age
read -p "Enter weight (kg): " weight
read -p "Enter owner name: " owner_name
read -p "Enter owner phone: " owner_phone
read -p "Enter reason for visit: " reason

# ─── DISPLAY RECORD ─────────────────────────────
echo ""
echo "========================================"
echo "  PATIENT RECORD GENERATED"
echo "========================================"
echo "Date          : $TODAY"
echo "Time          : $TIME_NOW"
echo "Patient Name  : $patient_name"
echo "Species       : $species"
echo "Breed         : $breed"
echo "Age           : $age years"
echo "Weight        : ${weight}kg"
echo "Owner         : $owner_name"
echo "Phone         : $owner_phone"
echo "Reason        : $reason"
echo "Recorded by   : $USER"
echo "========================================"
echo ""

# ─── SAVE PATIENT RECORD ────────────────────────
record_file="records/${TODAY}_${patient_name}.txt"

{
echo "Date          : $TODAY"
echo "Time          : $TIME_NOW"
echo "Patient Name  : $patient_name"
echo "Species       : $species"
echo "Breed         : $breed"
echo "Age           : $age years"
echo "Weight        : ${weight}kg"
echo "Owner         : $owner_name"
echo "Phone         : $owner_phone"
echo "Reason        : $reason"
echo "Recorded by   : $USER"
} > "$record_file"

echo "Record saved to : $record_file"

# ─── LOG THE RECORD ─────────────────────────────
echo "Patient recorded: $patient_name ($species)" >> $LOG_FILE
echo "Record file: $record_file" >> $LOG_FILE

# ─── PIPELINE SUMMARY ───────────────────────────
echo ""
echo "========================================"
echo "  PIPELINE SUMMARY"
echo "========================================"
record_count=$(ls records/ | wc -l)
echo "Total records saved today : $record_count"
echo "Log file                  : $LOG_FILE"
echo "Input directory           : $INPUT_DIR"
echo "Output directory          : $OUTPUT_DIR"
echo ""
echo "=== PIPELINE COMPLETED ===" | tee -a $LOG_FILE
date >> $LOG_FILE
echo "Done! ✓"
