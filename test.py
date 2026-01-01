import requests

url = "https://api.asoud.ir/api/v1/owner/market/slider/5f5a7b32-2c84-4f36-871b-dc26e878f654/"

payload = {'url': 'test'}
files=[
  ('image',('Screenshot 2024-10-24 080428.png',open('C:\\Users\\Mirza\\Pictures\\Screenshots\\Screenshot 2024-10-24 080428.png','rb'),'image\\png'))
]
headers = {
  'Authorization': 'Token 6b59415152cd42528494cc62eaa69d42fa415268'
}

response = requests.request("POST", url, headers=headers, data=payload, files=files)

print(response.text)
