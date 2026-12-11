program tes1;
uses crt;
var 
    prog: array[1..30] of string;
    i, n: integer;
begin
    write('Masukkan jumlah bahasa pemrograman yang anda tahu: ');
    readln(n);

    writeln('Sebutkan');
    for i := 1 to n do 
    begin
        write(i, '.');
        readln(prog[i]);
    end;

    clrscr;

    writeln('Jumlah pemrograman yang anda tahu ada ', n, ' buah');
    writeln('Yaitu:');
    for i := 1 to n do 
    begin
        writeln(i, '. ', prog[i]);
    end;
end.