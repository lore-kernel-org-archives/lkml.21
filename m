Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860722;
	b=fvcbQpLzGJb9ESr0rRszVb82KGvyQtycTkUTGwlT1Qi3qHSbmnrE2OW+ToAuvBMKglOQ
	 4VkWRRCi0x9JXIR/D7zduy+6GOm0tLAYlFf58nQBqdvLYiTx1WB37sCXS0gIal+yPe4Wa
	 D2dbzlP4ZbuMC4RJ6/WGXa9SpRVNY7Wga4RHcXHYYuggT36bWu30Q7FOLO0wUGV9+Dnwq
	 WVnVdvCLyP09o6nruSGJTM0DN5RqFbcYmNX02FgDdEMKyA3eMEE8J7/anxGNemXlUencc
	 ITw1vW8PzK72PrQCJqe09WNyAoJgYAeJxszQhh6rMKZQ2mkjDFqd4/PtOGSVIZ2i8fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=scRG+5BNuJ788IgBqBQjACwzZZdxTlkHwOoj16mYMXM=;
	b=Mj/iCWpegUtLmRGXqQhuZ6lvs+wAOS8AECNYyFkwgUtv4Gssu+vQixGPeAm1T6upPGr3
	 coK3zcVeTye+4Nz2Y1LHPAf7OcD9FWz00Aycm7hBYX0nxGSUnLn0zRHywgvp0gpRtFmAi
	 f9GeSxwXRJDMxSsuIUzomn6ZreRf7JsTyoow5oU8RnJI3UudNsskPI4Lk4AY5A6FsCcJA
	 snAdzvO3F36J7IxFF2NA1+yKCKzBo8c+xcPHIB9/rI73vH9IuvXIOwnoFfjNknZk6ML5H
	 b0WLWcNe0BS3+7Zu7UT1Wq1pKx6iOPc5c7qkxPEvWtNDbND+cEZOesfXWdoAFXNGhHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bM3IxnTC;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8275606A681
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8275606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bM3IxnTC
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33fb4680717so8966222eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:45:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860721; x=1798465521; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=scRG+5BNuJ788IgBqBQjACwzZZdxTlkHwOoj16mYMXM=;
        b=bM3IxnTCOa7wkN6LG3mLcVmLKZd2jbOdnxBJ7TQYS/N7NbikbDtlOLyXEEFLuSJoR6
         AfcToneF5r76pcuBq58Jm7EeEm2Ts5eknVLBYkYAYCWWIDh6kesJnwc4OmawU2wSfE+1
         puvlG03mSPPBwDHbU6SAVWC8QQ3jQ2AjvN817oyh2pSrarqgrjhAzz+g1iTI7dvaraFq
         mLY6bMYwYO7nc80JaeTMpt3r+hUgpHSuWdezQ8nsxK9UXjV38b+AXjl4OixVsA9uy6b0
         0xAagDKd1v++niOkkHdEQ28MajwVvra9Oouy76PMn7SNb2BjQrwGiXowgJS2yQ0jNwfW
         LEOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860721; x=1798465521;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=scRG+5BNuJ788IgBqBQjACwzZZdxTlkHwOoj16mYMXM=;
        b=XOZh1wMjz3F0jDuLrVlvxHb3zUlY1Q6aXT+3ztU9nY1Wrk8XoauKqVR5zFPXFZ8mrP
         BIb0GW5wi9ST5ySBgdIcTBYf19qK+etDUP4QbwJLYWh/Fk/vXWAn7mWTjkp+ao+4G+72
         Ledzz3MRMZv4eKQzhkEIT+/hT/V1CVIqAPTzil/fauBbuTMHN1qgB9L/i0Kr3ZzHp6bv
         BS4x/fKsJMAMe1tsZRH9IFJqFdVH2+7IIz6+rvhdBfcWgsOSmG3N1aCw5hGaKD7sKA9M
         OnNcLEDcU22pW9e6DC/2PZXTTAc3h6QRsRaF1qLnQcMtO2X9U5/kJ2EctfX4bPl8prXN
         znFA==
X-Forwarded-Encrypted: i=1; AL+hErELCCTS+jgUt93adTlyEer3/bQoaLIez1CwfJF0ZtnTX1WGnUZJHeRx6pE7s0bEdEso8vwg4QIJWZlsXY0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxrFXvbtqa7aL5NeiVJIxCnhaEO6U5xd8XqBDXnAclsoBN3UlY
	vJN+9dV3qDQA80qq4iBHm4Ixz0nMHIc4BEciXo49m0BBfCV74jTdgGYj
X-Gm-Gg: AZFdTZeNJq6/u+Lrfz0pE47XafCVWdd+hjO9XP7UGBC6Z6o4sa8OC7BCuXCNxmjFIAR
	i1kW3irrdcJwxaDANbKO2lCfV4WFTmlDw3eBV0IYsdMMD43m/z+mBp+9Ut59QpAEv6zwnvggDPC
	EQLIbr7Zr1I44R1AhfULh+ZJiLUDPksUi/El6R6ijtEDiJ/vPcEBvnW8YpLJbrxrHLccefzuwYa
	apj31Sa+ZkgfU/6vXl/YNjS1x8q3vY22x6LM5raIGC8iLszercV+KHq516vRO20I/z+QOJd/2pA
	CkJfaSHYaQKaR2Aa4puxF4q+A1QWOjbUwUkJNm5mwLUq5Y6afE3iJmNRCck2RO8tttTtTPIVy+5
	thgVxL+k2GMblmTfoAr2CQcSdHsKTxVJ8Fx0UgC7qwFemRYQZBtI8fLZJsZDFWWrURNYI0f/10P
	nz1QmLRdb5RRwfIg3dRq+kdQS34S/ilMSaXhOiJYYwMzJ6cS6GnsoxY+JIzqJYML7EF3Y0aiJ06
	196Lc75Q6ggNxQoayHk8lL1UEhCx+ulHA0nArSHDWBoVOFRXu7UO0KPgnAk1sS3wcpJDUnLq+7P
	fxm6/4UvO0Xo1seNPPaNrtiqk9xB6ORZMkOWp1ihBIsL70AAdP65KEizdqpF5rQ=
X-Received: by 2002:a05:7300:72cf:b0:38a:b4f3:1e48 with SMTP id 5a478bee46e88-38ab4f325b4mr5380990eec.2.1797860720909;
        Mon, 21 Dec 2026 05:45:20 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.45.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:45:20 -0800 (PST)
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
Subject: [PATCH v2 15/18] clk: mediatek: Fix MT6797 onecell IDs after common probe migration
Date: Mon, 21 Dec 2026 22:43:59 +0900
Message-ID: <20261221134402.3672780-16-akkun11.open@gmail.com>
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

Migrating the MT6797 topckgen, infracfg and apmixedsys clock drivers to
the common probe/remove helpers stopped using CLK_*_NR for onecell data
allocation, causing out-of-bounds registrations due to missing dummy
slots for ID 0 and several unimplemented clock IDs.

Add the missing dummy slots so all clock IDs stay within bounds.

Fixes: 2114f670b8f7 ("clk: mediatek: mt6797: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt6797.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mt6797.c b/drivers/clk/mediatek/clk-mt6797.c
index 1934420375e8..feffb90e1026 100644
--- a/drivers/clk/mediatek/clk-mt6797.c
+++ b/drivers/clk/mediatek/clk-mt6797.c
@@ -21,6 +21,11 @@
 
 static DEFINE_SPINLOCK(mt6797_clk_lock);
 
+static const struct mtk_gate top_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "topck_dummy"),
+	GATE_DUMMY(CLK_TOP_MUX_MEM, "topck_mux_mem_dummy"),
+};
+
 static const struct mtk_fixed_factor top_fixed_divs[] = {
 	FACTOR(CLK_TOP_SYSPLL_CK, "syspll_ck", "mainpll", 1, 1),
 	FACTOR(CLK_TOP_SYSPLL_D2, "syspll_d2", "mainpll", 1, 2),
@@ -380,6 +385,8 @@ static const struct mtk_composite top_muxes[] = {
 };
 
 static const struct mtk_clk_desc topckgen_desc = {
+	.clks = top_clks,
+	.num_clks = ARRAY_SIZE(top_clks),
 	.factor_clks = top_fixed_divs,
 	.num_factor_clks = ARRAY_SIZE(top_fixed_divs),
 	.composite_clks = top_muxes,
@@ -427,6 +434,7 @@ static const struct mtk_gate_regs infra2_cg_regs = {
  * We mark them as critical as otherwise the system will hang after boot.
  */
 static const struct mtk_gate infra_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "infra_dummy"),
 	GATE_ICG0(CLK_INFRA_PMIC_TMR, "infra_pmic_tmr", "ulposc", 0),
 	GATE_ICG0(CLK_INFRA_PMIC_AP, "infra_pmic_ap", "pmicspi_sel", 1),
 	GATE_ICG0(CLK_INFRA_PMIC_MD, "infra_pmic_md", "pmicspi_sel", 2),
@@ -584,7 +592,13 @@ static const struct mtk_pll_data plls[] = {
 	    0x2B4, 4, 0x2BC, 0x2B8, 0),
 };
 
+static const struct mtk_gate apmixed_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "apmixed_dummy"),
+};
+
 static const struct mtk_clk_desc apmixedsys_desc = {
+	.clks = apmixed_clks,
+	.num_clks = ARRAY_SIZE(apmixed_clks),
 	.plls = plls,
 	.num_plls = ARRAY_SIZE(plls),
 };
-- 
2.56.1

