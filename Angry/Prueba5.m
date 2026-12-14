global vid x t y filtrada1 binarizada j x1 gris imagen;
x=0;
j=0;

while (x==0)

foto=getsnapshot(vid);
foto=ycbcr2rgb(foto);
axes(handles.axes1);
imshow(foto);

gris=rgb2gray(foto);
axes(handles.axes2);
imshow(gris);

imagen=~im2bw(gris,j);
% imagen=~im2bw(gris,0.6);
axes(handles.axes3);
imshow(imagen);

% filtrada1 = bwareaopen (imagen,t);
filtrada1 = bwareaopen (imagen,200);
%axes(handles.axes4);
%imshow(filtrada1);

binarizada=~filtrada1;
axes(handles.axes4);
imshow(binarizada);

% imagenx=filtrada1;
% imagen2=strel('disk',255);
% imagenx=imclose(imagenx,imagen2);
% imshow(imagenx);

pause(0.05);

% [L Ne]=bwlabel(imagenx);
% propied=regionprops(L,'Extrema');
% hold on
% viscircles([propied(1).Extrema(8) propied(1).Extrema(16)], 10);
% hold off
% hold on
% rectangle('Position',[100 200 200 100)],'EdgeColor','g','LineWidth',2);
% hold off

[L Ne]=bwlabel(binarizada);
propied=regionprops(L,'BoundingBox');

if(Ne==0)
else
    hold on
    axes(handles.axes5);
    for n=1:size(propied,1)
        viscircles([propied(n).BoundingBox(1) propied(n).BoundingBox(2)], 10);
    end
    hold off
end