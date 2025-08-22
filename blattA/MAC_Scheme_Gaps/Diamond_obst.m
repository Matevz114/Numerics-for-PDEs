%% Obstacle
% (not constructed to change only vertices)
function [listeinnenu, listerandu, listeinnenv,listerandv, listeinnenp, listerandp] = Diamond_obst(nx,ny,h)

% Ecken: [2.5,2][4.5,2][3.5,1][3.5,3]

%          1   2   3   4
Ecken1 = [2.5,3.5,4.5,3.5;
            2,  1,  2,  3];
Ecken2 = [2.5-h/4,   3.5,4.5+h/4,    3.5;
                2, 1-h/4,      2,  3+h/4];
Ecken3 = [2.5-3*h/4,   3.5,4.5+3*h/4,    3.5;
                  2, 1-3*h/4,      2,  3+3*h/4];

%                    a  b  c  d 
Normalenvektoren = [ 1 -1 -1  1
                     1  1 -1 -1];
                

listerandu = [];
listeinnenu = [];
listerandv = [];
listeinnenv = [];
listerandp = [];
listeinnenp = [];

for i = 1:(nx+1)*(ny+1)
    % u Werte im Hindernis
    [punkt1,punkt2] = xandyvalues(i,h,nx,ny,'u');
    punkt = [punkt1;punkt2];
    l1 = dot(punkt*[1,1,1,1]-Ecken1, Normalenvektoren);
    l2 = dot(punkt*[1,1,1,1]-Ecken3, Normalenvektoren);
    if prod(l1 > 0) == 1
        listeinnenu = horzcat(listeinnenu,i);
    elseif prod(l1 > 0) == 0
        if prod(l2 > 0) == 1
            listerandu = horzcat(listerandu,i);
        end
    end
    % v Werte im Hindernis
    [punkt1,punkt2] = xandyvalues(i,h,nx,ny,'v');
    punkt = [punkt1;punkt2];
    l1 = dot(punkt*[1,1,1,1]-Ecken1, Normalenvektoren);
    l2 = dot(punkt*[1,1,1,1]-Ecken3, Normalenvektoren);
    if prod(l1 > 0) == 1
        listeinnenv = horzcat(listeinnenv,i-floor(i/nx));
    elseif prod(l1 > 0) == 0
        if prod(l2 > 0) == 1
            listerandv = horzcat(listerandv,i-floor(i/nx));
        end
    end
    % p Werte im Hindernis
    [punkt1,punkt2] = xandyvalues(i,h,nx,ny,'p');
    punkt = [punkt1;punkt2];
    l1 = dot(punkt*[1,1,1,1]-Ecken1, Normalenvektoren);
    l2 = dot(punkt*[1,1,1,1]-Ecken3, Normalenvektoren);
    if prod(l1 > 0) == 1
        listeinnenp = horzcat(listeinnenp,i-floor(i/nx));
    elseif prod(l1 > 0) == 0
        if prod(l2 > 0) == 1
            listerandp = horzcat(listerandp,i-floor(i/nx));
        end
    end
end
listeinnenu;
listerandu;
listeinnenv;
listerandv;
listeinnenp;
listerandp;

end