class ServiceOption {
  final String id;
  final String name;

  const ServiceOption({required this.id, required this.name});

  static const options = <ServiceOption>[
    ServiceOption(id: '1', name: 'Kiểm tra tổng quát'),
    ServiceOption(id: '2', name: 'Dịch vụ 2'),
    ServiceOption(id: '3', name: 'Dịch vụ 3'),
  ];
}
