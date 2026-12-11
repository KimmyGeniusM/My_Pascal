program Soal2;
const
    MAX = 50;
var
    nilai: array[1..MAX] of real;
    N, i: integer;
    total, rata, tinggi, rendah: real;
begin
    write('Masukkan jumlah mahasiswa: ');
    readln(N);

    total := 0;

    for i := 1 to N do 
    begin
        write('Masukkan nilai mahasiswa ke-', i, ': ');
        readln(nilai[i]);

        total := total + nilai[i];
    end;

    rata := total/N;






end.