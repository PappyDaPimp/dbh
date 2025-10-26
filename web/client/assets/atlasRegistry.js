import { Assets, Texture, Rectangle } from 'pixi.js';

const textureRegistry = new Map();
const animationRegistry = new Map();
const atlasMetadata = new Map();

const DEFAULT_DIRECTION = 'SOUTH';

function makeFrameKey(icon, state, direction = DEFAULT_DIRECTION, frame = 0) {
  return `${icon}:${state}:${direction}:${frame}`;
}

function makeAnimationKey(icon, state, direction = DEFAULT_DIRECTION) {
  return `${icon}:${state}:${direction}`;
}

function normaliseAtlasEntry(entry) {
  if (!entry || !entry.image || !entry.data) {
    throw new Error('Atlas entry must include `image` and `data` URLs.');
  }
  return {
    name: entry.name ?? null,
    image: entry.image,
    data: entry.data,
  };
}

async function loadAtlasEntry(entry) {
  const { name, image, data } = normaliseAtlasEntry(entry);
  const response = await fetch(data);
  if (!response.ok) {
    throw new Error(`Failed to fetch atlas manifest: ${data}`);
  }
  const atlasData = await response.json();
  const atlasName = name ?? atlasData.atlas;
  if (!atlasName) {
    throw new Error(`Atlas manifest at ${data} is missing the required \`atlas\` field.`);
  }

  const texture = await Assets.load({ alias: `${atlasName}::image`, src: image });
  const baseTexture = texture instanceof Texture ? texture.baseTexture : texture;
  registerAtlas(atlasName, baseTexture, atlasData);
  return atlasName;
}

function registerAtlas(atlasName, baseTexture, atlasData) {
  const pendingSort = new Map();
  const icons = atlasData.icons ?? {};

  Object.entries(icons).forEach(([iconName, iconDefinition]) => {
    const states = iconDefinition.states ?? {};
    Object.entries(states).forEach(([stateName, stateDefinition]) => {
      const frameGroups = stateDefinition.frames ?? {};
      Object.entries(frameGroups).forEach(([direction, frames]) => {
        const animationKey = makeAnimationKey(iconName, stateName, direction);
        const records = pendingSort.get(animationKey) ?? [];
        frames.forEach((frameEntry) => {
          const rect = new Rectangle(frameEntry.x, frameEntry.y, frameEntry.w, frameEntry.h);
          const texture = new Texture(baseTexture, rect);
          const frameKey = makeFrameKey(iconName, stateName, direction, frameEntry.frame ?? 0);
          textureRegistry.set(frameKey, texture);
          records.push({
            key: frameKey,
            frame: frameEntry.frame ?? 0,
            delay: frameEntry.delay ?? null,
            atlas: atlasName,
            texture,
          });
        });
        pendingSort.set(animationKey, records);
      });
    });
  });

  pendingSort.forEach((records, animationKey) => {
    records.sort((a, b) => a.frame - b.frame);
    animationRegistry.set(animationKey, records);
  });

  atlasMetadata.set(atlasName, {
    image: atlasData.image,
    meta: atlasData.meta ?? {},
    icons,
  });
}

export async function preloadAtlases(entries) {
  const tasks = entries.map((entry) => loadAtlasEntry(entry));
  return Promise.all(tasks);
}

export function getTexture(icon, state, options = {}) {
  const direction = options.direction ?? DEFAULT_DIRECTION;
  const frame = options.frame ?? 0;
  const key = makeFrameKey(icon, state, direction, frame);
  const texture = textureRegistry.get(key);
  if (!texture) {
    throw new Error(`Texture not found for ${key}. Ensure the atlas has been preloaded.`);
  }
  return texture;
}

export function getAnimation(icon, state, direction = DEFAULT_DIRECTION) {
  const key = makeAnimationKey(icon, state, direction);
  const frames = animationRegistry.get(key);
  if (!frames) {
    throw new Error(`Animation frames missing for ${key}.`);
  }
  return frames;
}

export function hasTexture(icon, state, options = {}) {
  const direction = options.direction ?? DEFAULT_DIRECTION;
  const frame = options.frame ?? 0;
  return textureRegistry.has(makeFrameKey(icon, state, direction, frame));
}

export function clearAtlases() {
  textureRegistry.clear();
  animationRegistry.clear();
  atlasMetadata.clear();
}

export function getAtlasMetadata() {
  return atlasMetadata;
}
