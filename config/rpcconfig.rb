import { RetoolRPC } from "retoolrpc"

const rpc = new RetoolRPC({
  apiToken: 'retool_01k3q5nwczd3a3eq7b6t4gr5f6',
  host: 'https://zetaglobalcustomerengineeringintern.retool.com',
  resourceId: '36d5ca4c-0e9a-4704-8c0b-0fed5fc84908',
  environmentName: 'production',
  pollingIntervalMs: 1000,
  version: '0.0.1', 
  logLevel: 'info', 
})
const BASE_URL = "http://127.0.0.1:3002/api/v1";
 
rpc.register({
  name: "getUsers",
  arguments: {},
  implementation: async () => {
    const response = await axios.get(`${BASE_URL}/users`);
    return response.data;
  },
});
 
rpc.register({
  name: "createUser",
  arguments: {
    name: { type: "string", required: true },
    email: { type: "string", required: true },
  },
  implementation: async ({ name, email }) => {
    const response = await axios.post(`${BASE_URL}/users`, {
      user: { name, email },
    });
    return response.data;
  },
});
 
rpc.register({
  name: "getWishlists",
  arguments: {},
  implementation: async () => {
    const response = await axios.get(`${BASE_URL}/wishlists`);
    return response.data;
  },
});
 
rpc.register({
  name: "createWishlist",
  arguments: {
    userId: { type: "number", required: true },
    title: { type: "string", required: true },
  },
  implementation: async ({ userId, title }) => {
    const response = await axios.post(`${BASE_URL}/users/${userId}/wishlists`, {
      wishlist: { title },
    });
    return response.data;
  },
});
 
rpc.register({
  name: "getAllItems",
  arguments: {},
  implementation: async () => {
    const response = await axios.get(`${BASE_URL}/items`);
    return response.data;
  },
});
 
rpc.register({
  name: "createItem",
  arguments: {
    userId: { type: "number", required: true },
    wishlistId: { type: "number", required: true },
    name: { type: "string", required: true },
    price: { type: "number", required: true },
    link: { type: "string", required: true },
    purchased: { type: "boolean", required: true },
  },
  implementation: async ({ userId, wishlistId, name, price, link, purchased }) => {
    const response = await axios.post(
      `${BASE_URL}/users/${userId}/wishlists/${wishlistId}/items`,
      { item: { name, price, link, purchased } }
    );
    return response.data;
  },
});
 
rpc.register({
  name: "getItems",
  arguments: {
    userId: { type: "number", required: true },
    wishlistId: { type: "number", required: true },
  },
  implementation: async ({ userId, wishlistId }) => {
    const response = await axios.get(
      `${BASE_URL}/users/${userId}/wishlists/${wishlistId}/items`
    );
    return response.data;
  },
});
 
rpc.register({
  name: "updateItem",
  arguments: {
    userId: { type: "number", required: true },
    wishlistId: { type: "number", required: true },
    itemId: { type: "number", required: true },
    purchased: { type: "boolean", required: true },
  },
  implementation: async ({ userId, wishlistId, itemId, purchased }) => {
    const response = await axios.patch(
      `${BASE_URL}/users/${userId}/wishlists/${wishlistId}/items/${itemId}`,
      { item: { purchased } }
    );
    return response.data;
  },
});
 
rpc.register({
  name: "deleteItem",
  arguments: {
    userId: { type: "number", required: true },
    wishlistId: { type: "number", required: true },
    itemId: { type: "number", required: true },
  },
  implementation: async ({ userId, wishlistId, itemId }) => {
    const response = await axios.delete(
      `${BASE_URL}/users/${userId}/wishlists/${wishlistId}/items/${itemId}`
    );
    return { success: true, deleted: response.data };
  },
});
 
rpc.listen()