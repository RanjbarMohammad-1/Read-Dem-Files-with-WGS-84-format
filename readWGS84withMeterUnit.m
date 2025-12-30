
% WGS 1984 (World Geodetic System 1984) is a global geodetic standard.
% the following code read map with WGS 1984 standard
% LengthUnit: "meter"

clear all;
close all;
clc

[Z, R] = readgeoraster('E:\RJ\Folder\DEM file\doctorDemFile.tif');
info = georasterinfo('E:\RJ\Folder\DEM file\doctorDemFile.tif');
info.CoordinateReferenceSystem



Z = double(Z);
for i = 1:size(Z,1)
    for j = 1:size(Z,2)
        if Z(i,j) < 0
            Z(i,j) =1800;
        end
    end
end





% Define the projected CRS
utm39 = projcrs(32639);



% Get projected CRS from the raster
utmCRS = R.ProjectedCRS;

% Get UTM world limits
xLimits = R.XWorldLimits;   % Easting (meters)
yLimits = R.YWorldLimits;   % Northing (meters)

% Corner coordinates (Easting, Northing)
x = [xLimits(1) xLimits(2) xLimits(2) xLimits(1)];
y = [yLimits(1) yLimits(1) yLimits(2) yLimits(2)];

% Convert to latitude and longitude
[lat, lon] = projinv(utmCRS, x, y);

% Print latitude and longitude area
fprintf('Latitude  range : %.6f  to  %.6f\n', min(lat), max(lat));
fprintf('Longitude range: %.6f  to  %.6f\n', min(lon), max(lon));


% Create coordinate grids (projected coordinates, meters)
[xGrid, yGrid] = worldGrid(R);

% 3D surface plot
figure
surf(xGrid,yGrid,Z,'EdgeColor','none')
colormap('jet')
colorbar


% Improve visualization
shading interp
view(3)
axis tight
axis equal



% Labels
xlabel('Easting (m)')
ylabel ('Northing (m)')
zlabel('Elabation (m)')
title ('3D WGS 1984 UTM ZONE 39N')





