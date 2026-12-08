program dimas;
const
  Maks = 50;
var
  Data: array[1..Maks] of integer;
  N, i, Total, Maksimum, Minimum: integer;
  RataRata: real;
begin
  repeat
    write('Masukkan jumlah data (1-50): ');
    readln(N);
    if (N < 1) or (N > Maks) then
      writeln('Jumlah data harus 1 sampai 50.');
  until (N >= 1) and (N <= Maks);

  Total := 0;
  for i := 1 to N do
  begin
    write('Data ke-', i, ': ');
    readln(Data[i]);
    Total := Total + Data[i];
  end;

  Maksimum := Data[1];
  Minimum := Data[1];

  for i := 2 to N do
  begin
    if Data[i] > Maksimum then
      Maksimum := Data[i];
    if Data[i] < Minimum then
      Minimum := Data[i];
  end;

  RataRata := Total / N;

  writeln;
  writeln('===== HASIL =====');
  write('Data: ');
  for i := 1 to N do
    write(Data[i], ' ');
  writeln;
  writeln('Total setoran tabungan    : ', Total);
  writeln('Rata-rata   : ', RataRata:0:2);
  writeln('setoran terbesar   : ', Maksimum);
  writeln('setoran terkecil    : ', Minimum);
end.