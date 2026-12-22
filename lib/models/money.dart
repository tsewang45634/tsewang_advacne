// Show a number of rupees with commas: 17200 -> "Rs 17,200"
String rupees(int number) {
  String text = number.toString();
  String result = "";
  int digits = 0;
  for (int i = text.length - 1; i >= 0; i--) {
    result = text[i] + result;
    digits++;
    if (digits % 3 == 0 && i > 0) {
      result = ",$result";
    }
  }
  return "Rs $result";
}
