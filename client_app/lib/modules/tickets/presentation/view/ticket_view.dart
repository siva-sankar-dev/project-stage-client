import 'package:client_app/app/utils/router.dart';
import 'package:client_app/app/widgets/surface.dart';
import 'package:declar_ui/declar_ui.dart';

class TicketView extends StatelessWidget {
  const TicketView({super.key});

  @override
  Widget build(BuildContext context) {
    return Surface(
      appBar: AppBar(
        centerTitle: false,
        title: Text("Tickets"),
        leadingWidth: 56 + DSpacing.medium,
        leading: Padding(
          padding: EdgeInsets.only(left: DSpacing.medium),
          child: MaterialButton(
            padding: EdgeInsets.zero,
            shape: CircleBorder(
              side: BorderSide(color: context.colorScheme.outline),
            ),
            onPressed: () {
              context.popRoute();
            },
            child: const Icon(Icons.chevron_left, size: 28),
          ),
        ),
      ),
      body: Center(child: Text('TicketView')),
    );
  }
}
