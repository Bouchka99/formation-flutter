import 'package:flutter/material.dart';
import 'package:profile_resume/widgets/info_row.dart';

class ExpandableInfoSection extends StatefulWidget {
  const ExpandableInfoSection({super.key});

  @override
  State<ExpandableInfoSection> createState() => _ExpandableInfoSectionState();
}

class _ExpandableInfoSectionState extends State<ExpandableInfoSection> {

  bool isExtraInfoExpanded = false;

  @override
  Widget build(BuildContext context) {

    print("Call build method from ExpandableInfoSection");
    return _SectionCard(
      backgroundColor: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // HEADER CLIQUABLE
          InkWell(
            onTap: () {
              print("on tap extra info");

              setState((){
                isExtraInfoExpanded = !isExtraInfoExpanded;
              });
              print(isExtraInfoExpanded);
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
                Icon(
                  isExtraInfoExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                ),
              ],
            ),
          ),

          // CONTENU CONDITIONNEL

          if(isExtraInfoExpanded == true)...[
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
          ]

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
