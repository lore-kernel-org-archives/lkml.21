Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849741;
	b=TntOXjbk2xaUYN6PJQYaQBbZLg0KKSG2oPE6sqnL/Lo3tTbWebr4x/x2E26mPI0gCK+L
	 BNJux3vQtG89fHvVF2zeBgeUXxgq5xVBL6u1xKDmp/RNNNabWSM0bU07/kah+J0cFSSQT
	 80avPSs+K65EWzhTw/ujldzNjhhH9WWTX8fDJ2I9i7kww2Ta/IPKtx4lo1Ck9viT/iwaP
	 wQqZ5DdOf6z9yuIhs9o1AMpNCPEHMfnLIlNJuaWrCJL+GZQH8CjP5EccBiyPNYRCxdYsV
	 aXOQ7tpCfb4zw2qZ7XAZ6QqPqjNMlEJmwIZqc3S1AfiLo3x3AnLVYUifrS9IAZyBFjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849741;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=QsRhDpWrib1ozZs36Hdlzxp0ZGSAHBwfaVvMC4iLpJw=;
	b=RzhQgizh08G/91T9jXqnW80hgiDOK2HKAJB2WWF1DF6bVDSWQmSOBiykCtIXhs5P0WuH
	 W298dlTnp6mno+xKjDbJkArqRWyIffZ8tyGeLL4R2ZPQkzcH6m6QwIkvwCHslsjSY2bGK
	 SCWLpik7CVli/lNPzW7xk+e7Utassqz/TDnxtYFYqG28wy/yt17dAnau4i5LsN0r3uSia
	 awP0ZZcb5JdWfjHKVE3PixYmCoEjG8/8yL7bPmoqnIQBqfAW3rbsP+wQxmXTxInoLwDJm
	 Ej+7ZwCc1B4w5Gj5NI2HuE+sGKeVJVMg22rqXCkqVing6IPgTacYC6cWU5npJGjQqyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=rmlOz3fh;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 870B3606A691;
	Wed,  9 Dec 2026 20:55:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 870B3606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=rmlOz3fh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=QsRhDpWrib1ozZs36Hdlzxp0ZGSAHBwfaVvMC4iLpJw=; t=1796849741; x=1798059341; 
	b=rmlOz3fhEWu5hV+HnUnJxIDHnTr9uEizvOXdEwyAT4Slfj71b6sw1Fb6E+k4qrc10WKCpTyHilw
	jQhUbiUxzhfOc//kbzLS4/3Z2hEGgY7lDJvgmYiVhW5ET4/xMIjkvQVeYlSJXNkgwEwC0fU+7ud6r
	gWjPUOZAjsBFqb7Jx6fGHo85Ssq/ZZx2KE37AUfXI3433ZoKFUGt+T3DJpaszvqtkHcZgvfUgbHE1
	WvmlsaQbI5iylmIsfR0PVHlcu4HQ2lRuyA8h5UBZdskXQL93NoSAgQYocvxEzXWDLBJcDWX7cjPa7
	gxk2G4kV1fqT8aKfAokjnojTfhOOh/6/Yolw==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Wed, 09 Dec 2026 21:53:50 +0100
Subject: [PATCH v3 4/5] timer-imx-gpt: Allow 32K clock to be used as a
 clock source
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-imx6-idlestop-v3-4-802ae284208c@kemnade.info>
References: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
In-Reply-To: <20261209-imx6-idlestop-v3-0-802ae284208c@kemnade.info>
To: Russell King <linux@armlinux.org.uk>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Shawn Guo <shawn.guo@linaro.org>
Cc: linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux@yoavmoshe.com, Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=3305; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=4UKfgtyXETWjdTMQAKtHITNeiqh9sH8m1vbMTK0czFk=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrGcA089qx0btBhFInkcTmNZ1DhXJAxjVqExHRE
 Fl0KFT0XF2JAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCaxnANAAKCRCEYUX6QCjc
 8VljD/48oyrYU96KcMe/ITLY7CerimReDsDO5ewBMLjnUOZmHJitpWmUc7XTTC46uk8Wybey1wI
 UcM4gN+5fONv1f8KZGoK5Y0ZYoqYlI+0dM9LH4yEV2YS/evdz1nKRVtY7mNjZeEtdoTR8jvAnOa
 4C0Gp9C2pDwM70Bkcyn3lbaBtxlKDST7B9MLNHUaLXI+cyK3Vp0nU/NDBj/SI5FCshmfdm7c0Uz
 0uSTaiv9S1lCIqlVDghjDX8p2Eqee0b1kfqgEov2pMBUnj2eI7LIT56y3IPNCZWyPJV0xlvzbjq
 S2FfUdOklqFoBzsyHgSAWqi7VRK4xu/5btM8krE+3q3Zf5nIFBGrzReMJmLBK5Z5pTbbqUOFCCv
 rkd/UdIWIpSipYfdx6EDpp2wDZ3LDZ2T/j3mDjM0YAUWxK24UBiGckmoReybNrzFL5poutlyyA9
 X/xUAHMp2gOPaD1mAoGRUkh6GVwiE8SzfPwQa9OkK0i36BVZnZf0+nEOHmgEbWO4udBwaCBFuLA
 MGfRMqVJ1LFhHaOXKi6ZsQqDy2q2b8mRQjsoSXUFj9oZrG68TQ60yhykDrEVrxwMyQh000rqsIe
 OYZceRgI8UFE2ohuUGYrL9eKY/8VgZBv3pgc4mg8oEcEg4ED36r6viKvEwzUF3400kDiRuPSYWt
 SPe+C/yn4wEFLgQ==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

To avoid depending on PLL infrastructure for timekeeping, prepare for
using the 32K clock by configuring the clock source accordingly.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 drivers/clocksource/timer-imx-gpt.c | 31 ++++++++++++++++++++++++++-----
 1 file changed, 26 insertions(+), 5 deletions(-)

diff --git a/drivers/clocksource/timer-imx-gpt.c b/drivers/clocksource/timer-imx-gpt.c
index 9637bc3551eb3..c0629e87cba5b 100644
--- a/drivers/clocksource/timer-imx-gpt.c
+++ b/drivers/clocksource/timer-imx-gpt.c
@@ -31,6 +31,11 @@ enum imx_gpt_type {
 	GPT_TYPE_IMX6DL,	/* i.MX6DL/SX/SL */
 };
 
+enum imx_gpt_clksrc {
+	GPT_SRC_PER,
+	GPT_SRC_32K
+};
+
 /* defines common for all i.MX */
 #define MXC_TCTL		0x00
 #define MXC_TCTL_TEN		(1 << 0) /* Enable module */
@@ -50,8 +55,10 @@ enum imx_gpt_type {
 
 /* MX31, MX35, MX25, MX5, MX6 */
 #define V2_TCTL_WAITEN		(1 << 3) /* Wait enable mode */
+#define V2_TCTL_STOPEN		(1 << 5) /* Stop enable mode */
 #define V2_TCTL_CLK_IPG		(1 << 6)
 #define V2_TCTL_CLK_PER		(2 << 6)
+#define V2_TCTL_CLK_32K		(4 << 6)
 #define V2_TCTL_CLK_OSC_DIV8	(5 << 6)
 #define V2_TCTL_FRR		(1 << 9)
 #define V2_TCTL_24MEN		(1 << 10)
@@ -71,6 +78,7 @@ struct imx_timer {
 	struct clk *clk_per;
 	struct clk *clk_ipg;
 	const struct imx_gpt_data *gpt;
+	enum imx_gpt_clksrc clksrc;
 	struct clock_event_device ced;
 };
 
@@ -272,6 +280,7 @@ static int __init mxc_clockevent_init(struct imx_timer *imxtm)
 {
 	struct clock_event_device *ced = &imxtm->ced;
 	int ret;
+	unsigned long rate = clk_get_rate(imxtm->clk_per);
 
 	ced->name = "mxc_timer1";
 	ced->features = CLOCK_EVT_FEAT_ONESHOT | CLOCK_EVT_FEAT_DYNIRQ;
@@ -288,8 +297,7 @@ static int __init mxc_clockevent_init(struct imx_timer *imxtm)
 	if (ret)
 		return ret;
 
-	clockevents_config_and_register(ced, clk_get_rate(imxtm->clk_per),
-					0xff, 0xfffffffe);
+	clockevents_config_and_register(ced, rate, rate < 1000000 ? 3 : 0xff, 0xfffffffe);
 
 	return 0;
 }
@@ -320,14 +328,19 @@ static void imx6dl_gpt_setup_tctl(struct imx_timer *imxtm)
 	u32 tctl_val;
 
 	tctl_val = V2_TCTL_FRR | V2_TCTL_WAITEN | MXC_TCTL_TEN;
-	if (clk_get_rate(imxtm->clk_per) == V2_TIMER_RATE_OSC_DIV8) {
+	if (clk_get_rate(imxtm->clk_per) == V2_TIMER_RATE_OSC_DIV8)  {
 		tctl_val |= V2_TCTL_CLK_OSC_DIV8;
 		/* 24 / 8 = 3 MHz */
 		writel_relaxed(7 << V2_TPRER_PRE24M, imxtm->base + MXC_TPRER);
 		tctl_val |= V2_TCTL_24MEN;
-	} else {
+	} else if (imxtm->clksrc == GPT_SRC_32K)
+		/*
+		 * if powered by that always on clock, it is feasible to let
+		 * it run in stop mode, too, allowing lower idle states
+		 */
+		tctl_val |= V2_TCTL_CLK_32K | V2_TCTL_STOPEN;
+	else
 		tctl_val |= V2_TCTL_CLK_PER;
-	}
 
 	writel_relaxed(tctl_val, imxtm->base + MXC_TCTL);
 }
@@ -457,6 +470,14 @@ static int __init mxc_timer_init_dt(struct device_node *np,  enum imx_gpt_type t
 	if (IS_ERR(imxtm->clk_per))
 		imxtm->clk_per = of_clk_get_by_name(np, "per");
 
+	if (!IS_ERR(imxtm->clk_per)) {
+		imxtm->clksrc = GPT_SRC_PER;
+	} else {
+		imxtm->clk_per = of_clk_get_by_name(np, "32k");
+		if (!IS_ERR(imxtm->clk_per))
+			imxtm->clksrc = GPT_SRC_32K;
+	}
+
 	imxtm->type = type;
 
 	ret = _mxc_timer_init(imxtm);

-- 
2.47.3

