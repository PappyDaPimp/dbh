const GSA_API_URL =
  "https://gsaauctions.gov/auctions/auctionapi/auctions";

const SAMPLE_LISTINGS = [
  {
    id: "gsa-101",
    title: "Dell Latitude 5420 Laptop",
    description: "Business-class laptop, Intel i5, 16GB RAM",
    location: "Austin, TX",
    end_datetime: "2025-05-22T19:30:00Z",
    current_bid: 325,
    bidder_count: 6,
    reserve_status: "Reserve Met",
    reserve_amount: null,
    item_url: "https://gsaauctions.gov/auctions/preview/101",
    images: [],
    internal_category_tags: ["laptop"],
    raw_source_payload: {},
  },
  {
    id: "gsa-102",
    title: "Lenovo ThinkPad T14 Gen 2",
    description: "Intel i7, 16GB RAM, corporate off-lease",
    location: "Norfolk, VA",
    end_datetime: "2025-05-21T17:15:00Z",
    current_bid: 420,
    bidder_count: 11,
    reserve_status: "Reserve Not Met",
    reserve_amount: 500,
    item_url: "https://gsaauctions.gov/auctions/preview/102",
    images: [],
    internal_category_tags: ["laptop"],
    raw_source_payload: {},
  },
  {
    id: "gsa-103",
    title: "HP Z2 G4 Workstation",
    description: "Desktop workstation, Xeon CPU, 32GB RAM",
    location: "Denver, CO",
    end_datetime: "2025-05-24T20:00:00Z",
    current_bid: 510,
    bidder_count: 4,
    reserve_status: "Reserve Met",
    reserve_amount: null,
    item_url: "https://gsaauctions.gov/auctions/preview/103",
    images: [],
    internal_category_tags: ["workstation", "desktop"],
    raw_source_payload: {},
  },
  {
    id: "gsa-104",
    title: "Bulk Lot: 8x Dell OptiPlex 7080",
    description: "Eight desktop towers, mixed condition, office surplus",
    location: "Chicago, IL",
    end_datetime: "2025-05-23T16:00:00Z",
    current_bid: 650,
    bidder_count: 7,
    reserve_status: "Reserve Not Met",
    reserve_amount: 800,
    item_url: "https://gsaauctions.gov/auctions/preview/104",
    images: [],
    internal_category_tags: ["desktop", "bulk"],
    raw_source_payload: {},
  },
  {
    id: "gsa-105",
    title: "Apple MacBook Pro 16-inch",
    description: "Apple M1 Pro, 16GB unified memory",
    location: "San Diego, CA",
    end_datetime: "2025-05-24T18:45:00Z",
    current_bid: 890,
    bidder_count: 13,
    reserve_status: "Reserve Met",
    reserve_amount: null,
    item_url: "https://gsaauctions.gov/auctions/preview/105",
    images: [],
    internal_category_tags: ["laptop"],
    raw_source_payload: {},
  },
  {
    id: "gsa-106",
    title: "Lenovo ThinkCentre M920 Tower - Untested",
    description: "Tower desktop, untested condition",
    location: "Albany, NY",
    end_datetime: "2025-05-25T15:30:00Z",
    current_bid: 110,
    bidder_count: 2,
    reserve_status: "No Reserve",
    reserve_amount: null,
    item_url: "https://gsaauctions.gov/auctions/preview/106",
    images: [],
    internal_category_tags: ["desktop"],
    raw_source_payload: {},
  },
];

const MODEL_DEFAULTS = [
  {
    match: /thinkpad\s*t14/i,
    family: "Lenovo ThinkPad T14",
    cpuScore: 9.0,
    ramScore: 8.0,
    gpuScore: 6.0,
  },
  {
    match: /latitude\s*5420/i,
    family: "Dell Latitude 5420",
    cpuScore: 8.0,
    ramScore: 7.5,
    gpuScore: 5.5,
  },
  {
    match: /optiplex\s*7080/i,
    family: "Dell OptiPlex 7080",
    cpuScore: 7.5,
    ramScore: 7.0,
    gpuScore: 4.5,
  },
  {
    match: /z2\s*g4/i,
    family: "HP Z2 G4",
    cpuScore: 8.5,
    ramScore: 8.5,
    gpuScore: 6.5,
  },
  {
    match: /thinkcentre\s*m920/i,
    family: "Lenovo ThinkCentre M920",
    cpuScore: 7.0,
    ramScore: 6.5,
    gpuScore: 4.0,
  },
  {
    match: /macbook\s*pro\s*16/i,
    family: "Apple MacBook Pro 16",
    cpuScore: 9.2,
    ramScore: 8.5,
    gpuScore: 8.2,
  },
];

const AppState = {
  query_text: "computers",
  filters: {
    include_salvage: false,
    include_bulk: false,
    include_monitors: false,
  },
  ranking_mode: "Best → Worst",
  ranking_weights: {
    cpu: 0.5,
    ram: 0.3,
    gpu: 0.2,
  },
  layout_mode: "grid",
  visible_columns: ["title", "bid", "bidders", "end", "reserve"],
  grouping_mode: "none",
  shortlist: [],
  user_profile: {
    skill_level: "non-technical",
    risk_tolerance: "low",
  },
};

const elements = {
  searchInput: document.getElementById("searchInput"),
  searchButton: document.getElementById("searchButton"),
  resultsContainer: document.getElementById("resultsContainer"),
  rankingMode: document.getElementById("rankingMode"),
  rankingWeights: document.getElementById("rankingWeights"),
  chatLog: document.getElementById("chatLog"),
  chatInput: document.getElementById("chatInput"),
  chatSend: document.getElementById("chatSend"),
  salvageToggle: document.getElementById("salvageToggle"),
  bulkToggle: document.getElementById("bulkToggle"),
  chatPanel: document.getElementById("chatPanel"),
  chatToggle: document.getElementById("chatToggle"),
  shortlistButton: document.getElementById("shortlistButton"),
  shortlistDrawer: document.getElementById("shortlistDrawer"),
  shortlistClose: document.getElementById("shortlistClose"),
  shortlistItems: document.getElementById("shortlistItems"),
};

const keywordSets = {
  computer: [
    "laptop",
    "notebook",
    "desktop",
    "workstation",
    "tower",
    "mini pc",
    "computer",
    "pc",
    "macbook",
  ],
  accessory: [
    "dock",
    "bag",
    "cable",
    "keyboard",
    "mouse",
    "charger",
    "adapter",
    "stand",
    "case",
  ],
  monitor: ["monitor", "display", "screen"],
  salvage: ["salvage", "parts", "for parts", "untested", "as-is"],
  bulk: ["bulk", "lot", "pallet", "bundle", "multiple"],
};

function formatCurrency(value) {
  if (value === null || value === undefined) {
    return "—";
  }
  return new Intl.NumberFormat("en-US", {
    style: "currency",
    currency: "USD",
    maximumFractionDigits: 0,
  }).format(value);
}

function formatDate(value) {
  if (!value) return "—";
  const date = new Date(value);
  if (Number.isNaN(date.getTime())) return "—";
  return date.toLocaleString();
}

function normalizeListing(raw) {
  if (raw.id && raw.title) {
    return raw;
  }

  return {
    id: raw.id || raw.itemId || raw.AuctionId || crypto.randomUUID(),
    title: raw.title || raw.itemTitle || raw.Title || "Untitled listing",
    description:
      raw.description || raw.itemDescription || raw.Description || "",
    location: raw.location || raw.Location || "Unknown",
    end_datetime: raw.end_datetime || raw.EndDate || raw.EndTime || null,
    current_bid: Number(raw.current_bid || raw.CurrentBid || 0),
    bidder_count: Number(raw.bidder_count || raw.BidderCount || 0),
    reserve_status: raw.reserve_status || raw.ReserveStatus || "Unknown",
    reserve_amount: raw.reserve_amount || raw.ReserveAmount || null,
    item_url: raw.item_url || raw.ItemUrl || raw.Url || "#",
    images: raw.images || raw.Images || [],
    internal_category_tags: raw.internal_category_tags || [],
    raw_source_payload: raw,
  };
}

function hasKeyword(text, keywords) {
  const normalized = text.toLowerCase();
  return keywords.some((keyword) => normalized.includes(keyword));
}

function classifyListing(listing) {
  const combined = `${listing.title} ${listing.description}`.toLowerCase();
  const isAccessory = hasKeyword(combined, keywordSets.accessory);
  const isMonitor = hasKeyword(combined, keywordSets.monitor);
  const isSalvage = hasKeyword(combined, keywordSets.salvage);
  const isBulk = hasKeyword(combined, keywordSets.bulk);
  const isComputer = hasKeyword(combined, keywordSets.computer);
  const isAmbiguous = !isComputer && !isAccessory && !isMonitor;

  return {
    isAccessory,
    isMonitor,
    isSalvage,
    isBulk,
    isComputer: isComputer || isAmbiguous,
    isAmbiguous,
  };
}

function inferModelFamily(text) {
  const candidate = MODEL_DEFAULTS.find((model) => model.match.test(text));
  return candidate ? candidate.family : "Unknown model family";
}

function inferScores(text, modelFamily) {
  const candidate = MODEL_DEFAULTS.find((model) => model.family === modelFamily);
  if (!candidate) {
    return {
      cpuScore: 5.0,
      ramScore: 5.0,
      gpuScore: 5.0,
      confidence: "low",
      notes: ["Model unclear; using conservative defaults."],
    };
  }

  const mentionsSpecs = /(i3|i5|i7|i9|ryzen|xeon|m1|m2|\d+gb|rtx|quadro)/i.test(
    text
  );
  const confidence = mentionsSpecs ? "high" : "medium";
  return {
    cpuScore: candidate.cpuScore,
    ramScore: candidate.ramScore,
    gpuScore: candidate.gpuScore,
    confidence,
    notes: [
      `Most common ${candidate.family} configuration assumed.`,
      mentionsSpecs
        ? "Specs partially referenced in listing."
        : "Specs not fully listed; conservative defaults applied.",
    ],
  };
}

function scoreListing(listing, weights) {
  const text = `${listing.title} ${listing.description}`;
  const modelFamily = inferModelFamily(text);
  const inference = inferScores(text, modelFamily);
  const totalScore =
    inference.cpuScore * weights.cpu +
    inference.ramScore * weights.ram +
    inference.gpuScore * weights.gpu;
  return {
    modelFamily,
    totalScore,
    inference,
  };
}

async function fetchListings(query) {
  const url = `${GSA_API_URL}?q=${encodeURIComponent(query)}`;
  try {
    const response = await fetch(url);
    if (!response.ok) {
      throw new Error(`GSA API responded with ${response.status}`);
    }
    const payload = await response.json();
    const items = Array.isArray(payload) ? payload : payload.items || [];
    return items.map(normalizeListing);
  } catch (error) {
    console.warn("Falling back to sample data:", error);
    return SAMPLE_LISTINGS.map(normalizeListing);
  }
}

function applyFilters(listings) {
  return listings.filter((listing) => {
    const classification = classifyListing(listing);
    if (!classification.isComputer) return false;
    if (!AppState.filters.include_salvage && classification.isSalvage) return false;
    if (!AppState.filters.include_bulk && classification.isBulk) return false;
    if (!AppState.filters.include_monitors && classification.isMonitor) return false;
    if (classification.isAccessory) return false;
    if (AppState.filters.brand) {
      return listing.title.toLowerCase().includes(AppState.filters.brand.toLowerCase());
    }
    return true;
  });
}

function buildRankReason(listing, inference, classification) {
  const reasons = [];
  reasons.push(`CPU focus: score ${inference.cpuScore.toFixed(1)}.`);
  reasons.push(`RAM confidence: score ${inference.ramScore.toFixed(1)}.`);
  if (classification.isBulk) {
    reasons.push("Bulk lot: potential value, but unit condition varies.");
  }
  return reasons.slice(0, 3);
}

function renderResults(listings) {
  elements.resultsContainer.innerHTML = "";
  if (listings.length === 0) {
    elements.resultsContainer.innerHTML =
      \"<p class=\\\"hint\\\">No matching computers right now. Try removing filters or ask ZaneGPT for a broader search.</p>\";
    return;
  }
  listings.forEach((listing) => {
    const classification = classifyListing(listing);
    const { modelFamily, totalScore, inference } = scoreListing(
      listing,
      AppState.ranking_weights
    );

    const card = document.createElement("article");
    card.className = "card";
    const confidenceBadge = `badge ${inference.confidence}`;
    const riskBadge = classification.isSalvage
      ? `<span class="badge risk">High risk</span>`
      : "";

    const reasons = buildRankReason(listing, inference, classification)
      .map((reason) => `<li>${reason}</li>`)
      .join("");

    card.innerHTML = `
      <div>
        <h3><a href="${listing.item_url}" target="_blank" rel="noreferrer">${listing.title}</a></h3>
        <div class="meta">
          <span><strong>Bid:</strong> ${formatCurrency(listing.current_bid)}</span>
          <span><strong>Bidders:</strong> ${listing.bidder_count}</span>
          <span><strong>Ends:</strong> ${formatDate(listing.end_datetime)}</span>
          <span><strong>Reserve:</strong> ${listing.reserve_status}</span>
        </div>
      </div>
      <div>
        <span class="${confidenceBadge}">Confidence: ${inference.confidence}</span>
        ${riskBadge}
      </div>
      <div class="meta">
        <span><strong>Model family:</strong> ${modelFamily}</span>
        <span><strong>Score:</strong> ${totalScore.toFixed(1)}</span>
      </div>
      <div class="hint">Rank reason: ${buildRankReason(
        listing,
        inference,
        classification
      )[0]}</div>
      <details class="rank-reason">
        <summary>Why this rank?</summary>
        <ul>${reasons}</ul>
        <p>${inference.notes.join(" ")}</p>
      </details>
      <button data-shortlist="${listing.id}" class="ghost">Add to shortlist</button>
    `;
    elements.resultsContainer.appendChild(card);
  });

  elements.resultsContainer.querySelectorAll("button[data-shortlist]").forEach(
    (button) => {
      button.addEventListener("click", () => {
        const listingId = button.getAttribute("data-shortlist");
        if (!AppState.shortlist.includes(listingId)) {
          AppState.shortlist.push(listingId);
          renderShortlist();
        }
      });
    }
  );
}

function renderShortlist() {
  elements.shortlistItems.innerHTML = "";
  if (AppState.shortlist.length === 0) {
    elements.shortlistItems.innerHTML =
      "<p class=\"hint\">No items yet. Add listings to compare later.</p>";
    return;
  }

  const lookup = new Map(
    currentListings.map((listing) => [listing.id, listing])
  );
  AppState.shortlist.forEach((id) => {
    const listing = lookup.get(id);
    if (!listing) return;
    const item = document.createElement("div");
    item.className = "shortlist-item";
    item.innerHTML = `
      <strong>${listing.title}</strong>
      <div class="meta">
        <span>${formatCurrency(listing.current_bid)}</span>
        <span>${listing.location}</span>
      </div>
      <button data-remove="${listing.id}" class="ghost">Remove</button>
    `;
    elements.shortlistItems.appendChild(item);
  });

  elements.shortlistItems.querySelectorAll("button[data-remove]").forEach(
    (button) => {
      button.addEventListener("click", () => {
        const listingId = button.getAttribute("data-remove");
        AppState.shortlist = AppState.shortlist.filter((id) => id !== listingId);
        renderShortlist();
      });
    }
  );
}

function renderRankingMeta() {
  elements.rankingMode.textContent = AppState.ranking_mode;
  elements.rankingWeights.textContent = `CPU ${
    AppState.ranking_weights.cpu * 100
  }% · RAM ${AppState.ranking_weights.ram * 100}% · GPU ${
    AppState.ranking_weights.gpu * 100
  }%`;
}

function renderChat(message, actions) {
  const bubble = document.createElement("div");
  bubble.className = "chat-bubble";
  bubble.innerHTML = `
    <strong>ZaneGPT</strong>
    <div>${message}</div>
    <div class="hint">Actions: ${actions
      .map((action) => action.type)
      .join(", ")}</div>
  `;
  elements.chatLog.prepend(bubble);
}

function classifyInput(input) {
  const text = input.toLowerCase();
  if (/layout|columns|view|collapse|expand/.test(text)) {
    return "META";
  }
  if (/only|exclude|include|under|less than|more than/.test(text)) {
    return "CONSTRAINT";
  }
  if (/prioritize|rank|sort|focus|boost/.test(text)) {
    return "IDEA";
  }
  return "SEARCH_TERM";
}

function generateActions(input) {
  const actions = [];
  const text = input.toLowerCase();

  if (input.trim()) {
    actions.push({ type: "SET_QUERY", payload: input });
  }

  if (/lenovo|thinkpad/.test(text)) {
    actions.push({
      type: "SET_FILTER",
      payload: { field: "brand", value: "Lenovo" },
    });
  }

  if (/dell/.test(text)) {
    actions.push({
      type: "SET_FILTER",
      payload: { field: "brand", value: "Dell" },
    });
  }

  if (/include salvage|salvage ok/.test(text)) {
    actions.push({ type: "SET_FILTER", payload: { field: "salvage" } });
  }

  if (/include bulk|bulk ok|lots ok/.test(text)) {
    actions.push({ type: "SET_FILTER", payload: { field: "bulk" } });
  }

  if (/avoid salvage|no salvage/.test(text)) {
    actions.push({ type: "CLEAR_FILTER", payload: { field: "salvage" } });
  }

  if (/avoid bulk|no bulk/.test(text)) {
    actions.push({ type: "CLEAR_FILTER", payload: { field: "bulk" } });
  }

  if (/prioritize cpu/.test(text)) {
    actions.push({
      type: "SET_RANKING_WEIGHTS",
      payload: { cpu: 0.6, ram: 0.25, gpu: 0.15 },
    });
  }

  if (/prioritize gpu/.test(text)) {
    actions.push({
      type: "SET_RANKING_WEIGHTS",
      payload: { cpu: 0.4, ram: 0.25, gpu: 0.35 },
    });
  }

  if (/prioritize ram/.test(text)) {
    actions.push({
      type: "SET_RANKING_WEIGHTS",
      payload: { cpu: 0.35, ram: 0.45, gpu: 0.2 },
    });
  }

  return actions.length ? actions : [{ type: "SET_QUERY", payload: input }];
}

function applyActions(actions) {
  actions.forEach((action) => {
    switch (action.type) {
      case "SET_QUERY":
        AppState.query_text = action.payload || "computers";
        break;
      case "SET_FILTER":
        if (action.payload.field === "salvage") {
          AppState.filters.include_salvage = true;
        }
        if (action.payload.field === "bulk") {
          AppState.filters.include_bulk = true;
        }
        AppState.filters[action.payload.field] = action.payload.value || true;
        break;
      case "CLEAR_FILTER":
        if (action.payload.field === "salvage") {
          AppState.filters.include_salvage = false;
        }
        if (action.payload.field === "bulk") {
          AppState.filters.include_bulk = false;
        }
        delete AppState.filters[action.payload.field];
        break;
      case "SET_RANKING_WEIGHTS":
        AppState.ranking_weights = {
          ...AppState.ranking_weights,
          ...action.payload,
        };
        break;
      default:
        break;
    }
  });
}

function zaneGPTResponse(input) {
  const type = classifyInput(input);
  const actions = generateActions(input);

  let message =
    "Here are ranked computer listings. You can refine anytime.";

  if (type === "IDEA") {
    message =
      "Re-ranked instantly using your priority. Results are already updated.";
  }

  if (type === "CONSTRAINT") {
    message =
      "Applied your constraints while keeping results visible. Want to refine further?";
  }

  if (type === "META") {
    message =
      "Layout preferences are updated. Results remain visible for quick decisions.";
  }

  return { message, actions };
}

let currentListings = [];

async function refreshResults() {
  const data = await fetchListings(AppState.query_text);
  currentListings = applyFilters(data);
  currentListings.sort((a, b) => {
    const scoreA = scoreListing(a, AppState.ranking_weights).totalScore;
    const scoreB = scoreListing(b, AppState.ranking_weights).totalScore;
    return scoreB - scoreA;
  });
  renderRankingMeta();
  renderResults(currentListings);
  renderShortlist();
}

function handleSearch() {
  const query = elements.searchInput.value.trim() || "computers";
  const { message, actions } = zaneGPTResponse(query);
  applyActions(actions);
  renderChat(message, actions);
  refreshResults();
}

function handleChat() {
  const input = elements.chatInput.value.trim();
  if (!input) return;
  const { message, actions } = zaneGPTResponse(input);
  applyActions(actions);
  renderChat(message, actions);
  refreshResults();
  elements.chatInput.value = "";
}

function bindEvents() {
  elements.searchButton.addEventListener("click", handleSearch);
  elements.searchInput.addEventListener("keydown", (event) => {
    if (event.key === "Enter") {
      handleSearch();
    }
  });
  elements.chatSend.addEventListener("click", handleChat);
  elements.chatInput.addEventListener("keydown", (event) => {
    if (event.key === "Enter" && !event.shiftKey) {
      event.preventDefault();
      handleChat();
    }
  });
  elements.salvageToggle.addEventListener("change", (event) => {
    AppState.filters.include_salvage = event.target.checked;
    refreshResults();
  });
  elements.bulkToggle.addEventListener("change", (event) => {
    AppState.filters.include_bulk = event.target.checked;
    refreshResults();
  });
  elements.chatToggle.addEventListener("click", () => {
    elements.chatPanel.classList.toggle("hidden");
  });
  elements.shortlistButton.addEventListener("click", () => {
    elements.shortlistDrawer.classList.remove("hidden");
    renderShortlist();
  });
  elements.shortlistClose.addEventListener("click", () => {
    elements.shortlistDrawer.classList.add("hidden");
  });
}

function init() {
  elements.searchInput.value = AppState.query_text;
  elements.salvageToggle.checked = AppState.filters.include_salvage;
  elements.bulkToggle.checked = AppState.filters.include_bulk;
  bindEvents();
  refreshResults();
  renderChat(
    "I ranked available computers. Ask me to adjust priorities or filters.",
    [{ type: "SET_QUERY" }]
  );
}

init();
