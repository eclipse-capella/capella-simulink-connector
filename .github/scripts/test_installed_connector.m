assert(usejava('jvm'), 'MATLAB JVM is unavailable');
files = {'CapellaElements.slx', 'sl_customization.m', ...
    'Capella_Simulink_Connector.sltx', 'CapSLBridge.import'};
for i = 1:numel(files)
    location = which(files{i});
    assert(~isempty(location), 'Installed file not found on MATLAB path: %s', files{i});
    assert(isempty(strfind(strrep(location, '\', '/'), '/matlab/toolbox/')), ...
        'File found in source checkout instead of installed add-on: %s', location);
    fprintf('%s: %s\n', files{i}, location);
end
classes = {
    'org.eclipse.emf.common.util.BasicDiagnostic'
    'org.eclipse.emf.ecore.resource.impl.ResourceSetImpl'
    'org.eclipse.emf.ecore.xmi.impl.XMIResourceImpl'
    'org.eclipse.capella.simulink.core.model.mlcore.impl.MLCoreFactoryImpl'
    'org.eclipse.capella.simulink.transformation.launcher.GeneratorLauncher'
};
jars = {
    'org.eclipse.emf.common_'
    'org.eclipse.emf.ecore_'
    'org.eclipse.emf.ecore.xmi_'
    'org.eclipse.capella.simulink.core.model_'
    'org.eclipse.capella.simulink.transformation_'
};
for i = 1:numel(classes)
    instance = javaObject(classes{i});
    classInfo = instance.getClass();
    domain = classInfo.getProtectionDomain();
    codeSource = domain.getCodeSource();
    location = codeSource.getLocation();
    source = char(location.toString());
    assert(~isempty(strfind(source, jars{i})), 'Unexpected source for %s: %s', classes{i}, source);
    assert(isempty(strfind(source, '/matlab/toolbox/java_lib/')), 'Class loaded from the source checkout: %s', source);
    fprintf('%s: %s\n', classes{i}, source);
end
