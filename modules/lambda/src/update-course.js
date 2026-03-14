const { DynamoDBClient, PutItemCommand } = require("@aws-sdk/client-dynamodb");

const client = new DynamoDBClient({ region: process.env.REGION });

exports.handler = async (event, context) => {
  const params = {
    TableName: process.env.COURSES_TABLE,
    Item: {
      id:        { S: event.id },
      title:     { S: event.title },
      watchHref: { S: event.watchHref },
      authorId:  { S: event.authorId },
      length:    { S: event.length },
      category:  { S: event.category },
    },
  };

  try {
    await client.send(new PutItemCommand(params));
    return {
      id:        event.id,
      title:     event.title,
      watchHref: event.watchHref,
      authorId:  event.authorId,
      length:    event.length,
      category:  event.category,
    };
  } catch (err) {
    console.error(err);
    throw err;
  }
};