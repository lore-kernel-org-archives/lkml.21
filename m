Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916938;
	b=t/CVQNC2j+slO6fofkk0TfBggY3ct1NJX79AXyvkzqSmPlrT7hKCqGZ+Fsk/LAfgqq1w
	 j2MOupiQionspj89inTT4uKocraduMgwWn5V6/Id5P7cph+TgNgUwM+eaCzjxBh813nLa
	 WxPqKI55Jx/rk/BTinPAoUERnpCZoVzZkSkPeSzaQddeXmu2XKQtvVLF4iLBhuxnhEQ0y
	 Lf5fIvzHfbdTFldW4e+JMgZU1MesEpiYIFRFil28OBeoDF0zOtx6H+mJVnjIUueiPR/8+
	 f2+j6Vnqk0nwNZLsGt489Bd19G5ynGvOf1B5lvUP8zt3Mkkuc2WhH3YvqyfwFw4r3oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sNOtzdPKGfmbohlz+ZJXg77FFplqTjzsmG+kFFyDD1c=;
	b=HPclkR2iL6i3WRvOUSYk9SLlHagm+NMmEQIaR5h0s6kGo3scvGIFyzXjqkiubl1/tq9C
	 g7Nc4KLnJP3lBGMwVVlazTpekEflOTS/Vqxle+2Hf4oGYA91BY1fxmbE06/g/1wl1BtKF
	 gFKBIVFTFCKu8EuHCRgUV6JaUtsbOUxpBtB3Dvh4yJo5Ap2IKW7s26/jyQ4hIpFdFgC5M
	 aH8vc86fhJ6R0a6QTcj0XW3PdttmWkQBsGNtxDVnA0N7Ddt8JShfKXTfs2pu59flhbHKU
	 PONNieIvgH2zU4yK10oHabX6iR+u3elYA6vMugln0E2fT3o9Gxknj/9LfhLhyOmPElQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N10YR+Ei;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 607A1606A6AE
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 607A1606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N10YR+Ei
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386cf1041cdso7324972eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916937; x=1796521737; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sNOtzdPKGfmbohlz+ZJXg77FFplqTjzsmG+kFFyDD1c=;
        b=N10YR+EiMu5G3gzAMXYEnZnyp/Boc6HPRibfyWpBe44ySlLpwt6wxFtq0nRL6tbHaf
         tLy85FAVT7au1ztfpWOUE+60wSY/rzFb/gaG5Cdi769jOD3JTyMxwZHJy/duAiN7B2Ph
         lxzwx7CYdHQ4gaIQDysYwlKSSqcvm1AXLd1DTsCXgeIlpsBt77iBGiaqjc+lmdZsP0tU
         otWhXR/trlnziUzoHyD3IwZ08boKFTJrSyWNW7ZVhZebWJfC7GHIv7NJtQUP28kvOnmB
         C4evrGFvXSM98nY17NTBnkCfhaKr1TcV4ZlCb6hyBZpRgkIfS/FnbEWh8yh9mqYElxNt
         enCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916937; x=1796521737;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sNOtzdPKGfmbohlz+ZJXg77FFplqTjzsmG+kFFyDD1c=;
        b=aZBNB/CSsH2V1TAyHDvCod3Fvq7rgnMijU6cD9jGbqsk/+KV5bXiQlP+OuXaz3okmn
         GGlIcutFF50Pe446GPK/DC73TeGCFxuraZJel54cbpfR7Ped5auJ/kLS55P8CgHKE3B5
         HOIvlqKeW6CVCk/vSEO4W7m/G++t24E9av2gpiDRRMthZC5DpxW15ZEIPUe2T/lwwz1U
         fhWf+k1rXxfQ456e6qoQhQBFHbrmwOQ5y+V3SMWXb+4NcUjFozMAdF++0huEd/Hi2uI+
         n5oo2F5zaNQlD40zrY5OD81nRSYFTiAkDNoxkBpV8eR4Rdvv9OUq1VErrdUfaJ9FiyNI
         YCvQ==
X-Forwarded-Encrypted: i=1; AL+hErH8vMzsZFrzV9QYtSV5OGINVpvcfadZ6tZ8dEnelOUur00GlCV8Ofl5/NGZHnxr594gVDIFhQtd0mBupDw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/m+eF20eKqOM8F6ow1oJbdLdlGTYEEzHQy8QyBCXODyu96be7H
	Y7W1CeW7QLEQr4yfOsFlsQHUzG7Inuc678L8I3mJp/RIiuvgaQ/0oRLO
X-Gm-Gg: AZFdTZeqCwJxYMr38rWS0nZ0igFwLCKgzcvU2acPVs6HSBn0rNNetMLruS+/PXZJFjz
	D3UbbRwiz/vECj2lM6wEuKWTd3X9egzK5jPERuAWloyy9vn9oXmIoV1S83PvyKopsUNmB/RLnUf
	17SNOW7s5Zp+b+87Z/eg9imxrIeKP5R6EZ7OOvQvJ3vLd9/QW7jRfzJEik+OD2CIcge+t3ULioS
	4BYgNojhic4oAjhuE7jIPxjpr1hvjpYqy/KTt3avFHStLSFgBmqMiIwy6ESrRaRHl3vYBXVBzUD
	+0nyNGIFL/kGLXpOJcjlJV3A0PKYRZpX//HWY7bKzUVmdbG986fn9a7eGAME+hoPyLzzZveXsn1
	/+T8yj9WijXygDHHYmq1jrpRu4xAmEZQK7imXhtdOSbcpnBM3GjeANqebqZel+iwlUNWQ2ieCzf
	r0km9yWXUN8UrxnHIiRiDAqyejBsGgjG8YZmszA1hLN6LAL2wi8JVqkfht02Nmnvd5jgjqFYjWk
	ij3c3Tdvl8L0j53csgMowjr9IMI/1A0ntCs50oOY3qElbJsrvuJOTeMGs7oeJvPoemZOonw73It
	DuaLc2B3LSNqc+DbBK4QmCi77Z8X/fEVkC7rqzmNLw==
X-Received: by 2002:a05:7300:d083:b0:380:f112:3cc9 with SMTP id 5a478bee46e88-3857093f06cmr27703073eec.38.1795916936682;
        Sat, 28 Nov 2026 17:48:56 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:56 -0800 (PST)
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
Subject: [PATCH linux-next 28/33] dt-bindings: clock: mt8186: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:40 +0900
Message-ID: <20261129014745.3375923-29-akkun11.open@gmail.com>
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
- CLK_MCU_NR_CLK
- CLK_TOP_NR_CLK
- CLK_INFRA_AO_NR_CLK
- CLK_IMP_IIC_WRAP_NR_CLK
- CLK_MFG_NR_CLK
- CLK_MM_NR_CLK
- CLK_WPE_NR_CLK
- CLK_IMG1_NR_CLK
- CLK_IMG2_NR_CLK
- CLK_VDEC_NR_CLK
- CLK_VENC_NR_CLK
- CLK_CAM_NR_CLK
- CLK_CAM_RAWA_NR_CLK
- CLK_CAM_RAWB_NR_CLK
- CLK_MDP_NR_CLK
- CLK_IPE_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt8186-clk.h | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/include/dt-bindings/clock/mt8186-clk.h b/include/dt-bindings/clock/mt8186-clk.h
index a70bf67af47d..b2f650653d0c 100644
--- a/include/dt-bindings/clock/mt8186-clk.h
+++ b/include/dt-bindings/clock/mt8186-clk.h
@@ -12,7 +12,6 @@
 #define CLK_MCU_ARMPLL_LL_SEL		0
 #define CLK_MCU_ARMPLL_BL_SEL		1
 #define CLK_MCU_ARMPLL_BUS_SEL		2
-#define CLK_MCU_NR_CLK			3
 
 /* TOPCKGEN */
 
@@ -152,7 +151,6 @@
 #define CLK_TOP_APLL12_CK_DIV2		133
 #define CLK_TOP_APLL12_CK_DIV4		134
 #define CLK_TOP_APLL12_CK_DIV_TDMOUT_M	135
-#define CLK_TOP_NR_CLK			136
 
 /* INFRACFG_AO */
 
@@ -257,7 +255,6 @@
 #define CLK_INFRA_AO_FADSP		98
 #define CLK_INFRA_AO_FLASHIF_133M	99
 #define CLK_INFRA_AO_FLASHIF_66M	100
-#define CLK_INFRA_AO_NR_CLK		101
 
 /* APMIXEDSYS */
 
@@ -289,12 +286,10 @@
 #define CLK_IMP_IIC_WRAP_AP_CLOCK_I2C7	7
 #define CLK_IMP_IIC_WRAP_AP_CLOCK_I2C8	8
 #define CLK_IMP_IIC_WRAP_AP_CLOCK_I2C9	9
-#define CLK_IMP_IIC_WRAP_NR_CLK		10
 
 /* MFGCFG */
 
 #define CLK_MFG_BG3D			0
-#define CLK_MFG_NR_CLK			1
 
 /* MMSYS */
 
@@ -323,7 +318,6 @@
 #define CLK_MM_DISP_DPI			22
 #define CLK_MM_DSI0_DSI_CK_DOMAIN	23
 #define CLK_MM_DISP_26M			24
-#define CLK_MM_NR_CLK			25
 
 /* WPESYS */
 
@@ -331,7 +325,6 @@
 #define CLK_WPE_SMI_LARB8_CK_EN		1
 #define CLK_WPE_SYS_EVENT_TX_CK_EN	2
 #define CLK_WPE_SMI_LARB8_PCLK_EN	3
-#define CLK_WPE_NR_CLK			4
 
 /* IMGSYS1 */
 
@@ -339,7 +332,6 @@
 #define CLK_IMG1_LARB10_IMG1		1
 #define CLK_IMG1_DIP			2
 #define CLK_IMG1_GALS_IMG1		3
-#define CLK_IMG1_NR_CLK			4
 
 /* IMGSYS2 */
 
@@ -349,7 +341,6 @@
 #define CLK_IMG2_WPE			3
 #define CLK_IMG2_MSS			4
 #define CLK_IMG2_GALS_IMG2		5
-#define CLK_IMG2_NR_CLK			6
 
 /* VDECSYS */
 
@@ -361,7 +352,6 @@
 #define CLK_VDEC_CKEN			5
 #define CLK_VDEC_ACTIVE			6
 #define CLK_VDEC_CKEN_ENG		7
-#define CLK_VDEC_NR_CLK			8
 
 /* VENCSYS */
 
@@ -369,7 +359,6 @@
 #define CLK_VENC_CKE1_VENC		1
 #define CLK_VENC_CKE2_JPGENC		2
 #define CLK_VENC_CKE5_GALS		3
-#define CLK_VENC_NR_CLK			4
 
 /* CAMSYS */
 
@@ -388,21 +377,18 @@
 #define CLK_CAM_FAKE_ENG		12
 #define CLK_CAM_CCU_GALS		13
 #define CLK_CAM2MM_GALS			14
-#define CLK_CAM_NR_CLK			15
 
 /* CAMSYS_RAWA */
 
 #define CLK_CAM_RAWA_LARBX_RAWA		0
 #define CLK_CAM_RAWA			1
 #define CLK_CAM_RAWA_CAMTG_RAWA		2
-#define CLK_CAM_RAWA_NR_CLK		3
 
 /* CAMSYS_RAWB */
 
 #define CLK_CAM_RAWB_LARBX_RAWB		0
 #define CLK_CAM_RAWB			1
 #define CLK_CAM_RAWB_CAMTG_RAWB		2
-#define CLK_CAM_RAWB_NR_CLK		3
 
 /* MDPSYS */
 
@@ -428,7 +414,6 @@
 #define CLK_MDP_IMG_DL_RELAY0_ASYNC0	19
 #define CLK_MDP_IMG_DL_RELAY1_ASYNC1	20
 #define CLK_MDP_IMG_DL_RELAY2_ASYNC2	21
-#define CLK_MDP_NR_CLK			22
 
 /* IPESYS */
 
@@ -440,6 +425,5 @@
 #define CLK_IPE_RSC			5
 #define CLK_IPE_DPE			6
 #define CLK_IPE_GALS_IPE		7
-#define CLK_IPE_NR_CLK			8
 
 #endif /* _DT_BINDINGS_CLK_MT8186_H */
-- 
2.56.0

