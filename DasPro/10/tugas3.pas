program determinan;
var
	m: array[1..2, 1..2] of real;
	i, j: integer;
	det: real;
begin
	writeln('Masukkan elemen matriks 2x2:');
	for i := 1 to 2 do
		for j := 1 to 2 do
		begin
			write('Elemen [', i, ',', j, ']: ');
			readln(m[i,j]);
		end;
 
	det := (m[1,1] * m[2,2]) - (m[1,2] * m[2,1]);
 
	writeln('Determinan = ', det:0:2);
end.