Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860707;
	b=h/48qehG2TBGPxS4AxHI5lqGE5DCCo1Ne2++FLkp2XePujIdxV4jxdB536F6C6LrTJbE
	 fFHmWCPLDhuQ34FHNEB+cetvsoYGjY+sMF/knXYdEQZ8lggT//evfwW5raUQTVaCuS+GH
	 d5ShRk54hrGACrpPZeWl5YFrRQO91dVDuPTMSDSOt07SaWxrggRcGCn/Piw4CdFdLVRIj
	 yB/xfSi7SnPywDZotDxqP9HZNNd+ut08gmZYyuYZ2qddMKboipIfBft7pP07Y5c1PmLLc
	 XEaPlPwH53gyBmY//BBvYgVtKLO4S6O3en5DfbtMmaIQajdSpsBgJzC5C+CRicHZ1Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3mAlZ3wVgx3qg6pNFeIHPsjYBkWrXsFcqzoVmEEDgHo=;
	b=kQxYfp8XCmChgkp04GpUM2wulxvieBxnQ7c3DBhTA3BCxkn1/CSWWfAJ8w9nxGf8WBFw
	 YSJPy0G41NnmQZRof5uFX+l3jaWpV9isyNCfd4H74ZhzFjdcg3Z6TkRDM1gtvIlZ6nCin
	 OzPHcyKgmt94yTgP5FmHCKa13WnZGrP4BYZANzuzMb+FwNVr4YcdnXst10JTYyjza+Gue
	 JYCIfP3Wzg1EhcF0iQQXiB7LoYDZ1ItZJlGOUmakbcR976oN3FCVcLgaWiye4Hjey0A0V
	 GsUInceZvLkm+VCmbq5BCT3YzDdfomrj/vMG3ux38Z8KRGMqmC2QK7uMLaN5VF3ZsVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rP3BShfH;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20E9F606A690
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:45:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20E9F606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rP3BShfH
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3282db206d3so10559549eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:45:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860705; x=1798465505; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3mAlZ3wVgx3qg6pNFeIHPsjYBkWrXsFcqzoVmEEDgHo=;
        b=rP3BShfHN409tjGRFZYCI8Fetk6TeSV5FiIw1x+WrdSIFxN82r+xbfAIoZQeBbhS9q
         STqdopCGVlRY6CSS/6MdJ4iqkPlgXQUl2+x37Eh1c23bIQfxe4YGkxztXrdh75pRx2Eu
         BOjVYWkJgCLLUfqZQgguASgNJEOS+Cmmuv4iccAv7hLzKVp9yRAs2z0+ADHH29rLys8c
         +r6GIlq7o4X0yj0/2hGIsFTYt/T/JhiYGVWNIUHWf5XCLE6bSumauXOEE0yTE3RmK9zf
         XJPKNCUK8hh0CyvALUWlC4r3HsFBvi7HwnLmZipf0MWKeBEJuoEru/bgvN/Yn2+wn55k
         QNEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860705; x=1798465505;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3mAlZ3wVgx3qg6pNFeIHPsjYBkWrXsFcqzoVmEEDgHo=;
        b=z/M561gBJX8qajfpkY43A9NHP2UCx2xk5WZUHYCUAAjso9BsIfBKS8us5qIFrwVcnP
         maz7uHb1uAMTuHwZQrEGOu26qV3X14GxjEKBWWc5iOT97pUQyAH3oCzIfdio3bkpC1s0
         qVHIo1AZVCHeW2VnSbZnazTJBDoy/cCsrMKyAr35sHa8aZkx1+l0yI/HTSw2hb8cOcpB
         BQdyY1fPS853dSdffIIaP8rZ9oHz7etp4KPqlDJNqHdzBFg4TehAdBDFPJ7XhpyLG7LD
         4tcHHSV4oCMW0LHeNz6oI30Kac992SJPLJej7gTdDi0Uoi4PUcg+xarfoyWmBDWXIeIp
         5igw==
X-Forwarded-Encrypted: i=1; AL+hErHvY9gGEUV1ARCdK3z+EIxPipvwzchUXj1wurdzYH/Ih6k8mrky8zp4H9qbKQbBLACgN1ODvy2D6T5XzjY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1Y/vZUuhz0Wejr7p8sCA21XRoiRzuN1PLBrmrGGrcOXDJpHBa
	UB2Ek1xa17VIbu7GYtHqO+e18V8zS1YxWIGTq/CLCC7mlsqkcz0Z4Bi/
X-Gm-Gg: AZFdTZdSDQRJV6rCtqsfOH6lxJEG2KXCmPXJ5vxBpkdDS/BdwkkSz0FHuT6HyR0Di2s
	YAS33U7QJRxdDfUEqeLAOZxHUBv+bs2TyxDSxWJAOgAk2SpvcSGOJYpjhCDIz4nGz+NHE1KMy04
	X7pQanr8n8sb1NEAVX5AVmjxPSp3xI+G8Dph74b82XBEiCN3vZFYTJKnHl+DKy587azu6uwwulL
	wXGkhLguco7pVORv1pFGV0uta6pIYnDEi4dhbwPVshmYFyiOgKbSGd3g+3c210tfjTTiIdnzliR
	RGX8buBaSHD3BZMS1uQgUzbpLkqdcVNWg6JlGb825enP+TU0k/0BbBTrgq5IDk4REhN1wfuBWGu
	vw1ts9EgxPEnHgdtVwRk05YYUeu9iD+NQzCQyGybiap30BRrBn7vStpQvP7jIchVaLrSC5nhWjo
	qhLB5UHrltN18KdLn5/q/a8j8ZGu50JHQkXoZKECizuLBTsaGww1AhaTX4wMWNe4p6WH7FflAdj
	M+qeKDtwUSZtlSUGI8Rmc0x/8jTQxACaMpFLQY1Prt8tBPwsEwNgFsh6zjIBJvKhoOf6JczP1Kt
	Vgm39RsDJS9pShTJrGS/aKSHq0BJcl03Vglm7BPHaWa//Gbf7SD27KbMlFhKvdI=
X-Received: by 2002:a05:7301:1f10:b0:377:678:2309 with SMTP id 5a478bee46e88-38a9a371bf4mr9802518eec.15.1797860704939;
        Mon, 21 Dec 2026 05:45:04 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.45.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:45:04 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ryan Brue <ryanbrue.dev@gmail.com>,
	Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Jianhui Zhao <zhaojh329@gmail.com>,
	Ryder Lee <ryder.lee@kernel.org>,
	Sam Shih <sam.shih@mediatek.com>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH v2 11/18] clk: mediatek: mt8516: Keep clock descriptors and mux parent arrays alive
Date: Mon, 21 Dec 2026 22:43:55 +0900
Message-ID: <20261221134402.3672780-12-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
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

The MT8516 clock provider uses the common probe/remove helpers.
Its remove path walks the clock descriptor arrays to unregister the
clocks, so these arrays must remain available after init memory has
been freed.

Fixes: b8390192f275 ("clk: mediatek: mt8516: Convert to platform driver and simple probe")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt8516.c | 70 +++++++++++++++----------------
 1 file changed, 35 insertions(+), 35 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mt8516.c b/drivers/clk/mediatek/clk-mt8516.c
index b64674559878..c8f5f0988d94 100644
--- a/drivers/clk/mediatek/clk-mt8516.c
+++ b/drivers/clk/mediatek/clk-mt8516.c
@@ -20,13 +20,13 @@
 
 static DEFINE_SPINLOCK(mt8516_clk_lock);
 
-static const struct mtk_fixed_clk fixed_clks[] __initconst = {
+static const struct mtk_fixed_clk fixed_clks[] = {
 	FIXED_CLK(CLK_TOP_CLK_NULL, "clk_null", NULL, 0),
 	FIXED_CLK(CLK_TOP_I2S_INFRA_BCK, "i2s_infra_bck", "clk_null", 26000000),
 	FIXED_CLK(CLK_TOP_MEMPLL, "mempll", "clk26m", 800000000),
 };
 
-static const struct mtk_fixed_factor top_divs[] __initconst = {
+static const struct mtk_fixed_factor top_divs[] = {
 	FACTOR(CLK_TOP_DMPLL, "dmpll_ck", "mempll", 1, 1),
 	FACTOR(CLK_TOP_MAINPLL_D2, "mainpll_d2", "mainpll", 1, 2),
 	FACTOR(CLK_TOP_MAINPLL_D4, "mainpll_d4", "mainpll", 1, 4),
@@ -72,12 +72,12 @@ static const struct mtk_fixed_factor top_divs[] __initconst = {
 	FACTOR(CLK_TOP_ETH_D2, "eth_d2_ck", "eth_sel", 1, 2),
 };
 
-static const char * const uart0_parents[] __initconst = {
+static const char * const uart0_parents[] = {
 	"clk26m_ck",
 	"univpll_d24"
 };
 
-static const char * const ahb_infra_parents[] __initconst = {
+static const char * const ahb_infra_parents[] = {
 	"clk_null",
 	"clk26m_ck",
 	"mainpll_d11",
@@ -93,7 +93,7 @@ static const char * const ahb_infra_parents[] __initconst = {
 	"mainpll_d10"
 };
 
-static const char * const msdc0_parents[] __initconst = {
+static const char * const msdc0_parents[] = {
 	"clk26m_ck",
 	"univpll_d6",
 	"mainpll_d8",
@@ -104,12 +104,12 @@ static const char * const msdc0_parents[] __initconst = {
 	"mmpll_d2"
 };
 
-static const char * const uart1_parents[] __initconst = {
+static const char * const uart1_parents[] = {
 	"clk26m_ck",
 	"univpll_d24"
 };
 
-static const char * const msdc1_parents[] __initconst = {
+static const char * const msdc1_parents[] = {
 	"clk26m_ck",
 	"univpll_d6",
 	"mainpll_d8",
@@ -120,19 +120,19 @@ static const char * const msdc1_parents[] __initconst = {
 	"mmpll_d2"
 };
 
-static const char * const pmicspi_parents[] __initconst = {
+static const char * const pmicspi_parents[] = {
 	"univpll_d20",
 	"usb_phy48m_ck",
 	"univpll_d16",
 	"clk26m_ck"
 };
 
-static const char * const qaxi_aud26m_parents[] __initconst = {
+static const char * const qaxi_aud26m_parents[] = {
 	"clk26m_ck",
 	"ahb_infra_sel"
 };
 
-static const char * const aud_intbus_parents[] __initconst = {
+static const char * const aud_intbus_parents[] = {
 	"clk_null",
 	"clk26m_ck",
 	"mainpll_d22",
@@ -140,7 +140,7 @@ static const char * const aud_intbus_parents[] __initconst = {
 	"mainpll_d11"
 };
 
-static const char * const nfi2x_pad_parents[] __initconst = {
+static const char * const nfi2x_pad_parents[] = {
 	"clk_null",
 	"clk_null",
 	"clk_null",
@@ -228,12 +228,12 @@ static const char * const nfi2x_pad_parents[] __initconst = {
 	"mainpll_d5"
 };
 
-static const char * const nfi1x_pad_parents[] __initconst = {
+static const char * const nfi1x_pad_parents[] = {
 	"ahb_infra_sel",
 	"nfi1x_ck"
 };
 
-static const char * const usb_78m_parents[] __initconst = {
+static const char * const usb_78m_parents[] = {
 	"clk_null",
 	"clk26m_ck",
 	"univpll_d16",
@@ -241,7 +241,7 @@ static const char * const usb_78m_parents[] __initconst = {
 	"mainpll_d20"
 };
 
-static const char * const spinor_parents[] __initconst = {
+static const char * const spinor_parents[] = {
 	"clk26m_d2",
 	"clk26m_ck",
 	"mainpll_d40",
@@ -252,7 +252,7 @@ static const char * const spinor_parents[] __initconst = {
 	"univpll_d12"
 };
 
-static const char * const msdc2_parents[] __initconst = {
+static const char * const msdc2_parents[] = {
 	"clk26m_ck",
 	"univpll_d6",
 	"mainpll_d8",
@@ -263,7 +263,7 @@ static const char * const msdc2_parents[] __initconst = {
 	"mmpll_d2"
 };
 
-static const char * const eth_parents[] __initconst = {
+static const char * const eth_parents[] = {
 	"clk26m_ck",
 	"mainpll_d40",
 	"univpll_d24",
@@ -271,72 +271,72 @@ static const char * const eth_parents[] __initconst = {
 	"mainpll_d20"
 };
 
-static const char * const aud1_parents[] __initconst = {
+static const char * const aud1_parents[] = {
 	"clk26m_ck",
 	"apll1_ck"
 };
 
-static const char * const aud2_parents[] __initconst = {
+static const char * const aud2_parents[] = {
 	"clk26m_ck",
 	"apll2_ck"
 };
 
-static const char * const aud_engen1_parents[] __initconst = {
+static const char * const aud_engen1_parents[] = {
 	"clk26m_ck",
 	"rg_apll1_d2_en",
 	"rg_apll1_d4_en",
 	"rg_apll1_d8_en"
 };
 
-static const char * const aud_engen2_parents[] __initconst = {
+static const char * const aud_engen2_parents[] = {
 	"clk26m_ck",
 	"rg_apll2_d2_en",
 	"rg_apll2_d4_en",
 	"rg_apll2_d8_en"
 };
 
-static const char * const i2c_parents[] __initconst = {
+static const char * const i2c_parents[] = {
 	"clk26m_ck",
 	"univpll_d20",
 	"univpll_d16",
 	"univpll_d12"
 };
 
-static const char * const aud_i2s0_m_parents[] __initconst = {
+static const char * const aud_i2s0_m_parents[] = {
 	"rg_aud1",
 	"rg_aud2"
 };
 
-static const char * const pwm_parents[] __initconst = {
+static const char * const pwm_parents[] = {
 	"clk26m_ck",
 	"univpll_d12"
 };
 
-static const char * const spi_parents[] __initconst = {
+static const char * const spi_parents[] = {
 	"clk26m_ck",
 	"univpll_d12",
 	"univpll_d8",
 	"univpll_d6"
 };
 
-static const char * const aud_spdifin_parents[] __initconst = {
+static const char * const aud_spdifin_parents[] = {
 	"clk26m_ck",
 	"univpll_d2"
 };
 
-static const char * const uart2_parents[] __initconst = {
+static const char * const uart2_parents[] = {
 	"clk26m_ck",
 	"univpll_d24"
 };
 
-static const char * const bsi_parents[] __initconst = {
+static const char * const bsi_parents[] = {
 	"clk26m_ck",
 	"mainpll_d10",
 	"mainpll_d12",
 	"mainpll_d20"
 };
 
-static const char * const dbg_atclk_parents[] __initconst = {
+static const char * const dbg_atclk_parents[] = {
 	"clk_null",
 	"clk26m_ck",
 	"mainpll_d5",
@@ -344,7 +344,7 @@ static const char * const dbg_atclk_parents[] __initconst = {
 	"univpll_d5"
 };
 
-static const char * const csw_nfiecc_parents[] __initconst = {
+static const char * const csw_nfiecc_parents[] = {
 	"clk_null",
 	"mainpll_d7",
 	"mainpll_d6",
@@ -352,7 +352,7 @@ static const char * const csw_nfiecc_parents[] __initconst = {
 	"mainpll_d5"
 };
 
-static const char * const nfiecc_parents[] __initconst = {
+static const char * const nfiecc_parents[] = {
 	"clk_null",
 	"nfi2x_pad_sel",
 	"mainpll_d4",
@@ -360,7 +360,7 @@ static const char * const nfiecc_parents[] __initconst = {
 	"csw_nfiecc_sel"
 };
 
-static struct mtk_composite top_muxes[] __initdata = {
+static struct mtk_composite top_muxes[] = {
 	/* CLK_MUX_SEL0 */
 	MUX(CLK_TOP_UART0_SEL, "uart0_sel", uart0_parents,
 		0x000, 0, 1),
@@ -436,24 +436,24 @@ static struct mtk_composite top_muxes[] __initdata = {
 		0x07c, 13, 3),
 };
 
-static const char * const ifr_mux1_parents[] __initconst = {
+static const char * const ifr_mux1_parents[] = {
 	"clk26m_ck",
 	"armpll",
 	"univpll",
 	"mainpll_d2"
 };
 
-static const char * const ifr_eth_25m_parents[] __initconst = {
+static const char * const ifr_eth_25m_parents[] = {
 	"eth_d2_ck",
 	"rg_eth"
 };
 
-static const char * const ifr_i2c0_parents[] __initconst = {
+static const char * const ifr_i2c0_parents[] = {
 	"ahb_infra_d2",
 	"rg_i2c"
 };
 
-static const struct mtk_composite ifr_muxes[] __initconst = {
+static const struct mtk_composite ifr_muxes[] = {
 	MUX(CLK_IFR_MUX1_SEL, "ifr_mux1_sel", ifr_mux1_parents, 0x000,
 		2, 2),
 	MUX(CLK_IFR_ETH_25M_SEL, "ifr_eth_25m_sel", ifr_eth_25m_parents, 0x080,
-- 
2.56.1

