function [M,F] = Apply_BC_Rect_obstacle(M,F,nx,ny,h,xstart,xend,yend)
% This function applies the Dirichlet no-slip conditions to a rectangular
% obstacle (xstart,xend)x(0,yend) lying in the considered channel

% indices for u points
u_points_x = xstart/h +1:xend/h+1;
u_points_y = 0:yend/h-1;
u_points = u_points_x'*ones(1,length(u_points_y)) + (nx+1)*ones(length(u_points_x),1)*u_points_y;
u_points = u_points(:);

%indices for v points if v is considered in a separate mesh
v_points_x = xstart/h+1:xend/h;
v_points_y = 0:yend/h;
v_points = v_points_x'*ones(1,length(v_points_y)) + (nx)*ones(length(v_points_x),1)*v_points_y;
v_points = v_points(:);

v_points = v_points + (nx+1)*ny;

%indices for p points if p is considered in a separate mesh
p_points_x = xstart/h+1:xend/h;
p_points_y = 0:yend/h-1;
p_points = p_points_x'*ones(1,length(p_points_y)) + (nx)*ones(length(p_points_x),1)*p_points_y;
p_points = p_points(:);

p_points = p_points + (nx+1)*ny + nx*(ny+1);

I = speye(size(M));

%Treatment of u
M(u_points,:)=1/h^2*I(u_points,:);
%Ghostlayer:
k = u_points_x + (nx+1)*yend/h;
M(k,:) = M(k,:)+1/h^2*I(k,:);
M(k(2:end-1),k(2:end-1)-(nx+1)) = M(k(2:end-1),k(2:end-1)-(nx+1)) - 1/h^2*speye(length(k)-2);
F(u_points) = 0;

%Treatment of v
M(v_points,:)=1/h^2*I(v_points,:);
%Ghostlayer
k_1 = v_points_y*nx+xstart/h +(nx+1)*ny;
k_2 = v_points_y*nx+xend/h+1 +(nx+1)*ny;
k = [k_1,k_2];

M(k,:)           = M(k,:)+1/h^2*I(k,:);
M(k_1 , k_1-1)   = M(k_1,k_1-1) - 1/h^2*speye(length(k_1));
M(k_2 , k_2 + 1) = M(k_2,k_2 + 1) - 1/h^2*speye(length(k_2));

%Treatment of p to get back full rank:
M(p_points,p_points) = speye(length(p_points));

F(v_points)=0;