% Finite difference method to solve the boundary value problem in 2D space:
%
% - u_{xx}(x,y) - u_{yy}(x,y) = f(x,y),    0 < x,y < 1,
%                      u(x,y) = u_D(x,y)   on the boundary.
%
% We use the lexicographic ordering of the grid points.

H = 2.^[-2:-1:-10]';         % Vector of mesh sizes
N = round(1./H) - 1;         % Vector of numbers of interior points

Eh = nan(length(H),1);
Qh = Eh;
Qexa = Eh;
time= Eh;

for k = 1:length(H)          % Loop over number of grid elements
    Nh = N(k); h = H(k);     % number of interior points and mesh size
    [X,Y] = meshgrid(0:h:1); % nodes in [0,1] x [0,1]
    X = X'; Y = Y';

    % finite difference matrix using a 5-point stencil
    e = ones(Nh+2,1);
    Ax = (1 / h) * spdiags([-e,2*e,-e],-1:1,Nh+2,Nh+2);
    Id = (1 / h) * speye(Nh+2,Nh+2);
    A = kron(Id,Ax) + kron(Ax,Id);

    % evaluate the source term f at the nodes
    a = 6/5; b = 6/5; % parameters in the source term
    F = 4*(2*X.*Y-b*X-a*Y)./((X-a).^2 + (Y-b).^2);
    f = F(:); % vectorize

    % evaluate the boundary term at the nodes
    % (note that this is the exact solution)
    UD = -X.*Y.*log((X-a).^2+(Y-b).^2);
    ud = UD(:); % vectorize

    % remove interior nodes
    all_nodes = reshape(1:(Nh+2)*(Nh+2), Nh+2, Nh+2);
    int_nodes = all_nodes(2:end-1,2:end-1);
    ind = int_nodes(:);
    Ah = A(ind,ind);
    fh = f(ind);

    % indices of boundary nodes on the full mesh
    ind_south = 1:Nh+2;
    ind_north = (Nh+1)*(Nh+2)+1:(Nh+2)*(Nh+2);
    ind_west = 1:Nh+2:(Nh+1)*(Nh+2)+1;
    ind_east = Nh+2:Nh+2:(Nh+2)*(Nh+2);

    % indices of interior nodes which are affected by Dirichlet boundary values
    ind_south_local = 1:Nh;
    ind_north_local = (Nh)*(Nh-1)+1:Nh*Nh;
    ind_west_local = 1:Nh:(Nh-1)*Nh+1;
    ind_east_local = Nh:Nh:Nh*Nh;

    % modify righthand-side vector
    %%% TODO: CORRECT fh HERE %%%
    fh(ind_south_local) = fh(ind_south_local) - (1/h^2) * ud(ind_south(2:end-1));
    fh(ind_north_local) = fh(ind_north_local) - (1/h^2) * ud(ind_north(2:end-1));
    fh(ind_west_local)  = fh(ind_west_local)  - (1/h^2) * ud(ind_west(2:end-1));
    fh(ind_east_local)  = fh(ind_east_local)  - (1/h^2) * ud(ind_east(2:end-1));
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    % finite difference solution at the interior nodes
    tic;
    uh = Ah \ fh;
    time(k) = toc;

    % tack on boundary values
    U = UD;
    Uh = reshape(uh,Nh,Nh);
    U(2:end-1,2:end-1) = Uh;
    u = U(:);

    % compute the maximum norm of the error
    %%% TODO: COMPUTE ERROR HERE %%%
    Eh(k) = max(abs(u - ud));
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    % compute output quantity of interest
    ind = find((X==0.5) & (Y==0.75));
    %%% TODO: COMPUTE QOI HERE %%%
    Qh(k) = u(ind);
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    % compute exact output quantity of interest
    %%% TODO: COMPUTE EXACT QOI HERE %%%
    Qexa(k) = ud(ind);
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
end

%%% TODO: COMPUTE P_EST AND Q0 HERE %%%
Q0 = nan(length(H)-2, 1);
p_est = Q0;
for k = 1:length(H)-2
    Q1 = Qh(k);
    Q2 = Qh(k+1);
    Q3 = Qh(k+2);
    p_est(k) = log(abs((Q1 - Q2)/(Q2 - Q3))) / log(2);
    Q0(k) = (2^p_est(k) * Q3 - Q2) / (2^p_est(k) - 1);
end
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% display output a)
format LONGE
disp([ H Eh time])

% display output d)
disp([H(3:end) Q0 p_est abs(Qexa(3:end)-Qh(3:end)) abs(Qexa(3:end)-Q0)])

% plot the finite difference solution
figure
surf(X,Y,U)
set(gca, 'FontSize', 14)
xlabel({'$x$'},'Interpreter','Latex')
ylabel({'$y$'},'Interpreter','Latex')
title({'$u_h(x,y)$'}, 'Interpreter','Latex')
grid on

% plot the exact solution
figure
surf(X,Y,UD)
set(gca, 'FontSize', 14)
xlabel({'$x$'},'Interpreter','Latex')
ylabel({'$y$'},'Interpreter','Latex')
title({'$u(x,y)$'}, 'Interpreter','Latex')
grid on

% plot the error
figure
surf(X,Y,abs(U-UD))
set(gca, 'FontSize', 14)
xlabel({'$x$'},'Interpreter','Latex')
ylabel({'$y$'},'Interpreter','Latex')
title({'Error'}, 'Interpreter','Latex')
grid on
