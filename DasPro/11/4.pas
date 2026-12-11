program tes4;

function Fungsi1(a,x:integer):integer;
begin
    Fungsi1 := a*x+1;
end;

function Fungsi2(b,x:integer):integer;
begin
    Fungsi2 := b*(2*x+7);
end;

function Fungsi3(a,b,c,x:integer):integer;
begin
    Fungsi3 := (Fungsi1(a,x)) + (Fungsi2(b,x)) + c;
end;

var
    a,b,c:integer;

begin
    write('Masukkan nilai a : '); readln(a);
    write('Masukkan nilai b : '); readln(b);
    write('Masukkan nilai c : '); readln(c);

    writeln(Fungsi3(a,b,c,3));
end.
