program tes1;

var
    a, b: integer;

function penjumlahan_1(x,y:integer):integer;
begin
    penjumlahan_1 = x+y;
end;

begin
    write('Masukkan bilangan pertama : '); readln(a);
    write('Masukkan bilangan kedua : '); readln(b);
    writeln('Hasil penjumlahan dua angka : ', penjumlahan_1(a,b));
end.