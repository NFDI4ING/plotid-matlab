function img = plotQR(data, size)
%QR reads a QR code from qrserver (depends on API)
% created by J.Stifter
    arguments
        data {mustBeTextScalar} = 'example';
        size (1,2) {mustBeInteger} = [150, 150];
    end
    
    m = size(1);
    n = size(2);
    
    base_api = 'https://api.qrserver.com/v1/create-qr-code/?size=%dx%d&data=%s';
    request = sprintf(base_api, m, n, data);
    
    options = weboptions;
    options.Timeout = 5;
    
    img = webread(request, options);
    img =logical(img);

end

