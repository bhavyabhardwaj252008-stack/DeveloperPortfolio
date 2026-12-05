# Author: Bhavya Bhardwaj (Roll No. 2601730019)
import json
import urllib.request

USERNAME = 'bhavyabhardwaj252008-stack'
url = f'https://api.github.com/users/{USERNAME}'

with urllib.request.urlopen(url) as response:
    print('HTTP status:', response.status)
    data = json.load(response)

print('Name     :', data['name'])
print('Repos    :', data['public_repos'])
print('Followers:', data['followers'])
print('Joined   :', data['created_at'])
