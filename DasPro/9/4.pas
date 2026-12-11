program jumlah_matriks;
var
    a, b, c: array[1..2,1..2] of integer;
    i, j: integer;
begin
    writeln('Matriks 1');
    for i := 1 to 2 do
        for j := 1 to 2 do
        begin
            write('Baris ', i, ' kolom ', j, ' : ');
            readln(a[i,j]);
        end;

    writeln;
    writeln('Matriks 2');
    for i := 1 to 2 do
        for j := 1 to 2 do
        begin
            write('Baris ', i, ' kolom ', j, ' : ');
            readln(b[i,j]);
        end;

    { penjumlahan }
    for i := 1 to 2 do
        for j := 1 to 2 do
            c[i,j] := a[i,j] + b[i,j];

    { tampilkan hasil }
    writeln;
    writeln('Matriks hasil:');
    for i := 1 to 2 do
    begin
        for j := 1 to 2 do
            write(c[i,j]:4);
        writeln;
    end;
end.