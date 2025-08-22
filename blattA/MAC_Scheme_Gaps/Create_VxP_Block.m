function [ UxP ] = Create_VxP_Block( nx,ny,h )

%         1   0   0   0 
%         0   1   0   0 
% B    =  0   0   1   0   nx 
%         0   0   0   1 
%               nx
%       
%
%         B  0  0  0  0
%        -B  B  0  0  0
% UxP  =  0 -B  B  0  0   ny +1
%         0  0 -B  B  0
%         0  0  0 -B  B
%         0  0  0  0 -B
%               ny

B = 1/h*speye(nx);
UxP =  kron(spdiags([-ones(ny+1,1),ones(ny+1,1)],[-1 0],ny+1,ny),B);
end