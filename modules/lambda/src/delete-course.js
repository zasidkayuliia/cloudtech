const { DynamoDBClient, DeleteItemCommand } = require("@aws-sdk/client-dynamodb");

const client = new DynamoDBClient({ region: process.env.REGION });

exports.handler = async (event, context) => {
  const params = {
    TableName: process.env.COURSES_TABLE,
    Key: {
      id: { S: event.id },
    },
  };

  try {
    const data = await client.send(new DeleteItemCommand(params));
    return data;
  } catch (err) {
    console.error(err);
    throw err;
  }
};