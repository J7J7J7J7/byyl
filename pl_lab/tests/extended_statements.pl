program extended;
var i,sum,c: integer;
begin
  sum := 0;
  for i := 1 to 5 do sum := sum + i;
  repeat
    sum := sum - 1
  until sum = 14;
  case sum of
    14: c := 100;
    15: c := 200;
    otherwise c := 300
  end;
  call write(sum);
  call write(c)
end.
