## NovaStore – E-Ticaret Veri Yönetim Sistemi

Proje türü: İlişkisel veritabanı ve SQL projesi
Veritabanı: Microsoft SQL Server 2022
Dil: T-SQL
Çalışma ortamı: Docker Desktop ve Visual Studio Code

## 1. Proje Hakkında

NovaStore, bir e-ticaret işletmesinin ürün, kategori, müşteri ve sipariş verilerini yönetmek için tasarlanmış ilişkisel bir veritabanı projesidir.

Proje kapsamında NovaStoreDB veritabanı oluşturulmuş; tablolar, ilişkiler, örnek kayıtlar, raporlama sorguları, VIEW ve veritabanı yedekleme işlemleri gerçekleştirilmiştir.

## 2. Veritabanı Yapısı

Projede beş tablo bulunmaktadır:

Tablo	Açıklama	Kayıt sayısı
Categories	Ürün kategorileri	5
Products	Ürün bilgileri	13
Customers	Müşteri bilgileri	6
Orders	Sipariş bilgileri	10
OrderDetails	Sipariş ürün detayları	19

Tablolar arasındaki ilişkiler birincil ve yabancı anahtarlarla kurulmuştur. Ayrıca UNIQUE, NOT NULL ve DEFAULT kısıtları kullanılmıştır.

## 3. Kullanılan SQL Özellikleri

* DDL: CREATE DATABASE, CREATE TABLE
* DML: INSERT, UPDATE
* DQL: SELECT, WHERE, ORDER BY
* JOIN işlemleri: INNER JOIN, LEFT JOIN
* Gruplama: GROUP BY, COUNT(), SUM()
* Tarih işlemleri: DATEDIFF(), GETDATE()
* VIEW: vw_SiparisOzet
* Yedekleme: BACKUP DATABASE, RESTORE VERIFYONLY

Projede altı raporlama sorgusu bulunmaktadır.

## 4. Gereksinimler

* macOS
* Docker Desktop
* Microsoft SQL Server 2022 Docker container
* Visual Studio Code
* SQL Server bağlantısı için sqlcmd

## 5. Kurulum ve Çalıştırma

SQL Server’ı başlatma

Docker Desktop üzerinden SQL Server container’ının çalıştığından emin olun.

VS Code ile SQL dosyasını açma

GalibeYilmaz_NovaStore_Proje.sql dosyasını Visual Studio Code ile açın.

SQL Server’a bağlanma

VS Code üzerindeki MSSQL eklentisi veya terminal üzerinden sqlcmd kullanılarak SQL Server’a bağlanılabilir.

SQL scriptini çalıştırma

SQL dosyasındaki komutlar SQL Server bağlantısı üzerinden çalıştırılır. Script tamamlandığında NovaStoreDB veritabanı, beş tablo, örnek veriler, raporlama sorguları ve vw_SiparisOzet görünümü oluşturulur.

Önemli: SQL scripti tekrar çalıştırıldığında mevcut NovaStoreDB silinerek yeniden oluşturulur. Bu nedenle saklanması gereken veriler varsa önceden yedek alınmalıdır.

## 6. Yedekleme

Veritabanı yedeği SQL Server container’ı içerisinde aşağıdaki konuma kaydedilir:

/var/opt/mssql/backup/NovaStoreDB.bak

Yedek dosyası RESTORE VERIFYONLY komutuyla doğrulanabilir.

## 7. Proje Dosyaları

* GalibeYilmaz_NovaStore_Proje.sql – Veritabanı oluşturma, veri ekleme ve sorgu scripti.
* GalibeYilmaz_NovaStore.docx – Proje raporu ve ekran görüntüleri.
* GalibeYilmaz_NovaStore_Proje.png – ER diyagramı.
* NovaStoreDB.bak – Veritabanı yedek dosyası.

## 8. Test Durumu

Proje SQL Server 2022 üzerinde Docker ortamında çalıştırılmıştır. Tablolar ve örnek kayıtlar oluşturulmuş, raporlama sorguları çalıştırılmış ve veritabanı yedeği doğrulanmıştır.
