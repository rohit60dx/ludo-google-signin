import 'package:flutter/material.dart';
import 'package:ludo_assignment/helper/common_widget.dart';
import 'package:shimmer/shimmer.dart';

class NetworkImageShimmer extends StatelessWidget {
  const NetworkImageShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: SizedBox(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          child: CommonWidget.shimmerTile(MediaQuery.of(context).size.height),
        ));
  }
}
