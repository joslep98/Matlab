function [si,fa,do,mi,senalentrada,senalsalida] = FuncionBoton(tiempo)
    tiempoSeg=int2str(tiempo);
    Nombre_Archivo_simulink='Filtros';
    find_system('name',Nombre_Archivo_simulink);
    open_system(Nombre_Archivo_simulink);
    set_param('Filtros', 'StopTime', tiempoSeg);
    a = sim('Filtros','SimulationMode','normal');
    %set_param(gcs,'SimulationCommand','Start');
    %%% Datos Notas Musicales %%%
    si = a.get('SI');
    fa = a.get('FA');
    do = a.get('DO');
    mi = a.get('FMI');
    assignin('base','si',si);
    assignin('base','fa',fa);
    assignin('base','do',do);
    assignin('base','mi',mi);
    display(si)
    display(fa)
    display(do)
    display(mi)
    %%% Datos Graficas Entrada %%%
    senalentrada = a.get('senalEntrada');
    assignin('base','senalEntrada',senalentrada);
    %%% Datos Graficas Salida %%%
    senalsalida = a.get('senalSalida');
    assignin('base','senalSalida',senalsalida);
    %set_param(gcs,'SimulationCommand','Stop');
end