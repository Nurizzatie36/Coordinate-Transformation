function DeployFuc
img = imread('Coordinate Transformation.jpg');
figure;
imshow(img);
title ('QR Code Image')
[msg, format] = readBarcode(img);
disp(['Barcode Format : ' char(format)]);
disp (['Detect Text : ' char(msg)]);
end