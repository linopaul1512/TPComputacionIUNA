program CalculoExponencial;

{ Calcula euler mediante multiplicaciones sucesivas (numerador) }
function Potencia(base: Real; exponente: Integer): Real;
var
  i: Integer;
  res: Real;
begin
  res := 1;
  for i := 1 to exponente do
    res := res * base;
  Potencia := res;
end;

{ Calcula el factorial de un numero no negativo}
function Factorial(num: Integer): Real;
var
  i: Integer;
  fact: Real;
begin
  fact := 1;
  for i := 1 to num do
    fact := fact * i;
  Factorial := fact;
end;

var
  x, suma: Real;
  n, i, codigoError: Integer;
begin
  Write('Ingrese el valor de x: ');
  {$I-}
  ReadLn(x);
  codigoError := IOResult;
  {$I+}


  if codigoError <> 0 then
  begin
    WriteLn('Error: Debe ingresar un numero entero valido para n.');
    Exit;
  end;

  if n < 0 then
  begin
    WriteLn('Error: n no puede ser negativo.');
    Exit;
  end;

  if n > 20 then
    WriteLn('Advertencia: Valores de n mayores a 20 pueden generar perdida de precision o desbordamiento.');

  { Inicializa en 1 (termino base x^0 / 0!) y acumula la serie de Taylor hasta n }
  suma := 1;
  for i := 1 to n do
    suma := suma + (Potencia(x, i) / Factorial(i));

  { Muestra la aproximacion final formateada a 6 decimales }
  WriteLn('El valor aproximado de e^', x:0:2, ' es: ', suma:0:6);
end.