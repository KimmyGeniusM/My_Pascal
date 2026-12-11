program Soal4;
const
    max = 30;
type 
    TMahasiswa = record
    Nama, NIM: string;
    Tugas, UAS, NilaiAkhir: real;
    end;
var
    mhs, lulus: array[1..max] of TMahasiswa;
    N, i: integer;
begin
    write('Masukkan jumlah mahasiswa: '); readln(N);

    for i := 1 to N do
    begin
    write('Nama: '); readln(mhs[i].nama);
    write('NIM: '); readln(mhs[i].NIM);
    write('Tugas: '); readln(mhs[i].Tugas);
    write('UAS: '); readln(mhs[i].UAS);

    mhs[i].NilaiAkhir := (mhs[i].Tugas * 0.4) + (mhs[i].UAS * 0.6);
    end;





end.