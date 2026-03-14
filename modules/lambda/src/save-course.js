const { DynamoDBClient, PutItemCommand } = require("@aws-sdk/client-dynamodb");

const client = new DynamoDBClient({ region: process.env.REGION });

exports.handler = async (event, context) => {
  const id = event.title.replaceAll(" ", "-").toLowerCase();

  const params = {
    TableName: process.env.COURSES_TABLE,
    Item: {
      id:        { S: id },
      title:     { S: event.title },
      watchHref: { S: `http://www.pluralsight.com/courses/${id}` },
      authorId:  { S: event.authorId },
      length:    { S: event.length },
      category:  { S: event.category },
    },
  };

  try {
    await client.send(new PutItemCommand(params));
    return {
      id,
      title:     event.title,
      watchHref: params.Item.watchHref.S,
      authorId:  event.authorId,
      length:    event.length,
      category:  event.category,
    };
  } catch (err) {
    console.error(err);
    throw err;
  }
};