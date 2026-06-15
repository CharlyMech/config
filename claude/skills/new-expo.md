# new-expo

Scaffold a new Expo React Native project.

## Usage
`/new-expo <project-name>`

## Steps

1. `npx create-expo-app@latest <project-name> --template blank-typescript`
2. Set up folder structure:
   ```
   src/
   ├── app/          # Expo Router screens
   ├── components/
   ├── hooks/
   ├── services/
   ├── store/
   └── types/
   ```
3. Install common deps:
   - `expo-router` (if not included)
   - `@tanstack/react-query`
   - `zustand`
   - `axios` or `ky`
   - `nativewind` (Tailwind for RN)
4. Configure `app.json` with bundle identifier
5. Run `npx expo start`

## Notes
- Use `npx expo` not global `expo-cli` (deprecated)
- EAS build: `eas build --platform all`
