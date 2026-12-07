export type Locale = 'zh-CN' | 'en';
export const homePaths: Record<Locale, string> = { 'zh-CN': '/', en: '/en/' };
export function localeFromPath(path: string): Locale {
  return /^\/en(?:\/|$)/.test(path) ? 'en' : 'zh-CN';
}
