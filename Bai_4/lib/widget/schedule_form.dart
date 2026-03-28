import 'package:flutter/material.dart';

import '../models/appointment.dart';
import '../models/service_option.dart';
import '../utils/date_time_utils.dart';

class AppointmentForm extends StatefulWidget {
  const AppointmentForm({super.key});

  @override
  State<AppointmentForm> createState() => _AppointmentFormState();
}

class _AppointmentFormState extends State<AppointmentForm> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _timeController = TextEditingController();

  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  ServiceOption _selectedService = ServiceOption.options.first;
  String? _submissionMessage;

  @override
  void dispose() {
    _dateController.dispose();
    _timeController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final result = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? now,
      firstDate: DateTime(2000),
      lastDate: DateTime(now.year + 2, now.month, now.day),
      builder: (context, child) {
        return Theme(
          data: Theme.of(
            context,
          ).copyWith(colorScheme: ColorScheme.light(primary: Colors.teal)),
          child: child!,
        );
      },
    );

    if (result == null) return;

    setState(() {
      _selectedDate = result;
      _dateController.text = formatDate(result);
      _submissionMessage = null;
    });
  }

  Future<void> _pickTime() async {
    final result = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(
            context,
          ).copyWith(colorScheme: ColorScheme.light(primary: Colors.teal)),
          child: child!,
        );
      },
    );

    if (result == null) return;

    setState(() {
      _selectedTime = result;
      _timeController.text = result.format(context);
      _submissionMessage = null;
    });
  }

  void _submitForm() {
    final valid = _formKey.currentState?.validate() ?? false;
    if (!valid) return;

    final appointment = Appointment(
      date: _selectedDate!,
      time: _selectedTime!,
      service: _selectedService,
    );

    setState(() {
      _submissionMessage =
          'Đã đặt lịch: ${appointment.service.name} vào ${formatDate(appointment.date)} lúc ${appointment.time.format(context)}';
    });
  }

  String? _validateDate(String? value) {
    if (_selectedDate == null) {
      return 'Vui lòng chọn ngày';
    }
    if (isPastDate(_selectedDate!)) {
      return 'Ngày không hợp lệ (trong quá khứ)';
    }
    return null;
  }

  String? _validateTime(String? value) {
    if (_selectedTime == null) {
      return 'Vui lòng chọn giờ';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Chọn ngày',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          TextFormField(
            controller: _dateController,
            readOnly: true,
            decoration: InputDecoration(
              hintText: 'Select Date',
              suffixIcon: const Icon(Icons.calendar_month),
            ),
            onTap: _pickDate,
            validator: _validateDate,
          ),
          const SizedBox(height: 20),
          const Text(
            'Chọn giờ',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          TextFormField(
            controller: _timeController,
            readOnly: true,
            decoration: InputDecoration(
              hintText: 'Chọn giờ',
              suffixIcon: const Icon(Icons.access_time),
            ),
            onTap: _pickTime,
            validator: _validateTime,
          ),
          const SizedBox(height: 20),
          const Text(
            'Chọn dịch vụ',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<ServiceOption>(
            initialValue: _selectedService,
            items: ServiceOption.options
                .map(
                  (service) => DropdownMenuItem(
                    value: service,
                    child: Text(service.name),
                  ),
                )
                .toList(),
            onChanged: (value) {
              if (value == null) return;
              setState(() {
                _selectedService = value;
                _submissionMessage = null;
              });
            },
            decoration: const InputDecoration(
              contentPadding: EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 14,
              ),
            ),
          ),
          const SizedBox(height: 28),
          ElevatedButton(
            onPressed: _submitForm,
            child: const Text('Xác nhận Đặt lịch'),
          ),
          if (_submissionMessage != null) ...[
            const SizedBox(height: 18),
            Text(
              _submissionMessage!,
              style: const TextStyle(
                color: Colors.teal,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
