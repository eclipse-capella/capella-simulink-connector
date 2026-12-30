function test_connector_import(mlcoreFile)
% Test the installed template and import shortcut with a functional chain.
projectRoot = tempname;
template = which('Capella_Simulink_Connector.sltx');
assert(~isempty(template), 'Installed project template not found');
project = Simulink.createFromTemplate(template, 'Name', 'ConnectorImportTest', ...
    'Folder', projectRoot);
projectRoot = project.RootFolder;
copyfile(mlcoreFile, fullfile(projectRoot, 'capellaData', 'MyProject21.mlcore'));

ImportCapellaElements();

model = fullfile(projectRoot, 'models', 'LA', 'LA_FunctionalChain_1.slx');
functionModel = fullfile(projectRoot, 'models', 'LA', 'LA_LogicalFunction_1.slx');
dictionary = fullfile(projectRoot, 'data', 'LA', 'LA_LogicalFunction_1.sldd');
assert(isfile(model), 'Imported functional chain model is missing');
assert(isfile(functionModel), 'Imported function model is missing');
assert(isfile(dictionary), 'Imported function dictionary is missing');

load_system(model);
reference = get_param('LA_FunctionalChain_1/Reference_to_LogicalFunction_1', 'ModelFile');
[~, referenceName, referenceExtension] = fileparts(reference);
assert(strcmp(referenceName, 'LA_LogicalFunction_1') && ...
    (isempty(referenceExtension) || strcmp(referenceExtension, '.slx')), ...
    'Unexpected function model reference: %s', reference);
fprintf('Import test passed: %s\n', projectRoot);
end
