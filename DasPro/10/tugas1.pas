program nilaiSiswa;
var
	nilai: array[1..50] of real;
	i, n: integer;
	total, rata, nilaiMin, nilaiMax: real;
begin
	repeat
		write('Masukkan jumlah siswa (Maks 50): ');
		readln(n);
	until (n >= 1) and (n <= 50);
 
	for i := 1 to n do
	begin
		write('Masukkan nilai siswa ke-', i, ': ');
		readln(nilai[i]);
	end;
 
	total := 0;
	nilaiMin := nilai[1];
	nilaiMax := nilai[1];
	for i := 1 to n do
	begin
		total := total + nilai[i];
		if nilai[i] < nilaiMin then
			nilaiMin := nilai[i];
		if nilai[i] > nilaiMax then
			nilaiMax := nilai[i];
	end;
 
	rata := total / n;
 
	writeln('==================================');
	writeln('Jumlah siswa    : ', n);
	writeln('Nilai total     : ', total:0:2);
	writeln('==================================');
	writeln('Nilai rata-rata : ', rata:0:2);
	writeln('Nilai terendah  : ', nilaiMin:0:2);
	writeln('Nilai tertinggi : ', nilaiMax:0:2);
end.