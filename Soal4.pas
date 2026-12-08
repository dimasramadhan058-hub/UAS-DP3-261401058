program dimas;
uses crt;

type 
  TNasabah = record
    norek, nama :string;
    saldoawal,setoran,saldoakhir:longint;
end;

var 
Nasabah: array [1..30] of TNasabah;
N, i: integer;

begin

      write ('masukkan data nasabah (1-30)');
      readln (N);
      for i:=1 to N do
      begin
      writeln('Data nasabah ke-', N);
      write('Nama : ');
      readln(Nasabah[N].nama);
      write('NoRek : ');
      readln(Nasabah[N].norek);
      write('NoRek : ');
      write('Saldo awal : ');
      readln(Nasabah[N].saldoawal);
      write('Setoran : ');
      readln(Nasabah[N].setoran);
      writeln('Saldo akhir :');
      readln(saldoakhir)
      saldoakhir:=Nasabah[N].saldoawal+Nasabah[N].setoran;

      end;
end.

