% clear, clc
% Ima=imread('circulos.jpg');
% Ima_R=Ima(:,:,1);
% Ima_R=imbinarize(Ima_R,0.5);
% px=10;
% SE=strel('disk',px);
% Im_E=imerode(Ima_R,SE);
% figure;
% imshowpair(Ima_R,Im_E,'montage')

% clear, clc
% Ima=imread('circulos.jpg');
% Ima_R=Ima(:,:,1);
% Ima_R=edge(Ima_R,'canny');
% px=10;
% SE=strel('square',px); %Disk,Diamond,Octagon,Line,Rectangle,Square
% Ima_D=imdilate(Ima_R,SE);
% figure;
% imshowpair(Ima_R,Ima_D,'montage')


%conteo de elementos
clear, clc
Ima=imread('circulos.jpg');
Ima_R=Ima(:,:,1);
Ima_R=edge(Ima_R,'canny');
[L, Ne]=bwlabel(Ima_R);
figure;
imshow(L)
disp(Ne)

%Propiedades

clear, clc
Ima=imread('circulos.jpg');
Ima_R=Ima(:,:,1);
Ima_R=edge(Ima_R,'canny');
[L, Ne]=bwlabel(Ima_R);
propiedad=regionprops(L,'BoundingBox');
