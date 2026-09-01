import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:memepedia/loading.dart';
import 'package:memepedia/theme.dart';
import 'package:memescraper/memescraper.dart';
import 'package:memescraper/src/entities/Meme.dart';
import 'package:string_validator/string_validator.dart';
import 'package:url_launcher/url_launcher.dart';

class MemeInfo extends StatelessWidget {
  final Future<Meme> meme;
  final MiniMeme miniMeme;

  MemeInfo(this.miniMeme) : meme = MemeScraper.miniMemeToMeme(miniMeme);

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context),
      //     .copyWith(
      //   canvasColor: AppTheme.DarkColor,
      //   iconTheme: IconThemeData(color: AppTheme.BrightColor),
      //   textTheme: TextTheme(
      //     headline2: TextStyle(
      //       color: Color(0xFFF4EDED),
      //     ),
      //   ),
      // ),
      child: Scaffold(
        backgroundColor: AppTheme.DarkColor,
        appBar: AppBar(
          centerTitle: true,
          title: const Text('Memepedia', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
        body: Center(
          child: Padding(
            padding: EdgeInsets.only(left: 14, right: 14),
            child: ListView(
              children: [
                Container(
                  // decoration: BoxDecoration(
                  //   image: DecorationImage(
                  //     image: NetworkImage(miniMeme.image),
                  //     fit: BoxFit.cover,
                  //   ),
                  // ),
                  child: Center(
                    child: Hero(
                      tag: miniMeme.name,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(18),
                        child: Image.network(
                          miniMeme.image,
                          errorBuilder: (_, __, ___) => Container(
                            height: 180,
                            width: double.infinity,
                            color: AppTheme.DarkColor,
                            child: const Icon(Icons.broken_image, color: AppTheme.BrightColor, size: 48),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                if (miniMeme.beautifiedName != null) ...[
                  Center(
                    child: Text(
                      miniMeme.beautifiedName.toString(),
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                ],
                buildMemeInfosFutureBuilder(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  FutureBuilder<Meme> buildMemeInfosFutureBuilder() {
    return FutureBuilder<Meme>(
      future: meme,
      builder: (BuildContext context, AsyncSnapshot<Meme> snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CustomLoading());
        }
        if (snapshot.hasError || snapshot.data == null) {
          return _buildErrorState(context, snapshot.error);
        }
        final data = snapshot.data!;
        // Treat empty meme as error (scraper returned nothing)
        final isEmpty = (data.link == null || data.link == '' || data.link == 'null') &&
            (data.name == null || data.name == '' || data.name == 'null');
        if (isEmpty) {
          return _buildErrorState(context, 'No details found for this meme');
        }
        return Column(
          children: [
            if (data.type != null && data.type.toString().isNotEmpty) ...[
              Center(child: getTypeTags(data.type.toString())),
              const SizedBox(height: 10),
            ],
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 4, right: 4),
                      child: Wrap(
                        direction: Axis.horizontal,
                        alignment: WrapAlignment.center,
                        children: [
                          if (data.year != null)
                            getFlex(const Icon(Icons.date_range_rounded), Text(data.year.toString())),
                          if (data.status != null)
                            getFlex(const Icon(Icons.article_rounded), Text(data.status.toString())),
                          if (data.origin != null)
                            if (isURL(data.origin.toString()))
                              getFlex(
                                const Icon(Icons.system_update_alt_rounded),
                                InkWell(
                                  onTap: () => _launchUrl(context, data.origin.toString()),
                                  child: Text(data.origin.toString(),
                                      style: const TextStyle(color: AppTheme.BrightAccent)),
                                ),
                              )
                            else
                              getFlex(const Icon(Icons.system_update_alt_rounded), Text(data.origin.toString())),
                          if (data.link != null)
                            getFlex(
                              const Icon(Icons.link_rounded),
                              InkWell(
                                onTap: () => _launchUrl(context, data.link.toString()),
                                child: Text(data.link.toString(),
                                    style: const TextStyle(color: AppTheme.BrightAccent)),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  ...getMemeInfos(data),
                ],
              );
        }
      },
    );
  }

  Widget _buildErrorState(BuildContext context, dynamic error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48, color: AppTheme.DarkAccent),
            const SizedBox(height: 12),
            Text('Failed to load meme: $error',
                style: const TextStyle(color: AppTheme.BrightColor), textAlign: TextAlign.center),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(backgroundColor: AppTheme.BrightAccent),
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
              onPressed: () => (context as Element).markNeedsBuild(),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _launchUrl(BuildContext context, String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) return;
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Cannot open $url')));
    }
  }

  List<Widget> getMemeInfos(Meme meme) {
    var list = <Widget>[];
    for (var entry in meme.infos.entries) {
      final val = entry.value?.toString() ?? '';
      if (val.isEmpty || val == 'null') continue;
        list.add(SizedBox(height: 10));
        list.add(
          Center(
            child: Padding(
              padding: EdgeInsets.only(left: 14, right: 14),
              child: Text(
                entry.key,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        );
        list.add(SizedBox(height: 4));
        list.add(Center(
          child: Padding(
              padding: EdgeInsets.only(left: 14, right: 14),
              child: SelectableText(
                val,
                textAlign: TextAlign.justify,
              )),
        ));
      }
    }
    return list;
  }

  Wrap getTypeTags(String types) {
    return Wrap(
        direction: Axis.horizontal,
        alignment: WrapAlignment.center,
        // runSpacing: 6,
        children: types
            .split(",")
            .map((item) => Container(
                margin: EdgeInsets.all(6),
                padding: EdgeInsets.all(6),
                decoration: BoxDecoration(
                    border: Border.all(),
                    color: AppTheme.BrightAccent,
                    borderRadius: BorderRadius.all(Radius.circular(18))),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.label_important_outline),
                    Text(item),
                  ],
                )))
            .toList());
  }

  Container getFlex(Widget w1, Widget w2) {
    return Container(
      margin: EdgeInsets.all(6),
      padding: EdgeInsets.all(6),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [w1, w2],
      ),
    );
  }
}
