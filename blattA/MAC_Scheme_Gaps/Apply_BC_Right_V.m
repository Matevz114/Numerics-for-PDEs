function [ M,F ] = Apply_BC_Right_V( M,F,u_0,BC,nx,ny,h)

k = (nx+1)*ny+nx+nx*(1:ny-1);
u_0_discrete = u_0([(h*nx-h/2)*ones(ny-1,1),h*(1:ny-1)']);

I = speye(size(M));
if strcmp(BC,'Neumann') || strcmp(BC, 'N')
   M(k,:) = M(k,:) - 1/h^2*I(k,:);
   F(k) = F(k)+ 1/h*u_0_discrete;
elseif strcmp(BC,'Dirichlet')|| strcmp(BC,'D')
   M(k,:) = M(k,:) + 1/h^2*I(k,:);
   F(k) = F(k)+ 2/h^2*u_0_discrete;
else
    error('BC has to be (N)eumann or (D)irichlet')
end
    



end