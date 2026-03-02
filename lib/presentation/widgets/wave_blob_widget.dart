import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wave_blob/wave_blob.dart';

class WaveBlobWidget extends StatelessWidget {
  const WaveBlobWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 55.w,
        height: 60.h,
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: WaveBlob(
          blobCount: 2,
          scale: 1,
          autoScale: false,
          centerCircle: true,
          overCircle: true,
          circleColors: [
            const Color(0xffe173fc).withOpacity(0.3),
          ],
          colors: [
            const Color(0xffc254ff).withOpacity(0.3),
            const Color(0xff951bc9).withOpacity(0.3),
          ],
          child: const SizedBox.shrink(),
        ),
      ),
    );
  }
}
