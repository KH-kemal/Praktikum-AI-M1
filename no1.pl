% Fakta-fakta dalam bahasa Prolog

% a. Ani teman Budi
% Ani = x, Budi = y
% teman(x, y) -> teman(ani, budi)

teman(ani, budi).

% b. Ani suka pizza
suka(ani, pizza).   

% c. Budi suka nasi pecel
suka(budi, nasi_pecel).

% e. Agus menyukai semua makanan
suka(agus, X) :- makanan(X).

% d. Budi tidak suka pizza
tidak_suka(budi, pizza).

makanan(pizza).
makanan(nasi_pecel).

% f. Andi hobby membaca
hobby(andi, membaca).

% g. Budi hobby travelling
hobby(budi, travelling).
