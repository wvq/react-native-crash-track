import { useEffect, useState } from 'react';
import {
  View,
  StyleSheet,
  Button,
  ScrollView,
  Text,
  Modal,
  Pressable,
} from 'react-native';

import {
  deleteCrashReports,
  enableCrashTrack,
  getCrashReports,
  triggerCustomException,
} from 'react-native-crash-track';
import { SafeAreaProvider, SafeAreaView } from 'react-native-safe-area-context';

export default function App() {
  const [reports, setReports] = useState<any[]>([]);
  const [report, setReport] = useState<any>(null);

  const refresh = async () => {
    const _reports = await getCrashReports();
    setReports(_reports);
  };

  useEffect(() => {
    enableCrashTrack().then(() => {
      refresh();
    });
  }, []);

  return (
    <SafeAreaProvider>
      <SafeAreaView style={{ flex: 1, backgroundColor: 'white' }}>
        <View style={{ padding: 16 }}>
          <Text>total reports: {reports.length}</Text>
        </View>
        <ScrollView style={{ flex: 1 }}>
          {reports.map((report) => (
            <View key={report.id} style={styles.row}>
              <Text key={report.id}>reportId: {report.id}</Text>
              <View style={{ marginLeft: 'auto' }}></View>
              <Button
                title="detail"
                onPress={() => {
                  setReport(report);
                }}
              ></Button>
              <Button
                title="delete"
                onPress={async () => {
                  deleteCrashReports([report.id]);
                  refresh();
                }}
              />
            </View>
          ))}
        </ScrollView>
        <View>
          <Button
            title="trigger exception"
            onPress={() => {
              triggerCustomException();
            }}
          />
        </View>
      </SafeAreaView>
      {report != null && (
        <Modal
          animationType="fade"
          transparent={true}
          visible={report != null}
          onRequestClose={() => setReport(null)}
        >
          <Pressable style={{ flex: 1 }} onPress={() => setReport(null)}>
            <View style={styles.modal}>
              <Pressable style={styles.modalContent}>
                <Text style={{ alignSelf: 'center' }}>
                  reportId: {report.id}
                </Text>
                {/* 使用ScrollView包裹长文本，实现滚动 */}
                <ScrollView
                  style={styles.detail}
                  showsVerticalScrollIndicator={true} // 显示垂直滚动条
                >
                  <Text>{JSON.stringify(report).slice(0, 5000)}</Text>
                </ScrollView>
              </Pressable>
            </View>
          </Pressable>
        </Modal>
      )}
    </SafeAreaProvider>
  );
}

const styles = StyleSheet.create({
  row: {
    flexDirection: 'row',
    alignItems: 'center',
    padding: 16,
  },

  modal: {
    flex: 1,
    justifyContent: 'center',
    alignItems: 'center',
    backgroundColor: 'rgba(0, 0, 0, 0.5)',
  },

  detail: {
    height: 500,
    width: '80%',
  },

  modalContent: {
    height: 500,
    backgroundColor: 'white',
    borderRadius: 16,
    padding: 16,
    gap: 12,
  },
});
