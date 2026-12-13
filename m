Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156277;
	b=3zxvJx0KSx+1Q7BZySHd95QDOtV5oW3uGZbEmCy6o3si1YziAxb9inbgkqNe8qDGn3Qr
	 5/FipoEJYqnba7ELtiTXr9p2cjyjAsnFhSb30uYs6hnJWUmOItktMZf5CdCmh/JRns3CO
	 EzyiPQIPl+SLPUC+CaS5eeNFTmS3FgEldjSdVe3fZ5XXcWAEfERkeEilTpiWXnKOU5prD
	 7z6r3arCQdC5pWa/CexVYhQeXwma7X3H5fy+URaVM5OriukThUZBRLQz5lw1lq5gXOJyZ
	 JR3LI4dBlK91vmAqd6PYayF/SZ/AwnaZ+T7wSYkt5GffhnBeHKDrxJ/RhPV+hfSQ7lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156277;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4IvKpcfKmtvk6CEz3iECrAnTBq8g+e7/CCfE4s018CQ=;
	b=CCtBDORsmLpD6fyWXw3WdvcMOaY4OgL1jPKqr0DbHUDEXrCbhivqzgbd0tYRkEFqNi2V
	 HbTh98YbBsuovcnGMIxO+HbA6hQ2XsaSdiJKtV0s6y7r5/Y66WfPGIG1BZWmvgkvh/BbY
	 gjnT5df93Tx0TgMZGc+ROWLngXI9YnFQ7orxbcx4VMZjPoOD6/AMMSNRNQJUxpH0gQUDT
	 17gchGiosKGj+eipkhrgNQuQE/r4Yl1kCfsIrpzQ0YFeaZEYtMQrx3cjMmqzwkcmudStJ
	 PijO9+8sN92/TRm5vPJkNiaZHAuGj1QWlXevc6eJwB4ls2YYPo5OernS8x3KlLFNv0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB08F60A383B
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB08F60A383B
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so23297855e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:04:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156275; x=1797761075;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4IvKpcfKmtvk6CEz3iECrAnTBq8g+e7/CCfE4s018CQ=;
        b=QQZldvvE9OJK5pzMIDgMA7Gr+hNE/8yGRZfXnKorgdxMnPeuJnc3BRFYc9UOlqxAEg
         US+OwJuMDb31EbEMXQZrXveMyKm4ckUyEBlUWv7C2i1gnz965Purvwkl83+gqCWXzZWW
         f6Y+2VBf39bMzPf7BeC70ti7KaN4rcTBf+s3SSyzXnfqAD7UKoSkWmuzAcyAG17aSqdq
         rvXSTtWZ4RQWvwK+V+vabigO/O1OUIZD5PW0eAXuHgCap5NwEC+jOIECLU+En6N46sEP
         B6eU5ALiHVMikBIXgt7COMtMaudIE1sv1kJjoUPqqrv160IY1BWizLLxbEuxIa2sgkiS
         PnYQ==
X-Forwarded-Encrypted: i=1; AL+hErHdF9VjZM8BLEpB+vvWXq4Trk9tFwApkcjCO5kaTzVEmHHF471zALCFCJEIXAOn+O7Hr2rqsFQgre9Uvao=@vger.kernel.org
X-Gm-Message-State: APuU4Z88TUWK00s+O9lsMsifnmRSxN1xmovu+8ngkNuCKuLircDAvumb
	QguwRA9XYb2crkQ+YYA7nyLwwqTFR76nQibFr9sDYbWDdx+u2AITMMA/
X-Gm-Gg: AZFdTZfScgUlIL76ooAGlAB/s/OcEkpPia/YKbUoc/laVdgysg7P7gNvEKM6V/W9WPn
	ktqM7vyNrD732Ld+sINLsoxDEw/LDy4WvS+94+sZQ483l+IX4nInpgkY7++/Ee5ymUtdSLavTEK
	dWPEco6hCOk1KtnoJhozPD4iNo6veqAbFGoGqGHk1RU4QseeWdck9jdp00g9UopaRV6p1pJT6qH
	bZbW3BobnR1YLPU95o2VYns68UKTqhyehBgyzwNkC4AFXFPZpq1DOGoTJ5ByLP2d1cuN9CsP2PH
	0KKASrvKrALTK4ApoERt55nf6qTEIpKqEmPcWUXbxVfTqZToGtbwH7XD05J4CV+JGnBcL53bLSt
	sgz6/bYUjyfAd3y4NQiYWG5RwU3vp3nCe+OxAYQL4g/ts8cb139XtJzEexguIHbG+vL8bCC+twy
	tqPuPH/fxkOR4QSwt1O5g+LHGB23epCaxmT9ANkJZWcU0j4Dvea2QVqGSSVWFmIcIHShFfpI9+L
	fzgBmEJQMgfr62KQTXsUAPukPTeCHPDPBK2ujJKNz3MM8GTd2ZKGticwP8jHGoyrGmOR4qJw+iC
	NDrvPTtu4t6pa7Ki1g1BtIO3KVRH5rsRR6sqzFGQgC3AuZfoCge4Nggj8/mtcs3g7tZRKaFqlIc
	0mIqdEW5w+5l5u+G5aVEobuM1UuyF6YJJK3/oPUx4YdvGzw==
X-Received: by 2002:a05:600c:350c:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bc368cb0f6mr56027425e9.34.1797156275197;
        Sun, 13 Dec 2026 02:04:35 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:34 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 09/22] clk: meson: t7: fix the HDMI PLL
Date: Sun, 13 Dec 2026 10:04:08 +0000
Message-ID: <20261213100421.907799-10-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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

The T7 HDMI PLL description is wrong, so the PLL does not lock, or runs
at a wrong rate:

- the multiplier field has 8 bits, not 9, so the rate search picks a
  pre-divider that does not lock;
- the fractional part of the multiplier is missing;
- the output divider is two 2-bit dividers. The third one divides only
  by 2 or 4, and the HDMI PHY clock comes before it;
- the PLL locks only with its reset held for 50 us after the enable.

The new init values (CTRL3/5 from the vendor U-Boot, CTRL4/6 from
meson-drm) lock on a VIM4 up to 165 MHz. A PLL left running by the
bootloader keeps its settings, so the boot picture stays.

Fixes: 140f074c3127 ("clk: meson: t7: add support for the T7 SoC PLL clock")
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/clk/meson/t7-pll.c | 52 +++++++++++++++++++++++++++++++-------
 1 file changed, 43 insertions(+), 9 deletions(-)

diff --git a/drivers/clk/meson/t7-pll.c b/drivers/clk/meson/t7-pll.c
index 0a622f45fa36..5d668282cc13 100644
--- a/drivers/clk/meson/t7-pll.c
+++ b/drivers/clk/meson/t7-pll.c
@@ -625,12 +625,13 @@ static struct clk_regmap t7_mpll3 = {
 };
 
 static const struct reg_sequence t7_hdmi_init_regs[] = {
+	{ .reg = HDMIPLL_CTRL0, .def = 0x0b100400 },
 	{ .reg = HDMIPLL_CTRL1, .def = 0x00000000 },
 	{ .reg = HDMIPLL_CTRL2, .def = 0x00000000 },
-	{ .reg = HDMIPLL_CTRL3, .def = 0x6a28dc00 },
-	{ .reg = HDMIPLL_CTRL4, .def = 0x65771290 },
-	{ .reg = HDMIPLL_CTRL5, .def = 0x39272000 },
-	{ .reg = HDMIPLL_CTRL6, .def = 0x56540000 }
+	{ .reg = HDMIPLL_CTRL3, .def = 0x6a685c00 },
+	{ .reg = HDMIPLL_CTRL4, .def = 0x33771290 },
+	{ .reg = HDMIPLL_CTRL5, .def = 0x3927200a },
+	{ .reg = HDMIPLL_CTRL6, .def = 0x55540000 }
 };
 
 static struct clk_regmap t7_hdmi_pll_dco = {
@@ -643,13 +644,18 @@ static struct clk_regmap t7_hdmi_pll_dco = {
 		.m = {
 			.reg_off = HDMIPLL_CTRL0,
 			.shift   = 0,
-			.width   = 9,
+			.width   = 8,
 		},
 		.n = {
 			.reg_off = HDMIPLL_CTRL0,
 			.shift   = 10,
 			.width   = 5,
 		},
+		.frac = {
+			.reg_off = HDMIPLL_CTRL1,
+			.shift   = 0,
+			.width   = 17,
+		},
 		.l = {
 			.reg_off = HDMIPLL_CTRL0,
 			.shift   = 31,
@@ -663,6 +669,8 @@ static struct clk_regmap t7_hdmi_pll_dco = {
 		.range = &t7_media_pll_mult_range,
 		.init_regs = t7_hdmi_init_regs,
 		.init_count = ARRAY_SIZE(t7_hdmi_init_regs),
+		.rst_delay_us = 50,
+		.flags = CLK_MESON_PLL_NOINIT_ENABLED,
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll_dco",
@@ -678,8 +686,8 @@ static struct clk_regmap t7_hdmi_pll_od = {
 	.data = &(struct clk_regmap_div_data){
 		.offset = HDMIPLL_CTRL0,
 		.shift = 16,
-		.width = 4,
-		.flags = CLK_DIVIDER_POWER_OF_TWO,
+		.width = 2,
+		.flags = CLK_DIVIDER_POWER_OF_TWO | CLK_DIVIDER_ROUND_CLOSEST,
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll_od",
@@ -692,18 +700,43 @@ static struct clk_regmap t7_hdmi_pll_od = {
 	},
 };
 
+static struct clk_regmap t7_hdmi_pll_od2 = {
+	.data = &(struct clk_regmap_div_data){
+		.offset = HDMIPLL_CTRL0,
+		.shift = 18,
+		.width = 2,
+		.flags = CLK_DIVIDER_POWER_OF_TWO | CLK_DIVIDER_ROUND_CLOSEST,
+	},
+	.hw.init = &(struct clk_init_data){
+		.name = "hdmi_pll_od2",
+		.ops = &clk_regmap_divider_ops,
+		.parent_hws = (const struct clk_hw *[]) {
+			&t7_hdmi_pll_od.hw
+		},
+		.num_parents = 1,
+		.flags = CLK_SET_RATE_PARENT,
+	},
+};
+
+static const struct clk_div_table t7_hdmi_pll_od3_table[] = {
+	{ .val = 1, .div = 2 },
+	{ .val = 2, .div = 4 },
+	{ }
+};
+
 static struct clk_regmap t7_hdmi_pll = {
 	.data = &(struct clk_regmap_div_data){
 		.offset = HDMIPLL_CTRL0,
 		.shift = 20,
 		.width = 2,
-		.flags = CLK_DIVIDER_POWER_OF_TWO,
+		.table = t7_hdmi_pll_od3_table,
+		.flags = CLK_DIVIDER_ROUND_CLOSEST,
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll",
 		.ops = &clk_regmap_divider_ops,
 		.parent_hws = (const struct clk_hw *[]) {
-			&t7_hdmi_pll_od.hw
+			&t7_hdmi_pll_od2.hw
 		},
 		.num_parents = 1,
 		.flags = CLK_SET_RATE_PARENT,
@@ -976,6 +1009,7 @@ static struct clk_hw *t7_hdmi_hw_clks[] = {
 	[CLKID_HDMI_PLL_DCO]		= &t7_hdmi_pll_dco.hw,
 	[CLKID_HDMI_PLL_OD]		= &t7_hdmi_pll_od.hw,
 	[CLKID_HDMI_PLL]		= &t7_hdmi_pll.hw,
+	[CLKID_HDMI_PLL_OD2]		= &t7_hdmi_pll_od2.hw,
 };
 
 static struct clk_hw *t7_mclk_hw_clks[] = {
-- 
2.56.1

