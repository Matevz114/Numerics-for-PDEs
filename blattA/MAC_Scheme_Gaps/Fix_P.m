function [ M,F] = Fix_P( M,F,nx,ny,h )
%Fixates the pressure by int p = 0. The integral is calculated by the
%midpoint-rule.


M = [M;h^2*[zeros(1,nx*(ny+1)+ny*(nx+1)),ones(1,nx*ny)]];
F=[F;0];
%M(end,:) = [zeros(1,nx*(ny+1)+ny*(nx+1)+nx*ny-1),1];

end

