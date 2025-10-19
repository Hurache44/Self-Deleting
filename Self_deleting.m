
%%%
% --- Self Deleting after execution ---

% this code is programmed to delete itself and the file after
% an specified amount of executions

% Data name: functions

counterFile = fullfile(tempdir,'self_delete_counter.mat');

if isfile(counterFile)
    load(counterFile, 'runCount');
else
    runCount = 0;
end

% Execution counter
runCount = runCount + 1;
fprintf('Execution #%d\n',runCount);
% Saving counter
save(counterFile,'runCount');
% Main program code
disp('Running main code,');
% check if treshold is reached
if runCount >= 10
    fprintf('Run limit reached (%). Deleting script and counter file.\n',runCount);
    % Delete this file
    thisFile = mfilename('fullpath');
    delete([thisFile '.m']);
    % Delete counter file
    delete(counterFile);
else
    fprintf('Remaining executions: %d\n',10-runCount);
end
