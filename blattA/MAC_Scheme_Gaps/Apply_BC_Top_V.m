function [ M,F ] = Apply_BC_Top_V( M,F,u_0,BC,nx,ny,h)

k = (nx+1)*ny + ny*nx+ (1:nx);
u_0_discrete = u_0([h/2+h*(1:nx)',ny*h*ones(nx,1)]);

I = speye(size(M));
if strcmp(BC,'Neumann') || strcmp(BC, 'N')
   M(k,:) = I(k,:)-I(k-nx,:);
   F(k) = h*u_0_discrete;
elseif strcmp(BC,'Dirichlet')|| strcmp(BC,'D')
   M(k,:) = I(k,:);
   F(k) = u_0_discrete;
else
    error('BC has to be (N)eumann or (D)irichlet')
end
    



end