function draw_arrow(x,y,u,v,varargin)
%% Draw vector (u,v) starting in (x,y)
% This function draws a line between point (x,y) and (x+u,y+v) with optional plot() arguments like color, linestyle etc. 
    hold on
    norm = 1;
    
    E = [x,y;x+norm*u,y+norm*v];
    
    plot(E(:,1),E(:,2),varargin{:});

end