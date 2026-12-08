program Soal1;
var
  n, i, j, angka, jumlah : integer;
  ulang : char;
begin
  repeat
    repeat
      write('Masukkan N (0-100): ');
      readln(n);
      if (n < 0) or (n > 100) then
        writeln('N tidak valid! Ulangi.');
    until (n >= 0) and (n <= 100);

    writeln;
    writeln('Pola segitiga angka:');
    for i := 1 to n do
    begin
      for j := 1 to i do
        write(j, ' ');
      writeln;
    end;

    writeln;
    writeln('Deret genap:');
    angka := 0;
    jumlah := 0;
    i := 1;
    while i <= n do
    begin
      write(angka, ' ');
      jumlah := jumlah + angka;
      angka := angka + 2;
      i := i + 1;
    end;
    writeln;
    writeln('Jumlah deret = ', jumlah);

    writeln;
    write('Ulangi? (Y/T): ');
    readln(ulang);
    ulang := UpCase(ulang);
  until ulang <> 'Y';
end.