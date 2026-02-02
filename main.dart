import 'package:flutter/material.dart';

void main() {
  runApp(const GmailCloneApp());
}

class GmailCloneApp extends StatelessWidget {
  const GmailCloneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gmail',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFFD93025),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFD93025),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const GmailHomePage(),
    );
  }
}

class GmailHomePage extends StatefulWidget {
  const GmailHomePage({super.key});

  @override
  State<GmailHomePage> createState() => _GmailHomePageState();
}

class _GmailHomePageState extends State<GmailHomePage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final Set<int> _selectedEmails = {};
  bool _isSelectionMode = false;

  final List<EmailItem> _emails = [
    EmailItem(
      sender: 'Google',
      subject: 'Security alert',
      preview: 'A new device signed in to your Google Account',
      time: '10:30 AM',
      isStarred: true,
      isImportant: true,
      hasAttachment: false,
      color: Colors.red,
    ),
    EmailItem(
      sender: 'Medium Daily Digest',
      subject: 'Your daily reading list',
      preview: 'Here are today\'s top stories based on your interests...',
      time: '9:15 AM',
      isStarred: false,
      isImportant: false,
      hasAttachment: false,
      color: Colors.green,
    ),
    EmailItem(
      sender: 'GitHub',
      subject: '[Repository] New pull request',
      preview: 'John Doe opened a new pull request #423 in your repository',
      time: 'Yesterday',
      isStarred: false,
      isImportant: true,
      hasAttachment: true,
      color: Colors.purple,
    ),
    EmailItem(
      sender: 'LinkedIn',
      subject: 'You appeared in 12 searches this week',
      preview: 'See who\'s viewed your profile and grow your network',
      time: 'Yesterday',
      isStarred: false,
      isImportant: false,
      hasAttachment: false,
      color: Colors.blue,
    ),
    EmailItem(
      sender: 'Netflix',
      subject: 'New releases this week',
      preview: 'Check out what\'s new on Netflix this week including...',
      time: 'Feb 1',
      isStarred: true,
      isImportant: false,
      hasAttachment: false,
      color: Colors.red,
    ),
    EmailItem(
      sender: 'Amazon',
      subject: 'Your order has been shipped',
      preview: 'Your package is on the way. Track your shipment here.',
      time: 'Feb 1',
      isStarred: false,
      isImportant: false,
      hasAttachment: false,
      color: Colors.orange,
    ),
    EmailItem(
      sender: 'Slack',
      subject: 'Daily digest for #general',
      preview: '15 new messages in channels you follow',
      time: 'Jan 31',
      isStarred: false,
      isImportant: false,
      hasAttachment: false,
      color: Colors.purple,
    ),
  ];

  void _toggleEmailSelection(int index) {
    setState(() {
      if (_selectedEmails.contains(index)) {
        _selectedEmails.remove(index);
        if (_selectedEmails.isEmpty) {
          _isSelectionMode = false;
        }
      } else {
        _selectedEmails.add(index);
        _isSelectionMode = true;
      }
    });
  }

  void _clearSelection() {
    setState(() {
      _selectedEmails.clear();
      _isSelectionMode = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.white,
      drawer: const GmailDrawer(),
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(),
            Expanded(
              child: ListView.builder(
                itemCount: _emails.length,
                itemBuilder: (context, index) {
                  return EmailListItem(
                    email: _emails[index],
                    isSelected: _selectedEmails.contains(index),
                    isSelectionMode: _isSelectionMode,
                    onTap: () {
                      if (_isSelectionMode) {
                        _toggleEmailSelection(index);
                      } else {
                        // Open email detail
                      }
                    },
                    onLongPress: () => _toggleEmailSelection(index),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Open compose screen
        },
        backgroundColor: const Color(0xFFC2E7FF),
        elevation: 4,
        icon: const Icon(Icons.edit_outlined, color: Color(0xFF001D35), size: 20),
        label: const Text(
          'Compose',
          style: TextStyle(
            color: Color(0xFF001D35),
            fontWeight: FontWeight.w500,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    if (_isSelectionMode) {
      return Container(
        height: 56,
        color: const Color(0xFFF8F9FA),
        child: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.close),
              onPressed: _clearSelection,
            ),
            Text(
              '${_selectedEmails.length}',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
            const Spacer(),
            IconButton(
              icon: const Icon(Icons.archive_outlined),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.mark_email_unread_outlined),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.more_vert),
              onPressed: () {},
            ),
          ],
        ),
      );
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F3F4),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.menu, color: Color(0xFF5F6368)),
            onPressed: () {
              _scaffoldKey.currentState?.openDrawer();
            },
          ),
          const Expanded(
            child: Text(
              'Search in mail',
              style: TextStyle(
                fontSize: 16,
                color: Color(0xFF5F6368),
              ),
            ),
          ),
          CircleAvatar(
            radius: 16,
            backgroundColor: Colors.blue,
            child: const Text(
              'M',
              style: TextStyle(color: Colors.white, fontSize: 14),
            ),
          ),
          const SizedBox(width: 12),
        ],
      ),
    );
  }
}

class EmailItem {
  final String sender;
  final String subject;
  final String preview;
  final String time;
  final bool isStarred;
  final bool isImportant;
  final bool hasAttachment;
  final Color color;

  EmailItem({
    required this.sender,
    required this.subject,
    required this.preview,
    required this.time,
    required this.isStarred,
    required this.isImportant,
    required this.hasAttachment,
    required this.color,
  });
}

class EmailListItem extends StatelessWidget {
  final EmailItem email;
  final bool isSelected;
  final bool isSelectionMode;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  const EmailListItem({
    super.key,
    required this.email,
    required this.isSelected,
    required this.isSelectionMode,
    required this.onTap,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFE8F0FE) : Colors.white,
          border: const Border(
            bottom: BorderSide(color: Color(0xFFE0E0E0), width: 0.5),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isSelectionMode)
              Padding(
                padding: const EdgeInsets.only(right: 16, top: 4),
                child: Icon(
                  isSelected
                      ? Icons.check_circle
                      : Icons.radio_button_unchecked,
                  color: isSelected
                      ? const Color(0xFF1A73E8)
                      : const Color(0xFF5F6368),
                  size: 24,
                ),
              )
            else
              Padding(
                padding: const EdgeInsets.only(right: 16, top: 4),
                child: CircleAvatar(
                  radius: 20,
                  backgroundColor: email.color.withOpacity(0.2),
                  child: Text(
                    email.sender[0].toUpperCase(),
                    style: TextStyle(
                      color: email.color,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          email.sender,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF202124),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (email.hasAttachment)
                        const Padding(
                          padding: EdgeInsets.only(left: 4),
                          child: Icon(
                            Icons.attach_file,
                            size: 14,
                            color: Color(0xFF5F6368),
                          ),
                        ),
                      const SizedBox(width: 8),
                      Text(
                        email.time,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF5F6368),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      if (email.isImportant)
                        const Padding(
                          padding: EdgeInsets.only(right: 4),
                          child: Icon(
                            Icons.label_important,
                            size: 16,
                            color: Color(0xFFF9AB00),
                          ),
                        ),
                      Expanded(
                        child: Text(
                          email.subject,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFF202124),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    email.preview,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF5F6368),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 8, top: 4),
              child: Icon(
                email.isStarred ? Icons.star : Icons.star_border_outlined,
                color: email.isStarred
                    ? const Color(0xFFF9AB00)
                    : const Color(0xFF5F6368),
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class GmailDrawer extends StatelessWidget {
  const GmailDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Image.asset(
              'assets/gmail_logo.png',
              height: 24,
              alignment: Alignment.centerLeft,
              errorBuilder: (context, error, stackTrace) {
                return const Text(
                  'Gmail',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF5F6368),
                  ),
                );
              },
            ),
          ),
          const DrawerItem(
            icon: Icons.inbox,
            label: 'Primary',
            count: 7,
            isSelected: true,
          ),
          const DrawerItem(
            icon: Icons.people_outline,
            label: 'Social',
            count: 3,
            isSelected: false,
          ),
          const DrawerItem(
            icon: Icons.local_offer_outlined,
            label: 'Promotions',
            count: 12,
            isSelected: false,
          ),
          const Divider(),
          const DrawerItem(
            icon: Icons.star_outline,
            label: 'Starred',
            isSelected: false,
          ),
          const DrawerItem(
            icon: Icons.access_time,
            label: 'Snoozed',
            isSelected: false,
          ),
          const DrawerItem(
            icon: Icons.label_important_outline,
            label: 'Important',
            isSelected: false,
          ),
          const DrawerItem(
            icon: Icons.send_outlined,
            label: 'Sent',
            isSelected: false,
          ),
          const DrawerItem(
            icon: Icons.schedule_send_outlined,
            label: 'Scheduled',
            isSelected: false,
          ),
          const DrawerItem(
            icon: Icons.drafts_outlined,
            label: 'Drafts',
            count: 2,
            isSelected: false,
          ),
          const DrawerItem(
            icon: Icons.mail_outline,
            label: 'All mail',
            isSelected: false,
          ),
          const DrawerItem(
            icon: Icons.report_outlined,
            label: 'Spam',
            isSelected: false,
          ),
          const DrawerItem(
            icon: Icons.delete_outline,
            label: 'Trash',
            isSelected: false,
          ),
          const Divider(),
          const DrawerItem(
            icon: Icons.settings_outlined,
            label: 'Settings',
            isSelected: false,
          ),
          const DrawerItem(
            icon: Icons.help_outline,
            label: 'Help & feedback',
            isSelected: false,
          ),
        ],
      ),
    );
  }
}

class DrawerItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final int? count;
  final bool isSelected;

  const DrawerItem({
    super.key,
    required this.icon,
    required this.label,
    this.count,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFFFCE8E6) : Colors.transparent,
        borderRadius: BorderRadius.circular(24),
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: isSelected ? const Color(0xFFD93025) : const Color(0xFF5F6368),
          size: 20,
        ),
        title: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
            color: isSelected ? const Color(0xFFD93025) : const Color(0xFF202124),
          ),
        ),
        trailing: count != null
            ? Text(
                count.toString(),
                style: TextStyle(
                  fontSize: 13,
                  color: isSelected
                      ? const Color(0xFFD93025)
                      : const Color(0xFF5F6368),
                  fontWeight: FontWeight.w500,
                ),
              )
            : null,
        dense: true,
        visualDensity: VisualDensity.compact,
      ),
    );
  }
}