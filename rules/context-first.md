# context-first

// 📦 depends on: [[zero-errors]]
// 📤 exports to: [[rules-readme]]

## rule

**never edit blindly. never create duplicates.**

## before modifying a file

```
□ did you read the entire file (not just the area to change)?
□ do you understand its imports and what it exports?
□ did you verify the edit doesn't break consumers?
```

## before creating a file

```
□ did you run grep/glob looking for similar functionality?
□ did you review project conventions (naming, structure)?
□ did you confirm no equivalent module already exists?
```

## prohibited

- editing based on filename without opening it
- creating `auth.ts` when `authenticate-user.ts` already exists
- assuming the content of `package.json`, `tsconfig`, `.env` without reading them
- making massive changes without first mapping dependencies

## stop conditions

if after reading you discover the change impacts >5 files not mentioned by the user → **stop and report** before continuing.

---

✅ applies: mandatory_reading + pre_change_verification
