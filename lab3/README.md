# Lab 3: IAM i prywatne dane w S3

- Wariant: zamówienia
- Region: eu-north-1
- Bucket: uwb-ccs-lab3-304043130031
- Założenie: własne konto AWS i własny bucket (nie korzystam z bucketu kursowego)
- Oznaczenie zasobów: student-01, bucket uwb-ccs-lab3-*, rola lab3-reader
- Przygotowanie danych: rola AccountFullAccessRole (logowanie przez aws login)
- Próby odczytu: rola lab3-reader (polityka roli: tylko s3:GetObject, bez listowania)
- Prefiks dozwolony: student-01/input/
- Prefiks kontrolny: control/ (poza zakresem polityki roli)
- Polityka odczytu: read-policy.json
- Polityka zaufania roli: trust.json
- Block Public Access: dowody/block-public-access.txt
- Dowód obu odczytów: dowody/lab3-odczyty.txt
