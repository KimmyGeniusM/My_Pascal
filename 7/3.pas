program tes3;
type
    Tsiswa = record
    nama : string[20];
    nilai : integer;
    end;
var 
    siswa : array[1..10] of Tsiswa;
    n, i : integer;
begin 
    write('Jumlah siswa : '); readln(n);
    for i := 1 to n do 
    begin
        writeln('siswa ke-', i);
        write('Nama  : '); readln(siswa[i].nama);
        write('Nilai : '); readln(siswa[i].nilai);
    end;

    for i := 1 to n do 
    begin
        with siswa[i] do 
        writeln(i, '. ', nama, ' nilai ', nilai);
    end;
end.