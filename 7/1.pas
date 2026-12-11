program tes1;
type
    biodata = record
        nama : string[25];
        NIM  : string[10];
        umur : integer;
    end;
var 
    data : biodata;
begin
    write('Masukkan Nama anda : '); readln(data.nama);
    write('Masukkan NIM anda  : '); readln(data.NIM);
    write('Masukkan Umur anda : '); readln(data.umur);

    writeln('Nama anda ', data.nama);
    writeln('NIM anda ', data.NIM);
    writeln('Umur anda ', data.umur);
end.