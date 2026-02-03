%Joshua Riley
%MATLAB Shape Script 
%Portfolio Project

function PlotPyramid()
    %Asks the user for the filename
    filename = input('Enter the pyramid data filename (with extension): ', 's'); %code to ask for the file name
    
    %makes sure its an actual file 
    if ~isfile(filename)
        error('File not found: %s', filename); %what it posts if it isn't found
    end

    %open the file for reading 
    fid = fopen(filename, 'r');
    if fid == -1
        error('Cannot open file: %s', filename); %if the file can't be opened, post this
    end
    
    %Makes sure to only read the numbers
    %ignores the comments, not neccessary for the graphing component
    tline = fgetl(fid);
    while ischar(tline) && startsWith(tline, '#')
        tline = fgetl(fid);
    end
    
    %the str2double code makes sure its in the right format
    %reads the number of layers
    N = str2double(tline);
    
    %Read coordinates of the peak (xp, yp, zp)
    peakvalues = str2double(strsplit(fgetl(fid))); %all peak values for x,y,z axes
    xp = peakvalues(1); %x-axis peak
    yp = peakvalues(2); %y-axis peak
    zp = peakvalues(3); %z-axis peak
    
    %takes all the x-values that will form the base of the x-axis
    xbase = str2num(fgetl(fid));
    
    %takes all the y-values that will form the base of the y-axis
    ybase = str2num(fgetl(fid));
    
    %no longer need the file, so closes it 
    fclose(fid);
    
    %fractional distance of each layer
    f = (1:N)/N;
    
    %Genarate figure to plot on
    figure;
    
    %plot the base layer using the x and y base values found eariler 
    plot3(xbase, ybase, zeros(size(xbase)), 'LineWidth', 2);
    hold on;
    
    %ploting the other layers
    for i = 1:N-1
        xlayer = xbase + (xp - xbase) * f(i);
        ylayer = ybase + (yp - ybase) * f(i);
        zlayer = zp * f(i);
        plot3(xlayer, ylayer, zlayer * ones(size(xlayer)), 'LineWidth', 2);
    end
    
    %plot the peak 
    plot3(xp, yp, zp, 'ro', 'LineWidth', 2);
    
    %labels for each axis
    xlabel('x'); %x-axis
    ylabel('y'); %y-axis
    zlabel('z'); %z-axis
    
    %Make sure its a 3D model 
    axis vis3d;
    
    %Add a grid 
    grid on;
end