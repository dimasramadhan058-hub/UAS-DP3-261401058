program dimas;
uses crt;

label menuUtama;

var
  Saldo, Jumlah:longint;
  Pilihan: Integer;

begin
  clrscr;
  Saldo := 500000;

    menuUtama:
    writeln;
    writeln('ATM');
    writeln('1. Cek saldo');
    writeln('2. Setor');
    writeln('3. Tarik');
    writeln('4. Keluar');
    write('Pilihan: ');
    readln(Pilihan);

    case Pilihan of
      1:
        begin
          writeln('Saldo Anda: Rp', Saldo);
          goto menuUtama;
        end;

      2:
        begin
          write('Jumlah setor: Rp');
          readln(Jumlah);
          if Jumlah > 0 then
          begin
            Saldo := Saldo + Jumlah;
            writeln('Setor', Jumlah);
            writeln('Setor berhasil. Saldo: Rp', Saldo);
          end
          else
            writeln('Jumlah setor harus lebih dari 0.');
          goto menuUtama;
        end;

      3:
        begin
          write('Jumlah tarik: Rp');
          readln(Jumlah);

          if Jumlah <= 0 then
            writeln('Jumlah penarikan harus lebih dari 0.')
          else if Jumlah > 2500000 then
            writeln('Maksimal penarikan Rp2500000 per transaksi.')
          else if Jumlah mod 50000 <> 0 then
            writeln('Penarikan harus kelipatan Rp50000!')
          else if Saldo - Jumlah < 50000 then
            writeln('Saldo tidak mencukupi atau saldo minimal Rp50000.')
            else if Jumlah > Saldo then
            writeln('Saldo tidak mencukupi.')
          else
          begin
            Saldo := Saldo - Jumlah;
            writeln('Tarik', Jumlah);
            writeln('Penarikan berhasil. Saldo: Rp', Saldo);
          end;
          goto menuUtama;
        end;

      4:
        begin
          writeln;
          writeln('Terima kasih.');
        end;

    else
      begin
        writeln('Pilihan tidak valid!');
        goto menuUtama;
      end;
    end;

  readln;
end.