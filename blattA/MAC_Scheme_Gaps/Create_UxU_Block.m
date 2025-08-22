function [ UxU ] = Create_UxU_Block( nx,ny,h )
%% Assembly of the first equality in Matrixform
% 1/h^2 * (4u_(i,j)-u_(i-1,j)-u_(i+1,j)-u_(i,j-1)-u_(i,j+1)) + 1/h * ...
%   ... (p_(i,j)-p_(i-1,j)) = f_1(x_(i,j))
Ix = eye(nx+1);
Iy = eye(ny);

Tx = 2 * eye(nx+1) - diag(ones(nx, 1),1)- diag(ones(nx, 1),-1);
Ty = 2 * eye(ny) - diag(ones(ny - 1, 1),1)- diag(ones(ny - 1, 1),-1);


UxU = (kron(Iy,Tx) + kron(Ty, Ix)) / h^2;
end