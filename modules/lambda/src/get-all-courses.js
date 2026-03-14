const { DynamoDBClient, ScanCommand } = require("@aws-sdk/client-dynamodb");

const client = new DynamoDBClient({ region: process.env.REGION });

exports.handler = async (event, context) => {
  const params = {
    TableName: process.env.COURSES_TABLE,
  };

  try {
    const data = await client.send(new ScanCommand(params));
    const courses = data.Items.map((item) => ({
      id: item.id.S,
      title: item.title.S,
      watchHref: item.watchHref.S,
      authorId: item.authorId.S,
      length: item.length.S,
      category: item.category.S,
    }));
    return courses;
  } catch (err) {
    console.error(err);
    throw err;
  }
};