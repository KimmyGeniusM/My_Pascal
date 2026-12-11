program tes2;
type
    TMahasiswa = record
        nama : string[25];
        NIM  : string[10];
        umur : integer;
    end;
var
    mhs : TMahasiswa;
begin
    with mhs do 
    begin
        write('Masukkan nama : '); readln(nama);
        write('Masukkan NIM  : '); readln(NIM);
        write('Masukkan umur : '); readln(umur);
    end;

    writeln('Data Mahasiswa');
    with mhs do 
    begin
        writeln('Nama ', nama);
        writeln('NIM ', NIM);
        writeln('Umur ', umur);
    end;
end.