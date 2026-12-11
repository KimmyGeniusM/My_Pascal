program sorting;
var
	x: array[1..5] of integer;
	i, j, sementara: integer;
begin
	for i := 1 to 5 do
	begin
		write('Masukkan bilangan ke-', i, ': ');
		readln(x[i]);
	end;
 
	for i := 1 to 4 do
		for j := 1 to 5 - i do
			if x[j] < x[j+1] then
			begin
				sementara := x[j];
				x[j] := x[j+1];
				x[j+1] := sementara;
			end;
 
	writeln('Hasil urutan (besar ke kecil):');
	for i := 1 to 5 do
		write(x[i], ' ');
	writeln;
end.