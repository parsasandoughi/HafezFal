import 'package:falino/res/colors.dart';
import 'package:falino/res/dimens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class GetFal extends StatelessWidget {
  const GetFal({super.key});

  @override
  Widget build(BuildContext context) {
    // رنگ مورد نظر برای نوار مسیریابی
    const Color navBarColor = Color(0xFFC7DDE5);
    const double navBarHeight = 70.0;

    return Scaffold(
      backgroundColor: AppColors.background,
      bottomNavigationBar: const CustomImageBottomBar(),

      body: SafeArea(
        child: Column(
          children: [
            // ---------- ۱. AppBar سفارشی (ثابت در بالا) ----------
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: ResponsiveMobileUtils.getResponsiveSize(
                  context,
                  16,
                ),
              ),
              height: ResponsiveMobileUtils.getResponsiveSize(context, 48),
              decoration: BoxDecoration(
                color: AppColors.appbar,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.appbar.withOpacity(0.5),
                    blurRadius: ResponsiveMobileUtils.getResponsiveSize(
                      context,
                      8,
                    ),
                    offset: const Offset(0, 3),
                  ),
                ],
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(
                    ResponsiveMobileUtils.getResponsiveSize(context, 8),
                  ),
                  bottomRight: Radius.circular(
                    ResponsiveMobileUtils.getResponsiveSize(context, 8),
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SvgPicture.asset('assets/svg/menu.svg'),
                  Row(
                    children: [
                      SvgPicture.asset('assets/svg/search-normal.svg'),
                      SizedBox(
                        width: ResponsiveMobileUtils.getResponsiveSize(
                          context,
                          8,
                        ),
                      ),
                      SvgPicture.asset('assets/svg/moon.svg'),
                    ],
                  ),
                ],
              ),
            ),

            // ---------- ۲. فضای باقی‌مانده (قابلیت اسکرول و چیدمان محتوای اصلی) ----------
            Expanded(
              child: SingleChildScrollView(
                // برای جلوگیری از خطای Overflow و فعالسازی اسکرول
                padding: EdgeInsets.fromLTRB(
                  ResponsiveMobileUtils.getResponsiveSize(context, 16),
                  ResponsiveMobileUtils.getResponsiveSize(context, 50),
                  ResponsiveMobileUtils.getResponsiveSize(context, 16),
                  ResponsiveMobileUtils.getResponsiveSize(
                    context,
                    50,
                  ), // padding از پایین
                ),
                child: Column(
                  // چینش عمودی: ابتدا کارت، سپس قاب تصویر
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment:
                      CrossAxisAlignment.center, // برای مرکز قرار دادن در افقی
                  mainAxisSize: MainAxisSize
                      .min, // برای اینکه Column فقط به اندازه محتوای خود فضا بگیرد
                  children: [
                    // --- کارت اصلی (با آواتار Positioned) ---
                    Stack(
                      alignment: Alignment.topCenter,
                      children: [
                        // کارت اصلی
                        Container(
                          margin: EdgeInsets.only(
                            top: ResponsiveMobileUtils.getResponsiveSize(
                              context,
                              60,
                            ),
                          ),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppColors.appbar,
                            borderRadius: BorderRadius.circular(
                              ResponsiveMobileUtils.getResponsiveSize(
                                context,
                                8,
                              ),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.appbar.withOpacity(1),
                                blurRadius:
                                    ResponsiveMobileUtils.getResponsiveSize(
                                      context,
                                      8,
                                    ),
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "۱۴۰۳/۰۸/۳۰",
                                    style: TextStyle(
                                      fontSize:
                                          ResponsiveMobileUtils.getResponsiveSize(
                                            context,
                                            24,
                                          ),
                                    ),
                                  ),
                                  Text(
                                    "13:56 PM",
                                    style: TextStyle(
                                      fontSize:
                                          ResponsiveMobileUtils.getResponsiveSize(
                                            context,
                                            24,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 32),
                              Text(
                                "پنج‌شنبه",
                                style: TextStyle(
                                  fontFamily: 'typokar',
                                  fontSize:
                                      ResponsiveMobileUtils.getResponsiveSize(
                                        context,
                                        24,
                                      ),
                                  fontWeight: FontWeight.normal,
                                  color: Colors.black,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                "خوش آمدید",
                                style: TextStyle(
                                  fontSize:
                                      ResponsiveMobileUtils.getResponsiveSize(
                                        context,
                                        36,
                                      ),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // آواتار دایره‌ای روی کارت
                        Positioned(
                          top: 10,
                          child: CircleAvatar(
                            radius: 60,
                            backgroundColor: AppColors.appbar,
                            child: Image.asset("assets/png/logo.png"),
                          ),
                        ),
                      ],
                    ),

                    // --- فاصله‌دهنده ---
                    SizedBox(
                      height: ResponsiveMobileUtils.getResponsiveSize(
                        context,
                        40,
                      ),
                    ),

                    // --- قاب تصویر (طرح اسلیمی) ---
                    Stack(
                      alignment: Alignment.center,
                      children: <Widget>[
                        // لایه زیرین: طرح حاشیه
                        Image.asset(
                          'assets/png/Vector.png',
                          width: ResponsiveMobileUtils.getResponsiveSize(
                            context,
                            238.28,
                          ),
                          height: ResponsiveMobileUtils.getResponsiveSize(
                            context,
                            238.28,
                          ),
                          fit: BoxFit.contain,
                        ),

                        // لایه رویی: متن
                        const Text(
                          'تفال کنید',
                          style: TextStyle(
                            fontFamily: 'typokar',
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 40), // یا 30، 50 بسته به طرح

                    Directionality(
                      textDirection: TextDirection.rtl,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 24),
                        child: Text(
                          "ای حافظ شیرازی! تو محرم هر رازی!\n"
                          "تو را به خدا و به مخدّرات قسم می‌دهم\n"
                          "که هر چه صلاح و مصلحت می‌بینی\n"
                          "برایم آشکار و آرزوی مرا برآورده سازی",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 20,
                            height: 1.8,
                            fontFamily: 'typokar',
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CustomImageBottomBar extends StatelessWidget {
  const CustomImageBottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 95,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // ---------------- پس‌زمینه PNG ----------------
          Image.asset(
            "assets/png/menu.png", // ← از فایل منو.JPG خودت بساز
            width: double.infinity,
            fit: BoxFit.fill,
          ),

          // ---------------- آیکون‌ها ----------------
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children:  [
                Image.asset("assets/png/book-square.png",width:ResponsiveMobileUtils.getResponsiveSize(context, 32),height: ResponsiveMobileUtils.getResponsiveSize(context, 32),),
                Image.asset("assets/png/setting-2.png",width:ResponsiveMobileUtils.getResponsiveSize(context, 32),height: ResponsiveMobileUtils.getResponsiveSize(context, 32),),
                Image.asset("assets/png/home.png",width:ResponsiveMobileUtils.getResponsiveSize(context, 32),height: ResponsiveMobileUtils.getResponsiveSize(context, 32),),
                Image.asset("assets/png/user.png",width:ResponsiveMobileUtils.getResponsiveSize(context, 32),height: ResponsiveMobileUtils.getResponsiveSize(context, 32),),
                Image.asset("assets/png/book.png",width:ResponsiveMobileUtils.getResponsiveSize(context, 32),height: ResponsiveMobileUtils.getResponsiveSize(context, 32),),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
