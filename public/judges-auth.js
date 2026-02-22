(function (global) {
  const STORAGE_KEY = "maple_judge_api_key";
  const SESSION_KEY = "maple_authenticated";
  const AUTH_EVENT_KEY = "maple_auth_event";

  function resolveApiKeyFromSession() {
    // Authentication is disabled globally; no API key is required or persisted.
    return "";
  }

  function headersWithKey() {
    return {};
  }

  function persistApiKey() {
    sessionStorage.removeItem(STORAGE_KEY);
    localStorage.removeItem(STORAGE_KEY);
    return "";
  }

  function emitAuthEvent(type) {
    try {
      localStorage.setItem(
        AUTH_EVENT_KEY,
        JSON.stringify({
          type: String(type || "unknown"),
          at: Date.now(),
        })
      );
    } catch {
      // ignore storage failures
    }
  }

  async function checkSession() {
    sessionStorage.setItem(SESSION_KEY, "1");
    return true;
  }

  async function logout() {
    sessionStorage.removeItem(SESSION_KEY);
    sessionStorage.removeItem(STORAGE_KEY);
    localStorage.removeItem(STORAGE_KEY);
    emitAuthEvent("logout");
  }

  global.MapleAuth = {
    STORAGE_KEY,
    SESSION_KEY,
    AUTH_EVENT_KEY,
    resolveApiKeyFromSession,
    headersWithKey,
    persistApiKey,
    checkSession,
    logout,
    emitAuthEvent,
  };
})(window);
