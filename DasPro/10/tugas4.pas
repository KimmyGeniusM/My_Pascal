program perkalianMatriks;
var
	a, b, c: array[1..2, 1..2] of real;
	i, j, k: integer;
begin
	writeln('Masukkan elemen matriks A:');
	for i := 1 to 2 do
		for j := 1 to 2 do
		begin
			write('A[', i, ',', j, ']: ');
			readln(a[i,j]);
		end;
 
	writeln('Masukkan elemen matriks B:');
	for i := 1 to 2 do
		for j := 1 to 2 do
		begin
			write('B[', i, ',', j, ']: ');
			readln(b[i,j]);
		end;
 
	for i := 1 to 2 do
		for j := 1 to 2 do
		begin
			c[i,j] := 0;
			for k := 1 to 2 do
				c[i,j] := c[i,j] + a[i,k] * b[k,j];
		end;
 
	writeln('Hasil Perkalian Matriks A x B:');
	for i := 1 to 2 do
	begin
		for j := 1 to 2 do
			write(c[i,j]:8:2);
		writeln;
	end;
end.