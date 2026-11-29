Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916935;
	b=rYWiFSpSxM1zewsdprlxSpvhrvsGrU0tPtJEpqLV/DcX2duXC6ICEOtNb/uZEC5mC9Cp
	 //LtCDZryLZBlpbYbcUpnp7osLOzlaajFGkYuVxYYb0wg2Zsa7eCTml8t9/wb3G921zPr
	 fBr9f73TVi4bT775l9M3C+oOxFGR/hkAtqK/3XwfUdoKKKzOuAkFvlJ8wttStR7p45dQz
	 7JfnBkFdz/QPDtlIMoT4f99N7kvRmPoybHUJuvH3C/BQFyy5fgapMZwYAcdi4C6B2URTq
	 P7BZcpI/Bret7UnwJq1ubegy9W+2szJrgydDJ0f/SeWlm7l1wKOeVgLEh71b6Oa8yPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5fWL/ACWqvr5wSGbdy243Dt2YOLge26yNpYCtfNjmXg=;
	b=2xOf5P3wUQFj0uwGGAymQkMZknrYZJ+5lmtnVoHpyJnpnCXjEyY6Nufkn/43J+RV/VOn
	 632EvlxczxWHuAtV8koe+4L+L8noeQQwLTxKRkHERdpP+tJzPvolNkkxqbLyXB2TowkqN
	 JOnh2z1uorDEtDLqSBIn4XGjSfLzuCFwYQLV9ux/itgBQhqc6qIoVThWzTspsoeP5KB9q
	 htbCuFKUdCAZoMPgixO7uKc31Ka5ooHenX21TE5LpY3Az0NmSvu24kzDC6oHYMaW80Pth
	 1hOy6uommXQxzW8cziZSuZ4tapkcoFuM1w+fs7FKFo0Ho/EeGtJOGwQpFVPxPuyUQsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MiVPPIfz;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCECB606A69C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCECB606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MiVPPIfz
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b50a4bd2f3so9525970c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:48:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916934; x=1796521734; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5fWL/ACWqvr5wSGbdy243Dt2YOLge26yNpYCtfNjmXg=;
        b=MiVPPIfzXm7Rml2y4q7AhS/QsVdxqtxbm7a1RHhjoxxf8VsFgNQae4RYoYJ3fEu69B
         giU3O/HhfCvwj8HLIavEafgPcPpU5C4ha5f3ifYa3f7vHrvWo2qLCPKnYXZ59n2whC8d
         0olcxoZS65cx5e/X+p4/f3FfecHwbkWqCjRBbIVw9DoYDOtBoBICm5NwKKMxH1s1mzJn
         L7SgRh7jYmaylnnL6CjJLyCUnjY6ODsw40tFuE0OdSTvwqUELgd3U3WxW3YgJ/5tEFu0
         z3FXrYwp/4Wf5aVKM0ftOOM98Qe/s/Xn68Y/g99GxfRttH/luP6iiS15FIEjIZ8sKBU+
         A8jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916934; x=1796521734;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5fWL/ACWqvr5wSGbdy243Dt2YOLge26yNpYCtfNjmXg=;
        b=k0gd7AR6C7rVCHWucixZu/pq7Oon3/1J0BCJOUlk2b18XqUiTeCNZETrUNlcEEyXpQ
         RcybWw49gp/hHzemxQYgIuobtIjmBBXjSIVHCGHiSInuPOMWq1HcaX26qnGBdtoPCGJO
         NGktNKGIqxwZmK9m7JwhefnLxuOYvecJ8VR3Q9QUKYiIKBFWmYgSoEvqWqi2U5vPQjM3
         RvF7MwX0tAh34H4MA0feC6deZk/sKe1YkchTEE3PvCDBKw2VDBQMu2+5QV8nXGKqw05S
         sQhadJrY2u+BB4hHGYn3XTLZAtcqDXKBkep8nbzl/DoMGNXjh3lU8xKH64wBO7Qofh4y
         Wepw==
X-Forwarded-Encrypted: i=1; AL+hErH2f4j6NYL9w1TEG/pVC/4LCumlDZ/LDLaGM+qAzHKiBKzTjlpRmgdY0KX7iwP/rZjF17B4Sgm5BHJUVVw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vGGRbtpguHOEfO1OrceNcpE6rHcWKGhFl7IEkXQBz10Dowyqk
	f1j1Dxx+8IpHsti9yk6XJmeB8c42L67Y8R0+EwKnTcXRIhlnxWjTCVMp
X-Gm-Gg: AZFdTZdclVZGq8aFSoEPXtcwTdNt6BTGS/Q2x4Yn64n4Ry8gFw8gRLZR86atJ7hjmZ9
	Y8eYmVHs7HBWAUYeRgc/u0ryvTuJENDEPiKkcWpGsj4VS4Ddp09Iw1wrTj5RozVRTZNB1ySSuDq
	YYFfTz8arUDIzrO7zr7IKTdRLoBuzcb826la19RWISz4IEw+tnRaroXCVQrl3PKTK64s1U7t0UI
	4TeB5o09GwVmgL017XzUuDpcisj5rhQK9xEAHZs4ns+onhMd4nzF/fq5ywaPlRV5kg4fTTWa8Zb
	GcW8Qx8+bVjXjB/xInWZggTp915Kzg+IeXYcX01p1RRVkJtggxWiv6orpc0oJ95G7nzv1wW9zR7
	tFeV0OeU0TTQQPd+69oCSghFhAvSLc4ZWYOqlw+i9u1oDcADMR0KDisrSCuH0RMv7vlbM12ZP/y
	v8flx6kT/dl8eiQsL/VVvE1eUagBlZyzVPHszxtKSnO5j+xMfpX2AEjAZ07vJtohSxk2gKclAh5
	5Gmvjj7igfevHaUMjLdKygQuTN94XfwSx+XduQISmglahJUPWOIoLZEWQVL44ZhX2NRxlBPg/CQ
	YFxxDBglyZrxlQkUtnNIZzCclufy6cxWoWFt6lB5OTJmwZNPk4PrLN4Mpxe7GTk=
X-Received: by 2002:a05:7022:287:20b0:1a1:47b2:5512 with SMTP id a92af1059eb24-1b5568d3d0cmr28590308c88.26.1795916933933;
        Sat, 28 Nov 2026 17:48:53 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:53 -0800 (PST)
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
Subject: [PATCH linux-next 27/33] dt-bindings: clock: mt8183: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:39 +0900
Message-ID: <20261129014745.3375923-28-akkun11.open@gmail.com>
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
- CLK_CAM_NR_CLK
- CLK_INFRA_NR_CLK
- CLK_PERI_NR_CLK
- CLK_MFG_NR_CLK
- CLK_IMG_NR_CLK
- CLK_MM_NR_CLK
- CLK_VDEC_NR_CLK
- CLK_VENC_NR_CLK
- CLK_AUDIO_NR_CLK
- CLK_IPU_CONN_NR_CLK
- CLK_IPU_ADL_NR_CLK
- CLK_IPU_CORE0_NR_CLK
- CLK_IPU_CORE1_NR_CLK
- CLK_MCU_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt8183-clk.h | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/include/dt-bindings/clock/mt8183-clk.h b/include/dt-bindings/clock/mt8183-clk.h
index a7b470b0ec8a..e5813611bc12 100644
--- a/include/dt-bindings/clock/mt8183-clk.h
+++ b/include/dt-bindings/clock/mt8183-clk.h
@@ -30,7 +30,6 @@
 #define CLK_APMIXED_CLKSQ_LVPLL_26M	19
 #define CLK_APMIXED_MIPID0_26M		20
 #define CLK_APMIXED_MIPID1_26M		21
-#define CLK_APMIXED_NR_CLK		22
 
 /* TOPCKGEN */
 #define CLK_TOP_MUX_AXI			0
@@ -165,7 +164,6 @@
 #define CLK_TOP_ARMPLL_DIV_PLL1		129
 #define CLK_TOP_ARMPLL_DIV_PLL2		130
 #define CLK_TOP_UNIVPLL_D3_D16		131
-#define CLK_TOP_NR_CLK			132
 
 /* CAMSYS */
 #define CLK_CAM_LARB6			0
@@ -178,7 +176,6 @@
 #define CLK_CAM_CAMSV2			7
 #define CLK_CAM_CCU			8
 #define CLK_CAM_LARB3			9
-#define CLK_CAM_NR_CLK			10
 
 /* INFRACFG_AO */
 #define CLK_INFRA_PMIC_TMR		0
@@ -282,15 +279,12 @@
 #define CLK_INFRA_I2C7			98
 #define CLK_INFRA_I2C8			99
 #define CLK_INFRA_FBIST2FPC		100
-#define CLK_INFRA_NR_CLK		101
 
 /* PERICFG */
 #define CLK_PERI_AXI			0
-#define CLK_PERI_NR_CLK			1
 
 /* MFGCFG */
 #define CLK_MFG_BG3D			0
-#define CLK_MFG_NR_CLK			1
 
 /* IMG */
 #define CLK_IMG_OWE			0
@@ -303,7 +297,6 @@
 #define CLK_IMG_DIP			7
 #define CLK_IMG_LARB2			8
 #define CLK_IMG_LARB5			9
-#define CLK_IMG_NR_CLK			10
 
 /* MMSYS_CONFIG */
 #define CLK_MM_SMI_COMMON		0
@@ -352,18 +345,15 @@
 #define CLK_MM_MDP_CCORR		43
 #define CLK_MM_DBI_MM			44
 #define CLK_MM_DBI_IF			45
-#define CLK_MM_NR_CLK			46
 
 /* VDEC_GCON */
 #define CLK_VDEC_VDEC			0
 #define CLK_VDEC_LARB1			1
-#define CLK_VDEC_NR_CLK			2
 
 /* VENC_GCON */
 #define CLK_VENC_LARB			0
 #define CLK_VENC_VENC			1
 #define CLK_VENC_JPGENC			2
-#define CLK_VENC_NR_CLK			3
 
 /* AUDIO */
 #define CLK_AUDIO_TML			0
@@ -381,7 +371,6 @@
 #define CLK_AUDIO_I2S1			12
 #define CLK_AUDIO_PDN_ADDA6_ADC		13
 #define CLK_AUDIO_TDM			14
-#define CLK_AUDIO_NR_CLK		15
 
 /* IPU_CONN */
 #define CLK_IPU_CONN_IPU		0
@@ -399,28 +388,23 @@
 #define CLK_IPU_CONN_CAB3TO3		12
 #define CLK_IPU_CONN_CAB2TO1		13
 #define CLK_IPU_CONN_CAB3TO1_SLICE	14
-#define CLK_IPU_CONN_NR_CLK		15
 
 /* IPU_ADL */
 #define CLK_IPU_ADL_CABGEN		0
-#define CLK_IPU_ADL_NR_CLK		1
 
 /* IPU_CORE0 */
 #define CLK_IPU_CORE0_JTAG		0
 #define CLK_IPU_CORE0_AXI		1
 #define CLK_IPU_CORE0_IPU		2
-#define CLK_IPU_CORE0_NR_CLK		3
 
 /* IPU_CORE1 */
 #define CLK_IPU_CORE1_JTAG		0
 #define CLK_IPU_CORE1_AXI		1
 #define CLK_IPU_CORE1_IPU		2
-#define CLK_IPU_CORE1_NR_CLK		3
 
 /* MCUCFG */
 #define CLK_MCU_MP0_SEL			0
 #define CLK_MCU_MP2_SEL			1
 #define CLK_MCU_BUS_SEL			2
-#define CLK_MCU_NR_CLK			3
 
 #endif /* _DT_BINDINGS_CLK_MT8183_H */
-- 
2.56.0

