import 'package:edu_hub/features/profile/view/widgets/personal_information_form.dart';
import 'package:edu_hub/features/profile/view/widgets/profile_picture_container.dart';
import 'package:flutter/cupertino.dart';

class PersonalInformationPage extends StatelessWidget {
  const PersonalInformationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [ProfilePictureContainer(), PersonalInformationForm()],
    );
  }
}
