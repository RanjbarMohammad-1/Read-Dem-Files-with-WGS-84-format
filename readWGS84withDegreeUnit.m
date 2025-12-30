
% WGS 1984 (World Geodetic System 1984) is a global geodetic standard.
% the following code read map with WGS 1984 standard
% AngleUnit: "degree

clear all;
close all;
clc

[Z, R] = readgeoraster('E:\RJ\Folder\DEM file\Iran_DEM_30s\Iran_DEM_30s.tif');
info = georasterinfo('E:\RJ\Folder\DEM file\Iran_DEM_30s\Iran_DEM_30s.tif');
info.CoordinateReferenceSystem

%[Z, R] = readgeoraster('C:\Users\EMP\Downloads\mask.tif');


Z = double(Z);
for i = 1:size(Z,1)
 for j = 1:size(Z,2)
     if Z(i,j) < 0
         Z(i,j) =0;
     end
 end
end

% Create latitude/longitude grid
lon = linspace(R.LongitudeLimits(1), R.LongitudeLimits(2), R.RasterSize(2));
lat = linspace(R.LatitudeLimits(2), R.LatitudeLimits(1), R.RasterSize(1));
[LON, LAT] = meshgrid(lon, lat);

% Exaggerate elevation to make mountains visible
% Plot in 3D
% surf(LON, LAT, Z_exaggerated, Z);
surf(LON, LAT, Z, Z);

shading interp;
colormap('jet');
colorbar;


title('3D Terrain with Height Exaggeration');
xlabel('Longitude');
ylabel('Latitude');
zlabel('Elevation (m)');

% Improve realism
axis tight;
view(45, 60);             % Adjust camera angle
camlight headlight;       % Add light from camera
lighting phong;           % Smooth lighting effect
