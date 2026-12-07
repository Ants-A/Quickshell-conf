import pathlib
import re
import subprocess
import unittest

ROOT = pathlib.Path(__file__).resolve().parents[1]


class StatusCapsuleIntegration(unittest.TestCase):
    def test_bar_has_rightmost_status_capsule_and_shared_history(self):
        bar = (ROOT / 'Bar/Bar.qml').read_text()
        shell = (ROOT / 'shell.qml').read_text()
        self.assertIn('StatusCapsule {', bar)
        self.assertGreater(bar.index('StatusCapsule {'), bar.index('//System clock'))
        self.assertIn('notServer: notserver', shell)
        self.assertIn('implicitHeight: 52 * uiScale', shell)


    def test_control_center_bluetooth_off_uses_crossed_icon(self):
        bluetooth = (ROOT / 'CenterControl/Bluetooth.qml').read_text()
        self.assertIn('text: "\\uF294"', bluetooth)
        self.assertIn('visible: !root.btEnabled', bluetooth)
        self.assertIn('rotation: -45', bluetooth)

    def test_wifi_signal_glyph_thresholds(self):
        network = (ROOT / 'NetworkStatus.qml').read_text()
        match = re.search(r'readonly property string wifiIcon: \{(.*?)\n  \}', network, re.S)
        self.assertIsNotNone(match)
        assert match is not None
        body = match.group(1)
        script = '''
          function icon(wifiConnected, signal) { BODY
          }
          const cases = [[false, 100, 0xF092E], [true, 0, 0xF092F],
            [true, 19, 0xF092F], [true, 20, 0xF091F], [true, 39, 0xF091F],
            [true, 40, 0xF0922], [true, 60, 0xF0925], [true, 80, 0xF0928]];
          for (const [connected, signal, expected] of cases)
            if (icon(connected, signal).codePointAt(0) !== expected) process.exit(1);
        '''.replace('BODY', body)
        subprocess.run(['node', '-e', script], check=True)

    def test_capsule_uses_shared_state_and_reactive_history(self):
        capsule = (ROOT / 'Bar/StatusCapsule.qml').read_text()
        shell = (ROOT / 'shell.qml').read_text()
        self.assertIn('kind: "ethernet"', capsule)
        self.assertIn('visible: root.networkStatus.wired', capsule)
        self.assertIn('visible: !root.networkStatus.wired', capsule)
        self.assertIn('text: root.networkStatus.wifiIcon', capsule)
        self.assertIn('color: root.networkStatus.connected ? Colors.primary', capsule)
        self.assertLess(capsule.index('root.notServer.history.count > 0'), capsule.index('kind: "ethernet"'))
        self.assertIn('width: 18 * root.uiScale', capsule)
        self.assertIn('bluetoothEnabled && Bluetooth.devices.values.some', capsule)
        self.assertIn('root.bluetoothConnected ? Colors.primary : Qt.darker(Colors.primary, 2.0)', capsule)
        self.assertIn('kind: "bluetooth"', capsule)
        self.assertIn('active: root.bluetoothEnabled', capsule)
        self.assertIn('root.notServer.history.count > 0 ? Colors.primary : Qt.darker(Colors.primary, 2.0)', capsule)
        self.assertEqual(shell.count('networkStatus: networkService'), 2)


if __name__ == '__main__':
    unittest.main()
