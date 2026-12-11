program Elibrary;
uses crt;
const
  MAXBUKU = 100; MAXANGGOTA = 50; MAXPINJAM = 300;
  BATAS = 7; DENDA = 1000; PASSWORD = 'admin123';
type
  TBuku = record    
    kode, judul, pengarang: string;     stok: integer; 
    end;
  TAnggota = record 
    id, nama: string;                   denda: integer; 
    end;
  TPinjam = record id, kode: string;    
    tempo: integer;                     kembali: boolean; 
    end;
var
  buku    : array[1..MAXBUKU] of TBuku;
  anggota : array[1..MAXANGGOTA] of TAnggota;
  pinjam  : array[1..MAXPINJAM] of TPinjam;
  jmlBuku, jmlAnggota, jmlPinjam, hari : integer;

function BacaAngka: integer;
var s: string; n, kode: integer;
begin
  readln(s);
  val(s, n, kode);
  if kode <> 0 then n := -1;
  BacaAngka := n;
end;

function CariBuku(k: string): integer;
var i: integer;
begin
  CariBuku := 0;
  for i := 1 to jmlBuku do 
    if buku[i].kode = k then 
      CariBuku := i;
end;

function CariAnggota(id: string): integer;
var i: integer;
begin
  CariAnggota := 0;
  for i := 1 to jmlAnggota do 
    if anggota[i].id = id then 
      CariAnggota := i;
end;

function CariPinjam(id, k: string): integer;
var 
  i: integer;
begin
  CariPinjam := 0;
  for i := 1 to jmlPinjam do
    if (not pinjam[i].kembali) and (pinjam[i].id = id) and (pinjam[i].kode = k) then 
      CariPinjam := i;
end;

function HitungAktif(id: string): integer;
var 
  i, n: integer;
begin
  n := 0;
  for i := 1 to jmlPinjam do 
    if (not pinjam[i].kembali) and (pinjam[i].id = id) then 
      n := n + 1;
  HitungAktif := n;
end;

procedure IsiBuku(k, j, p: string; s: integer);
begin
  jmlBuku := jmlBuku + 1;
  buku[jmlBuku].kode := k;        buku[jmlBuku].judul := j;
  buku[jmlBuku].pengarang := p;   buku[jmlBuku].stok := s;
end;

procedure IsiAnggota(i, n: string);
begin
  jmlAnggota := jmlAnggota + 1;
  anggota[jmlAnggota].id := i; 
  anggota[jmlAnggota].nama := n; 
  anggota[jmlAnggota].denda := 0;
end;

procedure DataAwal;
begin
  jmlBuku := 0; jmlAnggota := 0; jmlPinjam := 0; hari := 1;
  IsiBuku('B001', 'Algoritma dan Pemrograman', 'Rinaldi Munir', 3);
  IsiBuku('B002', 'Struktur Data dengan Pascal', 'Budi Santoso', 2);
  IsiBuku('B003', 'Matematika Diskrit', 'Kenneth Rosen', 4);
  IsiAnggota('261401001', 'Andi Pratama');
  IsiAnggota('261401002', 'Siti Aisyah');
end;

procedure LihatBuku;
var i: integer;
begin
  writeln('--- Daftar Buku ---');
  for i := 1 to jmlBuku do
    writeln('[', buku[i].kode, '] ', buku[i].judul, ' - ', buku[i].pengarang, ' (stok ', buku[i].stok, ')');
end;

procedure TampilPinjaman(id: string);
var i, nomor: integer;
begin
  nomor := 0;
  for i := 1 to jmlPinjam do
    if (not pinjam[i].kembali) and ((id = '') or (pinjam[i].id = id)) then
    begin
      nomor := nomor + 1;
      write(nomor, '. ', anggota[CariAnggota(pinjam[i].id)].nama, ' - ',
        buku[CariBuku(pinjam[i].kode)].judul, ' | tempo hari ke-', pinjam[i].tempo);
      if hari > pinjam[i].tempo then 
        write(' | TERLAMBAT ', hari - pinjam[i].tempo, ' hari');
      writeln;
    end;
  if nomor = 0 then 
    writeln('(tidak ada data)');
end;

procedure PinjamBuku(ia: integer);
var
  k: string;    ib: integer;
begin
  write('Kode buku: '); readln(k);
  ib := CariBuku(k);
  if anggota[ia].denda > 0 then 
    writeln('Lunasi denda Rp ', anggota[ia].denda, ' dulu.')
  else if 
    HitungAktif(anggota[ia].id) >= 3 then writeln('Maksimal 3 buku sekaligus.')
  else if 
    ib = 0 then writeln('Buku tidak ditemukan.')
  else if 
    buku[ib].stok <= 0 then writeln('Stok habis.')
  else if 
    CariPinjam(anggota[ia].id, k) <> 0 then writeln('Buku ini sedang Anda pinjam.')
  else if 
    jmlPinjam >= MAXPINJAM then writeln('Data transaksi penuh.')
  else
  begin
    jmlPinjam := jmlPinjam + 1;
    pinjam[jmlPinjam].id := anggota[ia].id;     pinjam[jmlPinjam].kode := k;
    pinjam[jmlPinjam].tempo := hari + BATAS;    pinjam[jmlPinjam].kembali := false;
    buku[ib].stok := buku[ib].stok - 1;
    writeln('Berhasil! Jatuh tempo hari ke-', hari + BATAS);
  end;
end;

procedure KembalikanBuku(ia: integer);
var k: string; ip, telat: integer;
begin
  write('Kode buku: '); readln(k);
  ip := CariPinjam(anggota[ia].id, k);
  if ip = 0 then writeln('Anda tidak sedang meminjam buku itu.')
  else
  begin
    pinjam[ip].kembali := true;
    buku[CariBuku(k)].stok := buku[CariBuku(k)].stok + 1;
    telat := hari - pinjam[ip].tempo;
    if telat > 0 then
    begin
      anggota[ia].denda := anggota[ia].denda + telat * DENDA;
      writeln('Terlambat ', telat, ' hari, denda Rp ', telat * DENDA, ' (bayar ke pustakawan).');
    end
    else 
      writeln('Dikembalikan tepat waktu.');
  end;
end;

procedure ProsesBayar(ia: integer);
var uang: integer;
begin
  if anggota[ia].denda = 0 then 
    writeln(anggota[ia].nama, ' tidak punya denda.')
  else
  begin
    writeln('Total denda : Rp ', anggota[ia].denda);
    write('Uang dibayar: Rp '); uang := BacaAngka;
    if uang < 0 then
      writeln('Input tidak valid. Pembayaran dibatalkan.')
    else if uang < anggota[ia].denda then
      writeln('Uang kurang Rp ', anggota[ia].denda - uang, '. Pembayaran dibatalkan.')
    else
    begin
      writeln('Kembalian   : Rp ', uang - anggota[ia].denda);
      anggota[ia].denda := 0;
      writeln('Denda lunas.');
    end;
  end;
end;

procedure MenuMahasiswa(ia: integer);
var pilih: integer;
begin
  repeat
    writeln; writeln('--- MENU MAHASISWA: ', anggota[ia].nama, ' ---');
    writeln('1. Lihat buku'); 
    writeln('2. Pinjam buku'); 
    writeln('3. Kembalikan buku');
    writeln('4. Pinjaman saya'); 
    writeln('5. Bayar denda'); 
    writeln('0. Logout');
    write('Pilih: '); pilih := BacaAngka;
    case pilih of
      1: LihatBuku;
      2: PinjamBuku(ia);
      3: KembalikanBuku(ia);
      4: TampilPinjaman(anggota[ia].id);
      5: ProsesBayar(ia);
    end;
  until pilih = 0;
end;

procedure TambahBuku;
var k, j, p: string; s: integer;
begin
  write('Kode: '); readln(k);
  if (k = '') or (CariBuku(k) <> 0) or (jmlBuku >= MAXBUKU) then
    writeln('Kode kosong/sudah ada/kapasitas penuh.')
  else
  begin
    write('Judul: '); readln(j); 
    write('Pengarang: '); readln(p); 
    write('Stok: '); s := BacaAngka;
    if s < 0 then
      writeln('Stok harus angka 0 atau lebih. Dibatalkan.')
    else
    begin
      IsiBuku(k, j, p, s);
      writeln('Buku berhasil ditambahkan.');
    end;
  end;
end;

procedure TambahAnggota;
var id, n: string;
begin
  write('ID anggota: '); readln(id);
  if (id = '') or (CariAnggota(id) <> 0) or (jmlAnggota >= MAXANGGOTA) then
    writeln('ID kosong/sudah ada/kapasitas penuh.')
  else
  begin
    write('Nama: '); readln(n);
    IsiAnggota(id, n);
    writeln('Anggota berhasil ditambahkan.');
  end;
end;

procedure LihatDenda;
var 
  i, nomor, total: integer;
begin
  writeln('--- Anggota yang Punya Denda ---');
  nomor := 0; total := 0;
  for i := 1 to jmlAnggota do
    if anggota[i].denda > 0 then
    begin
      nomor := nomor + 1; 
      total := total + anggota[i].denda;
      writeln(nomor, '. ', anggota[i].nama, ' (', anggota[i].id, ') - Rp ', anggota[i].denda);
    end;
  if nomor = 0 then 
    writeln('(tidak ada anggota yang berdenda)')
  else 
    writeln('Total denda belum dibayar: Rp ', total);
end;

procedure MajukanHari;
var n: integer;
begin
  write('Majukan berapa hari: '); n := BacaAngka;
  if n <= 0 then
    writeln('Masukkan angka lebih dari 0.')
  else
    hari := hari + n;
end;

procedure BayarDendaPustakawan;
var id: string; ia: integer;
begin
  write('ID anggota: '); readln(id);
  ia := CariAnggota(id);
  if ia = 0 then writeln('ID tidak terdaftar.')
  else ProsesBayar(ia);
end;

procedure MenuPustakawan;
var pilih: integer;
begin
  repeat
    writeln; writeln('--- MENU PUSTAKAWAN ---');
    writeln('1. Tambah buku'); 
    writeln('2. Lihat buku'); 
    writeln('3. Tambah anggota');
    writeln('4. Peminjam aktif'); 
    writeln('5. Daftar anggota berdenda');
    writeln('6. Bayar denda'); 
    writeln('7. Majukan hari'); 
    writeln('0. Logout');
    write('Pilih: '); pilih := BacaAngka;
    case pilih of
      1: TambahBuku;
      2: LihatBuku;
      3: TambahAnggota;
      4: TampilPinjaman('');
      5: LihatDenda;
      6: BayarDendaPustakawan;
      7: MajukanHari;
    end;
  until pilih = 0;
end;

var
  pilih, ia: integer;
  id, pass: string;
begin
  clrscr;
  DataAwal;
  repeat
    writeln; writeln('=== PERPUSTAKAAN (hari ke-', hari, ') ===');
    writeln('1. Mahasiswa'); 
    writeln('2. Pustakawan'); 
    writeln('0. Keluar');
    write('Pilih: '); pilih := BacaAngka;
    case pilih of
      1: begin
           write('ID anggota: '); readln(id);
           ia := CariAnggota(id);
           if ia = 0 then writeln('ID tidak terdaftar.') 
           else MenuMahasiswa(ia);
         end;
      2: begin
           write('Password: '); readln(pass);
           if pass = PASSWORD then MenuPustakawan 
           else writeln('Password salah.');
         end;
    end;
  until pilih = 0;
  writeln('Terima kasih!');
end.