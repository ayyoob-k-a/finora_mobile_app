import 'dart:math';

class FinBotMessageService {
  static final Random _random = Random();

  // Dashboard messages
  static const List<String> dashboardMessages = [
    "Welcome to your financial dashboard! 📊",
    "Your financial health looks great! 💪",
    "Keep tracking your expenses for better insights! 📈",
    "Great job managing your finances! 🎉",
    "Let's make smart financial decisions together! 🤖",
    "Your savings are growing steadily! 💰",
  ];

  // EMI messages
  static const List<String> emiMessages = [
    "Track your EMI payments easily! 💳",
    "Don't forget your upcoming EMI due date! ⏰",
    "Your EMI management is on track! ✅",
    "Consider paying extra to reduce interest! 💡",
    "Great job staying on top of your loans! 🏆",
    "EMI planning helps build good credit! 📊",
  ];

  // Expense messages
  static const List<String> expenseMessages = [
    "Manage daily spending smartly! 💰",
    "Track every expense for better budgeting! 📝",
    "Your spending patterns are improving! 📈",
    "Consider cutting down on unnecessary expenses! ✂️",
    "Great job staying within budget! 🎯",
    "Small savings add up to big results! 🏦",
  ];

  // Profile messages
  static const List<String> profileMessages = [
    "Learn how your CIBIL score works! 📊",
    "Your credit score is looking good! 👍",
    "Keep monitoring your financial health! 💪",
    "Profile updates help personalize your experience! ⚙️",
    "Your financial journey is impressive! 🌟",
    "Stay consistent with your financial goals! 🎯",
  ];

  // Motivational messages
  static const List<String> motivationalMessages = [
    "Every small step counts towards your financial goals! 🚀",
    "You're building a strong financial foundation! 🏗️",
    "Consistency is the key to financial success! 🔑",
    "Your future self will thank you for this! 🙏",
    "Financial freedom is within your reach! 🎯",
    "Keep up the excellent work! 💪",
  ];

  // Credit score messages
  static const List<String> creditScoreMessages = [
    "Your credit score is improving! 📈",
    "Great job maintaining good credit habits! 👍",
    "Keep paying bills on time for better scores! ⏰",
    "Your credit utilization looks healthy! 💚",
    "Consider diversifying your credit mix! 🔄",
    "Excellent credit management! 🏆",
  ];

  // EMI reminder messages
  static const List<String> emiReminderMessages = [
    "Reminder: EMI due tomorrow! ⏰",
    "Don't forget your EMI payment! 💳",
    "Your EMI is due in 2 days! 📅",
    "Set up auto-pay for convenience! 🤖",
    "EMI payment helps maintain good credit! 📊",
    "Stay on top of your loan payments! 💪",
  ];

  static String getRandomMessage(String category) {
    List<String> messages;
    
    switch (category.toLowerCase()) {
      case 'dashboard':
        messages = dashboardMessages;
        break;
      case 'emi':
        messages = emiMessages;
        break;
      case 'expenses':
        messages = expenseMessages;
        break;
      case 'profile':
        messages = profileMessages;
        break;
      case 'credit_score':
        messages = creditScoreMessages;
        break;
      case 'emi_reminder':
        messages = emiReminderMessages;
        break;
      case 'motivational':
        messages = motivationalMessages;
        break;
      default:
        messages = dashboardMessages;
    }
    
    return messages[_random.nextInt(messages.length)];
  }

  static String getContextualMessage(String category, Map<String, dynamic>? data) {
    switch (category.toLowerCase()) {
      case 'dashboard':
        if (data != null && data['totalBalance'] != null) {
          final balance = data['totalBalance'] as double;
          if (balance > 50000) {
            return "Excellent! Your balance is looking great! 💰";
          } else if (balance > 20000) {
            return "Good progress! Keep building your savings! 📈";
          } else {
            return "Every rupee counts! Keep saving! 💪";
          }
        }
        return getRandomMessage('dashboard');
        
      case 'emi':
        if (data != null && data['upcomingEmi'] != null) {
          final daysUntilEmi = data['upcomingEmi'] as int;
          if (daysUntilEmi <= 1) {
            return "Urgent: EMI due very soon! ⚠️";
          } else if (daysUntilEmi <= 3) {
            return "EMI reminder: ${daysUntilEmi} days left! ⏰";
          }
        }
        return getRandomMessage('emi');
        
      case 'expenses':
        if (data != null && data['monthlyExpense'] != null && data['budget'] != null) {
          final expense = data['monthlyExpense'] as double;
          final budget = data['budget'] as double;
          final percentage = (expense / budget) * 100;
          
          if (percentage > 90) {
            return "Warning: You're close to budget limit! ⚠️";
          } else if (percentage > 75) {
            return "Be mindful of your spending! 💡";
          } else if (percentage < 50) {
            return "Great job staying under budget! 🎉";
          }
        }
        return getRandomMessage('expenses');
        
      case 'credit_score':
        if (data != null && data['score'] != null) {
          final score = data['score'] as int;
          if (score >= 750) {
            return "Outstanding credit score! 🏆";
          } else if (score >= 700) {
            return "Good credit score! Keep it up! 👍";
          } else if (score >= 650) {
            return "Your credit score is improving! 📈";
          } else {
            return "Let's work on improving your credit score! 💪";
          }
        }
        return getRandomMessage('credit_score');
        
      default:
        return getRandomMessage(category);
    }
  }
}
