%SETUPPATHS Add the projects folders to the MATLAB Paths
%   Run this once at the start of the each MATLAB session:
%       setupPaths
%   It works from any current folder, because it builds full paths
%   from its own location.

root_ = fileparts(mfilename('fullpath'));

addpath(fullfile(root_, 'src'), ...
    fullfile(root_, 'config'), ...
    fullfile(root_, 'config', 'scenarios'), ...
    fullfile(root_, 'sim'));

fprintf("Project paths added from:\n %s\n", root_);

clear root_
