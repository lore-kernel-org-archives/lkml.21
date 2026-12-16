Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430699;
	b=kqAheVk1zUj5Ok3IOXM7YpiWahTeOmx9eweR0vTY5dX4NMV0MBcQ3sxriWOLaxer1zVD
	 9OuZJEdSZ98fyLcyi1LJ4hHWF1M8LlPtsb+clRqAc0J4S/8C6U6vD7tcHXhzjfpMOXlY5
	 ulwFJU5lKp3iEwspNTDViLVjfwcbueFTbzZwqcp4tqLV2YsuVO/9MbGhwKXbf6APZ3iRZ
	 XVeHE3hwmKoIE2Wv6GJUYUpoXALaUdw85bE7ytUP4M5VkIys0g1i73uowxg68KIt5pIID
	 F6/f/MeSF7V02WyoSzQEFF4T+cuSExDPUoCLRgScpMishbOUjiTdudhU3liQ+CYzGWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PEzbQ48++gG21a/FdCzTygF0e9dm6t5lVC8Xdd992/0=;
	b=TsfW7BrcJpLmaPp+08QO4aqAeC9l38e5eFGXnK1l+SZRfOXwodmdR4YZ5WSx/Ke15Fhl
	 fB5gHNbBaFTeqcEx6HFDiCPUkcsx5a0+oHg9CrIXXAxFNkNsu/sh+h2ukQfM3x1QjYBbp
	 Y5awE5xB61t4KdLqG8RyJ53XjRGirUkhM/hHjUzYHeLadAjtTDSooxZGiTBhS3eMdUgR9
	 hi6As9OjcdLzJyh31mjxcEVzsVzmqZb48giTBqodtctVqCCdJN49RAODpTf7kfXfxkgKZ
	 nUHYVtq0C1o6Cu35JFUM/ReCVIqJ+CKWpj65Xy7dzA2wNX3rhlVi1tUhugI14CuZY5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uvp2ZAjz;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8693606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:18:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8693606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uvp2ZAjz
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-49412eb1474so1258312f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:18:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797430697; x=1798035497; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PEzbQ48++gG21a/FdCzTygF0e9dm6t5lVC8Xdd992/0=;
        b=uvp2ZAjzJlF2A277zXWu0DKJePNMdmY74BAWqsM+chO8toUNNnglACAvBS6rsg7x36
         VbFeuzCsynwNQoJjfDH+kKoOw63a4hG01v17YeSanuAz77/zpNZjGxf88Dvf5MjFWPkn
         c+4ddxUnWAhMYfR86n5dQLpycbeIJML1YuY0piV4JaVTVMiLi6yQCbvy2uhr6UXhg9Ts
         3UIIJOVG1dSCyIZL08YNCH1FrpzMZJv/NrpGPLCVqmEGV93th6sO5fVrkOT2CLals2z+
         GYEsOfux/JErKGahRe4roREcXmJTileOpo7gTDjHljFnx6udV5i9kqS0+lSyV7T3rFrR
         G/ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430697; x=1798035497;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PEzbQ48++gG21a/FdCzTygF0e9dm6t5lVC8Xdd992/0=;
        b=sZBhDBaUwGJCIFXJai7wMrgZiJ7XMAc48AUe2IG7QjTaSYU5jh2V2++k07jBT3pGsz
         OLS2WJMcDdrG6J47RVP4rFNr/39Wt/vWj1+daENZFvysuOz8c8ETNtGuXNXzUT6C+Eyc
         +qznXlnuIbgfMvodVDHBPjYf4GZPB8LkluM9PQ3+ivJTr3sGkdGIzmsNJ4vjQa4OfJZ3
         U1dWlsFnnKuVuXCbejF5VW6wzh2vUJAayz90S97IQAJggUaHFOb14rBDIJtNqjqVZuks
         hyRSY/rvt1vheXULYW6ZNd9TcG6n0mFLqAnTVmFK2JgBawltAEuH8vROddgBVcRSFA2E
         qpag==
X-Forwarded-Encrypted: i=1; AL+hErFhDXO6mKSx1F0Hp58V7rytT0RByrBM4e4si7ahPvRCEJwxsnzGIRJtXerAoH+mrTkBdhl9gVPD7UP7ur0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFibHfE/YpRyjkruCOabB7kHCzjPP8ptzMxSC0gP/lDsjGbNE/n
	UXvOziYq0gi8X9vPYQEMN4pK82PaBUxfaxut0sJaezwaUqU2bFoKUUah
X-Gm-Gg: AZFdTZd0Bh9uhhCCATMQvzcwpEQMPDD7z36jdAzo5K+9MPjdLF8tD5jHyJyXLWNM0Vz
	TfsYMWvzLYsS1zso1c91xSwDjF+tNfXDUroYCAR/BTaPNaDo8vnqIj/lh923oVMNSLmyL7Uo4bs
	QNzZ60ey0ouPoMaNiGKMvgRr7OzUFXVle9Fm/cTLrEbnBFlUq0h+rroyar6FJ/rWIqM7V7RLaSJ
	ILvQeWNR5tBWPeE2gIX/1hwei4n3714vnZmulfzEOC6ji6gbN75mTVcgbtMBf64hYxAvAOS+MqL
	qEvfUmDKOWTUJuWLfTMhHQkSSvmxpKSn0gXRgbmw8QEoBtjbiHvnua5LL9zgIwWillC76O2T+Jz
	rr0xIOx9WHWmWLvN+wY1ZveVTZMh/L4uZQbxHoiy77+AqrfLgtAUi3+feat2R+I9Q7SOtlbHIZW
	fkylHCb39JtwMIw4spW2bvJNthX/grTY9Vf7qF+U9rYB6ekLG+JX4j6Dlt9KYuKGg6Wp9LGUhV5
	94EI9CZrZvfU0HxYne9zh/TjExTYJWx9t6HfY7zxD5C/NMJAWnFmpRRjEOZuGOp1ovidqvwdQlX
	lDAfr3buGm7Qh8i9hCbuMKquqBtCmy6N/B9HE4kYkTrUsGL9TM7ZqzJi
X-Received: by 2002:a05:6000:29cd:b0:48d:f470:6b3e with SMTP id ffacd0b85a97d-4ea5bb7e0fdmr3903740f8f.13.1797430696782;
        Wed, 16 Dec 2026 06:18:16 -0800 (PST)
Received: from vitor-21h1cto1ww ([2001:8a0:c4c6:f00:35f3:e36b:1495:eb04])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm6821509f8f.4.2026.12.16.06.18.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:18:15 -0800 (PST)
From: Vitor Soares <ivitro@gmail.com>
To: Liu Ying <victor.liu@nxp.com>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Cc: Vitor Soares <vitor.soares@toradex.com>,
	dri-devel@lists.freedesktop.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/bridge: imx93-mipi-dsi: Fix D-PHY PLL VCO divider
Date: Wed, 16 Dec 2026 14:18:06 +0000
Message-ID: <20261216141806.987056-2-ivitro@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Vitor Soares <vitor.soares@toradex.com>

On a Toradex Lino iMX93 with the Toradex Capacitive Touch Display 7" DSI
(1024x600, 54 MHz pixel clock, 4 lanes), the panel shows no image and the
TI SN65DSI83 bridge on the display reports DSI sync errors:

  sn65dsi83 2-002c: Unexpected link status 0x80
  sn65dsi83 2-002c: reset the pipe
  sn65dsi83 2-002c: reset the pipe
  ...

The bridge error status stays at 0x81 (CHA_SYNCH_ERR, PLL_UNLOCK) and the
driver resets the pipe every second.

The driver computes M and N with Fvco_div = 8 / DIV_ROUND_UP(Fout, 80 MHz),
but the hardware divides by the Fvco_div that vco_cntl[5:4] selects from
vco_prop_map[]. The two disagree for lane rates of 160 < rate < 166,
320 < rate < 332 and 640 < rate < 662 Mbps, where the PLL then runs at
half the requested rate.

This mode requires a lane rate of 324 Mbps (54 MHz x 24 bpp / 4 lanes).
The driver programs M = 81, N = 6 for Fvco_div = 2, but vco_cntl = 0x27
selects Fvco_div = 4, so the lanes run at 162 Mbps.

Derive Fvco_div from the vco_cntl value that is programmed, so that M and
N always match the hardware divider. The Renesas R-Car DSI driver derives
the divider for R-Car V3U from vco_cntrl[5:4] in the same way. Lane rates
where the two dividers agree get the same M, N and divider as before.

Fixes: ce62f8ea7e3f ("drm/bridge: imx: Add i.MX93 MIPI DSI support")
Cc: stable@vger.kernel.org
Signed-off-by: Vitor Soares <vitor.soares@toradex.com>
---
NXP fixed the same mismatch in their downstream i.MX93 D-PHY driver,
commit 473155e2a5ad ("LF-15978 phy: imx93-mipi-dphy: Fix MIPI DPHY Fout
for some frequencies"), which also takes the divider from vco_cntrl[5:4].
---
 drivers/gpu/drm/bridge/imx/imx93-mipi-dsi.c | 33 +++++++++++----------
 1 file changed, 18 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/bridge/imx/imx93-mipi-dsi.c b/drivers/gpu/drm/bridge/imx/imx93-mipi-dsi.c
index 6453ea779606..82534fd25b86 100644
--- a/drivers/gpu/drm/bridge/imx/imx93-mipi-dsi.c
+++ b/drivers/gpu/drm/bridge/imx/imx93-mipi-dsi.c
@@ -76,7 +76,6 @@
 #define REF_CLK_RATE_MIN		MHZ(2)
 #define FOUT_MAX			MHZ(1250)
 #define FOUT_MIN			MHZ(40)
-#define FVCO_DIV_FACTOR			MHZ(80)
 
 #define MBPS(x)				((x) * 1000000UL)
 
@@ -89,6 +88,9 @@
 #define N_MAX				16U
 #define N_MIN				1U
 
+/* struct dphy_pll_vco_prop::vco_cntl[5:4]: VCO divider 1, 2, 4 or 8 */
+#define VCO_CNTL_FVCO_DIV_MASK		GENMASK(5, 4)
+
 struct imx93_dsi {
 	struct device *dev;
 	struct regmap *regmap;
@@ -216,6 +218,18 @@ static inline unsigned long data_rate_to_fout(unsigned long data_rate)
 	return data_rate / 2;
 }
 
+static u8 dphy_pll_get_vco(struct phy_configure_opts_mipi_dphy *dphy_opts)
+{
+	unsigned long fout = data_rate_to_fout(dphy_opts->hs_clk_rate) / MHZ(1);
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(vco_prop_map); i++)
+		if (fout <= vco_prop_map[i].max_fout)
+			return vco_prop_map[i].vco_cntl;
+
+	return 0;
+}
+
 static int
 dphy_pll_get_configure_from_opts(struct imx93_dsi *dsi,
 				 struct phy_configure_opts_mipi_dphy *dphy_opts,
@@ -243,8 +257,9 @@ dphy_pll_get_configure_from_opts(struct imx93_dsi *dsi,
 
 	/* DPHY Databook 3.3.6.1 Output Frequency */
 	/* Fout = Fvco / Fvco_div = (Fin * M) / (Fvco_div * N) */
-	/* Fvco_div could be 1/2/4/8 according to Fout range. */
-	fvco_div = 8UL / min(DIV_ROUND_UP(fout, FVCO_DIV_FACTOR), 8UL);
+	/* Fvco_div is selected by vco_cntl[5:4] from vco_prop_map[] */
+	fvco_div = 1 << FIELD_GET(VCO_CNTL_FVCO_DIV_MASK,
+				  dphy_pll_get_vco(dphy_opts));
 
 	/* limitation: 2MHz <= Fin / N <= 8MHz */
 	min_n = DIV_ROUND_UP_ULL((u64)fin, MHZ(8));
@@ -330,18 +345,6 @@ dphy_pll_get_hsfreqrange(struct phy_configure_opts_mipi_dphy *dphy_opts)
 	return 0;
 }
 
-static u8 dphy_pll_get_vco(struct phy_configure_opts_mipi_dphy *dphy_opts)
-{
-	unsigned long fout = data_rate_to_fout(dphy_opts->hs_clk_rate) / MHZ(1);
-	int i;
-
-	for (i = 0; i < ARRAY_SIZE(vco_prop_map); i++)
-		if (fout <= vco_prop_map[i].max_fout)
-			return vco_prop_map[i].vco_cntl;
-
-	return 0;
-}
-
 static u8 dphy_pll_get_prop(struct phy_configure_opts_mipi_dphy *dphy_opts)
 {
 	unsigned long fout = data_rate_to_fout(dphy_opts->hs_clk_rate) / MHZ(1);
-- 
2.53.0

