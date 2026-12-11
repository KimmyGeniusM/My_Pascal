program rekursif;

var
    a,b: integer;
    neg: real;

function pangkat(x,y: integer):longint;
begin
    if y = 0 then pangkat := 1
    else pangkat := pangkat(x,y-1);
end;

begin
    writeln('Hitung a pangkat b');
    write('Masukkan bilangan a '); readln(a);
    write('Masukkan bilangan b '); readln(b);

    if b<0 then
        begin
        neg := 1/(pangkat(a,abs(b)));
        writeln(a, ' pangkat ', b, ' = ', neg:6:2);
        end
    else
        writeln(a, ' pangkat ', b, ' = ', pangkat(a,b));
end.