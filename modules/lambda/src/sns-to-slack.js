const https = require('https');
const url = require('url');

exports.handler = async (event) => {
  const snsMessage = event.Records[0].Sns.Message;
  const subject = event.Records[0].Sns.Subject || 'AWS Alert';

  const slackMessage = {
    text: `*${subject}*\n${snsMessage}`
  };

  const webhookUrl = process.env.SLACK_WEBHOOK_URL;
  const parsedUrl = url.parse(webhookUrl);

  return new Promise((resolve, reject) => {
    const req = https.request({
      hostname: parsedUrl.hostname,
      path: parsedUrl.path,
      method: 'POST',
      headers: { 'Content-Type': 'application/json' }
    }, (res) => resolve({ statusCode: res.statusCode }));

    req.on('error', reject);
    req.write(JSON.stringify(slackMessage));
    req.end();
  });
};