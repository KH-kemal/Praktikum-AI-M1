% fakta pembuat
pembuat(terry, shrdlu).

pembuat(bill, lunar).

pembuat(roger, sam).

pembuat(gottlab, begriffsschrift).

pembuat(betrand, principia).  

pembuat(alfred, principia).

% fakta buku
buku(begriffsschrift).

buku(principia).

% fakta program
program(lunar).

program(sam).

program(shrdlu).

% Rule: penulis adalah siapa pun yang tercatat sebagai pembuat
penulis(X) :- pembuat(X, _).

% Rule: penulisbuku untuk pasangan penulis dan karya yang merupakan buku
penulisbuku(X, Y) :-
	pembuat(X, Y),
	buku(Y).