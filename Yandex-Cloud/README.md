# Домашнее задание к занятию «Безопасность в облачных провайдерах» - Петр Петров

### Задание 1. Yandex Cloud

1. С помощью ключа в KMS необходимо зашифровать содержимое бакета:

 - создать ключ в KMS;
 - с помощью ключа зашифровать содержимое бакета, созданного ранее.
2. (Выполняется не в Terraform)* Создать статический сайт в Object Storage c собственным публичным адресом и сделать доступным по HTTPS:

 - создать сертификат;
 - создать статическую страницу в Object Storage и применить сертификат HTTPS;
 - в качестве результата предоставить скриншот на страницу с сертификатом в заголовке (замочек).

Полезные документы:

- [Настройка HTTPS статичного сайта](https://cloud.yandex.ru/docs/storage/operations/hosting/certificate).
- [Object Storage bucket](https://registry.terraform.io/providers/yandex-cloud/yandex/latest/docs/resources/storage_bucket).
- [KMS key](https://registry.terraform.io/providers/yandex-cloud/yandex/latest/docs/resources/kms_symmetric_key).

### Решение 1.

Успешное создание ресурсов

![1](screenshots/1.png)

Подтверждение шифрования загруженного файла

![2](screenshots/2.png)

Проверка шифрования объекта Object Storage с использованием Yandex KMS (SSE-KMS)

![3](screenshots/3.png)

Проверено фактическое шифрование загруженного объекта images/site-image.png с помощью команды yc storage s3api head-object. Параметр server_side_encryption: aws:kms подтверждает использование KMS, а sse_kms_key_id соответствует созданному ключу lamp-ha-storage-key

Создание отдельного бакета Yandex Object Storage для размещения статического сайта static.easyschooleng.ru

![4](screenshots/4.png)
Создан отдельный бакет static.easyschooleng.ru для публикации статической копии сайта. Бакет предназначен для публичного чтения объектов и не использует KMS-шифрование, поскольку для Static Website Hosting требуется отдельный бакет без серверного шифрования

![5](screenshots/5.png)

Локальная проверка статической версии сайта перед публикацией в Yandex Object Storage

Загрузка файлов статического сайта в Yandex Object Storage

![6](screenshots/6.png)

Проверка опубликованного статического сайта через стандартный адрес Yandex Object Storage

![7](screenshots/7.png)

Выпуск сертификата Let's Encrypt для домена static.easyschooleng.ru в Yandex Certificate Manager

![8](screenshots/8.png)

Проверка работы статического сайта по защищённому протоколу HTTPS с действующим сертификатом Let's Encrypt

![9](screenshots/9.png)
