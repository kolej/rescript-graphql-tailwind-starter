const pool = require("./db");

// Globally unique IDs to prevent Relay store collisions
const toGlobalId = (type, id) => `${type}_${id}`;
const fromGlobalId = (globalId) => String(globalId).split("_").slice(1).join("_");

const resolvers = {
  Company: {
    id: (company) => toGlobalId("company", company.id),
  },

  Category: {
    id: (category) => toGlobalId("category", category.id),
  },

  Offer: {
    id: (offer) => toGlobalId("offer", offer.id),
    company: async (offer) => {
      const { rows } = await pool.query("SELECT * FROM companies WHERE id = $1", [offer.company_id]);
      return rows[0];
    },
    category: async (offer) => {
      const { rows } = await pool.query("SELECT * FROM categories WHERE id = $1", [offer.category_id]);
      return rows[0];
    },
  },

  Query: {
    offers: async () => {
      const { rows } = await pool.query("SELECT * FROM offers");
      return rows;
    },
    offer: async (_, { id }) => {
      const dbId = fromGlobalId(id);
      const { rows } = await pool.query("SELECT * FROM offers WHERE id = $1", [dbId]);
      return rows[0] || null;
    },
    companies: async () => {
      const { rows } = await pool.query("SELECT * FROM companies");
      return rows;
    },
    categories: async () => {
      const { rows } = await pool.query("SELECT * FROM categories");
      return rows;
    },
  },

  Mutation: {
    createOffer: async (_, { title, companyId, categoryId }) => {
      const { rows } = await pool.query(
        "INSERT INTO offers (title, company_id, category_id) VALUES ($1, $2, $3) RETURNING *",
        [title, fromGlobalId(companyId), fromGlobalId(categoryId)]
      );
      return rows[0];
    },
    updateOffer: async (_, { id, title, companyId, categoryId }) => {
      const fields = [];
      const values = [];
      let idx = 1;

      if (title !== undefined) {
        fields.push(`title = $${idx++}`);
        values.push(title);
      }
      if (companyId !== undefined) {
        fields.push(`company_id = $${idx++}`);
        values.push(fromGlobalId(companyId));
      }
      if (categoryId !== undefined) {
        fields.push(`category_id = $${idx++}`);
        values.push(fromGlobalId(categoryId));
      }

      if (fields.length === 0) {
        const dbId = fromGlobalId(id);
        const { rows } = await pool.query("SELECT * FROM offers WHERE id = $1", [dbId]);
        return rows[0];
      }

      values.push(fromGlobalId(id));
      const { rows } = await pool.query(
        `UPDATE offers SET ${fields.join(", ")} WHERE id = $${idx} RETURNING *`,
        values
      );
      return rows[0];
    },
    deleteOffer: async (_, { id }) => {
      const { rowCount } = await pool.query("DELETE FROM offers WHERE id = $1", [fromGlobalId(id)]);
      return rowCount > 0;
    },
  },
};

module.exports = resolvers;
