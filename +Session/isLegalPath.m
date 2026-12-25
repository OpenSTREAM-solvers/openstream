function pathIsLegal = isLegalPath(pathname)
%ISLEGALPATH Checks if the given pathname is valid on the current operating system
%
% This function attempts to convert the input pathname to a Java Path object.
% If the conversion succeeds, the path is considered legal and the function returns true.
% If an exception is thrown during conversion, the path is considered illegal and the function returns false.
%
% Input:
%
% - pathname — String representing the file or folder path to validate
%
% Output:
%
% - bool     — Logical true if the path is valid, false otherwise

pathIsLegal = false;

if ~(ischar(pathname) || isstring(pathname))
    return
end

pathname = string(pathname);

if strlength(pathname) == 0 || contains(pathname, char(0))
    return
end

if usejava('jvm')
    try
        java.io.File(pathname).toPath;
        pathIsLegal = true;
    catch
    end
    return
else
    if ispc
        % Allow only a drive-letter colon, if present.
        idx = strfind(pathname, ":");
        if ~isempty(idx)
            if ~(isscalar(idx) && idx == 2 && isletter(extractBefore(pathname, 2)))
                return
            end
        end

        invalidChars = ["<", ">", """", "|", "?", "*"];
        pathparts = split(pathname, filesep);

        for k = 1:numel(pathparts)
            pathpart = pathparts(k);
            if pathpart == ""
                continue
            end
            if any(contains(pathpart, invalidChars)) || endsWith(pathpart, " ") || endsWith(pathpart, ".")
                return
            end
        end
    end
end

pathIsLegal = true;


end