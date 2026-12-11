program tes3;

function Fungsi2(y:integer):integer;
begin
    Fungsi2 := y*2;
end;

function Fungsi1(x:integer):integer;
begin
    Fungsi1 := Fungsi2(x) + 5;
end;

begin
    writeln(Fungsi1(3));
end.