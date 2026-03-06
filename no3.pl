% No 3 - Representasi Pengetahuan

% Fakta ukuran
besar(kuda).
besar(sapi).
besar(gajah).
kecil(kelinci).
kecil(tikus).

% Fakta warna
coklat(kuda).
putih(sapi).
abuabu(gajah).
abuabu(tikus).
putih(kelinci).

% Rule: terang jika putih atau abuabu
terang(X) :- putih(X).
terang(X) :- abuabu(X).
