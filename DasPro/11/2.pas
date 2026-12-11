program tes2;

function PangkatI(x:real; y:integer):real;
var pangkat: real; i: integer;
begin
    pangkat := 1;
    for i := 1 to y do 
    begin
        pangkat := pangkat*x;
    end;
    PangkatI := pangkat;
end;

var
    a: real;
    b: integer;
    
begin
    write('Nilai dipangkatkan? '); readln(a);
    write('Dipangkatkan dengan? '); readln(b);
    writeln(a:9:2, ' pangkat ', b, ' adalah ', PangkatI(a,b):9:2);
end.