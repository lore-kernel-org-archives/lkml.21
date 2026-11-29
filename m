Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916905;
	b=ie99OsmmFmyFRkkT4x1u/BvC2k6CjYzlKLJiMRNrFj/7QMFPwkMVBOKnEmLNK81B0cVl
	 kgI6TgicTitl6f8P40PV/VSFdn/K3nJp1yxHiXZw51XQV3W4slYJWiqvWkJ35Yd2mS1Ek
	 tUlp+IWDE3eoWGL+iqpA0yli4rdKNV43cmgHSOJCaz30uzmIV1APKguEB07GV/h3C+tro
	 PPx8ao1r86xvlY8/6JnnkzYt0yvoAgymMJTz5vJtoF3+T6AEGmHl+e4FnFLjfmX/LyIvJ
	 unm641lbsIylhX30p0hRlTcJf271+GlzexGPnpKjBizO9C6+xPTUmgXr8mojj5j9fag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2Qo1rOKxnM8uwZw5TGPZx4wu6Dys9JfYx4fU18MWcwg=;
	b=qJ3g474GncJ0PIpJrWiQmBG/VdKKeHEd6Xwa3mh0kjBd1oSbTsXSTONDBwmDWCO+DqcU
	 ZMhB8+u2jzKleIyVq3Ykh4KTSjutyBk6YdIQFNF/sOi3zi3cqT6UUXY3KAuVuS4huwA1V
	 UeNCsVDC10px5podich0felkQKsjHYoSzLF8vMAVIrbUpothE+ha8n5KQlOe0UYCMeQ21
	 As0FS3CuRKJcaMVWJrJCdKZKYKj+k99d/jBtE9Ba8gb/k639DLJd5c4kDvACJOQgz0d3b
	 0jecLvX+sYK9iPILNehjTHJtycF0qCNQDKKPXAaKsIA4erTx8FClBnbQvY3+0SIVsNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PndnOLCp;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FC6E606A326
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:48:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FC6E606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PndnOLCp
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33fb4680717so7708523eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:48:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916904; x=1796521704; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Qo1rOKxnM8uwZw5TGPZx4wu6Dys9JfYx4fU18MWcwg=;
        b=PndnOLCpYweTwH/YhjH31olJJxjR4+nCiLZrXRLXtR4ELM2ZVqf1C3zruk7ddOKFxO
         ZAYQHsJTUNtpfpqioH4MmQBexwE14vVMcHMMNJ49JGxwLF7GqwX6E3/XdEako/Ubza9m
         oL7VACft7uo1F2mHAuyaILF54RGw0PumS48h1CwszwyD53UMIgA8Zs8khe1jQJprn2fW
         FE/8sX86KVcwxAzEp1Ef3x5uvzSZ6q+gKvTA+UUPSZHyVoFb2kzLWiprRKRYaPY5Gdpc
         58EnrNx9nYbB/7A9kpaNfupHfyRAr+pM4mt3iAnXRv5l+EHBD4mRUvUGbo50iA6xZcwW
         pjVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916904; x=1796521704;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2Qo1rOKxnM8uwZw5TGPZx4wu6Dys9JfYx4fU18MWcwg=;
        b=SBYB9ebqVjdX+AJKkmAwuXmgbllTVNeSCoK/7qQ97yK2UJcqGQbEFOTTEnqVThEqzN
         TTyNCzJ+E2tn4HJokDLJ1oz4jZE96GKkzHGCbWfGG7ZhzrsYU/clnlAVjnptZVGf8rGo
         RjTx9hpa4kYvzqtZm4OVOVPLkLtd0XcHp93cSj+ij0xihX8He74cpvjaTp/l7wyylExq
         2kR8GPDG4K8nijY6HdUk8ury0EbFQVnMFpykPhN30KY0b0zePMTycPKCuq63VZ9VvnR3
         i2RihweayKgyIHdFDNWrVojIA8tZx4mSR1nu/hn4vx9cCjfmvNlOcVqjjiC/YsEDQ5Bp
         CPzw==
X-Forwarded-Encrypted: i=1; AL+hErG9cnwBEaHE2EqPCRDVZiajPPsGHRLpKp0XmXTMcJCJoto3QIfmW4XjxLr54cQKKGKDrchS+WAa60KlIxI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+jksIqjnK70tCPQphGgo8NMVYVDI+nKsDVxZz5pQ6/tzoOuX0c
	BE6O+nKNJ/yEDm7sisM3gSH1I3d2SlRBZFFexwMuxBieoE708yp726O3
X-Gm-Gg: AZFdTZewPBELTu4hO68f292uNSqDlDD50YJs+7SA1HlCVwSOK3PCOJx6SVgt2D2+lfW
	K7lvssv30eoKXi//9udcxfwe/S6v+d6dUPHmWWGnE4xVgNAqRdoVgFL3fqTu2op7HY4d9yGoWVc
	yaBRUa2NdGB8gctSTt1yFEatfVn0V7n3XjLiwb5aaTvbvblTDIruhEsOqW0DS9MhHwXP01cfYAB
	fCVFiZJlItf/rBlG8v2Y31mT/nBcbjan1nlDhYJ1opL+JTPqEm+CCdAWo+8sV7rDKjt6bz5yc2h
	/y8//M6kOS2G4TKnh4qIfZyBKSR8GEvQjHoNZzSDS5B4I4BUPnXPx9r0Y/f0cJYuMuxfqju2VNn
	SpGW2U3AZoxIpoIJpeSPazuZY4lFmZ8H3wJmpk+ZvDN+QiXlp5gQ3rMZGFfQtbwU87lDFjz0asX
	lVY2wiqQMGo/8sA1BfqBvjiwk6NLisojK8tPKRy8an6RvIM9yXM2dAwF6X4KyVkSwhK7uVpdQj2
	flDKqvvuaM37I1v1tp8JuBSx0AInqdKMmT1FTtmzH/YOcNMeQpBP9siDSp5sO/CjholrCYRpMrU
	NB35V+YUb1kT9PXILYptiKvX7AR1t/C9ljheMwLw7JhHox5G//+G5jYfwJiIS4o=
X-Received: by 2002:a05:693c:41d4:20b0:386:cedf:5e51 with SMTP id 5a478bee46e88-386cedf61efmr13535235eec.26.1795916903581;
        Sat, 28 Nov 2026 17:48:23 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:23 -0800 (PST)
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
Subject: [PATCH linux-next 16/33] dt-bindings: clock: mt2712: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:28 +0900
Message-ID: <20261129014745.3375923-17-akkun11.open@gmail.com>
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

Remove obsolete clock-count macros that are no longer referenced
by in-tree sources.

Removed definitions:
- CLK_APMIXED_NR_CLK
- CLK_TOP_NR_CLK
- CLK_INFRA_NR_CLK
- CLK_PERI_NR_CLK
- CLK_MCU_NR_CLK
- CLK_MFG_NR_CLK
- CLK_MM_NR_CLK
- CLK_IMG_NR_CLK
- CLK_BDP_NR_CLK
- CLK_VDEC_NR_CLK
- CLK_VENC_NR_CLK
- CLK_JPGDEC_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt2712-clk.h | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/include/dt-bindings/clock/mt2712-clk.h b/include/dt-bindings/clock/mt2712-clk.h
index 0800d9ce7c6a..b46eb1a38f2d 100644
--- a/include/dt-bindings/clock/mt2712-clk.h
+++ b/include/dt-bindings/clock/mt2712-clk.h
@@ -24,7 +24,6 @@
 #define CLK_APMIXED_ARMCA35PLL		12
 #define CLK_APMIXED_ARMCA72PLL		13
 #define CLK_APMIXED_ETHERPLL		14
-#define CLK_APMIXED_NR_CLK		15
 
 /* TOPCKGEN */
 
@@ -221,7 +220,6 @@
 #define CLK_TOP_NFIECC_EN		190
 #define CLK_TOP_NFI1X_CK_EN		191
 #define CLK_TOP_APLL2_D3		192
-#define CLK_TOP_NR_CLK			193
 
 /* INFRACFG */
 
@@ -232,7 +230,6 @@
 #define CLK_INFRA_AO_SPI0		4
 #define CLK_INFRA_AO_SPI1		5
 #define CLK_INFRA_AO_UART5		6
-#define CLK_INFRA_NR_CLK		7
 
 /* PERICFG */
 
@@ -282,19 +279,16 @@
 #define CLK_PERI_MSDC50_3_HCLK_EN	43
 #define CLK_PERI_MSDC30_0_QTR_EN	44
 #define CLK_PERI_MSDC30_3_QTR_EN	45
-#define CLK_PERI_NR_CLK			46
 
 /* MCUCFG */
 
 #define CLK_MCU_MP0_SEL			0
 #define CLK_MCU_MP2_SEL			1
 #define CLK_MCU_BUS_SEL			2
-#define CLK_MCU_NR_CLK			3
 
 /* MFGCFG */
 
 #define CLK_MFG_BG3D			0
-#define CLK_MFG_NR_CLK			1
 
 /* MMSYS */
 
@@ -361,7 +355,6 @@
 #define CLK_MM_DSI2_DIGITAL		60
 #define CLK_MM_DSI3			61
 #define CLK_MM_DSI3_DIGITAL		62
-#define CLK_MM_NR_CLK			63
 
 /* IMGSYS */
 
@@ -371,7 +364,6 @@
 #define CLK_IMG_CAM_SV_EN		3
 #define CLK_IMG_CAM_SV1_EN		4
 #define CLK_IMG_CAM_SV2_EN		5
-#define CLK_IMG_NR_CLK			6
 
 /* BDPSYS */
 
@@ -403,26 +395,22 @@
 #define CLK_BDP_TVD_TDC			25
 #define CLK_BDP_TVD_54			26
 #define CLK_BDP_TVD_CBUS		27
-#define CLK_BDP_NR_CLK			28
 
 /* VDECSYS */
 
 #define CLK_VDEC_CKEN			0
 #define CLK_VDEC_LARB1_CKEN		1
 #define CLK_VDEC_IMGRZ_CKEN		2
-#define CLK_VDEC_NR_CLK			3
 
 /* VENCSYS */
 
 #define CLK_VENC_SMI_COMMON_CON		0
 #define CLK_VENC_VENC			1
 #define CLK_VENC_SMI_LARB6		2
-#define CLK_VENC_NR_CLK			3
 
 /* JPGDECSYS */
 
 #define CLK_JPGDEC_JPGDEC1		0
 #define CLK_JPGDEC_JPGDEC		1
-#define CLK_JPGDEC_NR_CLK		2
 
 #endif /* _DT_BINDINGS_CLK_MT2712_H */
-- 
2.56.0

