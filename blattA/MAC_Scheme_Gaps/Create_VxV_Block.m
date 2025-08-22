function [ VxV ] = Create_VxV_Block( nx,ny,h )

e = ones(nx+1,1);
A_11 = spdiags([-e, 4.*e, -e], -1:1 ,nx,nx);
A_p1 = kron(speye(ny+1,ny+1),A_11);
A_12 = kron(spdiags([-ones(ny+1,1),-ones(ny+1,1)],[-1 1],ny+1,ny+1),speye(nx,nx));
VxV = 1/h^2 * (A_p1 + A_12);

end

