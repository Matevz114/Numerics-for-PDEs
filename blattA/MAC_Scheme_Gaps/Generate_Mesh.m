% If no mesh size h is in the workspace, we set a default, so this skript
% is executable:
if exist('h','var') ~= 1
    h = 1;
    hviewx = 1;
    hviewy = 1;
    lx = 8;
    ly = 4;
    show_grid = 1;
    obstacle = 0;
end

[X,Y] = meshgrid(0:h:lx, 0:h:ly);
[XView,YView] = meshgrid(0:hviewx:lx,0:hviewy:ly);
[X_p,Y_p] = meshgrid(h/2:h:lx - h/2, h/2:h:ly-h/2);
[X_u,Y_u] = meshgrid(0:h:lx, h/2:h:ly-h/2);
[X_v,Y_v] = meshgrid(h/2:h:lx-h/2, 0:h:ly);

% Plotting the mesh with the considered nodes
if show_grid
    figure();
    hold on
    title('Mesh with velocity and pressure nodes')
    axis equal
   
    plot(X,Y,'k-',X',Y','k-');
    
    if obstacle == 2 % Deleting the nodes, that are inside the obstacle, from the plot
        L = ((X <= xend) & (X >= xstart) & (Y <= yend) & (Y >= 0));
        L_p = ((X_p <= xend) & (X_p >= xstart) & (Y_p <= yend) & (Y_p >= 0));
        L_u = ((X_u <= xend) & (X_u >= xstart) & (Y_u <= yend) & (Y_u >= 0));
        L_v = ((X_v <= xend) & (X_v >= xstart) & (Y_v <= yend) & (Y_v >= 0));
        
        XX_p = X_p; YY_p = Y_p; XX_p(L_p) = []; YY_p(L_p) = [];
        XX_u = X_u; YY_u = Y_u; XX_u(L_u) = []; YY_u(L_u) = [];
        XX_v = X_v; YY_v = Y_v; XX_v(L_v) = []; YY_v(L_v) = [];
        
    else
        XX_p = X_p; YY_p = Y_p;
        XX_u = X_u; YY_u = Y_u;
        XX_v = X_v; YY_v = Y_v;
    end
        
    plot(XX_p,YY_p,'g +','DisplayName','pressure');
    plot(XX_u,YY_u,'r o','DisplayName','x-velocity');
    plot(XX_v,YY_v,'b o','DisplayName','y-velocity');
    
    if obstacle == 1
        fill([2.5,3.5,4.5,3.5,2.5],[2,1,2,3,2],'-k','facecolor','white');

    elseif obstacle == 2
        fill([xstart,xstart,xend,xend,xstart],[0,yend,yend,0,0],'-k','facecolor','white');

    end
        
    hold off

end