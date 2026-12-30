from datetime import datetime
from news_models import NewsArticle

def get_news():
    first_article = NewsArticle(
        title = "The Departure of Gianpiero Lambiase otherwise known as GP from Red Bull after 10 years with Verstappen",
        source = "Formula 1",
        url = "https://www.formula1.com/en/latest/article/max-verstappens-race-engineer-gianpiero-lambiase-to-leave-red-bull-in-2028.5QVkhqOu9rWXJGMEyPFD81",
        published_at = datetime(2026, 4, 9)
    )
    second_article = NewsArticle(
        title = "‘I’m open to everything’ – Alonso gives update regarding F1 future beyond 2026",
        source = "Formula 1",
        url = "https://www.formula1.com/en/latest/article/im-open-to-everything-alonso-gives-update-regarding-f1-future-beyond-2026.5hDTeokVsfuBIv70Zy4Yxb",
        published_at = datetime(2026, 4, 30)
    )

    return [first_article, second_article]

if __name__ == "__main__":
    print(get_news())