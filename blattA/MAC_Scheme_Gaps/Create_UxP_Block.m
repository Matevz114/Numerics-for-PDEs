function [ UxP ] = Create_UxP_Block( nx,ny,h )

e = 1/h * ones(nx + 1 , 1);
B = spdiags([-e,e], -1:0, nx+1, nx);
UxP = kron(speye(ny,ny),B);
end

