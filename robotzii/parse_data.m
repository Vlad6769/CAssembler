function [x, y] = parse_data(filename)
    % file input format:
    % n
    % x0 x1 ... xn
    % y0 y1 ... yn
    % TODO 1: Open the file for reading
    f = fopen(filename,'r');
    % TODO 2: Read n, x, y from the file
    n = fgets(f);
    
    x = fgets(f);
    % le fac numere
    x = str2num(x);

    y = fgets(f);
    % le fac numere
    y = str2num(y);
    % TODO 3: Close the file
    fclose(f);
end