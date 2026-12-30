PROJECT 01

/* No.1 Analisis Produk
Tim Product ingin mengetahui karakteristik produk yang dijual. Tampilkan nama produk,
kategori, department, merek, dan harga retail dari tabel products. Batasi hasil menjadi 20
produk pertama.*/

SELECT 
        name,
        category,
        department,
        brand,
        retail_price
FROM `bigquery-public-data.thelook_ecommerce.products`
LIMIT 20;

/*2. Identifikasi Produk Premium
Tim Marketing ingin menyiapkan kampanye untuk produk premium. Cari produk dengan
retail_price di atas 100. Tampilkan nama produk, kategori, merek, dan harga retail, lalu
urutkan dari harga tertinggi ke terendah.*/

SELECT 
        name,
        category,
        brand,
        retail_price
FROM `bigquery-public-data.thelook_ecommerce.products`
WHERE retail_price >100
ORDER BY retail_price DESC

/*3. Evaluasi Kategori Produk
Tim Product ingin mengetahui kategori dengan jumlah produk terbanyak. Hitung jumlah
produk pada setiap kategori dari tabel products, lalu urutkan hasil dari jumlah produk
terbesar.*/

SELECT 
        category,
COUNT(*) AS total_product
FROM `bigquery-public-data.thelook_ecommerce.products`
GROUP BY category
ORDER BY total_product DESC

/*4. Mengenal Pelanggan dan Pesanan
Tim CRM ingin melihat pelanggan yang melakukan pemesanan. 
Gabungkan tabel users dan orders untuk menampilkan ID pesanan, status pesanan, tanggal pesanan dibuat, serta nama depan dan nama belakang pelanggan.*/

SELECT 
        o.order_id AS ID_Pesanan,
        o.status AS Status,
        FORMAT_DATE('%d-%m-%Y',o.created_at) AS Tanggal_Pesanan,
        u.first_name AS Nama_Depan,
        u.last_name AS Nama_Belakang
FROM `bigquery-public-data.thelook_ecommerce.orders` AS o
INNER JOIN `bigquery-public-data.thelook_ecommerce.users` AS u
ON o.user_id = u.id

/*5. Analisis Penjualan per Kategori
Manajer bisnis ingin mengetahui kategori produk dengan nilai penjualan terbesar. 
Gabungkan tabel order_items dan products, lalu hitung total nilai penjualan berdasarkan kategori.Tampilkan kategori dan total penjualan, kemudian urutkan dari nilai terbesar.*/

SELECT 
        pr.category AS Category,
        ROUND(SUM(oi.sale_price),2) as Total_Penjualan
FROM `bigquery-public-data.thelook_ecommerce.order_items` AS oi
INNER JOIN `bigquery-public-data.thelook_ecommerce.products` AS pr
ON oi.product_id = pr.id
GROUP BY pr.category
ORDER BY Total_Penjualan DESC


