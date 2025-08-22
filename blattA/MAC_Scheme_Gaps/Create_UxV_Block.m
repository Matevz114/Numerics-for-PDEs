function [UxV] = Create_UxV_Block(nx,ny,h)
    UxV = sparse((nx+1)*ny, nx*(ny+1));
end
