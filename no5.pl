
% Fakta jenis kelamin
laki_laki(x).
laki_laki(bahrun).
laki_laki(fahri).
laki_laki(arfan).
laki_laki(burhan).
laki_laki(farhan).
laki_laki(ferdi).
laki_laki(fariz).

perempuan(farah).
perempuan(salsa).
perempuan(salma).
perempuan(syifa).

% Fakta orangtua: orangtua(Anak, Orangtua)
orangtua(bahrun, x).
orangtua(farah, x).

orangtua(fahri, bahrun).

orangtua(salma, farah).
orangtua(burhan, farah).
orangtua(ferdi, farah).

orangtua(salsa, fahri).
orangtua(arfan, fahri).

orangtua(farhan, burhan).

orangtua(fariz, ferdi).
orangtua(syifa, ferdi).

% Rule: anak langsung laki-laki
anak_laki(Anak, Orangtua) :-
    orangtua(Anak, Orangtua),
    laki_laki(Anak).

% Rule: keturunan laki-laki (rekursif)
% Base case: anak laki-laki langsung

keturunan_laki(Anak, Leluhur) :-
    anak_laki(Anak, Leluhur).

% Recursive case: keturunan laki-laki dari keturunan laki-laki

keturunan_laki(Anak, Leluhur) :-
    anak_laki(Perantara, Leluhur),
    keturunan_laki(Anak, Perantara).

% Rule: calon raja = keturunan laki-laki dari raja X
calon_raja(Y) :- keturunan_laki(Y, x).