Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916888;
	b=SG38BIg1HlWE3mIcZvM6s58HYLILYv+ADZvF4sMp7C73MD7UwKpmnyELQsOsyalnUVQd
	 z0oNWcp1KaP/XyuuEnc4DOd+vq+H0HjVsD0J0qyN4eOweSZdIJqHgiwLtH5Slac6eYVZO
	 jpKZU/xdLKYc+IMGztJI6UZLDT+GpA7dkeIG73PO2cHzyYjc9RMx/QtJyG761eVbop7dQ
	 i9YBmQ0q6ynNWR5aavSIAJwwacOUd51O4eA0L93fAnhY991b4Oa7HJ0geScAjiq15A7rU
	 9AnhF+In9v0EUrmk3a0bAqLY1omxnPzch6T9w7vr7iaBT4O90a4vVu+4xmJiHfmhOyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=id0jKRaQZRKazj9Pb3ToDbRL4Bhcg8M7byinSDFTEcQ=;
	b=hvp89Nv9BouoowW8CkOXcFOa5RZrhLJM1hiRVdbqbL7+KU/fbxxbXWToitSnKDdtiqmg
	 jlL9Tkp5Kw631h5C3scWquujhzpjbrVjxdJfxadIGgCcrdFLLrsds2RNL0+DUhKHR1zob
	 VnLxAWfgFXPFAf8wCO1+6X+UsoNWJK7aK9jaDVDpnBAXjdjAPDNizKS2yMCYOyvoWXzSv
	 sVMCjjJdvTSDdobpTq+tLy74d/PSeGzY55yoQrc311oPKItdXmffr0kg2QT/wfDU8/D2T
	 mJyInlamJWH5KGFphcB6eMvzP+QP8vOtlwKBFMNkubnUNhxeHFXfECQy8R6lRwhQjfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aEXHZuih;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6594606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:48:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6594606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aEXHZuih
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33fb4680717so7708196eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:48:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916887; x=1796521687; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=id0jKRaQZRKazj9Pb3ToDbRL4Bhcg8M7byinSDFTEcQ=;
        b=aEXHZuihUgEGA0RiOYFLAMd/kgJAq4YYp7g3kSKRbGmVm4JgMhviQMEx9LMKkoXV0C
         5YAqbhaT1fIU9+ofG1/ZWOLzyXhxrf4wcZ/W2aarBP2AV1IJYZQdti9FYOyLajrUA0EB
         sr14jZqj06vFhytehcpUReV+h+wdtM6PO/HIy/gcLdlYwHq/DlK+Zqq7tJkzBje89FKC
         QlI7Xu3LYe1ix2bMMr6zLlpcIUMgQrQ5ZN93W8FV16/B35Ra/4YD4Upjhx1pJzTybY/c
         4I+N/QJRXCbPTDNlvAeL7b7c2HGM4rgCFiNDQ0bPXFxR6hfF3AZtdaUgfYq2VZG6C15w
         IPlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916887; x=1796521687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=id0jKRaQZRKazj9Pb3ToDbRL4Bhcg8M7byinSDFTEcQ=;
        b=wXNdAqzR7TYBOmjwWqGJIVgnky8z2v9OEv0zlQMY97lgyvCZb5vcv62Yt41aHl62dt
         pwc1qyInqRRjibbAoKt8RyzLpy1AUydZYknDLHa3ZQuJyoGSpxKyYNxnhWwwlrAiqLj5
         T3Uj18hbZQo/IaB3vBr/w9P86d+dMSznpOhUpppb96wSTj3lHnOUl3iHQfWr7V2LGeth
         Rcgr+ycH5IAEHODea/Y3SO1i+qAFg7PAyJp95TIqvgXBCSkl32uVTDnJQa000/O5NUCp
         QXfs5Trip56a86jfnFRKl+Qf/pGrhnZY7B5UYgs48nd7/ICKyOk7JRSJEW2AKDmDYUoM
         dMOA==
X-Forwarded-Encrypted: i=1; AL+hErEJwn3nM0MvnFPi+MD7D8gX+Y+t7CHl5GpsKIoR3lj5D9vQFth19XF1uL70kpGXd6cSQg4+zBefhl0uflY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8W/aM+PMMBhM8UHBoY5Pt9u2QQx5MCqmfPBscAK2LTi9Oq5iq3
	sZrzxTpSjiSjAd9ER638D6yPwqdJhB/0blblPurxo0PgF27WfMSz+U1P
X-Gm-Gg: AZFdTZdVI54EPCaoJAWZ4WDNHbgXJD4/HCCwQ1tr1TTPrWxyDfJY8ITA0SKJWk3xndJ
	dljHrQtbWcC+c5qg2WgrJQd/VZXu4AxYJyDr5av9dUjUFI/2v54itGKYEzY16ZIS0aoxlwu5YI7
	NvVwaetMrFLq0C3rK2pftxj60qVI4R0r8A+C96B4PNSwVq9hC6BbcWZMoqXUDDs1XrGC4NdqudW
	BL37pKFe8+HkF9eQc5iES9CkF8cgRdIOAyd0Jo9RZHKew3yTLLeWckDc/gGZ61aBpJVNa3aSsp9
	PG36fMT/kqcY4yzs8GUD7cMbp14s+86Bs3vX0pqr7VyzaFDQntRH6TWZfwXtXiqiyL/XfC8zrxl
	7CAjLZz7+3WsOuxRK8rsN2D40EL4Gis/egF8yJlAefZlOaiHxoV4cd702qQhxAJ5Q+e22w0ub3/
	l0qwSFixSQmkfQmRORgSvBE7YL9pd5mA2D60RqVVy/o/ozmPEbykkq6HLCGG1RwzEWIt0Zc2BBh
	1weiiihhocZDIFoutONTDEVsjGtdaYu29gmA3sPgEd9YdQ3IjKR0+r6isQyC2da2+QfbrvPMGZb
	Xj9wgTlzYEoywCMnWTHKcDkpzspAjoTV+jlFtNaaMA==
X-Received: by 2002:a05:7301:240a:b0:386:cd71:b714 with SMTP id 5a478bee46e88-386cd71ce89mr13741108eec.35.1795916886856;
        Sat, 28 Nov 2026 17:48:06 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:06 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH linux-next 10/33] clk: mediatek: Fix MT2701 onecell IDs after common probe migration
Date: Sun, 29 Nov 2026 10:47:22 +0900
Message-ID: <20261129014745.3375923-11-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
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

Migrating the MT2701 topckgen, infracfg, pericfg and apmixedsys clock
drivers to the common probe/remove helpers stopped using CLK_*_NR for
onecell data allocation, causing out-of-bounds registrations due to
missing dummy slots for ID 0.

Add the missing dummy slots so all clock IDs stay within bounds.

Fixes: ecc3a07f599f ("clk: mediatek: mt2701: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt2701.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mt2701.c b/drivers/clk/mediatek/clk-mt2701.c
index 73df452e1cfb..0db3af1a478d 100644
--- a/drivers/clk/mediatek/clk-mt2701.c
+++ b/drivers/clk/mediatek/clk-mt2701.c
@@ -638,6 +638,7 @@ static const struct mtk_gate_regs top_aud_cg_regs = {
 	GATE_MTK(_id, _name, _parent, &top_aud_cg_regs, _shift, &mtk_clk_gate_ops_no_setclr)
 
 static const struct mtk_gate top_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "topck_dummy"),
 	GATE_TOP_AUD(CLK_TOP_AUD_48K_TIMING, "a1sys_hp_ck", "aud_mux1_div",
 		21),
 	GATE_TOP_AUD(CLK_TOP_AUD_44K_TIMING, "a2sys_hp_ck", "aud_mux2_div",
@@ -680,6 +681,7 @@ static const struct mtk_gate_regs infra_cg_regs = {
 	GATE_MTK(_id, _name, _parent, &infra_cg_regs, _shift, &mtk_clk_gate_ops_setclr)
 
 static const struct mtk_gate infra_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "infra_dummy"),
 	GATE_ICG(CLK_INFRA_DBG, "dbgclk", "axi_sel", 0),
 	GATE_ICG(CLK_INFRA_SMI, "smi_ck", "mm_sel", 1),
 	GATE_ICG(CLK_INFRA_QAXI_CM4, "cm4_ck", "axi_sel", 2),
@@ -742,6 +744,7 @@ static const struct mtk_gate_regs peri1_cg_regs = {
 	GATE_MTK(_id, _name, _parent, &peri1_cg_regs, _shift, &mtk_clk_gate_ops_setclr)
 
 static const struct mtk_gate peri_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "peri_dummy"),
 	GATE_PERI0(CLK_PERI_USB0_MCU, "usb0_mcu_ck", "axi_sel", 31),
 	GATE_PERI0(CLK_PERI_ETH, "eth_ck", "clk26m", 30),
 	GATE_PERI0(CLK_PERI_SPI0, "spi0_ck", "spi0_sel", 29),
@@ -874,7 +877,13 @@ static const struct mtk_fixed_factor apmixed_fixed_divs[] = {
 	FACTOR(CLK_APMIXED_HDMI_REF, "hdmi_ref", "tvdpll", 1, 1),
 };
 
+static const struct mtk_gate apmixed_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "apmixed_dummy"),
+};
+
 static const struct mtk_clk_desc apmixedsys_desc = {
+	.clks = apmixed_clks,
+	.num_clks = ARRAY_SIZE(apmixed_clks),
 	.plls = apmixed_plls,
 	.num_plls = ARRAY_SIZE(apmixed_plls),
 	.factor_clks = apmixed_fixed_divs,
-- 
2.56.0

