import 'package:flutter/material.dart';
import 'package:profile_resume/controllers/extra_info_controller.dart';
import 'package:profile_resume/widgets/info_row.dart';
import 'package:get/get.dart';

class ExpandableInfoSectionWithObx extends StatelessWidget {
   ExpandableInfoSectionWithObx({super.key});

  final extraInfoController = Get.put(ExtraInfoController());


  @override
  Widget build(BuildContext context) {

    print("Call build method from ExpandableInfoSectionWithObx");
    return _SectionCard(
      backgroundColor: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // HEADER CLIQUABLE
          InkWell(
            onTap: () {
              print("on tap extra info");
              extraInfoController.toggle();
              print(extraInfoController.isExtraInfoExpanded);
              // initialement isExtraInfoExpanded = false
              // Si on tape elle sera true

              // if (true) => false
              // else => true
            },
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Informations supplémentaires',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF111827),
                    ),
                  ),
                ),
                Obx((){
                  print("Call Obx method from ExpandableInfoSectionWithObx 1 **");
                  return Icon(
                    extraInfoController.isExtraInfoExpanded.value ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                  );
                })

              ],
            ),
          ),

          // CONTENU CONDITIONNEL

          Obx((){
            print("Call Obx method from ExpandableInfoSectionWithObx 2 **");
            if(extraInfoController.isExtraInfoExpanded.value){
              return Column(
                children: [
                  SizedBox(height: 12),
                  InfoRow(
                    icon: Icons.cake_outlined,
                    label: 'Date de naissance',
                    value: '22 Novembre 1999',
                  ),
                  InfoRow(
                    icon: Icons.location_on_outlined,
                    label: 'Adresse',
                    value: 'Route Gremda, Sfax, Tunisie',
                  ),
                  InfoRow(
                    icon: Icons.flag_outlined,
                    label: 'Nationalité',
                    value: 'Tunisienne',
                  ),
                ],
              );
            }
            else{
              return SizedBox();
            }
          })

        ],
      ),
    );
  }

}


class _SectionCard extends StatelessWidget {
  final Color backgroundColor;
  final Widget child;


  const _SectionCard({required this.backgroundColor, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      margin: EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 16,
                offset: Offset(0,8)

            )
          ]
      ),
      child: child,
    );
  }
}
