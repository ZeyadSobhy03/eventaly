import 'package:eventaly/core/resources/assets_manger/assets_manger.dart';
import 'package:eventaly/core/resources/color_manger/color_manger.dart';
import 'package:eventaly/core/resources/routes/routes_manger.dart';
import 'package:material_ui/material_ui.dart';
import 'package:eventaly/presentation/onboarding_screen/onboardingPageModel.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardingScreen extends StatefulWidget {
  OnboardingScreen({super.key, required this.pages, required this.onDone});

  final List<OnboardingPageModel> pages;
  final VoidCallback onDone;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late PageController _controller;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _controller = PageController();
  }

  void _goToNextPage() {
    if (_currentPage < widget.pages.length - 1) {
      _controller.animateToPage(
        _currentPage + 1,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      widget.onDone();
    }
  }

  void _goToPreviousPage() {
    if (_currentPage > 0) {
      _controller.animateToPage(
        _currentPage - 1,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Image.asset(
            ImageAssets.upperLogo,
            width: 140,
            height: MediaQuery.of(context).size.height * 0.2,
          ),

          Expanded(
            child: PageView.builder(
              itemCount: widget.pages.length,
              controller: _controller,
              onPageChanged: (currentPage) {
                setState(() {
                  _currentPage = currentPage;
                });
              },
              itemBuilder: (context, index) {
                final page = widget.pages[index];
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(page.bodyImage, height: 250),
                    const SizedBox(height: 20),
                    Text(
                      page.title,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: Text(
                        page.description,
                        style: Theme.of(context).textTheme.bodySmall,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                widget.pages.length,
                (index) => AnimatedContainer(
                  duration: Duration(milliseconds: 300),
                  width: _currentPage == index ? 12 : 8,
                  height: 8,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color:
                        _currentPage == index
                            ? ColorMangers.blue
                            : ColorMangers.black,
                  ),
                ),
              ),
            ),
          ),

          Padding(
            padding:  REdgeInsets.symmetric(horizontal: 16.0, vertical: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (_currentPage > 0)
                  IconButton(
                    onPressed: _goToPreviousPage,
                    icon: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: ColorMangers.blue, width: 1),
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: ColorMangers.blue, width: 1),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Icon(
                          Icons.arrow_back,
                          color: ColorMangers.blue,
                          size: 30,
                        ),
                      ),
                    ),
                  )
                else
                  const SizedBox(width: 48),
                IconButton(
                  onPressed: _goToNextPage,
                  icon: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(color: ColorMangers.blue, width: 1.w),
                    ),
                    child: Icon(
                      Icons.arrow_forward,

                      color: ColorMangers.blue,
                      size: 30.w,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
