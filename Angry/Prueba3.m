clear, clc
Ima=imread('angryb2.jpg');
Ima_gray=rgb2gray(Ima);
BW1=edge(Ima_gray,'sobel');
BW2=edge(Ima_gray,'canny');
figure;
imshowpair(BW1,BW2,'montage')
title('Filtro sobel y canny')