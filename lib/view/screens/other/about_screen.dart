import 'dart:async';

import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/routes/app_route.dart';
import '../../../core/services/audio/audio_service.dart';
import '../../../core/services/di/locator.dart';
import '../../../core/services/i18n/translations.g.dart';
import '../../../core/tools/constants/store.dart';
import '../../components/backgrounds/pyramid_background.dart';
import '../../components/buttons/icon_action_button.dart';
import '../../components/misc/centered_scrollable.dart';
import '../../components/text/typewriter_text.dart';
import '../../themes/app_colors.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  Future<void> _share(BuildContext context) async {
    unawaited(locator<AudioService>().playClick());
    final t = context.t;
    await SharePlus.instance.share(
      ShareParams(
        text: t.shareAppMsg(value: Store.playStoreUrl),
        subject: t.shareAppTitle,
      ),
    );
  }

  Future<void> _contact(BuildContext context) async {
    unawaited(locator<AudioService>().playClick());
    final uri = Uri(
      scheme: 'mailto',
      path: 'support.netersoft@gmail.com',
      queryParameters: {'subject': '${context.t.appNameAlt} - Feedback'},
    );
    await launchUrl(uri);
  }

  // Google's own guidance is to never gate a manual call-to-action (like this
  // button) behind requestReview(): a user who already hit their per-app
  // review quota gets a silent no-op with no way to tell, which is exactly
  // what happened when this was tried -- isAvailable()/requestReview() both
  // reported success but no dialog ever appeared. requestReview() is meant to
  // be triggered automatically at a good moment (ReviewService, after a beaten
  // quiz record), not from an explicit "Rate us" button -- so this always goes
  // straight to the Play Store listing instead -- opened in the Play Store
  // app (externalApplication), as in_app_review's openStoreListing() did.
  // https://developer.android.com/guide/playcore/in-app-review
  Future<void> _rate() async {
    unawaited(locator<AudioService>().playClick());
    await launchUrl(Uri.parse(Store.playStoreUrl), mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;

    return Scaffold(
      body: PyramidBackground(
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: CenteredScrollable(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image.asset('assets/images/egyptian/khepri.png', width: 75, height: 75, fit: BoxFit.cover),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        t.appNameAlt,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: AppColors.goldenYellow, fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      FutureBuilder<PackageInfo>(
                        future: PackageInfo.fromPlatform(),
                        builder: (context, snapshot) => Text(
                          snapshot.hasData ? 'v${snapshot.data!.version}' : '',
                          style: const TextStyle(color: AppColors.goldenYellow),
                        ),
                      ),
                      Text(t.credits, style: const TextStyle(color: AppColors.goldenYellow)),
                      const SizedBox(height: 12),
                      TypewriterText(
                        text: '${t.about1}\n\n${t.about2}\n\n${t.about3}',
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: AppColors.yellow, fontSize: 13),
                      ),
                      TextButton(
                        key: const ValueKey('about_credits'),
                        onPressed: () {
                          unawaited(locator<AudioService>().playClick());
                          unawaited(const CreditsRoute().push<void>(context));
                        },
                        child: Text(
                          t.sourcesAndCredits,
                          style: const TextStyle(color: AppColors.goldenRod, decoration: TextDecoration.underline),
                        ),
                      ),
                      TextButton(
                        key: const ValueKey('about_privacy'),
                        onPressed: () {
                          unawaited(locator<AudioService>().playClick());
                          unawaited(const PrivacyPolicyRoute().push<void>(context));
                        },
                        child: Text(
                          t.privacyPolicy,
                          style: const TextStyle(color: AppColors.goldenRod, decoration: TextDecoration.underline),
                        ),
                      ),
                      const Divider(color: AppColors.yellow, height: 32),
                      HtmlWidget(
                        t.copyright,
                        textStyle: const TextStyle(color: AppColors.goldenYellow, fontSize: 12),
                        onTapUrl: (url) async {
                          await launchUrl(Uri.parse(url));
                          return true;
                        },
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconActionButton(icon: Icons.email, tooltip: t.toContact, onTap: () => _contact(context)),
                    IconActionButton(icon: Icons.favorite, tooltip: t.rate, onTap: _rate),
                    IconActionButton(icon: Icons.share, tooltip: t.share, onTap: () => _share(context)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
