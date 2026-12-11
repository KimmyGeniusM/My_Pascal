program matriks;
var
    x: array[1..3,1..3] of integer;
    b, k: byte;
begin
    for b := 1 to 3 do 
    begin 
        for k := 1 to 3 do 
        begin 
            write('masukkan nilai di baris ', b,' kolom ', k, ': '); 
            readln(x[b,k]);
        end;
    end;

    writeln;

    for b := 1 to 3 do
    begin
        for k := 1 to 3 do 
        begin
            write(x[b,k],' ');
        end;
        writeln;
    end;
end.