# Lab 2: Jedna strona, dwa sposoby udostępnienia

## Nazwy
- Bucket strony statycznej: raport-www
- Bucket szablonu: raport-szablon
- Funkcja Lambda: raport-lambda
- Środowisko: LocalStack uruchomiony przez Docker Compose

## Polecenia
Wszystkie polecenia są w pliku polecenia.txt.

## S3 Website
Adres: http://raport-www.s3-website.localhost.localstack.cloud:4566

![S3 Website](s3.png)

## Lambda Function URL
Ola:

![Ola](ola.png)

Jan:

![Jan](jan.png)

Po dopisaniu zdania do szablonu (bez ponownego wdrażania funkcji):

![Ola z nowym zdaniem](ola-nowe.png)

Podmieniony obiekt w S3: template.html w buckecie raport-szablon.

## Odpowiedzi HTTP
Wyniki z terminala są w pliku odpowiedzi-http.txt (200 z Content-Type text/html, 400 z komunikatem, szablon z {{IMIE}}).

## Wniosek
W wariancie S3 Website HTML dostarcza sam S3: wysyła gotowy plik, który wcześniej do niego wgrałem, i każdy widzi to samo. W wariancie z Lambdą HTML składa funkcja przy każdym wejściu na stronę: pobiera szablon z S3 i wstawia imię z adresu, więc strona jest inna dla każdego.

Strona statyczna wystarczy, gdy treść jest taka sama dla wszystkich i nie zależy od parametrów.

Szablon trzymam w S3 osobno od kodu funkcji, żeby móc zmienić tekst strony samym wgraniem nowego pliku, bez ponownego wdrażania funkcji. Widać to po zdaniu, które dopisałem do szablonu i które pojawiło się na stronie bez zmiany kodu Lambdy.

Uwaga: LocalStack uruchomiłem przez Docker Compose (zgodnie z punktem 1 zadania), a polecenia AWS CLI kierowałem na lokalny endpoint, nie przez konsolę lstk.

## Fragmenty odpowiedzi HTTP (z pliku odpowiedzi-http.txt)

Poprawne żądanie `?imie=Ola`:

    HTTP/1.1 200 OK
    Content-Type: text/html; charset=utf-8

Brak parametru:

    HTTP/1.1 400 BAD REQUEST
    Content-Type: text/plain; charset=utf-8

    Brak parametru imie. Uzyj adresu: ?imie=Ola

Szablon odczytany z S3 po zmianie nadal zawiera znacznik:

    <h1>Raport dla {{IMIE}}</h1>
