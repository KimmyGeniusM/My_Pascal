program Soal3;

function HitungNilaiAkhir(tugas, uas: real):real;
begin
    HitungNilaiAkhir := tugas * 0.4 + uas * 0.6;
end;

procedure CekKelulusan(nama: string; nilai: real);
begin
    if (nilai >= 65) and (nilai <= 100) then
    writeln(nama, ' LULUS')
    else if nilai < 65 then
    writeln(nama, ' TIDAK LULUS');
end;

var
    nama: string;
    nilai, tugas, uas: real;

begin
    write('Masukkan nama: '); readln(nama);
    write('Masukkan nilai tugas: '); readln(tugas);
    write('Masukkan nilai uas: '); readln(uas);
    HitungNilaiAkhir(tugas,uas);
    CekKelulusan(nama,nilai);
end.