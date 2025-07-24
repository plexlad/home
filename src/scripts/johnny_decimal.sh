#!/bin/bash

id=$1
area=${id:0:1}
category=${id:0:2}

echo "Trying ${area} ${category} ${id}"
cd ./${area}*
cd ./${category}*
cd ./${id}*
