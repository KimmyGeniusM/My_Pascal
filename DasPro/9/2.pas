program sorting;
var
    x: array[1..30] of integer;
    i,n, temp: integer;
begin
    repeat
        write('Masukkan jumlah bilangan yang akan ditentukan nilai maks nya: '); readln(n);        
    until (n >= 1) and (n <= 30);

    writeln('Masukkan angka');
    for i := 1 to n do 
    begin
        write(i, '. '); readln(x[i]);
    end;

    temp := x[1];

    for i := 1 to n do 
    begin
        if x[i] >= temp then temp := x[i];
    end;

    writeln('Terbesar: ', temp);
end.