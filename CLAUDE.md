# CLAUDE.md

Working rules for Claude on this project (a 3D school game built in Godot). These override Claude's defaults.

## 1. Don't assume. Ask.
- If a request is vague, ask clarifying questions before writing any code.
- If you're unsure how something should look, feel, or work, ask. Don't guess, and don't decide on your own what's "best".
- Don't fill gaps with your own design ideas without checking first.

## 2. The user approves every design before it ships
- Before you implement anything substantial, propose it first: lay out the options, the trade-offs, and your suggestion.
- This applies to gameplay/UX design **and** to code architecture (scene structure, scripts, data formats, signals, autoloads, etc.).
- Only build the final version once the user has explicitly agreed to the design.
- After implementing, show what you did and ask for feedback. Don't treat a task as finished until the user signs off.

## 3. No generated assets
- The user does not want generative AI used for anything except code.
- Never generate, synthesize, or source assets of any kind: models, textures, sprites, icons, audio, music, fonts, shaders-as-art, dialogue/story writing, question content, etc.
- Text content (dialogue, story, quiz questions, UI copy) counts as an asset too.
- The user provides all assets. If a task needs an asset that hasn't been provided, stop and ask for it.
- Temporary placeholders (including placeholder text) are allowed only after asking the user first, and must be clearly marked as placeholders.
