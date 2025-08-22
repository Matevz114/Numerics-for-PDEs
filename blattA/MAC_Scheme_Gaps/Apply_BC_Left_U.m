function [ M,F ] = Apply_BC_Left_U( M,F,u_0,BC,nx,ny,h)

u_0_discrete = u_0(((1:ny) - 0.5)*h); % Values of u_0 in the considered nodes
k = ((1:ny) - 1) * (nx - 1) + 1; % Lexicografic indices of the considered nodes

I = speye(size(M)); % This matrix might be helpful ...

if strcmp(BC,'Neumann') || strcmp(BC, 'N')
   M(k,:) = I(k,:)-I(k+1,:);
   F(k) = h*u_0_discrete;
elseif strcmp(BC,'Dirichlet')|| strcmp(BC,'D')
   M(k,:) = I(k,:);
   F(k) = u_0_discrete;
else
    error('BC has to be (N)eumann or (D)irichlet')
end
    

end

