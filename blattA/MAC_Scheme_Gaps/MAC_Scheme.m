%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                Marker and Cell for the STOKES equations                 %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
% This script assembles on a rectangular grid with a uniform mesh a MAC 
% discretization for the Stokes equation. The boundary conditions can be
% chosen arbitrarily from Neumann and Dirichlet.
% -------------------------------------------------------------------------
% Parameters:
% grid size in x and y direction: hx = hy = h
% length in  x and y direction: lx and ly
% number of grid blocks in x and y direction: nx and ny
% number of grid blocks in x and y direction from which arrows for the flow
% are drawn: nviewx and nviewy
% activate scaling for these arrows: display_factor 
% plot grid with velocity- and pressure-nodes: show_grid
% plot boundary with colours fitting the Boundary conditions: show_boundary
% -------------------------------------------------------------------------
% Boundary conditions on the respective edge:
% 'D' for Dirichtlet
% 'N' for Neumann
% Calling of edges (self-explanatory):
% e.g.: BC_u_left = 'D' or 'N'
% corresponding BC function:
% e.g.: u_0_left = @(x) ...  (anonymous function)
% -------------------------------------------------------------------------
% right hand side (rhs):
% rhs for x and y direction: f_1 and f_2
% -------------------------------------------------------------------------
%
%
% by Börge Strümpfel, Jakob Wagner and Konstantin Riedl
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
clear;
close all;

%MESH DATA:
lx = 8;
ly = 4;

h = 1/8; % We assume an uniform grid, use 2^(-...) if diamond-obstacle is activated

nviewx = 20; % shoud be smaller than lx/h
nviewy = 20; % shoud be smaller than ly/h
display_factor = 1;

show_grid = 1;
show_boundary = 1;

%Optionally activate an obstacle:
% obstacle = 0 -> no obstacle
% obstacle = 1 -> diamond shaped obstacle in the center of the channel
% obstacle = 2 -> rectangular obstacle at the bottom of the channel with
%                 dimensions (xstart,xend)x(0,yend)
obstacle = 1;

if obstacle ==2
    xstart = 2;
    xend = 8;
    yend = 2;
end

%FORCE TERMS:
%f_1 = @(x,y) 28*pi*pi*sin(4*pi*x-pi/2).*cos(4*pi*y-pi/2);
%f_2 = @(x,y) -36*pi*pi*cos(4*pi*x-pi/2).*sin(4*pi*y-pi/2);
f_1 = @(x,y) 0;
f_2 = @(x,y) 0;

%% BOUNDARY CONDITIONS.
% ATTENTION: BC have to fit together, otherwise no meaningful results can
% be guaranteed.
% E.g.: v_left: hom DBC, u_left: inhom DBC = 1, u,v_top,bottom: hom DBC,
% u,v_right: hom NBC do not fit together.
% Remark: 1+0*x(:,2) is not possible because compatibility condition fails, if rest is homogenous DBC

% LEFT
BC_left = 'D';

%u_0_left = @(x) 0.7*(1-4/ly^2*(ly/2-x(:,2)).^2);
%u_0_left = @(x) 1+0*x(:,2);
u_0_left = @(x) 6*x(:,2).*(ly-x(:,2));

v_0_left = @(x) 0*x(:,2);

% RIGHT
BC_right = 'N';

%u_0_right = @(x) 0.7*(1-4/ly^2*(ly/2-x(:,2)).^2);
u_0_right = @(x) 0*x(:,2);

v_0_right = @(x) 0*x(:,2);

% TOP
BC_top = 'D';

u_0_top = @(x) 0*x(:,2);

%v_0_top = @(x) 1-4/lx^2*(lx/2-x(:,1)).^2;
v_0_top = @(x) 0*x(:,2);

% BOTTOM
BC_bottom = 'D';

u_0_bottom = @(x) 0*x(:,2);

v_0_bottom = @(x) 0*x(:,2);
%v_0_bottom = @(x) 1-4/lx^2*(lx/2-x(:,1)).^2;

%Optional Skript to draw domain with colored boundary corresponding to
%different BC's: blue == Hom. Dir. BC   green == general Dir. BC (hom included)
%                red == general Neum. BC (hom included)
if show_boundary
    figure()
    hold on
    title('Boundary conditions')

    draw_Boundary;
    hold off
end

%% *****************Don't edit below this line*************************
nx = round(lx/h);
ny = round(ly/h);
% Attention: nx and ny are the number of blocks.
% i.e. nx_u = nx+1, ny_u = ny+1

%Check, if grid size h fits the Rectancle:
if nx ~= lx/h || ny ~= ly/h
    error('Choose lx,ly,h such that the number of elements is integer');
end

hviewx = lx/nviewx;
hviewy = ly/nviewy;

nu = 10;
nv = 10;
np = 10;


Generate_Mesh;

%Compute System Matrix M:
UxU = Create_UxU_Block(nx,ny,h);
%figure();spy(UxU);

UxV = Create_UxV_Block(nx,ny,h);

UxP = Create_UxP_Block(nx,ny,h);


VxV = Create_VxV_Block(nx,ny,h);
%figure();spy(VxV);

VxP = Create_VxP_Block(nx,ny,h);

PxP = sparse(np,np);

M = [  UxU , UxV , UxP;
       UxV', VxV , VxP;
       UxP', VxP', PxP];
   
   
%figure();spy(M);

%Apply Forces
F = sparse(nu+nv+np,1);
F(1:nu) = f_1(X_u(:)',Y_u(:)');
F(nu+1:nu+nv) = f_2(X_v(:)',Y_v(:)');

%On Boundary
[M,F] = Apply_BC_Left_U(M,F,u_0_left,BC_left,nx,ny,h);
[M,F] = Apply_BC_Right_U(M,F,u_0_right,BC_right,nx,ny,h);
[M,F] = Apply_BC_Bottom_V(M,F,v_0_bottom,BC_bottom,nx,ny,h);
[M,F] = Apply_BC_Top_V(M,F,v_0_top,BC_top,nx,ny,h);

%Inside Boundary
[M,F] = Apply_BC_Left_V(M,F,v_0_left,BC_left,nx,ny,h);
[M,F] = Apply_BC_Right_V(M,F,v_0_right,BC_right,nx,ny,h);
[M,F] = Apply_BC_Bottom_U(M,F,u_0_bottom,BC_bottom,nx,ny,h);
[M,F] = Apply_BC_Top_U(M,F,u_0_top,BC_top,nx,ny,h);

[M,F] = Fix_P(M,F,nx,ny,h);

%% Obstacle
% In this section we give you the possibility to activate two special
% obstacles: a diamond in the middle of the channel or a rectangle sitting
% at the bottom of the channel.
% Of coure the shape can be generalised to a circle or anything else, but
% then the code would be much more complex, since in the special case the
% particular shape of the obstacle was used.


if obstacle == 1 % diamond

    [ M,F ] = Apply_BC_Diamond_obstacle(M,F,nx,ny,h);
    
elseif obstacle == 2 % rectangle
    
    [ M,F ] = Apply_BC_Rect_obstacle(M,F,nx,ny,h,xstart,xend,yend);
end


%%

%figure();spy(M);

% Solving with backslash operator
u_sol = M\F;

% reordering
U = reshape(u_sol(1:nu),nx+1,ny)';
V = reshape(u_sol(nu+1:nu+nv),nx,ny+1)';
P = reshape(u_sol(nu+nv+1:end),nx,ny)';

%% Plotting routines

% Velocity u
figure();
surfc(X_u,Y_u,U)
title('velocity u (in x - direction)')

% Velocity v
figure()
surfc(X_v,Y_v,V)
title('velocity v (in y - direction)')

% Pressure p
figure()
surfc(X_p,Y_p,P)
title('pressure p')

% Flow with arrows
    % interpolating with splines to achieve values on the gridpoints of 
    % [XView,YView]
figure();
title('flow')
hold on
pu = interp2(X_u,Y_u,full(U),XView,YView,'spline');
pv = interp2(X_v,Y_v,full(V),XView,YView,'spline');
        
if obstacle ==1
    draw_arrow(2.5,2,1,1,'-k');
    draw_arrow(2.5,2,1,-1,'-k');
    draw_arrow(3.5,1,1,1,'-k');
    draw_arrow(3.5,3,1,-1,'-k');
    
elseif obstacle ==2
    draw_arrow(xstart,0.0,0.0,yend,'-k')
    draw_arrow(xstart,yend,xend-xstart,0.0,'-k')
    draw_arrow(xend,0.0,0.0,yend,'-k')
  
    L = ((XView <= xend) & (XView >= xstart) & (YView <= yend) & (YView >= 0));
    pu(L) = 0; pv(L) = 0;
    
end

quiver(XView,YView,pu,pv,display_factor,'b');

draw_Boundary;
hold off