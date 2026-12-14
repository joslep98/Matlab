Filtro=[1, 1, 1;
        0, 0, 0;
        -1,-1,-1];
Filtro2=[0,-1, 0;
        -1, 5,-1;
        0,-1, 0];
Filtro3=[1, 1, 1;
         1, 1, 1;
         1, 1, 1];
Filtro4=[0, 1, 0;
         1,-4, 1;
         0, 1, 0];
Ima=imread('Angryb.png');
figure(1)
imshow(Ima)
figure(2)
ImaR=Ima(:,:,1);
imshow(conv2(Filtro,ImaR))
