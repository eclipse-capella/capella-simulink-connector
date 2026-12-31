import hashlib
from pathlib import Path
import xml.etree.ElementTree as ET
from zipfile import ZipFile

root = Path('matlab/toolbox')
expected = list((root / 'java_lib').glob('*.jar'))
assert len(expected) == 5, f'Expected five JARs, found {expected}'
with ZipFile(root / 'release/Capella-Simulink-Connector.mltbx') as archive:
    packaged = [name for name in archive.namelist() if name.startswith('fsroot/java_lib/') and name.endswith('.jar')]
    assert set(packaged) == {f'fsroot/java_lib/{jar.name}' for jar in expected}, packaged
    config = ET.fromstring(archive.read('metadata/configuration.xml'))
    matlab_paths = {node.text.replace('\\', '/').strip('/') if node.text else ''
                    for node in config.iter() if node.tag.endswith('matlabPath')}
    assert {'', 'lib', 'logo', 'templates'} <= matlab_paths, f'Missing MATLAB paths: {matlab_paths}'
    print('MATLAB paths:', sorted(matlab_paths))
    paths = {node.text.replace('\\', '/').lstrip('/') for node in config.iter() if node.tag.endswith('javaClassPath') and node.text}
    assert paths == {f'java_lib/{jar.name}' for jar in expected}, paths
    for jar in expected:
        content = archive.read(f'fsroot/java_lib/{jar.name}')
        assert content == jar.read_bytes(), f'Contents differ: {jar.name}'
        print(f'{jar.name}: {hashlib.sha256(content).hexdigest()}')
    for path in ('+CapSLBridge/import.m', 'lib/CapellaElements.slx',
                 'templates/Capella_Simulink_Connector.sltx', 'html/GettingStarted.html'):
        assert archive.read(f'fsroot/{path}') == (root / path).read_bytes(), path
