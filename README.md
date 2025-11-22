# UTS_Gilang153

A Flutter project for UTS

**APP START:**  
→ Tampilkan `HomeScreen`

---

### **HomeScreen**
**TITLE:** `"MyShop Mini"` (ditampilkan melalui banner dan teks)

**UI:**
- `Scaffold`: Struktur dasar layar dengan latar belakang warna cream.
- `SafeArea`: Menjaga konten agar tidak tertutup status bar.
- `Padding`: Memberi jarak horizontal dan vertikal.
- `Column`:
  - `Container` (Banner):
    - `BoxDecoration`: Menampilkan gambar toko (`shop.png`) dengan radius dan gradient.
    - `Text`: `"Visit Our Store"` dan `"BUDGET CORNER"` sebagai judul banner.
    - `ElevatedButton`: Tombol `"Shop Now"` → navigasi ke `ProductListScreen` dengan kategori `"Makanan"`.
  - `Text`: `"Pilih Kategori"` sebagai judul bagian kategori.
  - `GridView.builder`: Menampilkan daftar kategori dalam bentuk grid 2 kolom.
    - Setiap item grid menggunakan `CategoryCard` berisi:
      - `label`: Nama kategori
      - `imagePath`: Gambar kategori
      - `onTap`: Navigasi ke `ProductListScreen` dengan `selectedCategory`

**onTap Card(kategori):**  
→ Navigasi ke `ProductListScreen` dengan `selectedCategory`

---

### **ProductListScreen**
**TITLE:** `"[Nama Kategori]"` (diambil dari `selectedCategory.name`)

**UI:**
- `Scaffold`: Struktur layar kategori produk.
- `Column`:
  - `Text`: Menampilkan nama kategori yang dipilih.
  - `GridView.builder`: Menampilkan produk dalam grid 2 kolom.
    - Setiap item produk ditampilkan sebagai `Card` berisi:
      - `Icon`: Ikon produk (`product.iconCodePoint`)
      - `Text`: Nama produk (`product.name`)
      - `Text`: Harga produk (`product.price`)

**onTap Card(product):**  
→ Navigasi ke `ProductDetailScreen` dengan `productData`

---

### **ProductDetailScreen**
**UI:**
- `Scaffold`: Struktur layar detail produk.
- `Column` (centered):
  - `Icon`: Menampilkan ikon produk
  - `Text`: Menampilkan nama produk
  - `Text`: Menampilkan harga produk

**onTap back:**  
→ Navigasi kembali ke `ProductListScreen`

---

## Dibuat oleh
**Gilang Muhammad**  
NIM: 221080200153