import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

import '../../../../../constant.dart';
import '../../../core/util/style.dart';

import '../../../app/model/track.dart';
import 'book_rating.dart';
import 'custom_list_view_item.dart';

class BestSellerListViewItem extends StatelessWidget {
  const BestSellerListViewItem({super.key, required this.track});

  final Track track;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      //onTap: () => GoRouter.of(context).push("/BookDetails", extra: book),
      child: SizedBox(
        height: 200,
        child: Row(
          children: [
            Customlistviewitem(imagUrl: track.trackArtWork),
            const SizedBox(width: 30),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width * .5,
                    child: Text(
                      track.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Styles.textStyle20.copyWith(
                        fontFamily: kGtSectraFine,
                      ),
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    track.trackAlbum,
                    style: Styles.textStyle14.copyWith(color: Colors.grey),
                  ),
                  const SizedBox(height: 3),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        track.artist,
                        style: Styles.textStyle16.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      //BookRating(),
                    ],
                  ),
                  BookRating(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
