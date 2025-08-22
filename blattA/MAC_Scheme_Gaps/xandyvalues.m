function [x,y] = xandyvalues(nummer,h,nx,ny,identifyer)
%% x and y values
% This function returns the spacial location of a node in the triple
% corresponding to its representation of the u or v velocity or the
% pressure p, if the number of its lexicographic enumeration is inserted.

     s = floor((nummer-1)/(nx+1))+1;
     t = nummer-((s-1)*(nx+1));
     if(identifyer == 'p')
         x = -h/2 + h*t;
         y = -h/2 + h*s;
     elseif(identifyer == 'u')
         x = -h + h*t;
         y = -h/2 + h*s;  
     elseif(identifyer == 'v')
         x = -h/2 + h*t;
         y = -h + h*s;        
     else
         print('Error')
     end

end