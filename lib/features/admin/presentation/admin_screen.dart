import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:naam_jap_sathi/shared/constants/app_constants.dart';
import 'package:naam_jap_sathi/shared/constants/app_theme.dart';
import 'package:naam_jap_sathi/shared/utils/app_localizations.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AdminScreen extends ConsumerWidget {
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final currentUser = FirebaseAuth.instance.currentUser;

    if (currentUser == null) {
      return Scaffold(
        appBar: AppBar(
          title: Text(l10n.admin),
          backgroundColor: AppTheme.saffron,
          foregroundColor: AppTheme.cream,
        ),
        body: Center(child: Text(l10n.pleaseLogin)),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.admin),
        backgroundColor: AppTheme.saffron,
        foregroundColor: AppTheme.cream,
      ),
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('groups')
            .doc(currentUser.phoneNumber)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: AppTheme.saffron));
          }
          if (!snapshot.hasData || !snapshot.data!.exists) {
            return Center(
              child: Text(
                l10n.noGroupFound,
                style: GoogleFonts.poppins(color: AppTheme.grey),
              ),
            );
          }

          final groupData = snapshot.data!.data() as Map<String, dynamic>;
          final isAdmin = groupData['admin'] == currentUser.phoneNumber;
          final pendingMembers = List<String>.from(groupData['pending_members'] ?? []);
          final allowedMembers = List<String>.from(groupData['allowed_members'] ?? []);

          if (!isAdmin) {
            return Center(
              child: Text(
                l10n.notAdmin,
                style: GoogleFonts.poppins(color: AppTheme.grey),
              ),
            );
          }

          return ListView(
            padding: const EdgeInsets.all(16.0),
            children: [
              // Pending approvals
              if (pendingMembers.isNotEmpty) ...[
                Text(
                  l10n.pendingApprovals,
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.deepMaroon,
                  ),
                ),
                const SizedBox(height: 12),
                ...pendingMembers.map((phone) => _PendingMemberCard(
                      phone: phone,
                      onApprove: () => _approveMember(currentUser.phoneNumber!, phone),
                      onReject: () => _rejectMember(currentUser.phoneNumber!, phone),
                    )),
                const SizedBox(height: 24),
              ],

              // Group members
              Text(
                l10n.groupMembers,
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.deepMaroon,
                ),
              ),
              const SizedBox(height: 12),
              ...allowedMembers.map((phone) => _MemberListTile(phone: phone)),
              if (allowedMembers.isEmpty)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32.0),
                    child: Text(
                      l10n.noMembers,
                      style: GoogleFonts.poppins(color: AppTheme.grey),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: l10n.home),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: l10n.group),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: l10n.history),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: l10n.settings),
        ],
        currentIndex: 1,
        selectedItemColor: AppTheme.saffron,
        unselectedItemColor: AppTheme.deepMaroon,
        onTap: (index) {
          switch (index) {
            case 0: Navigator.pushNamed(context, AppConstants.routeHome); break;
            case 1: Navigator.pushNamed(context, AppConstants.routeGroup); break;
            case 2: Navigator.pushNamed(context, AppConstants.routeHistory); break;
            case 3: Navigator.pushNamed(context, AppConstants.routeSettings); break;
          }
        },
      ),
    );
  }

  Future<void> _approveMember(String groupId, String phone) async {
    await FirebaseFirestore.instance.collection('groups').doc(groupId).update({
      'allowed_members': FieldValue.arrayUnion([phone]),
      'pending_members': FieldValue.arrayRemove([phone]),
    });
  }

  Future<void> _rejectMember(String groupId, String phone) async {
    await FirebaseFirestore.instance.collection('groups').doc(groupId).update({
      'pending_members': FieldValue.arrayRemove([phone]),
    });
  }
}

class _PendingMemberCard extends StatelessWidget {
  final String phone;
  final VoidCallback onApprove;
  final VoidCallback onReject;

  const _PendingMemberCard({
    required this.phone,
    required this.onApprove,
    required this.onReject,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              phone,
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppTheme.deepMaroon,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: onApprove,
                    icon: const Icon(Icons.check, size: 20),
                    label: Text('Approve'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.saffron,
                      foregroundColor: AppTheme.cream,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onReject,
                    icon: const Icon(Icons.close, size: 20),
                    label: Text('Reject'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppTheme.saffron,
                      side: BorderSide(color: AppTheme.saffron),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MemberListTile extends StatelessWidget {
  final String phone;

  const _MemberListTile({required this.phone});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppTheme.saffron,
          child: Text(
            phone.substring(phone.length - 2),
            style: GoogleFonts.poppins(
              color: AppTheme.cream,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        title: Text(
          phone,
          style: GoogleFonts.poppins(
            color: AppTheme.deepMaroon,
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: Text(
          'Member',
          style: GoogleFonts.poppins(
            color: AppTheme.grey,
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}