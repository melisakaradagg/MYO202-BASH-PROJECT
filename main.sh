#!/bin/bash

#Ad-Soyad: Melisa KARADAĞ
#Öğrenci No: 2420191031
#Sertifikalar:

#Siber Güvenlikte Linux İşletim Sistemleri:
#https://www.btkakademi.gov.tr/portal/certificate/validate?certificateId=1kZCedJ6qj

#Docker Temelleri:
#https://www.btkakademi.gov.tr/portal/certificate/validate?certificateId=wmlFmMEezW

#Linux Bash Script Eğitmi:
#https://credsverse.com/credentials/4ad919b4-dd5c-49aa-81cc-e611515196f2


echo "Rapor Oluşturuluyor.." 

echo  "--SİSTEM RAPORU--" > report.log
echo "Olusturulma Tarihi:  $(date -Iseconds)" >> report.log 

echo "Parolayi lütfen giriniz:"
read -s PAROLA
if [ "$PAROLA" != "MYO+202" ]; then
	echo "Hatali Parola!"
	exit 3
fi


echo "" >> report.log
echo "--SISTEM BILGILERI--" >> report.log

systeminfo | grep "Processor" >> report.log
systeminfo | grep "Total Physical Memory" >> report.log

echo "" >> report.log
echo "--ANAKART BILGISI--" >> report.log
powershell -Command "Get-CimInstance Win32_BaseBoard | Format-List Manufacturer,Product" >> report.log

echo "" >> report.log
echo "--UUID BILGISI--" >> report.log
powershell -Command "(Get-CimInstance Win32_ComputerSystemProduct).UUID" >> report.log

echo "" >> report.log
echo "--DISK BILGISI--" >> report.log
powershell -Command "Get-PhysicalDisk | Select-Object FriendlyName,MediaType,Size" >> report.log

echo "" >> report.log
echo "--MAC BILGISI--" >> report.log
getmac >> report.log

echo "" >> report.log
echo "--CPU BILGISI--" >> report.log
powershell -Command "Get-CimInstance Win32_Processor | Select-Object Name" >> report.log

echo ""
echo "Rapor sifreleniyor..."

gpg --batch --yes --passphrase "$PAROLA" \
--cipher-algo AES256 \
--symmetric report.log

if [ -f report.log.gpg ]; then
    rm report.log
fi


#deneme
