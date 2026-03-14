const { DynamoDBClient, GetItemCommand } = require("@aws-sdk/client-dynamodb");

const client = new DynamoDBClient({ region: process.env.REGION });

exports.handler = async (event, context) => {
  const params = {
    TableName: process.env.COURSES_TABLE,
    Key: {
      id: { S: event.id },
    },
  };

  try {
    const data = await client.send(new GetItemCommand(params));
    return {
      id: data.Item.id.S,
      title: data.Item.title.S,
      watchHref: data.Item.watchHref.S,
      authorId: data.Item.authorId.S,
      length: data.Item.length.S,
      category: data.Item.category.S,
    };
  } catch (err) {
    console.error(err);
    throw err;
  }
};