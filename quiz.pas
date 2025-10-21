program kasir;
uses wincrt;

var 
  Minyak, Beras, Gula, Kecap, Telur, pembelian, total : LongInt;
  jlhminyak, jlhberas, jlhgula, jlhkecap, jlhtelur : integer;
  member : char;
  pajak : real;
  alatpembayaran : string;

begin
  Minyak := 20000;
  Beras := 25000;
  Gula := 18000;
  Kecap := 15000;
  Telur := 3000;

  write('Kamu beli minyak berapa? '); 
  readln(jlhminyak);
  write('Kamu beli beras berapa? ');
   readln(jlhberas);
  write('Kamu beli gula berapa? '); 
  readln(jlhgula);
  write('Kamu beli kecap berapa? '); 
  readln(jlhkecap);
  write('Kamu beli telur berapa? '); 
  readln(jlhtelur);

  pembelian := (jlhminyak*Minyak) + (jlhberas*Beras) + (jlhgula*Gula) + (jlhkecap*Kecap) + (jlhtelur*Telur);

  write('Apakah kamu member? (y/t): ');
  readln(member);

  if (member = 'y') then
    pajak := 0
  else
    pajak := pembelian * 0.1;

  total := pembelian + round(pajak);

  if pembelian > 200000 then
    total := total - 15000;

  write('Kamu pakai alat pembayaran apa? (qris/debit/tunai): ');
  readln(alatpembayaran);

  if alatpembayaran = 'qris' then
    total := total - 10000
  else if alatpembayaran = 'debit' then
    total := total - 15000
  else if alatpembayaran = 'tunai' then
    total := total - 5000;

  writeln;
  writeln('Total belanja: Rp', pembelian);
  writeln('Pajak: Rp', round(pajak));
  writeln('Total akhir setelah diskon: Rp', total);

  readln;
end.
