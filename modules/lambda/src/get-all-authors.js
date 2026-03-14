const { DynamoDBClient, ScanCommand } = require("@aws-sdk/client-dynamodb");

const client = new DynamoDBClient({ region: process.env.REGION });

exports.handler = async (event, context) => {
  const params = {
    TableName: process.env.AUTHORS_TABLE,
  };

  try {
    const data = await client.send(new ScanCommand(params));
    const authors = data.Items.map((item) => ({
      id: item.id.S,
      firstName: item.firstName.S,
      lastName: item.lastName.S,
    }));
    return authors;
  } catch (err) {
    console.error(err);
    throw err;
  }
};