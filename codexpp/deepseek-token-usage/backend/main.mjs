export default () => ({
  async balance() {
    const response = await fetch("http://127.0.0.1:3425/v1/magpie/quotas", {
      headers: { Accept: "application/json" },
    });
    if (!response.ok) throw new Error(`HTTP ${response.status}`);
    const payload = await response.json();
    const item = Array.isArray(payload?.data)
      ? payload.data.find((entry) => entry?.provider === "deepseek")
      : null;
    const value = item?.balance;
    if (value == null) throw new Error("Magpie 没返回 DeepSeek 余额");
    return { value, readAt: item?.readAt || "" };
  },
});