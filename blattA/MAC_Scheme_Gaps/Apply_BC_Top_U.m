function [ M,F ] = Apply_BC_Top_U( M,F,u_0,BC,nx,ny,h)

k = (nx+1)*(ny-1) + (2:nx); % Lexicografic indices of the considered nodes
u_0_discrete = u_0([h*(1:nx-1)', ny*h*ones(nx-1,1)]); % Values of u_0 in the considered nodes

I = speye(size(M));
if strcmp(BC,'Neumann') || strcmp(BC, 'N')
   M(k,:) = M(k,:) - 1/h^2*I(k,:);
   F(k) = F(k)+ 1/h*u_0_discrete;
elseif strcmp(BC,'Dirichlet')|| strcmp(BC,'D')
   M(k,:) = M(k,:) + (1/h^2) * I(k,:);
   F(k) = F(k) + (2/h^2) * u_0_discrete;
else
    error('BC has to be (N)eumann or (D)irichlet')
end