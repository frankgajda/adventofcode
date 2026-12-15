#!/bin/bash

# initaial posistionr
org_pos=1

# map colours to "values"

r=1
o=2
y=3
g=4
b=5
v=6

# max number before "folding"
max=6

# init count var
count=0

#read list from file

line=`head -1 list`

#echo "length: " $(expr length "${line}")

for a in $(seq 1 $(expr length "${line}")); do

  color="${line:$a-1:1}"
  let new_pos=${color}
  echo "org pos: " ${org_pos}
  echo "New pos: " ${new_pos}
  
  # if current position equals new position - add max (6) steps
  if [ ${org_pos} -eq ${new_pos} ]
  then

      steps=${max}

  # if current position is greater than new pos: (6-org)+new will give the number of steps to reash new
  elif [ "${org_pos}" -gt "${new_pos}" ];
  then

    steps=$(( (${max} - ${org_pos}) + ${new_pos}))

  # if current pos is less than new - subtract current from new to get the no. of steps
  elif [ "${org_pos}" -lt "${new_pos}" ]
  then
          steps=$((${new_pos} - ${org_pos}))

  fi
  # update posistion
  let org_pos=$new_pos
  # update steps count 
  count=$((${count} + ${steps}))
  echo "Steps: " ${steps}
done
# echo final count aka the result
echo ${count}

