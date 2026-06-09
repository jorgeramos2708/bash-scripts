#!/bin/bash

PRICE_PER_APPLE=5
MyFirstLetters=ABC
greeting='Hello        world!'

# Escaping special characters
echo "The price of an Apple today is: \$ $PRICE_PER_APPLE".00

# Avoiding ambiguity
echo "The first 10 letters in the alphabet are: ${MyFirstLetters}DEFGHIJ"

# Preserving whitespace
echo $greeting
echo "$greeting"

# el simbolo $ lee el valor almacenado en una variable
# las llaves {} se utilizan para delimitar variables
# las "" leen el valor literal de la variable. Si tiene espacios en blanco, los inserta