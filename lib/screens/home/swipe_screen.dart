import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';

import '../../models/plan_model.dart';
import '../../services/plan_service.dart';
import '../../utils/app_theme.dart';
import '../../widgets/plan_card.dart';

class SwipeScreen extends StatefulWidget {
  const SwipeScreen({super.key});

  @override
  State<SwipeScreen> createState() => _SwipeScreenState();
}

class _SwipeScreenState extends State<SwipeScreen> {
  final CardSwiperController _controller = CardSwiperController();
  final PlanService _planService = PlanService();
  List<PlanModel> _plans = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadPlans();
  }

  void _loadPlans() {
    setState(() {
      _isLoading = true;
    });
    
    _planService.getSwipePlans().listen(
      (plans) {
        if (mounted) {
          setState(() {
            _plans = plans;
            _isLoading = false;
          });
        }
      },
      onError: (error) {
        print('Error loading plans: $error');
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error loading plans. Please check Firestore permissions.'),
              backgroundColor: Colors.red,
              action: SnackBarAction(
                label: 'Retry',
                textColor: Colors.white,
                onPressed: _loadPlans,
              ),
            ),
          );
        }
      },
    );
  }

  bool _onSwipe(int previousIndex, int? currentIndex, CardSwiperDirection direction) {
    // Safety check
    if (previousIndex >= _plans.length || previousIndex < 0) {
      return false;
    }
    
    if (direction == CardSwiperDirection.right) {
      // Like the plan
      final plan = _plans[previousIndex];
      _planService.likePlan(plan.id).then((success) {
        if (success && mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('You\'re interested in "${plan.title}"! 🎉'),
              backgroundColor: Colors.green,
              duration: const Duration(seconds: 2),
            ),
          );
        }
      });
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Planning On Hai'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadPlans,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _plans.isEmpty
              ? _buildEmptyState()
              : Column(
                  children: [
                    // Header
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        'Swipe right to join plans! 👉',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ),
                    // Card Swiper
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: _plans.isNotEmpty ? CardSwiper(
                          controller: _controller,
                          cardsCount: _plans.length,
                          onSwipe: _onSwipe,
                          numberOfCardsDisplayed: _plans.length >= 2 ? 2 : 1,
                          cardBuilder: (context, index, horizontalThresholdPercentage, verticalThresholdPercentage) {
                            if (index >= _plans.length) {
                              return const SizedBox.shrink();
                            }
                            return PlanCard(plan: _plans[index]);
                          },
                        ) : const SizedBox.shrink(),
                      ),
                    ),
                    // Action Buttons
                    if (_plans.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.all(24),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            // Pass Button
                            FloatingActionButton(
                              heroTag: 'pass',
                              onPressed: () {
                                if (_plans.isNotEmpty) {
                                  _controller.swipeLeft();
                                }
                              },
                              backgroundColor: Colors.grey.shade300,
                              child: const Icon(Icons.close, color: Colors.grey),
                            ),
                            // Like Button
                            FloatingActionButton(
                              heroTag: 'like',
                              onPressed: () {
                                if (_plans.isNotEmpty) {
                                  _controller.swipeRight();
                                }
                              },
                              backgroundColor: AppTheme.primaryColor,
                              child: const Icon(Icons.favorite, color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Fun empty state illustration
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(30),
            ),
            child: const Center(
              child: Text(
                '🎯',
                style: TextStyle(fontSize: 60),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'All caught up!',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: AppTheme.textPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'No more plans to swipe through.\nCheck back later for fresh ideas! ✨',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: AppTheme.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          ElevatedButton.icon(
            onPressed: _loadPlans,
            icon: const Icon(Icons.refresh),
            label: const Text('Refresh Plans'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
          ),
        ],
      ),
    );
  }
}