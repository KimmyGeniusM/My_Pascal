program pointer1;

type 
    PInteger = ^Integer;

var 
    angka: Integer;
    p: PInteger;

begin
    angka := 10;

    p := @angka; //p jadi tempat simpan alamat dalam angka
    
    writeln('nilai angka : ', angka);
    writeln('nilai p : ', p^);

    p^ := 25;
    writeln('setelah ubah : ', angka);

    new(p); //menyediakan alamat memori yang bisa diisi
    p^ := 100;
    writeln(p^);

    dispose(p); //hapus alamat memori yang dibuat
    p := nil;
end.