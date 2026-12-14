function des = FuncionNeurona(tiempo,SI,FA,DO,MI)    
    tiempoSeg=int2str(tiempo);
    Nombre_Archivo_simulink='Carro';
    find_system('name',Nombre_Archivo_simulink);
    open_system(Nombre_Archivo_simulink);
    set_param('NEURONA/Constant','Value',SI);
    set_param('NEURONA/Constant1','Value',FA);
    set_param('NEURONA/Constant2','Value',DO);
    set_param('NEURONA/Constant3','Value',MI);
    set_param('NEURONA', 'StopTime', tiempoSeg);
    a = sim('NEURONA','SimulationMode','normal');
    des = a.get('des');
    disp(des)
    assignin('base','des',des);

end