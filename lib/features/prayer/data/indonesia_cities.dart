class CityPreset {
  final String id;
  final String name;
  final double lat;
  final double lng;
  final String zone; // WIB | WITA | WIT

  const CityPreset(this.id, this.name, this.lat, this.lng, this.zone);
}

const List<CityPreset> indonesiaCities = [
  CityPreset('jakarta', 'Jakarta', -6.2088, 106.8456, 'WIB'),
  CityPreset('bogor', 'Bogor', -6.5971, 106.8060, 'WIB'),
  CityPreset('depok', 'Depok', -6.4025, 106.7942, 'WIB'),
  CityPreset('tangerang', 'Tangerang', -6.1783, 106.6319, 'WIB'),
  CityPreset('bekasi', 'Bekasi', -6.2383, 106.9756, 'WIB'),
  CityPreset('bandung', 'Bandung', -6.9175, 107.6191, 'WIB'),
  CityPreset('cirebon', 'Cirebon', -6.7320, 108.5523, 'WIB'),
  CityPreset('semarang', 'Semarang', -6.9667, 110.4167, 'WIB'),
  CityPreset('yogyakarta', 'Yogyakarta', -7.7956, 110.3695, 'WIB'),
  CityPreset('solo', 'Surakarta (Solo)', -7.5666, 110.8167, 'WIB'),
  CityPreset('surabaya', 'Surabaya', -7.2575, 112.7521, 'WIB'),
  CityPreset('malang', 'Malang', -7.9666, 112.6326, 'WIB'),
  CityPreset('serang', 'Serang', -6.1200, 106.1503, 'WIB'),
  CityPreset('banda_aceh', 'Banda Aceh', 5.5483, 95.3238, 'WIB'),
  CityPreset('medan', 'Medan', 3.5952, 98.6722, 'WIB'),
  CityPreset('padang', 'Padang', -0.9471, 100.4172, 'WIB'),
  CityPreset('pekanbaru', 'Pekanbaru', 0.5071, 101.4478, 'WIB'),
  CityPreset('batam', 'Batam', 1.0456, 104.0305, 'WIB'),
  CityPreset('jambi', 'Jambi', -1.6101, 103.6131, 'WIB'),
  CityPreset('palembang', 'Palembang', -2.9761, 104.7754, 'WIB'),
  CityPreset('bengkulu', 'Bengkulu', -3.8004, 102.2655, 'WIB'),
  CityPreset('bandar_lampung', 'Bandar Lampung', -5.3971, 105.2668, 'WIB'),
  CityPreset('pontianak', 'Pontianak', -0.0263, 109.3425, 'WIB'),
  CityPreset('palangkaraya', 'Palangka Raya', -2.2161, 113.9135, 'WIB'),
  CityPreset('denpasar', 'Denpasar', -8.6705, 115.2126, 'WITA'),
  CityPreset('mataram', 'Mataram', -8.5833, 116.1167, 'WITA'),
  CityPreset('kupang', 'Kupang', -10.1772, 123.6070, 'WITA'),
  CityPreset('banjarmasin', 'Banjarmasin', -3.3186, 114.5944, 'WITA'),
  CityPreset('balikpapan', 'Balikpapan', -1.2379, 116.8529, 'WITA'),
  CityPreset('samarinda', 'Samarinda', -0.5022, 117.1536, 'WITA'),
  CityPreset('makassar', 'Makassar', -5.1477, 119.4327, 'WITA'),
  CityPreset('manado', 'Manado', 1.4748, 124.8421, 'WITA'),
  CityPreset('palu', 'Palu', -0.9003, 119.8779, 'WITA'),
  CityPreset('kendari', 'Kendari', -3.9985, 122.5129, 'WITA'),
  CityPreset('ambon', 'Ambon', -3.6954, 128.1814, 'WIT'),
  CityPreset('ternate', 'Ternate', 0.7893, 127.3750, 'WIT'),
  CityPreset('jayapura', 'Jayapura', -2.5337, 140.7181, 'WIT'),
  CityPreset('sorong', 'Sorong', -0.8762, 131.2558, 'WIT'),
];

CityPreset cityById(String id) =>
    indonesiaCities.firstWhere((c) => c.id == id, orElse: () => indonesiaCities.first);
