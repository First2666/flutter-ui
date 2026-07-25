import urllib.request
import json
import sys

actors = [
    'Leonardo DiCaprio',
    'Scarlett Johansson',
    'Tom Hardy',
    'Margot Robbie',
    'Cillian Murphy',
    'Zendaya',
    'Brad Pitt',
    'Anya Taylor-Joy'
]

def get_wiki_image(name):
    url = f"https://en.wikipedia.org/w/api.php?action=query&titles={name.replace(' ', '%20')}&prop=pageimages&format=json&pithumbsize=500"
    try:
        req = urllib.request.Request(url, headers={'User-Agent': 'Mozilla/5.0'})
        with urllib.request.urlopen(req) as response:
            data = json.loads(response.read().decode())
            pages = data['query']['pages']
            for page_id in pages:
                if 'thumbnail' in pages[page_id]:
                    return pages[page_id]['thumbnail']['source']
    except Exception as e:
        pass
    return None

for actor in actors:
    print(f"{actor}: {get_wiki_image(actor)}")
