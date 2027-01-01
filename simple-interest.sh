#!/bin/bash

echo "Calculadora de interés simple"
read -p "Introduce el capital inicial: " capital
read -p "Introduce la tasa de interés anual (%): " tasa
read -p "Introduce el periodo de tiempo en años: " tiempo

interes=$(awk "BEGIN {printf \"%.2f\", $capital * ($tasa / 100) * $tiempo}")

monto_total=$(awk "BEGIN {printf \"%.2f\", $capital + $interes}")
echo "------------------------------"
echo "Capital inicial: $capital"
echo "Tasa de interés: $tasa%"
echo "Periodo: $tiempo años"
echo "Interés simple: $interes"
echo "Monto total: $monto_total"
echo "------------------------------"
