program CalculoSalarioNeto;

const
  MAX_EMPLEADOS = 100;

type
  { Agrupa las variables}
  TEmpleado = record
    nombre: String;
    horas: Real;
    tarifa: Real;
    horasExtras: Real;
    sueldoNormal: Real;
    sueldoExtras: Real;
    salarioBruto: Real;
    impuesto: Real;
    salarioNeto: Real;
  end;

  { Arreglo estatico para almacenar todos los empleados registrados }
  TVectorEmpleados = array[1..MAX_EMPLEADOS] of TEmpleado;

{ Lee y valida una opcion entera del menu dentro del rango [minOpc..maxOpc] }
function LeerOpcionMenu(minOpc, maxOpc: Integer): Integer;
var
  entrada: String;
  opcion, errorConv: Integer;
  valido: Boolean;
begin
  repeat
    valido := False;
    Write('Seleccione una opcion (', minOpc, '-', maxOpc, '): ');
    ReadLn(entrada);
    Val(entrada, opcion, errorConv); { Convierte texto a entero }

    if (entrada = '') or (errorConv <> 0) then
      WriteLn('Error: Ingrese un numero entero valido.')
    else if (opcion < minOpc) or (opcion > maxOpc) then
      WriteLn('Error: Opcion fuera de rango.')
    else
      valido := True;
  until valido;

  LeerOpcionMenu := opcion;
end;

function LeerRealValido(mensaje: String; permitirCero: Boolean): Real;
var
  entrada: String;
  valor: Real;
  errorConv: Integer;
  valido: Boolean;
begin
  repeat
    valido := False;
    Write(mensaje);
    ReadLn(entrada);
    Val(entrada, valor, errorConv); { Evita caidas si el usuario escribe letras o simbolos }

    if (entrada = '') or (errorConv <> 0) then
      WriteLn('Error: Debe ingresar un valor numerico valido (sin letras ni simbolos).')
    else if permitirCero and (valor < 0) then
      WriteLn('Error: El valor no puede ser negativo.')
    else if (not permitirCero) and (valor <= 0) then
      WriteLn('Error: El valor debe ser mayor que cero.')
    else
      valido := True;
  until valido;

  LeerRealValido := valor;
end;

{ texto no vacio }
function LeerTextoNoVacio(mensaje: String): String;
var
  texto: String;
begin
  repeat
    Write(mensaje);
    ReadLn(texto);
    if texto = '' then
      WriteLn('Error: Este campo no puede quedar vacio.');
  until texto <> '';

  LeerTextoNoVacio := texto;
end;

{ Calculo del impuesto }
function CalcularImpuesto(salarioBruto: Real): Real;
begin
  if salarioBruto <= 50 then
    CalcularImpuesto := 0 
  else if salarioBruto <= 90 then
    CalcularImpuesto := (salarioBruto - 50) * 0.25 
  else
    CalcularImpuesto := 10 + ((salarioBruto - 90) * 0.45);
end;

{ Calculo de las horas extras  }
procedure CalcularSalarioEmpleado(var emp: TEmpleado);
begin
  if emp.horas <= 35 then
  begin
    emp.horasExtras := 0;
    emp.sueldoNormal := emp.horas * emp.tarifa;
    emp.sueldoExtras := 0;
  end
  else
  begin
    emp.horasExtras := emp.horas - 35;
    emp.sueldoNormal := 35 * emp.tarifa;
    emp.sueldoExtras := emp.horasExtras * (emp.tarifa * 1.5);
  end;

  emp.salarioBruto := emp.sueldoNormal + emp.sueldoExtras;
  emp.impuesto := CalcularImpuesto(emp.salarioBruto);
  emp.salarioNeto := emp.salarioBruto - emp.impuesto;
end;

{ Solicita datos de un empleado, calcula su salario, lo guarda en el vector y muestra el detalle }
procedure RegistrarEmpleado(var lista: TVectorEmpleados; var total: Integer);
var
  nuevoEmp: TEmpleado;
begin
  if total >= MAX_EMPLEADOS then
  begin
    WriteLn('Aviso: Se alcanzo la capacidad maxima de empleados (', MAX_EMPLEADOS, ').');
    Exit;
  end;

  WriteLn;
  WriteLn('--- REGISTRO DE EMPLEADO #', total + 1, ' ---');

  nuevoEmp.nombre := LeerTextoNoVacio('Ingrese el nombre del empleado: ');
  nuevoEmp.horas := LeerRealValido('Ingrese el numero de horas trabajadas: ', True);
  nuevoEmp.tarifa := LeerRealValido('Ingrese la tarifa normal por hora: ', False);

  CalcularSalarioEmpleado(nuevoEmp);

  total := total + 1;
  lista[total] := nuevoEmp;

  WriteLn;
  WriteLn('Registro guardado exitosamente para: ', nuevoEmp.nombre);
  WriteLn('Horas Extras         : ', nuevoEmp.horasExtras:0:2);
  WriteLn('Sueldo Base (Normal) : $', nuevoEmp.sueldoNormal:0:2);
  WriteLn('Sueldo Horas Extras  : $', nuevoEmp.sueldoExtras:0:2);
  WriteLn('Salario Bruto        : $', nuevoEmp.salarioBruto:0:2);
  WriteLn('Impuestos Retenidos  : $', nuevoEmp.impuesto:0:2);
  WriteLn('Salario Neto a Pagar : $', nuevoEmp.salarioNeto:0:2);
end;

procedure ImprimirReporte(const lista: TVectorEmpleados; total: Integer);
var
  i: Integer;
  totalBruto, totalImpuestos, totalNeto: Real;
begin
  WriteLn;
  WriteLn('                         REPORTE GENERAL DE NOMINA                              ');
  if total = 0 then
    WriteLn('No hay empleados registrados en el sistema todavia.')
  else
  begin
    totalBruto := 0;
    totalImpuestos := 0;
    totalNeto := 0;

    WriteLn('No. | Nombre               | Horas | H.Ext | Bruto    | Impuesto | Neto');
    WriteLn('--------------------------------------------------------------------------------');

    for i := 1 to total do
    begin
      WriteLn(
        i:2, '  | ',
        lista[i].nombre:20, ' | ',
        lista[i].horas:5:1, ' | ',
        lista[i].horasExtras:5:1, ' | $',
        lista[i].salarioBruto:7:2, ' | $',
        lista[i].impuesto:7:2, ' | $',
        lista[i].salarioNeto:7:2
      );

      totalBruto := totalBruto + lista[i].salarioBruto;
      totalImpuestos := totalImpuestos + lista[i].impuesto;
      totalNeto := totalNeto + lista[i].salarioNeto;
    end;

    WriteLn('--------------------------------------------------------------------------------');
    WriteLn('TOTALES DE NOMINA (', total, ' empleado(s)):');
    WriteLn('Total Salario Bruto    : $', totalBruto:0:2);
    WriteLn('Total Impuestos        : $', totalImpuestos:0:2);
    WriteLn('Total Salario Neto     : $', totalNeto:0:2);
  end;
end;

{ Programa principal}
var
  empleados: TVectorEmpleados;
  totalEmpleados, opcion: Integer;

begin
  totalEmpleados := 0;

  repeat
    WriteLn;
    WriteLn('    Menu de opciones principal     ');
    WriteLn('1. Calcular y registrar sueldo de empleado');
    WriteLn('2. Imprimir reporte general de nomina');
    WriteLn('3. Salir');

    opcion := LeerOpcionMenu(1, 3);

    case opcion of
      1: RegistrarEmpleado(empleados, totalEmpleados);
      2: ImprimirReporte(empleados, totalEmpleados);
      3: WriteLn('Saliendo del sistema. Hasta luego.');
    end;

  until opcion = 3;
end.