#!/bin/bash

# Clinic header
clinic="Kamanda Veterinary Clinic"
today=$(date +%Y-%m-%d)
time_now=$(date +%H:%M)

echo "========================================"
echo "  $clinic"
echo "  Patient Intake Form — $today $time_now"
echo "========================================"
echo ""

# Collect patient information
read -p "Enter patient name: " patient_name
read -p "Enter species (dog/cat/cattle/goat): " species
read -p "Enter breed: " breed
read -p "Enter age (years): " age
read -p "Enter weight (kg): " weight
read -p "Enter owner name: " owner_name
read -p "Enter owner phone: " owner_phone
read -p "Enter reason for visit: " reason
echo ""
echo "========================================"
echo "  PATIENT RECORD GENERATED"
echo "========================================"
echo "Date          : $today"
echo "Time          : $time_now"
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

# Save record to file
mkdir -p records
record_file="records/${today}_${patient_name}.txt"

{
echo "Date          : $today"
echo "Time          : $time_now"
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

echo "Record saved to: $record_file"
echo "Done!"
#!/bin/bash

# Basic variables
clinic_name="Kamanda Veterinary Clinic"
location="Nairobi, Kenya"
version="1.0"
today=$(date +%Y-%m-%d)

echo "================================"
echo " $clinic_name"
echo " Location: $location"
echo " System version: $version"
echo " Date: $today"
echo "================================"
echo ""
echo "Operator : $USER"
echo "Directory: $PWD"
echo "Home     : $HOME"
