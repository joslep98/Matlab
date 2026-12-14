function varargout = DibujoHuella(varargin)
% DIBUJOHUELLA MATLAB code for DibujoHuella.fig
%      DIBUJOHUELLA, by itself, creates a new DIBUJOHUELLA or raises the existing
%      singleton*.
%
%      H = DIBUJOHUELLA returns the handle to a new DIBUJOHUELLA or the handle to
%      the existing singleton*.
%
%      DIBUJOHUELLA('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in DIBUJOHUELLA.M with the given input arguments.
%
%      DIBUJOHUELLA('Property','Value',...) creates a new DIBUJOHUELLA or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before DibujoHuella_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to DibujoHuella_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help DibujoHuella

% Last Modified by GUIDE v2.5 24-May-2022 00:07:04

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @DibujoHuella_OpeningFcn, ...
                   'gui_OutputFcn',  @DibujoHuella_OutputFcn, ...
                   'gui_LayoutFcn',  [] , ...
                   'gui_Callback',   []);
if nargin && ischar(varargin{1})
    gui_State.gui_Callback = str2func(varargin{1});
end

if nargout
    [varargout{1:nargout}] = gui_mainfcn(gui_State, varargin{:});
else
    gui_mainfcn(gui_State, varargin{:});
end
% End initialization code - DO NOT EDIT


% --- Executes just before DibujoHuella is made visible.
function DibujoHuella_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to DibujoHuella (see VARARGIN)

% Choose default command line output for DibujoHuella
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);
global x;
x=0

% UIWAIT makes DibujoHuella wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = DibujoHuella_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;


% --- Executes on button press in pushbutton1.
function pushbutton1_Callback(hObject, eventdata, handles)
global vid x t x1;
%vid = videoinput('winvideo', 2, 'RGB24_640x480');
vid = videoinput('winvideo', 1, 'YUY2_640x360');
src = getselectedsource(vid);
vid.FramesPerTrigger = 1;
preview(vid);
t=50;
%x1=imread("Test1.jpeg");


% --- Executes on button press in pushbutton2.
function pushbutton2_Callback(hObject, eventdata, handles)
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
end


% --- Executes on button press in pushbutton3.
function pushbutton3_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global x;
x=1


% --- Executes on slider movement.
function slider1_Callback(hObject, eventdata, handles)
global y t imagen filtrada1;
handles.slider1=get(hObject,'Value');
t=handles.slider1;
t=int16(t)
t=double(t)
set(handles.text2,'String',t);
filtrada1 = bwareaopen (imagen,t);
axes(handles.axes4);
imshow(filtrada1);

% --- Executes during object creation, after setting all properties.
function slider1_CreateFcn(hObject, eventdata, handles)
% hObject    handle to slider1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: slider controls usually have a light gray background.
if isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor',[.9 .9 .9]);
end


% --- Executes on slider movement.
function slider2_Callback(hObject, eventdata, handles)
global j gris imagen;
handles.slider2=get(hObject,'Value');
j=handles.slider2
set(handles.text3,'String',j);
imagen=~im2bw(gris,j);
axes(handles.axes3);
imshow(imagen);

function slider2_CreateFcn(hObject, eventdata, handles)


if isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor',[.9 .9 .9]);
end
