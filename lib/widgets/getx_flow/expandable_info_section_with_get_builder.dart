import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:profile_resume/controllers/extra_info_controller.dart';
import 'package:profile_resume/widgets/info_row.dart';

class ExpandableInfoSectionForGetBuilder extends StatelessWidget {
  const ExpandableInfoSectionForGetBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: ExtraInfoController(),
      builder: (controller) {
        return _SectionCard(
          background: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER CLIQUABLE
              InkWell(
                onTap: controller.toggleForGetBuilder,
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
                      controller.isExtraInfoExpandedForGetBuilder
                          ? Icons.keyboard_arrow_up
                          : Icons.keyboard_arrow_down,
                    ),
                  ],
                ),
              ),

              // CONTENU CONDITIONNEL
              if (controller.isExtraInfoExpandedForGetBuilder) ...[
                SizedBox(height: 12),
                InfoRow(
                  icon: Icons.cake_outlined,
                  label: 'Date de naissance',
                  value: '22 Novembre 1999',
                ),
                InfoRow(
                  icon: Icons.location_on_outlined,
                  label: 'Adresse',
                  value: 'Route Gremda, Sfax, Tunise',
                ),
                InfoRow(
                  icon: Icons.flag_outlined,
                  label: 'Nationalité',
                  value: 'Tunisenne',
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _SectionCard extends StatelessWidget {
  final Widget child;
  final Color background;

  const _SectionCard({
    required this.child, required this.background,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: child,
    );
  }
}
