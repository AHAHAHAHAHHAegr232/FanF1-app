from pydantic import BaseModel
from datetime import datetime

class NewsArticle(BaseModel):
    title: str
    source: str
    url: str
    published_at: datetime


article = NewsArticle(
    title = "PREVIEW: THE 2026 BRITISH GRAND PRIX – PRESENTED BY OKX",
    source = "Mclaren",
    url = "https://www.mclaren.com/racing/formula-1/2026/british-grand-prix/preview/",
    published_at = datetime (2026, 7, 1 )
)


if __name__ == "__main__":
    print(article)

