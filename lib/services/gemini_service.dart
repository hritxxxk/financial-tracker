import 'dart:convert';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:wealthstats/models/advice.dart';

class GeminiService {
  static const String _apiKey = 'AIzaSyCHu0a7R2u7rjCo0xwU51DAGjcxlpnYmnM'; 
  static final GenerativeModel _model = GenerativeModel(
    model: 'gemini-2.0-flash-001',
    apiKey: _apiKey,
  );

  static Future<String> getChatResponse(String prompt) async {
    try {
      final content = [Content.text(prompt)];
      final response = await _model.generateContent(content);
      return response.text ?? 'No response from AI';
    } catch (e) {
      return 'Error getting response from AI: $e';
    }
  }

  static Future<Advice> getInvestmentAdvice({
    required int age,
    required String riskProfile,
    required String incomeRange,
    required String location,
    required bool isNRI,
  }) async {
    final prompt = '''
    You are an expert financial advisor for Indian investors. Your goal is to provide personalized, long-term investment advice. 
    You must avoid suggesting high-risk trading. Emphasize diversification and wealth building through instruments like 
    Mutual Funds, SIPs, PPF, NPS, EPF, NSE/BSE stocks, bonds, and gold.
    
    User Profile:
    - Age: $age
    - Risk Tolerance: $riskProfile
    - Income Range: $incomeRange
    - Location: $location
    - Is NRI: $isNRI
    
    Based on this information, generate a comprehensive investment advice with the following structure:
    1. Introduction: A brief introductory paragraph for the user.
    2. Asset Allocation: Suggest percentage allocation for:
       - Equities (e.g., '60-70%')
       - Debt instruments
       - Gold
       - Other assets like cash or international funds
    3. Specific Recommendations:
       - 2-3 specific equity mutual fund categories (e.g., 'NIFTY 50 Index Fund', 'Flexi-cap Fund')
       - 2-3 specific debt instruments (e.g., 'Public Provident Fund (PPF)', 'Short-duration debt funds')
    4. Rationale: A paragraph explaining the reasoning behind this allocation strategy.
    5. Disclaimer: A standard disclaimer that this is not financial advice and to consult a professional.
    
    Provide the response in the following JSON format:
    {
      "introduction": "...",
      "assetAllocation": {
        "equities": "...",
        "debt": "...",
        "gold": "...",
        "other": "..."
      },
      "specificRecommendations": {
        "equities": ["...", "...", "..."],
        "debt": ["...", "..."]
      },
      "rationale": "...",
      "disclaimer": "..."
    }
    ''';

    try {
      final content = [Content.text(prompt)];
      final response = await _model.generateContent(content);
      final responseText = response.text ?? '{}';
      
      // Try to parse the JSON response
      try {
        final json = jsonDecode(responseText);
        
        return Advice(
          id: 'advice_${DateTime.now().millisecondsSinceEpoch}',
          userId: 'user_1', // This would be the actual user ID in a real implementation
          age: age,
          riskProfile: riskProfile,
          introduction: json['introduction'] ?? 'Based on your profile, here is a personalized investment strategy.',
          assetAllocation: AssetAllocation(
            equities: json['assetAllocation']['equities'] ?? '60%',
            debt: json['assetAllocation']['debt'] ?? '30%',
            gold: json['assetAllocation']['gold'] ?? '5%',
            other: json['assetAllocation']['other'] ?? '5%',
          ),
          specificRecommendations: SpecificRecommendations(
            equities: List<String>.from(json['specificRecommendations']['equities'] ?? [
              'NIFTY 50 Index Fund',
              'Flexi-cap Fund',
              'Mid-cap Fund',
            ]),
            debt: List<String>.from(json['specificRecommendations']['debt'] ?? [
              'Public Provident Fund (PPF)',
              'Short-duration debt funds',
            ]),
          ),
          rationale: json['rationale'] ?? 'This allocation balances growth potential with stability, suitable for your age and risk profile.',
          disclaimer: json['disclaimer'] ?? 'This is for informational purposes only. Please consult with a certified financial advisor before making investment decisions.',
          createdAt: DateTime.now(),
        );
      } catch (e) {
        // If JSON parsing fails, return a mock advice object with default values
        return Advice(
          id: 'advice_${DateTime.now().millisecondsSinceEpoch}',
          userId: 'user_1',
          age: age,
          riskProfile: riskProfile,
          introduction: 'Based on your profile, here is a personalized investment strategy.',
          assetAllocation: AssetAllocation(
            equities: '60%',
            debt: '30%',
            gold: '5%',
            other: '5%',
          ),
          specificRecommendations: SpecificRecommendations(
            equities: [
              'NIFTY 50 Index Fund',
              'Flexi-cap Fund',
              'Mid-cap Fund',
            ],
            debt: [
              'Public Provident Fund (PPF)',
              'Short-duration debt funds',
            ],
          ),
          rationale: 'This allocation balances growth potential with stability, suitable for your age and risk profile.',
          disclaimer: 'This is for informational purposes only. Please consult with a certified financial advisor before making investment decisions.',
          createdAt: DateTime.now(),
        );
      }
    } catch (e) {
      // If the API call fails, return a mock advice object
      return Advice(
        id: 'advice_${DateTime.now().millisecondsSinceEpoch}',
        userId: 'user_1',
        age: age,
        riskProfile: riskProfile,
        introduction: 'Based on your profile, here is a personalized investment strategy.',
        assetAllocation: AssetAllocation(
          equities: '60%',
          debt: '30%',
          gold: '5%',
          other: '5%',
        ),
        specificRecommendations: SpecificRecommendations(
          equities: [
            'NIFTY 50 Index Fund',
            'Flexi-cap Fund',
            'Mid-cap Fund',
          ],
          debt: [
            'Public Provident Fund (PPF)',
            'Short-duration debt funds',
          ],
        ),
        rationale: 'This allocation balances growth potential with stability, suitable for your age and risk profile.',
        disclaimer: 'This is for informational purposes only. Please consult with a certified financial advisor before making investment decisions.',
        createdAt: DateTime.now(),
      );
    }
  }
  
  // New method for getting statistical insights
  static Future<String> getStatisticalInsights({
    required double netWorth,
    required double totalIncome,
    required double totalExpenses,
    required List<Map<String, dynamic>> transactions,
    required List<Map<String, dynamic>> investments,
  }) async {
    final prompt = '''
    You are a financial data analyst. Analyze the following financial data and provide statistical insights:
    
    Net Worth: ₹${netWorth.toStringAsFixed(0)}
    Total Income: ₹${totalIncome.toStringAsFixed(0)}
    Total Expenses: ₹${totalExpenses.toStringAsFixed(0)}
    
    Transactions:
    ${transactions.map((t) => "- ${t['title']}: ₹${t['amount'].toStringAsFixed(0)} (${t['type']})").join('\n')}
    
    Investments:
    ${investments.map((i) => "- ${i['name']}: ₹${i['currentValue'].toStringAsFixed(0)} (${i['type']})").join('\n')}
    
    Provide 3-4 key statistical insights about this financial data, focusing on:
    1. Spending patterns compared to income
    2. Investment diversification
    3. Savings rate
    4. Risk profile based on investments
    5. Recommendations for improvement
    
    Keep the response concise and actionable.
    ''';

    try {
      final content = [Content.text(prompt)];
      final response = await _model.generateContent(content);
      return response.text ?? 'No insights available at the moment.';
    } catch (e) {
      return 'Unable to generate insights at the moment. Please try again later.';
    }
  }
}