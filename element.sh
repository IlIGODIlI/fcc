#!/bin/bash

if [[ -z $1 ]]
then
    echo "Please provide an element as an argument."
    exit
fi

# The value is passed to psql as a variable, so quotes in it can't change the query
ELEMENT=$(psql --username=freecodecamp --dbname=periodic_table -t --no-align -v value="$1" <<'SQL'

SELECT e.atomic_number, e.name, e.symbol, t.type,
       p.atomic_mass, p.melting_point_celsius, p.boiling_point_celsius
FROM elements e
JOIN properties p ON e.atomic_number = p.atomic_number
JOIN types t ON p.type_id = t.type_id
WHERE e.atomic_number::text = :'value'
   OR e.symbol = :'value'
   OR e.name = :'value';
SQL
)

if [[ -z $ELEMENT ]]
then
    echo "I could not find that element in the database."
    exit
fi

echo "$ELEMENT" | while IFS='|' read ATOMIC_NUMBER NAME SYMBOL TYPE MASS MELTING BOILING
do
    echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELTING celsius and a boiling point of $BOILING celsius."
done
