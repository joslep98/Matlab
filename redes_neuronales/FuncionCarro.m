function FuncionCarro(tiempo,valx,valy)
    %tiempoSeg=int2str(tiempo);
    Nombre_Archivo_simulink='Carro';
    find_system('name',Nombre_Archivo_simulink);
    open_system(Nombre_Archivo_simulink);
    set_param('Carro/Constant','Value',valx);
    set_param('Carro/Constant1','Value',valy);
    set_param(gcs,'SimulationCommand','Start');
    %set_param('Carro/Constant','Value',valx);
    %set_param('Carro/Constant1','Value',valy);
    %set_param('Carro/From Workspace','Data','variable1')
    %set_param('Carro/From Workspace1','Data','variable1')
end