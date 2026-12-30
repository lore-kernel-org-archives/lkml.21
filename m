Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.224.83.79
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798600928;
	b=FbuI6ZHujoeVvOaiWdTUHQUgtcuJSkIOKJWmewPJ6wfkCR4Iig01adbbUhPB+Tgihe3V
	 6YW/XAkMvfi7gqiklAJYwY2zVARqbedKSj+2aF6gTFhACikrROnv1+9CQWojuH/+nw++H
	 ib9BQOgEPLHS+5+VHS2fDhiInDbjkZjcnMb5cfD5uTx1svaBGw5UumO0chdbO5FgFcnCK
	 TXIxK3U0e7Hipp0n5u8JGdllVTcilEXQ5UKwdLfe/R3kmP/gotEx+yUEBHtZuDyxDHYMJ
	 9NTPipe6GTdWeEtwfCjdKa2zqIq5LzR3JlV1VtuwE06hiqbndOPN0mSiakhFYvnXCow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798600928;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=wq866nTgCRh10/ESq+unN+O/BwJpv/DCX2uUmwjo+uM=;
	b=HTdiKIex+V9u0oTdsUsfhZMqykxfeKnK6quBuQbM5NsLRq7wboAxJUFxQZM0PMUHG2QU
	 yEDsUCyaZ+qpfEjttjDTtjenJcgT5b+ZsZF8PSy+pW94EpIhi/mPAPNEtWfu9mFhZi4Jw
	 QRPGehIpybijTWHvYzc+hm1d5PrWEk+uflLqzSSWuGnAgxIb7K3s+P6YEJC7ZEO0TLbCA
	 MUxp/uM/Ei9cOFW7fEWIZX/ywfdhe8OB+dI5+/P4MNvvh0bmevjEcFOUwul8EngqjLNkw
	 55lvZvtxqSNFgWF9cMidYkRP3I1xDQ9HP7+bxxWjEHT1fZPi0mXOFJ5PLGKsarbCa9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=fiO0th3l;
	arc=none smtp.remote-ip=156.224.83.79
Received: from mail-m8379.xmail.ntesmail.com (mail-m8379.xmail.ntesmail.com [156.224.83.79])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88645606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 03:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88645606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=fiO0th3l
Received: from zyb-HP-ProDesk-680-G2-MT.. (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72ae41ffa;
	Wed, 30 Dec 2026 11:21:54 +0800 (GMT+08:00)
From: Damon Ding <damon.ding@rock-chips.com>
To: Vinod Koul <vkoul@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Alexey Charkov <alchark@flipper.net>,
	Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Sandy Huang <hjc@rock-chips.com>,
	Algea Cao <algea.cao@rock-chips.com>,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Damon Ding <damon.ding@rock-chips.com>
Subject: [PATCH v1] phy: rockchip: samsung-hdptx: Support PLL as VOP clock source
Date: Wed, 30 Dec 2026 11:21:50 +0800
Message-Id: <20261230032150.316565-1-damon.ding@rock-chips.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2c4f7f6ff03a8kunm02bef72d51b58
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTh4eVkkdThlNHUMaGRlPTVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=fiO0th3lbxVijToiJ+dtfQ5nAx7XA2IFxyINxq1A94PFs8/rJ4+omxY9rmwych35iQiraEIbL48BIM1sU+rbXUOxNTmVSIxV4nHvvMKeKA6bVtOj5BqVJ7xAlEHhKOrhZP6hrqHO0Qg1lUUnqgfU8/We7Z4vYKl3KXfrQfYdkc4=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=wq866nTgCRh10/ESq+unN+O/BwJpv/DCX2uUmwjo+uM=;
	h=date:mime-version:subject:message-id:from;

The HDPTX PHY PLL can be used as a clock source for RK3576/RK3588 VOP
even when the HDMI/eDP controller is disabled and only the HDPTX PHY is
enabled.

Extend the clock provider to accept the requested pixel clock in this
case and ensure the PHY is runtime-resumed while its clock is prepared.

Signed-off-by: Damon Ding <damon.ding@rock-chips.com>
---
 .../phy/rockchip/phy-rockchip-samsung-hdptx.c | 29 ++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c b/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
index 515646f9cb64..4fb4b5c34e72 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
@@ -422,6 +422,7 @@ struct rk_hdptx_phy {
 	/* clk provider */
 	struct clk_hw hw;
 	bool pll_config_dirty;
+	bool clk_only;
 
 	atomic_t usage_count;
 
@@ -2138,6 +2139,8 @@ static int rk_hdptx_phy_configure(struct phy *phy, union phy_configure_opts *opt
 		if (ret) {
 			dev_err(hdptx->dev, "invalid hdmi params for phy configure\n");
 		} else {
+			hdptx->clk_only = false;
+
 			if (hdptx->hdmi_cfg.mode == PHY_HDMI_MODE_FRL &&
 			    opts->hdmi.frl.set_ffe_level) {
 				dev_dbg(hdptx->dev, "%s ffe_level=%u\n", __func__,
@@ -2217,8 +2220,17 @@ static struct rk_hdptx_phy *to_rk_hdptx_phy(struct clk_hw *hw)
 static int rk_hdptx_phy_clk_prepare(struct clk_hw *hw)
 {
 	struct rk_hdptx_phy *hdptx = to_rk_hdptx_phy(hw);
+	int ret;
+
+	ret = pm_runtime_resume_and_get(hdptx->dev);
+	if (ret)
+		return ret;
+
+	ret = rk_hdptx_phy_consumer_get(hdptx);
+	if (ret)
+		pm_runtime_put_sync(hdptx->dev);
 
-	return rk_hdptx_phy_consumer_get(hdptx);
+	return ret;
 }
 
 static void rk_hdptx_phy_clk_unprepare(struct clk_hw *hw)
@@ -2226,6 +2238,7 @@ static void rk_hdptx_phy_clk_unprepare(struct clk_hw *hw)
 	struct rk_hdptx_phy *hdptx = to_rk_hdptx_phy(hw);
 
 	rk_hdptx_phy_consumer_put(hdptx, true);
+	pm_runtime_put_sync(hdptx->dev);
 }
 
 #define PLL_REF_CLK 24000000ULL
@@ -2405,6 +2418,14 @@ static int rk_hdptx_phy_clk_determine_rate(struct clk_hw *hw,
 {
 	struct rk_hdptx_phy *hdptx = to_rk_hdptx_phy(hw);
 
+	if (hdptx->clk_only || !hdptx->hdmi_cfg.rate) {
+		if (req->rate > HDMI20_MAX_RATE)
+			return -EINVAL;
+
+		hdptx->clk_only = true;
+		return 0;
+	}
+
 	/*
 	 * For uncommitted PLL configuration, invalidate the current clock rate
 	 * to ensure rk_hdptx_phy_clk_set_rate() will be always invoked.
@@ -2428,6 +2449,12 @@ static int rk_hdptx_phy_clk_set_rate(struct clk_hw *hw, unsigned long rate,
 {
 	struct rk_hdptx_phy *hdptx = to_rk_hdptx_phy(hw);
 
+	if (hdptx->clk_only) {
+		hdptx->hdmi_cfg.mode = PHY_HDMI_MODE_TMDS;
+		hdptx->hdmi_cfg.rate = rate;
+		hdptx->hdmi_cfg.bpc = 8;
+	}
+
 	/*
 	 * The link rate would be normally programmed in HW during
 	 * phy_ops.power_on() or clk_ops.prepare() callbacks, but it might
-- 
2.34.1

