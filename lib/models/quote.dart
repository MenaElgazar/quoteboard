
class Quote {
  final String id;
  final String text;
  final String author;

  const Quote({
    required this.id,
    required this.text,
    required this.author,
  });
}


const List<Quote> kQuotes = [
  Quote(
    id: '1',
    text: 'The only way to do great work is to love what you do.',
    author: 'Steve Jobs',
  ),
  Quote(
    id: '2',
    text: 'It does not matter how slowly you go as long as you do not stop.',
    author: 'Confucius',
  ),
  Quote(
    id: '3',
    text: 'Life is what happens when you\'re busy making other plans.',
    author: 'John Lennon',
  ),
  Quote(
    id: '4',
    text: 'The future belongs to those who believe in the beauty of their dreams.',
    author: 'Eleanor Roosevelt',
  ),
  Quote(
    id: '5',
    text: 'Spread love everywhere you go. Let no one ever come to you without leaving happier.',
    author: 'Mother Teresa',
  ),
  Quote(
    id: '6',
    text: 'When you reach the end of your rope, tie a knot in it and hang on.',
    author: 'Franklin D. Roosevelt',
  ),
  Quote(
    id: '7',
    text: 'Always remember that you are absolutely unique. Just like everyone else.',
    author: 'Margaret Mead',
  ),
  Quote(
    id: '8',
    text: 'Do not go where the path may lead, go instead where there is no path and leave a trail.',
    author: 'Ralph Waldo Emerson',
  ),
  Quote(
    id: '9',
    text: 'You will face many defeats in life, but never let yourself be defeated.',
    author: 'Maya Angelou',
  ),
  Quote(
    id: '10',
    text: 'In the end, it\'s not the years in your life that count. It\'s the life in your years.',
    author: 'Abraham Lincoln',
  ),
];