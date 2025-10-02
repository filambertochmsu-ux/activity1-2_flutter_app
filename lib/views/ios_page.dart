import 'package:flutter/cupertino.dart';

class IOSPage extends StatelessWidget {
  const IOSPage({Key? key}) : super(key: key);

  void _showIOSDialog(BuildContext context) {
    showCupertinoDialog(
      context: context,
      builder: (BuildContext ctx) {
        return CupertinoAlertDialog(
          title: const Text("Hello iOS!"),
          content: const Text("This is a Cupertino-styled alert dialog."),
          actions: [
            CupertinoDialogAction(
              isDefaultAction: true,
              onPressed: () {
                Navigator.of(ctx).pop();
              },
              child: const Text("OK"),
            ),
            CupertinoDialogAction(
              isDestructiveAction: true,
              onPressed: () {
                Navigator.of(ctx).pop();
              },
              child: const Text("Cancel"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text("iOS Styled Page"),
      ),
      child: SafeArea(
        child: Center(
          // centers everything on screen
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "This is a Cupertino Page",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 30),
              CupertinoButton.filled(
                child: const Text("Show iOS Alert"),
                onPressed: () => _showIOSDialog(context),
              ),
              const SizedBox(height: 30),
              const CupertinoActivityIndicator(radius: 16),
            ],
          ),
        ),
      ),
    );
  }
}
