#!/bin/bash

echo "Starting stress test on http://localhost:44443/..."
echo "Press [CTRL+C] to stop."

count=0

while true
do
   # Background mein requests bhejna
   curl -s -o /dev/null http://localhost:44443/ &
   
   count=$((count + 1))

   # Har 2000 requests ke baad thora wait karna taaki system block na ho
   if (( count % 2000 == 0 )); then
      wait
      echo "Total $count requests sent... still hitting the server..."
   fi
done