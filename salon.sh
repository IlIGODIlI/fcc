#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=salon --no-align --tuples-only --quiet -c"

# Doubles single quotes, so a name like O'Brien is stored and can't change the query
sql() { printf '%s' "${1//\'/\'\'}"; }

find_service() {
    [[ $1 =~ ^[0-9]+$ ]] && $PSQL "SELECT name FROM services WHERE service_id = $1;"
}

echo -e "\n~~~~~ MY SALON ~~~~~\n"

# Display services
echo "$($PSQL "SELECT service_id, name FROM services ORDER BY service_id;")" |
while IFS='|' read SERVICE_ID SERVICE_NAME
do
    echo "$SERVICE_ID) $SERVICE_NAME"
done

# Ask for service
echo -e "\nHow can I help you?"
read -r SERVICE_ID_SELECTED

# Check whether service exists
SERVICE_NAME=$(find_service "$SERVICE_ID_SELECTED")

while [[ -z "$SERVICE_NAME" ]]
do
    echo -e "\nI could not find that service. What would you like today?"
    
    echo "$($PSQL "SELECT service_id, name FROM services ORDER BY service_id;")" |
    while IFS='|' read SERVICE_ID SERVICE
    do
        echo "$SERVICE_ID) $SERVICE"
    done

    read -r SERVICE_ID_SELECTED

    SERVICE_NAME=$(find_service "$SERVICE_ID_SELECTED")
done

# Get customer phone
echo -e "\nWhat's your phone number?"
read -r CUSTOMER_PHONE

# Check if customer already exists
CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone = '$(sql "$CUSTOMER_PHONE")';")

# If customer doesn't exist, create them
if [[ -z "$CUSTOMER_ID" ]]
then
    echo -e "\nI don't have a record for that phone number. What's your name?"
    read -r CUSTOMER_NAME

    CUSTOMER_ID=$($PSQL "INSERT INTO customers(phone, name) VALUES('$(sql "$CUSTOMER_PHONE")', '$(sql "$CUSTOMER_NAME")') RETURNING customer_id;")
else
    CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE customer_id = $CUSTOMER_ID;")
fi

# Get appointment time
echo -e "\nWhat time would you like your appointment?"
read -r SERVICE_TIME

# Create appointment
$PSQL "INSERT INTO appointments(customer_id, service_id, time) VALUES($CUSTOMER_ID, $SERVICE_ID_SELECTED, '$(sql "$SERVICE_TIME")');"

# Confirmation
echo -e "\nI have put you down for a $SERVICE_NAME at $SERVICE_TIME, $CUSTOMER_NAME."
