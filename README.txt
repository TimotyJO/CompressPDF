=======================================================================
README - Kompresi PDF dengan Ghostscript
=======================================================================

Ghostscript adalah alat open-source yang kuat untuk memproses file PDF, termasuk mengompres ukuran file. Dalam konteks PDF, kompresi mencakup pengurangan resolusi gambar, menghapus metadata, dan menyederhanakan font yang digunakan.

Parameter utama yang memengaruhi kualitas dan ukuran adalah opsi `-dPDFSETTINGS`. Berikut beberapa preset penting:

1. /screen    : Kompresi maksimal, resolusi gambar rendah (~72 dpi), cocok untuk preview layar, ukuran sangat kecil, kualitas paling rendah.
2. /ebook     : Kompresi sedang, resolusi gambar sedang (~150 dpi), cocok ebook dan layar dengan kualitas sedang.
3. /printer   : Kualitas tinggi, gambar ~300 dpi, cocok cetak dengan kualitas baik, ukuran sedang.
4. /prepress  : Kualitas terbaik tanpa kompresi signifikan, untuk percetakan profesional, ukuran terbesar.
5. /default   : Opsi default Ghostscript, seimbang antara kualitas dan ukuran.

Tips untuk Kompresi Lebih Efektif Tanpa Kehilangan Kualitas:
- Gunakan preset `/ebook` atau `/printer` sebagai titik awal.
- Aktifkan `-dDetectDuplicateImages=true` untuk menghapus duplikasi gambar.
- Aktifkan `-dCompressFonts=true` untuk kompresi font.
- Hapus metadata dan elemen yang tidak perlu.
- Kombinasikan dengan tools lain (misal qpdf) untuk optimalisasi.
- Jalankan dari Command Prompt atau file batch dengan perintah yang lengkap dan benar.

Contoh perintah Ghostscript:

gswin64c -sDEVICE=pdfwrite -dCompatibilityLevel=1.4 -dPDFSETTINGS=/ebook -dDetectDuplicateImages=true -dCompressFonts=true -dNOPAUSE -dQUIET -dBATCH -sOutputFile=output.pdf input.pdf

Pastikan Ghostscript sudah terinstal dan path-nya sudah disesuaikan.

=======================================================================
