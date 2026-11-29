Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916948;
	b=0GQdRESqktiw85XPCEOjRwlcJ5QKstdIRrs2YGQG1eEkO7kwBPRatJVqdGx6eJ18uhMG
	 1W+Ak2juKtQXAy/R0m1b68EfCqAsYbH0YjECVlJAv2LHdh0WA9suQtM9GaN1kKuqVScUR
	 uwj05uDYP/gype/ZSGOCzzdIb2CKf687zT8ikxSMBSxN8ArIg0iQzuzItr50QPx27B7PG
	 oLgRO4CYVidBL336z1jHCCgGsS5H1pFqSbHqzldr2Fl84PhKvmHUlXu9GVItO43AG/VCO
	 5OBgPjQRcxKY6r+BgwiWIygje6S89cU5vE+gFCh8w3Zx19kZeeyYutBogwyu5RK6NJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ydQldxlidieVFxVNgZjgqbUGjt3n5wFskjEmqKjpT60=;
	b=47oZM7Yzc6iWfl+0urRnl9Hwt+rmlHnGhepK7cXCPL5N3PO2SX7prFBmARMFSuHWI5MY
	 ahaMG7vzw0843J2zOvqxDXI+NVmbnhpl4Y0vPQQA1ibOsGCpedYy1Ht3ZF4JTYCrQphiK
	 FwqSx1uuPdqhrleUdf+yI+w5Hs+HPTaqNEnzT643tcDlWjkEDMqlok9Vhv8PP91+tobjJ
	 naaHk4w5HVETVYOwS5fqGRwqc6XpOalSF5mq/15J/LEOXNI+H5mG2zIk0i8h2fdSUdbtu
	 h6PjzYDTkAQvCUcI9s+zEhUUM2UsPEWWEa7cPI2wPUu51EofGsf9dxWe/pLlLK9/IUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pnFxDLXv;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66669606A334
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:49:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66669606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pnFxDLXv
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38699cf08dfso12196367eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:49:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916948; x=1796521748; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ydQldxlidieVFxVNgZjgqbUGjt3n5wFskjEmqKjpT60=;
        b=pnFxDLXvC0uKgul441MXfpiXpnp/2KPIhhIVdeylJcpXsfXbrvHziF+ByEonJIwJHb
         bCUmi0Inm/+uPUlIQhPGh79+qHTcehkW6MYiuIiGNyaQ+L+D08q989Vn0UVnX6cRUdrU
         KaPUlhBl7R9RweDm5pl+VDOD1l1yIcQCy++Dc8wDcpHWvujHmVoH6kk6gsA4l9Xb+f4W
         gF0DDRmZSNBbXb/xWXFURzGXNty9hmKsutbi1wqDm2Be4LJG4PZiDD7iAcP8CSqc9MCv
         dsVt+tJUWh6sAGAKrAiz9bk5aRo1xDEoVGiF42pPCpP+0lUtKbEU7678FTaRs1Gt4qo6
         wUTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916948; x=1796521748;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ydQldxlidieVFxVNgZjgqbUGjt3n5wFskjEmqKjpT60=;
        b=ER135PWIThIZNqoUEXqYYCYAh1sE3Z2gzGksRiBLQ0A2kLcV3PtfRc4hchWLfhwAkP
         D18DDxl/Nt8+71yjwfhJUPzHdOz7TQYlXGxa+JHFeRTNV8Ttc4U1VQ42k6jOl2v0WXzQ
         fduRirR3PpfbuwZvq1I4mRTa3NnHMevJ+8cn1h5qB4dG+WWQ9WlGPfy78K6HiuUMzXYV
         9SJwz7VlT5/UGphyQmNPAuRwPTzpq+Be4z0U4RX/RhCzL/PjIyhx/eFqZFd6GHWQC6Zh
         6vjQeCHyjq9LULgJGrM70PAvi+wFZs4sPDXyGM7dZBnEu1BY5iNfzCNp2iD8u30LyQmR
         JjOA==
X-Forwarded-Encrypted: i=1; AL+hErF8M6/A7gSpg9HcsKZGna15iBZwcE5Pm4EafydK0JZD3GVbbaeUMbNRZbQ1oHPpclyO8wDrdvb8Wjtvcjo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8R4yNhF0i/sfxQ9ivJsWDEKBULVtnAqwuej4VTMaqBy5vXZiNF
	SOzea/VYzdjxNpEzY1PDkcitEx4v3QaVTFfUaoVEpvdxQngLjrJuLtg6
X-Gm-Gg: AZFdTZcK5CWICf9x4V+d/OOnbXJDdn5Mp3Dt9dYO6wonfcGa+jmxfclDv2Z1RX8eA9l
	yE2Q4FES5gxvzeuX/elprcNU9XCpavjsc845IYet+jixQaB4UQmoUG+sFUoCKRnZjtbSsp27jTq
	CSMPG5IO2ZuMhb2MmFYpriLjReqNPk3tARUxjOzBNpPIb0itgFCGBZDFC/juqMjmlmAQ6NO4Dzc
	3ejft0on/PhDOZ48oW31pDmx5L/rkkbwtxrYjJL5vT8ri90VQKSRL6ry5Ac5xrt8KbLsZPVMjMI
	YEwSF+Q9AuvvzJjWM14nj4lWMj7dUXgOv6JKYnGJ0ktwSpdOHxsH+P2H8JYCZXz5EL7kByyRx9Q
	tIMSQoY9alK5Yw5NrzYFjgwprmer918Ed7yZon46ahn22vo5orCGGllktW1ysJxbLkzfKD2R0Ya
	NJUt4m3UJ6eOI6+Y/wvyRW68D0HczvywEOWMqNF2i3yz/G4Xkh/N01H3UVU7EjkIZSHuNJZes8h
	jbjkZyFHBQibpYMhqxm9J6RnQK1Hxj2PAnudHh1PXV3UFU7tWKDqOS6tgTP1+9uVWBckJN2i3Rw
	L/wXqzClrwRuTGy6pW3lc8RmtC2+tyIR7Cy4AH3/Fg==
X-Received: by 2002:a05:693c:864c:10b0:386:964d:45d2 with SMTP id 5a478bee46e88-38705a988e5mr211574eec.11.1795916947689;
        Sat, 28 Nov 2026 17:49:07 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.49.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:49:07 -0800 (PST)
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
Subject: [PATCH linux-next 32/33] dt-bindings: clock: mt8365: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:44 +0900
Message-ID: <20261129014745.3375923-33-akkun11.open@gmail.com>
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
- CLK_TOP_NR_CLK
- CLK_IFR_NR_CLK
- CLK_PERI_NR_CLK
- CLK_GCE_NR_CLK
- CLK_AUD_NR_CLK
- CLK_MIPI_RX_ANA_CSI0A_NR_CLK
- CLK_MIPI_RX_ANA_CSI0B_NR_CLK
- CLK_MIPI_RX_ANA_CSI1A_NR_CLK
- CLK_MIPI_RX_ANA_CSI1B_NR_CLK
- CLK_MIPI_RX_ANA_CSI2A_NR_CLK
- CLK_MIPI_RX_ANA_CSI2B_NR_CLK
- CLK_MCU_NR_CLK
- CLK_MFG_NR_CLK
- CLK_MM_NR_CLK
- CLK_CAM_NR_CLK
- CLK_VDEC_NR_CLK
- CLK_VENC_NR_CLK
- CLK_APU_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 .../dt-bindings/clock/mediatek,mt8365-clk.h    | 18 ------------------
 1 file changed, 18 deletions(-)

diff --git a/include/dt-bindings/clock/mediatek,mt8365-clk.h b/include/dt-bindings/clock/mediatek,mt8365-clk.h
index f9aff1775810..0a1f02a7d0d2 100644
--- a/include/dt-bindings/clock/mediatek,mt8365-clk.h
+++ b/include/dt-bindings/clock/mediatek,mt8365-clk.h
@@ -147,7 +147,6 @@
 #define CLK_TOP_CONN_26M		137
 #define CLK_TOP_DSP_32K			138
 #define CLK_TOP_DSP_26M			139
-#define CLK_TOP_NR_CLK			140
 
 /* INFRACFG */
 #define CLK_IFR_PMIC_TMR		0
@@ -221,11 +220,9 @@
 #define CLK_IFR_SSUSB_SYS		68
 #define CLK_IFR_SSUSB_REF		69
 #define CLK_IFR_SSUSB_XHCI		70
-#define CLK_IFR_NR_CLK			71
 
 /* PERICFG */
 #define CLK_PERIAXI			0
-#define CLK_PERI_NR_CLK			1
 
 /* APMIXEDSYS */
 #define CLK_APMIXED_ARMPLL		0
@@ -245,7 +242,6 @@
 
 /* GCE */
 #define CLK_GCE_FAXI			0
-#define CLK_GCE_NR_CLK			1
 
 /* AUDIOTOP */
 #define CLK_AUD_AFE			0
@@ -266,40 +262,31 @@
 #define CLK_AUD_I2S2_BK			15
 #define CLK_AUD_I2S3_BK			16
 #define CLK_AUD_I2S4_BK			17
-#define CLK_AUD_NR_CLK			18
 
 /* MIPI_CSI0A */
 #define CLK_MIPI0A_CSR_CSI_EN_0A	0
-#define CLK_MIPI_RX_ANA_CSI0A_NR_CLK	1
 
 /* MIPI_CSI0B */
 #define CLK_MIPI0B_CSR_CSI_EN_0B	0
-#define CLK_MIPI_RX_ANA_CSI0B_NR_CLK	1
 
 /* MIPI_CSI1A */
 #define CLK_MIPI1A_CSR_CSI_EN_1A	0
-#define CLK_MIPI_RX_ANA_CSI1A_NR_CLK	1
 
 /* MIPI_CSI1B */
 #define CLK_MIPI1B_CSR_CSI_EN_1B	0
-#define CLK_MIPI_RX_ANA_CSI1B_NR_CLK	1
 
 /* MIPI_CSI2A */
 #define CLK_MIPI2A_CSR_CSI_EN_2A	0
-#define CLK_MIPI_RX_ANA_CSI2A_NR_CLK	1
 
 /* MIPI_CSI2B */
 #define CLK_MIPI2B_CSR_CSI_EN_2B	0
-#define CLK_MIPI_RX_ANA_CSI2B_NR_CLK	1
 
 /* MCUCFG */
 #define CLK_MCU_BUS_SEL			0
-#define CLK_MCU_NR_CLK			1
 
 /* MFGCFG */
 #define CLK_MFG_BG3D			0
 #define CLK_MFG_MBIST_DIAG		1
-#define CLK_MFG_NR_CLK			2
 
 /* MMSYS */
 #define CLK_MM_MM_MDP_RDMA0		0
@@ -338,7 +325,6 @@
 #define CLK_MM_MM_DPI0			33
 #define CLK_MM_LVDSTX_PXL		34
 #define CLK_MM_LVDSTX_CTS		35
-#define CLK_MM_NR_CLK			36
 
 /* IMGSYS */
 #define CLK_CAM_LARB2			0
@@ -349,17 +335,14 @@
 #define CLK_CAMSV1			5
 #define CLK_CAM_FDVT			6
 #define CLK_CAM_WPE			7
-#define CLK_CAM_NR_CLK			8
 
 /* VDECSYS */
 #define CLK_VDEC_VDEC			0
 #define CLK_VDEC_LARB1			1
-#define CLK_VDEC_NR_CLK			2
 
 /* VENCSYS */
 #define CLK_VENC			0
 #define CLK_VENC_JPGENC			1
-#define CLK_VENC_NR_CLK			2
 
 /* APUSYS */
 #define CLK_APU_IPU_CK			0
@@ -368,6 +351,5 @@
 #define CLK_APU_IF_CK			3
 #define CLK_APU_EDMA			4
 #define CLK_APU_AHB			5
-#define CLK_APU_NR_CLK			6
 
 #endif /* _DT_BINDINGS_CLK_MT8365_H */
-- 
2.56.0

