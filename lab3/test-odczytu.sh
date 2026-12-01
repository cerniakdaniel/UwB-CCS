source ./zmienne.sh
OWN="$STUDENT/input/zlecenia.csv"
CONTROL="control/kontrola.csv"
mkdir -p pobrane
rm -f pobrane/zlecenia.csv
echo "Bucket: $BUCKET | region: $REGION"
echo "--- 0. admin: obiekt kontrolny istnieje"
aws s3api head-object --bucket "$BUCKET" --key "$CONTROL" --region "$REGION" --profile admin
echo "--- 1. tozsamosc odczytujaca"
aws sts get-caller-identity --profile reader --query Arn --output text
echo "--- 2. reader: wlasny plik, klucz $OWN"
if aws s3api get-object --bucket "$BUCKET" --key "$OWN" pobrane/zlecenia.csv --profile reader; then
  cat pobrane/zlecenia.csv
  echo "Liczba linii: $(wc -l < pobrane/zlecenia.csv)"
fi
echo "--- 3. reader: plik kontrolny, klucz $CONTROL (oczekiwane AccessDenied)"
aws s3api get-object --bucket "$BUCKET" --key "$CONTROL" pobrane/kontrola.csv --profile reader
echo "Kod wyjscia: $?"
