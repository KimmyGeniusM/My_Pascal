program Soal5;
function HitungFaktorial(N, i: integer):integer;
begin
    repeat
    write('Masukkan nilai N: '); readln(N);    
    until (N >= 0);
    
    HitungFaktorial:=1;
    if N = 0 then writeln('hasil = 1')
    else if N > 0 then
    begin
        for i := N to 1 do 
        begin
        HitungFaktorial := HitungFaktorial * N;
        end;
        writeln('hasil = ', HitungFaktorial)
    end;
end;

procedure GanjilGenap(bil: integer);
begin
    write('Masukkan bilangan: '); readln(bil);

    if bil mod 2 = 1 then writeln('bilangan ganjil')
    else if bil mod 2 = 0 then writeln('bilangan genap')
    else writeln('angka tidak valid');
end;

function Rata3Angka(a, b, c: real):double;
begin
    write('a: '); readln(a);
    write('b: '); readln(b);
    write('c: '); readln(c);

    Rata3Angka := (a+b+c)/3;
    writeln('rata-rata adalah: ', Rata3Angka);
end;

procedure Menu;
var pilih: integer;
begin
  repeat
    writeln; writeln('--- MENU Program ---');
    writeln('1. Hitung Faktorial N'); 
    writeln('2. Cek Bilangan Ganjil/Genap'); 
    writeln('3. Hitung Rata-Rata 3 Nilai');
    writeln('0. Keluar');
    write('Pilih: '); readln(pilih);
    case pilih of
      1: HitungFaktorial;
      2: GanjilGenap;
      3: Rata3Angka;
    end;
  until pilih = 0;
end.