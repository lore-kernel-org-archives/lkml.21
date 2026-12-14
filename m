Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272473;
	b=iQQKXB/KWlafj185xfOKLvqBV5yG0Ht1iM8hc0y6PxhWP6Z5qvgNgYPlh7OMYsMM/zul
	 f4jBRsGQ5EAAqLR6yf633AgT1obRQTDpWE7dg1id3yr00XlavurC7C0Mtm8CrR2sslhnN
	 yW6NPqrxwBIfLdGCw+leKQlbhpMSAVLQ6NK+oe48KkUXRoOcOwdOENi0GAqZSm+k36jJl
	 PF5qAFnt+m3juOzsb5kgiW9UqHQ7a/DA9MfHjFWr801FHV9b0VO36T+y+S9L4VzqNmSQp
	 jWutWLHZU0vB7MkRaGJont3S3+HpO7c5l6s2VEFuRbgoMbzftOp26tDfdQb5JhAjuBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=53uumFeAayHggi2+fJqdFK7kRGwiHtaqX1m8pzL5MVY=;
	b=dAywizeFOsc+FyOptGsUUyEaenfx3THfmK4/QDYp9IT5o5QwcntwIdtSs4IVw2Ti1yKS
	 ZtnG3mViGXykHUG3LFirfT6oPfwjsVC3FAt4//UdNt/1ZZK/g0SLsaw2mKZ7sFgxWFdKG
	 g7vZwNRP+tMZX/cucmsunZYawMXnHfRpHBJW3g8S1Acorq/y+swGy0W27QwdBGZxJe79u
	 zVoZVgOosRp59NUoOZjnmpO/vhSInVSg8UvzgeIUvMhANVnFw8ycYtEl/pkqUCoQFBshy
	 7hHNp8HM/8z+pFPUYkfWyy5Hhmx7KCMx7xXOyLl0xDWLAJxObmHr6Di1Mv1vMos70Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gpaeNJWZ;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F05B606A321
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:21:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F05B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gpaeNJWZ
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so31939925e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:21:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272472; x=1797877272; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=53uumFeAayHggi2+fJqdFK7kRGwiHtaqX1m8pzL5MVY=;
        b=gpaeNJWZjv8vfYn40ZLUO2LmUG6jof85aSHN+Wiu/76ionrQE7TdGcQ63sRxzLT6Cm
         /oA4v0da6WJ7uQZ/oasGzF6K4l+XrwXaRUUrE6QChvbXjxvfPoNvpzwMUjwn3wBXo0XY
         7u4ylQY9Wo5X5kAaYc930DEyRtg8OuAEdkxWuRyzD+1Vhg+ANgyW5D2wS/16ch8mozaQ
         Aqz+m9TEOHPZ4+tBfSKnW4kes5LxNuQDutVP74C5KH1p/vAipgCBh2rOqrZO2Zwb6BGH
         t7bTIBjDetsCfit/NUUj1xLodcruOWLB0rpaELjVvrLg8D2iq8E6EOIoSC2w7/nE8HEK
         MI1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272472; x=1797877272;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=53uumFeAayHggi2+fJqdFK7kRGwiHtaqX1m8pzL5MVY=;
        b=V1I+mtuUQCNa2somLDc46DFNamoj1J2BGSO6vA18Rn9YyxNUn+O8NKWllZVycS9ywx
         cFh6+NdDM/qf6ZLm83ojeMQ8RMDyJpb1Tut9Q+u/9IeJHrSMpzYYC/rLouiXs3uXN/KS
         +u/594RCgrI63c/cwg0xY/vf+FKQo2Q4s72PtgP2TdikSFmh+3VaNW6RP+ipYo4opEra
         xh82V/pu4nzPbdl3Fq0qgWBfoCDB9npqC2D91773S0cuv/J4b5MaBYFZTH/zU+LjcpK/
         iIs7mqVZxMIpzPwUMwW4GkBjD8q2axlBYdSZzsfj73uCLzYMM8FEnGj88QhaQdRi9lQ0
         pLaA==
X-Forwarded-Encrypted: i=1; AL+hErEOcAV0CBErAQth77xqMhgR7Hasu25a0jCtBRbzpaylR+edZWhk7U4mB8BIvlS+P3GRIqB/z3BlsOf2yWs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+28L4Sx3IlKTnlkrPI/x/Z/XdzzEB49Ho7tq/+8EqhfKN3pfyp
	5MeFE5Eeyy7ZVSmbeV0eWthFjeciSPdl0FJtOqk0oRZ8C/SHuOh5FPn2
X-Gm-Gg: AZFdTZenYwFPjDCB9lpM4cN3cnlvUjDYwcDfRfy473UMXYFYPA6D56V4Z5M5SVZs1+2
	BkPzUcwYc78RfbkKVRYKkeMgwNEn54/NOORl1/NPLHK5LNm+MSiWznsJUz9MK8Q45xPYgiVIujQ
	aEFrZGycMpw+5Tc5/DBj0qAUV7V+zADfyBByBqeQqw/do6Z8eRsZtH6RpLD0zrxMZBKW68EyzUs
	KUqjTvpFyQ8dzYCzJDLbpSnGzlkDXnNHcCwgjTrNGW560hahc/wacjawNy1wJ40zyHYm1YRv6UL
	5PpI7fzd4VpRDtHXh2fLQZG9RzgwXqsuuZqXwhrSgVMQdeePiHsAFYyOaZA9iPPrc+21Rg15T/o
	hhruVWiWgO6cwqT658UFTnCJKtQDi0VK3QD42hnNEtotVAR/FD4E1P0dfDcR5kEWOMMnZDMEhhL
	MCmw2iT0IeatLfFRfyWP78HMCASEvs8wuy4yXsG02p51N6dM3kJ60KkagYlV5vkTbIHBZCLuIqB
	w00WDWM457Fl7A92zfmMO90+2zvTp6u3AmGt7TW6JO2LudfzKxvxDuiFgmfBSWBIn/4lZI3b+JQ
	DIQxA4KS76CWHgEc8+QaTvGu4CcRbY7acmTBV/LI4v7cLpuT2ZnjaTM2x3X29oWf4A==
X-Received: by 2002:a05:600c:3b04:b0:4a2:133:45e1 with SMTP id 5b1f17b1804b1-4bc368957ffmr127489425e9.24.1797272471587;
        Mon, 14 Dec 2026 10:21:11 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ee9e:26e7:a321:f165])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27beed39sm334614085e9.1.2026.12.14.10.21.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:21:11 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Mon, 14 Dec 2026 18:21:10 +0000
Subject: [PATCH v6 3/3] mmc: renesas_sdhi: Add RZ/G3L HS400 support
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
Message-Id: <20261214-sdhi_hs400-v6-3-03c8ec67199b@bp.renesas.com>
References: <20261214-sdhi_hs400-v6-0-03c8ec67199b@bp.renesas.com>
In-Reply-To: <20261214-sdhi_hs400-v6-0-03c8ec67199b@bp.renesas.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797272469; l=13841;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=vl4fbZPEuQBfbP4A8YdZ5V7hk1SKBfmrJVHUZ1fxJd8=;
 b=oiCGTA3e+gegNG657I7KMCyF8ZBW8NhYcWWpWE76CyBqn1IfJsllUvSHVVdWqh60fpn5Vg6Xq
 DsEgUnP5biLB1ewR8L42xx8ug2LXn9bGWYglPb44Rhu9KIMAkbOeeRC
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add HS400 support for the RZ/G3L SoC.

RZ/G3L needs a second HS400 enable register, SDm_SCC_HS400MODE2
(offset 0x020), alongside the existing TMPPORT2 path. Add a
TMIO_MMC_HS400MODE2 flag (bit 16) for controllers that need it.

RZ/G3L HS400 mode does not use internal divider and supports
only one divider value "0" in the SD_CLK_CTRL register.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v5->v6:
- Dropped hs400_clk and use hs400_active only.
- Leave HS400 in renesas_sdhi_set_clock() when ios.timing is no longer
  HS400, instead of checking the clock against MMC_HIGH_52_MAX_DTR.
- Allow renesas_sdhi_clk_update() to reselect the parent rate during
  hs400_complete() on RZ/G3L even while mmc_doing_tune() is set.
v4->v5:
- Added renesas_sdhi_set_tmpport2() to preserve the upper TMPPORT2
  bits (HS400EN) when writing the TMPOUT value on RZ/G3L.
- Using the per-SoC tmpport2 value from of_data for RZ/G3L (HS400EN only).
v3->v4:
- Fixed ios.timing check in renesas_sdhi_set_clock() halves clock
- Fixed premature SCLKEN enable in renesas_sdhi_hs400_complete()
- Fixed overclock in renesas_sdhi_clk_update() for HS400MODE2
v2->v3:
- Clear hs400_active/hs400_clk in renesas_sdhi_reset() after a HW reset.
- Disable SCLKEN before leaving HS400 in renesas_sdhi_set_clock() to
  avoid transiently enabling the clock with stale divider settings.
- Drop the ios.timing check, which bypassed the divider before HS400
  was enabled in hardware and halved the clock; hs400_clk now follows
  hs400_active and the clock is reprogrammed in hs400_complete().
v1->v2:
- Using ios.timing to decide whether the HS400 divider restriction applies
  is wrong: mmc_hs400_to_hs200() lowers the clock while ios.timing is still
  HS400 and then walks through DDR52/HS/HS200 before prepare_hs400_tuning()
  clears the HS400 bits, so the divider could stay at 200 MHz or prohibited
  non-zero dividers could be programmed while HS400 is still enabled. So
  tracking HS400 hardware state for RZ/G3L clock programming using 2
  variables hs400_active and hs400_clk in struct renesas_sdhi.
---
 drivers/mmc/host/renesas_sdhi.h               |   1 +
 drivers/mmc/host/renesas_sdhi_core.c          | 104 ++++++++++++++++++++++----
 drivers/mmc/host/renesas_sdhi_internal_dmac.c |   4 +-
 include/linux/platform_data/tmio.h            |   3 +
 4 files changed, 97 insertions(+), 15 deletions(-)

diff --git a/drivers/mmc/host/renesas_sdhi.h b/drivers/mmc/host/renesas_sdhi.h
index a1e79cc847a3..636146e526b8 100644
--- a/drivers/mmc/host/renesas_sdhi.h
+++ b/drivers/mmc/host/renesas_sdhi.h
@@ -96,6 +96,7 @@ struct renesas_sdhi {
 	const u8 *adjust_hs400_calib_table;
 	bool needs_adjust_hs400;
 	bool card_is_sdio;
+	bool hs400_active;	/* HS400 enabled in hardware */
 
 	/* Tuning values: 1 for success, 0 for failure */
 	DECLARE_BITMAP(taps, BITS_PER_LONG);
diff --git a/drivers/mmc/host/renesas_sdhi_core.c b/drivers/mmc/host/renesas_sdhi_core.c
index 0e105512baba..f9a7aff6a7e3 100644
--- a/drivers/mmc/host/renesas_sdhi_core.c
+++ b/drivers/mmc/host/renesas_sdhi_core.c
@@ -133,9 +133,10 @@ static int renesas_sdhi_clk_enable(struct tmio_mmc_host *host)
 static unsigned int renesas_sdhi_clk_get_rate(struct tmio_mmc_host *host,
 					      struct clk *clk)
 {
+	struct renesas_sdhi *priv = host_to_priv(host);
 	unsigned int freq = clk_get_rate(clk);
 
-	if (host->pdata->flags & TMIO_MMC_INTERNAL_DIVIDER)
+	if ((host->pdata->flags & TMIO_MMC_INTERNAL_DIVIDER) && !priv->hs400_active)
 		freq /= 2;
 
 	return freq;
@@ -149,14 +150,22 @@ static unsigned int renesas_sdhi_clk_update(struct tmio_mmc_host *host,
 	unsigned int freq, diff, best_freq = 0, diff_min = ~0;
 	unsigned int new_clock, clkh_shift = 0;
 	unsigned int new_upper_limit;
-	int i;
+	int i, max_shift;
 
 	/*
 	 * We simply return the current rate if a) we are not on a R-Car Gen2+
 	 * SoC (may work for others, but untested) or b) if the SCC needs its
 	 * clock during tuning, so we don't change the external clock setup.
 	 */
-	if (!(host->pdata->flags & TMIO_MMC_MIN_RCAR2) || mmc_doing_tune(host->mmc))
+	if (!(host->pdata->flags & TMIO_MMC_MIN_RCAR2))
+		return renesas_sdhi_clk_get_rate(host, priv->clk);
+
+	/*
+	 * hs400_complete() runs while the core is flagged as tuning, but the
+	 * HS400 divider bypass needs the parent rate to be reselected.
+	 */
+	if (mmc_doing_tune(host->mmc) &&
+	    !((host->pdata->flags & TMIO_MMC_HS400MODE2) && priv->hs400_active))
 		return renesas_sdhi_clk_get_rate(host, priv->clk);
 
 	if (priv->clkh) {
@@ -181,7 +190,13 @@ static unsigned int renesas_sdhi_clk_update(struct tmio_mmc_host *host,
 	 * for 533.333333 MHz will selects a slower 400 MHz due to rounding
 	 * error (533333333 Hz / 4 * 4 = 533333332 Hz < 533333333 Hz)).
 	 */
-	for (i = min(ilog2(host->pdata->max_divider), ilog2(UINT_MAX / new_clock)); i >= 0; i--) {
+	/* RZ/G3L HS400 bypasses the SD_CLK divider, so only shift 0 is valid */
+	if ((host->pdata->flags & TMIO_MMC_HS400MODE2) && priv->hs400_active)
+		max_shift = 0;
+	else
+		max_shift = ilog2(host->pdata->max_divider);
+
+	for (i = min(max_shift, ilog2(UINT_MAX / new_clock)); i >= 0; i--) {
 		freq = clk_round_rate(ref_clk, new_clock << i);
 		new_upper_limit = (new_clock << i) + ((new_clock << i) >> 10);
 		if (freq > new_upper_limit) {
@@ -226,14 +241,30 @@ static void renesas_sdhi_sclken(struct tmio_mmc_host *host, bool enable)
 	}
 }
 
+static void __renesas_sdhi_reset_hs400_mode(struct tmio_mmc_host *host,
+					    struct renesas_sdhi *priv);
+
 static void renesas_sdhi_set_clock(struct tmio_mmc_host *host,
 				   unsigned int new_clock)
 {
+	struct renesas_sdhi *priv = host_to_priv(host);
 	unsigned int clk_margin;
 	u64 clk = 0, clock;
 
 	renesas_sdhi_sclken(host, false);
 
+	if (host->pdata->flags & TMIO_MMC_HS400MODE2) {
+		/*
+		 * While HS400 is enabled in hardware only divider 0 is allowed.
+		 * Leaving HS400 (e.g. mmc_hs400_to_hs200()) lowers the clock
+		 * before the core calls prepare_hs400_tuning(), so disable
+		 * HS400 here once the timing is no longer HS400.
+		 */
+		if (priv->hs400_active && new_clock &&
+		    host->mmc->ios.timing != MMC_TIMING_MMC_HS400)
+			__renesas_sdhi_reset_hs400_mode(host, priv);
+	}
+
 	if (new_clock == 0) {
 		host->mmc->actual_clock = 0;
 		goto out;
@@ -253,12 +284,23 @@ static void renesas_sdhi_set_clock(struct tmio_mmc_host *host,
 
 	/* 1/1 clock is option */
 	if ((host->pdata->flags & TMIO_MMC_CLK_ACTUAL) && ((clk >> 22) & 0x1)) {
-		if (!(host->mmc->ios.timing == MMC_TIMING_MMC_HS400))
+		bool hs400 = (host->pdata->flags & TMIO_MMC_HS400MODE2) ?
+			     priv->hs400_active :
+			     host->mmc->ios.timing == MMC_TIMING_MMC_HS400;
+
+		if (!hs400)
 			clk |= SDHI_SD_CLK_CTL_DIV1;
 		else
 			clk &= ~SDHI_SD_CLK_CTL_DIV1;
 	}
 
+	/*
+	 * RZ/G3L SoC HS400 mode has only 1 divider value.
+	 * Other divider values are prohibited
+	 */
+	if ((host->pdata->flags & TMIO_MMC_HS400MODE2) && priv->hs400_active)
+		clk = 0;
+
 	clock = clk & host->pdata->clk_div_mask;
 	if (clock != SDHI_SD_CLK_CTL_DIV1)
 		host->mmc->actual_clock /= (1 << (ffs(clock) + 1));
@@ -315,6 +357,7 @@ static int renesas_sdhi_card_busy(struct mmc_host *mmc)
 #define SH_MOBILE_SDHI_SCC_TMPPORT5	0x018
 #define SH_MOBILE_SDHI_SCC_TMPPORT6	0x01A
 #define SH_MOBILE_SDHI_SCC_TMPPORT7	0x01C
+#define RZG3L_SDHI_SCC_HS400MODE2	0x020
 #define RZG3L_SDHI_SCC_HWADJ4		0x022
 
 #define SH_MOBILE_SDHI_SCC_DTCNTL_TAPEN		BIT(0)
@@ -351,6 +394,9 @@ static int renesas_sdhi_card_busy(struct mmc_host *mmc)
 #define SH_MOBILE_SDHI_SCC_TMPPORT_DISABLE_WP_CODE	0xa5000000
 #define SH_MOBILE_SDHI_SCC_TMPPORT_CALIB_CODE_MASK	0x1f
 #define SH_MOBILE_SDHI_SCC_TMPPORT_MANUAL_MODE		BIT(7)
+#define RZG3L_SDHI_SCC_HS400MODE2_HS400EN2		BIT(0)
+
+#define RZG2L_SDHI_SCC_TMPPORT2_TMPOUT		GENMASK(15, 0)
 
 static inline u32 sd_scc_read32(struct tmio_mmc_host *host,
 				struct renesas_sdhi *priv, int addr)
@@ -365,6 +411,18 @@ static inline void sd_scc_write32(struct tmio_mmc_host *host,
 	writel(val, priv->scc_ctl + (addr << host->bus_shift));
 }
 
+static void renesas_sdhi_set_tmpport2(struct tmio_mmc_host *host, u32 tmpport2)
+{
+	struct renesas_sdhi *priv = host_to_priv(host);
+	u32 val = tmpport2;
+
+	if (host->pdata->flags & TMIO_MMC_HS400MODE2)
+		val |= sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2) &
+		       ~RZG2L_SDHI_SCC_TMPPORT2_TMPOUT;
+
+	sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2, val);
+}
+
 static void renesas_sdhi_set_hw_adjustment_delay(struct tmio_mmc_host *host,
 						 bool force_clear)
 {
@@ -375,14 +433,12 @@ static void renesas_sdhi_set_hw_adjustment_delay(struct tmio_mmc_host *host,
 		return;
 
 	if (host->mmc->ios.signal_voltage == MMC_SIGNAL_VOLTAGE_330 || force_clear) {
-		sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2,
-			       RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_3_3V);
+		renesas_sdhi_set_tmpport2(host, RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_3_3V);
 		if (hwadj2)
 			sd_scc_write32(host, priv, RZG3L_SDHI_SCC_HWADJ2,
 				       RZG3L_SDHI_SCC_HWADJ2_3_3V);
 	} else {
-		sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2,
-			       RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_1_8V);
+		renesas_sdhi_set_tmpport2(host, RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_1_8V);
 		if (hwadj2)
 			sd_scc_write32(host, priv, RZG3L_SDHI_SCC_HWADJ2,
 				       RZG3L_SDHI_SCC_HWADJ2_1_8V);
@@ -488,6 +544,12 @@ static void renesas_sdhi_hs400_complete(struct mmc_host *mmc)
 		       host->pdata->tmpport2 |
 		       sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2));
 
+	if (host->pdata->flags & TMIO_MMC_HS400MODE2)
+		sd_scc_write32(host, priv, RZG3L_SDHI_SCC_HS400MODE2,
+			       RZG3L_SDHI_SCC_HS400MODE2_HS400EN2);
+
+	priv->hs400_active = true;
+
 	sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_DTCNTL,
 		       SH_MOBILE_SDHI_SCC_DTCNTL_TAPEN |
 		       sd_scc_read32(host, priv,
@@ -515,7 +577,11 @@ static void renesas_sdhi_hs400_complete(struct mmc_host *mmc)
 		       SH_MOBILE_SDHI_SCC_CKSEL_DTSEL |
 		       sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_CKSEL));
 
-	renesas_sdhi_sclken(host, true);
+	/* Reprogram the clock now that the HS400 divider bypass is active */
+	if (host->pdata->flags & TMIO_MMC_HS400MODE2)
+		renesas_sdhi_set_clock(host, host->mmc->ios.clock);
+	else
+		renesas_sdhi_sclken(host, true);
 
 	if (priv->adjust_hs400_calib_table)
 		priv->needs_adjust_hs400 = true;
@@ -609,11 +675,9 @@ static void renesas_sdhi_adjust_hs400_mode_disable(struct tmio_mmc_host *host)
 	sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT3, 0);
 }
 
-static void renesas_sdhi_reset_hs400_mode(struct tmio_mmc_host *host,
-					  struct renesas_sdhi *priv)
+static void __renesas_sdhi_reset_hs400_mode(struct tmio_mmc_host *host,
+					    struct renesas_sdhi *priv)
 {
-	renesas_sdhi_sclken(host, false);
-
 	/* Reset HS400 mode */
 	sd_ctrl_write16(host, CTL_SDIF_MODE, ~SDIF_MODE_HS400 &
 			sd_ctrl_read16(host, CTL_SDIF_MODE));
@@ -624,9 +688,20 @@ static void renesas_sdhi_reset_hs400_mode(struct tmio_mmc_host *host,
 		       ~host->pdata->tmpport2 &
 		       sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2));
 
+	if (host->pdata->flags & TMIO_MMC_HS400MODE2)
+		sd_scc_write32(host, priv, RZG3L_SDHI_SCC_HS400MODE2, 0x0);
+
+	priv->hs400_active = false;
+
 	if (sdhi_has_quirk(priv, hs400_calib_table) || sdhi_has_quirk(priv, hs400_bad_taps))
 		renesas_sdhi_adjust_hs400_mode_disable(host);
+}
 
+static void renesas_sdhi_reset_hs400_mode(struct tmio_mmc_host *host,
+					  struct renesas_sdhi *priv)
+{
+	renesas_sdhi_sclken(host, false);
+	__renesas_sdhi_reset_hs400_mode(host, priv);
 	renesas_sdhi_sclken(host, true);
 }
 
@@ -679,6 +754,7 @@ static void renesas_sdhi_reset(struct tmio_mmc_host *host, bool preserve)
 				sd_ctrl_write32(host, CTL_SD_STATUS, sd_status);
 
 			priv->needs_adjust_hs400 = false;
+			priv->hs400_active = false;
 			renesas_sdhi_set_clock(host, host->clk_cache);
 
 			/* Ensure default value for this driver. */
diff --git a/drivers/mmc/host/renesas_sdhi_internal_dmac.c b/drivers/mmc/host/renesas_sdhi_internal_dmac.c
index 8d50b652de9d..6aab5b9c522b 100644
--- a/drivers/mmc/host/renesas_sdhi_internal_dmac.c
+++ b/drivers/mmc/host/renesas_sdhi_internal_dmac.c
@@ -167,7 +167,8 @@ static const struct renesas_sdhi_of_data of_data_rzg3l = {
 	.tmio_flags	= TMIO_MMC_HAS_IDLE_WAIT | TMIO_MMC_CLK_ACTUAL |
 			  TMIO_MMC_HAVE_CBSY | TMIO_MMC_MIN_RCAR2 |
 			  TMIO_MMC_64BIT_DATA_PORT | TMIO_MMC_TUNING_DELAY |
-			  TMIO_MMC_INTERNAL_DIVIDER | TMIO_MMC_HWADJ,
+			  TMIO_MMC_INTERNAL_DIVIDER | TMIO_MMC_HWADJ |
+			  TMIO_MMC_HS400MODE2,
 	.capabilities	= MMC_CAP_SD_HIGHSPEED | MMC_CAP_SDIO_IRQ |
 			  MMC_CAP_CMD23 | MMC_CAP_WAIT_WHILE_BUSY,
 	.capabilities2	= MMC_CAP2_NO_WRITE_PROTECT | MMC_CAP2_MERGE_CAPABLE,
@@ -182,6 +183,7 @@ static const struct renesas_sdhi_of_data of_data_rzg3l = {
 	.clk_mask	= 0x200000200,
 	.max_divider	= 2048,
 	.clk_div_mask	= GENMASK(9, 0),
+	.tmpport2	= SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN,
 };
 
 static const u8 r8a7796_es13_calib_table[2][SDHI_CALIB_TABLE_MAX] = {
diff --git a/include/linux/platform_data/tmio.h b/include/linux/platform_data/tmio.h
index 274288a327aa..ce675324c975 100644
--- a/include/linux/platform_data/tmio.h
+++ b/include/linux/platform_data/tmio.h
@@ -59,6 +59,9 @@
 /* Some controllers have hw adjustment delay */
 #define TMIO_MMC_HWADJ			BIT(15)
 
+/* Some controllers have HS400MODE2 */
+#define TMIO_MMC_HS400MODE2		BIT(16)
+
 struct tmio_mmc_data {
 	void				*chan_priv_tx;
 	void				*chan_priv_rx;

-- 
2.43.0

