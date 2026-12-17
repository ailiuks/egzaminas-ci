#!/usr/bin/env bash

./kaina.sh >/dev/null 2>&1
KODAS=$?
KLAIDA=0

GAUTA=$(./kaina.sh 0)
if [[ "$GAUTA" != "0" ]]; then
	echo "Klaida: 0 -> laukta 0, gauta $GAUTA"
	KLAIDA=$((KLAIDA + 1))
fi

GAUTA=$(./kaina.sh 30)
if [[ "$GAUTA" != "0" ]]; then
	echo "Klaida: 30 -> laukta 0, gauta $GAUTA"
	KLAIDA=$((KLAIDA + 1))
fi

GAUTA=$(./kaina.sh 31)
if [[ "$GAUTA" != "2" ]]; then
	echo "Klaida: 31 -> laukta 2, gauta $GAUTA"
	KLAIDA=$((KLAIDA + 1))
fi

GAUTA=$(./kaina.sh 120)
if [[ "$GAUTA" != "2" ]]; then
	echo "Klaida: 120 -> laukta 2, gauta $GAUTA"
	KLAIDA=$((KLAIDA + 1))
fi

GAUTA=$(./kaina.sh 121)
if [[ "$GAUTA" != "5" ]]; then
	echo "Klaida: 121 -> laukta 5, gauta $GAUTA"
	KLAIDA=$((KLAIDA + 1))
fi

if [[ $KODAS -ne 2 ]]; then
	echo "Klaida: be argumento -> laukta kodo 2, gauta $KODAS"
	KLAIDA=$((KLAIDA + 1))
fi

if [[ $KLAIDA -gt 0 ]]; then
	exit 1
fi
echo "Kainos patikros pavyko"
exit 0
