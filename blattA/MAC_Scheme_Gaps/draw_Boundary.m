if strcmp(BC_left,'D') || strcmp(BC_left,'Dirichlet')
    BC_style_left = '-g';
else
    BC_style_left = '-r';
end

if strcmp(BC_right,'D') || strcmp(BC_right,'Dirichlet')
    BC_style_right = '-g';
else
    BC_style_right = '-r';
end

if strcmp(BC_top,'D') || strcmp(BC_top,'Dirichlet')
    BC_style_top = '-g';
else
    BC_style_top = '-r';
end

if strcmp(BC_bottom,'D') || strcmp(BC_bottom,'Dirichlet')
    BC_style_bottom = '-g';
else
    BC_style_bottom= '-r';
end


draw_arrow(0.0,0.0,0.0,ly,BC_style_left)
draw_arrow(lx,0.0,0.0,ly,BC_style_right)
draw_arrow(0.0,ly,lx,0.0,BC_style_top)

if obstacle == 2
    draw_arrow(0.0,0.0,xstart,0.0,BC_style_bottom)
    draw_arrow(xend,0.0,lx-xend,0.0,BC_style_bottom)
else
    draw_arrow(0.0,0.0,lx,0.0,BC_style_bottom)
end

if obstacle == 1        
    draw_arrow(2.5,2,1,1,'-b')
    draw_arrow(2.5,2,1,-1,'-b')
    draw_arrow(3.5,1,1,1,'-b')
    draw_arrow(3.5,3,1,-1,'-b')
    
elseif obstacle == 2
    draw_arrow(xstart,0.0,0.0,yend,'-b')
    draw_arrow(xstart,yend,xend-xstart,0.0,'-b')
    draw_arrow(xend,0.0,0.0,yend,'-b')
    
end