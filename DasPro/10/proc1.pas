program proc;
var
    nama: string;
procedure info;
begin
    writeln('program ini berfungsi untuk menampilkan kata hello');
end;

begin
    info;
    write('Masukkan nama anda: ');
    readln(nama);
    writeln('Hello, ', nama);
end.