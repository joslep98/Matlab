%cree una variable que contenga el link de ONSHAPE
URL='https://cad.onshape.com/documents/bdf45d9561f3258aff6811a3/w/38702b0febd591fb9f10c978/e/7991049d7a907663f96f4c00';
%cree una variable que contenga la ruta donde va a almacenar el proyecto
RUTA='C:\Users\josel\Downloads\entrega\redes_neuronales';
%Cree un archivo XML con el siguiente comando.
XML=smexportonshape(URL,'FolderPath', RUTA);
%cree una ruta con el archivo creado
NOMBRE_ARCHIVO=strcat(RUTA,'\',XML);
%Exporte el archivo XML a SIMECHANICS.
smimport(NOMBRE_ARCHIVO)