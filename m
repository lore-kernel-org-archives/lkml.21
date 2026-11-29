Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916943;
	b=slUNkBvSsTQOZNleqEGTJWtsMHZr50AqbASA2mD1GVh9JS+HdUN3zshxHr9F52voHyZI
	 s6dzviiuloS6Vl2vxIVOtB4torie90Xj+WyhpSXxaM9rqqfDTEMze+wuI24Bc5XongtCV
	 BpzOHOikBZ2h0kWuANMJcTO1vcYQmIthdUaLuhbWOzkkGmEVDJTnhKMZgMCo4lKQV9j4s
	 JaCxRMNNEh94ZmA/AAALSRS9I/n0PAb1vSwP7XfdJBEXWJjHGMRCeXv8oyxQCJ0lNZIdw
	 PK9Fdi+wGtp+bS9nqRpEzDadgwNlUDvgTGOHSHF3S55SMTzqr9zryazqHEKMIlrVYSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916943;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dj5h3Q8hBpf2nU+rqWSn9P/DaX9tdcuLbHKOcPT+VnI=;
	b=fxA89q/F9e4r/JjW1kfJIetI2tH4dx+fHgQuvJDzWmhvjGYm0gunF3TYQGfUg2MeSr6I
	 Rw3Qt50pMU8dzGBTCjo2i2nDf/vUWmUy+e/UCkc5dYWoxHYwYsX2d7OYm7CS6HJ2l1eNX
	 toI3dcrgbIu3cP4geUa9HP1UD/83HgQrh77CxsinD4Pag3/7Nrc32pdpD6WOACr/9v/p7
	 egRkE8DzqsFzy8pkI8Em2/kUCvhDta5feOP+QrOb7uh5May1A1+H/a8ZbYW6K/ECuaD8i
	 MxQaGNYfATzlIiY+wkePns+2F87XZUf/K/p5KsNP8osALRXGeAsJiwflsOKp0d4gdeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="K/RZXkbj";
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ABD8606A686
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:49:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ABD8606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K/RZXkbj
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4520c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:49:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916942; x=1796521742; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dj5h3Q8hBpf2nU+rqWSn9P/DaX9tdcuLbHKOcPT+VnI=;
        b=K/RZXkbjYDWIkyavt2UKoJa79bR0HLXOi7RjZo7PFTnf2XwCNUlmcjaNaOuZXm9u3X
         Z+Vl77c5mXYvBMDfKdKQbr8T75KTx1ZFUUmaXpX5XJjIoAXsSGS6i0ATGCniOWsycygf
         8QeVT2lNk7neuVDcYrOXezI1ib8f1hopNDVBHVnE/vFnfgm8ksl6/8Wdeu6mYB/cgxqe
         8Emx9AWHJjL5qObSlpao+cjcYhwQZ526hxMpUUg3R8nWCzK9IR+OGSVmfKGgksD+CRhr
         DC7IqrsZZkIKC8nZ+Gv5ED4pXQ0P/kXrQaKTF3CoO2nWe6aAW/m/nxdia7cY7jQ32mKf
         0k7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916942; x=1796521742;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dj5h3Q8hBpf2nU+rqWSn9P/DaX9tdcuLbHKOcPT+VnI=;
        b=IcnIklOlVDmHAfM82WQnJ9gAhz5u87rIH3lFDgUODUtID/sRmqjRj8+59ciPGlyOjZ
         PCOy2KYc/BH++qmGeSe65M4OVeVJRguEUkxYkbL6APbCtDOWecRemurlQwf6JXVoBROX
         GJEP4O37gqKfZyQFsHFo0D5EnDioVtNvJCgkoQ2nm8BiZNtvA7giLsv8zhBO4rr0cDTu
         ISDzADWIgAnaYcMgOkDlqO1HA8DpjRKNzyNw/6vlRWCGjHviyqJ/IAhcOFIT1L5+xRYN
         DXOgcmCRvzHmtBOoT4c8hWHf3gn7VThSoxRQCMckXdJ/zqdJokmO1B/tPM0/BiVZcPm/
         UWrA==
X-Forwarded-Encrypted: i=1; AL+hErEF2aPToLydzDpgylRH56me5HoF3n5Z1iGXdbA9Nt/Fl5LuZag1MRbaPTda3Vd0bxyy5eGKAnfUkH6+8Ms=@vger.kernel.org
X-Gm-Message-State: APuU4Z/q4gXbW0/qGGNZCgin9e/npJ5PHLwet7SeLYfTA1F7XN/tPad6
	VdBWI6UCxMVltU7uNZ72I9PreOXmw9Kgwy+K/01dUDodeBb2klFhgSP/
X-Gm-Gg: AZFdTZcUKQXqKsQ4dv3Uw0lzAwToy7SIunkf0HnDIhGR+OXXdoFCMz1m1/rufqsvwf0
	xB4x74bmjRbQOkujO/Lo6mEFbsy4aK6xqytLsKwsiALlvGjtBW9S9Gaq8ZsgpBKZ04yn/Pj1Ab+
	rYS2Ko7lDEVSvcdFso3qEqHano/o1H9s7mSyBbN15rXB429X2wXsMEBgI9vO220hsI22SGaBpmF
	9BkgEsZYxEXhWI26oJ+GOU3HhymCvQM50aVLUMO/M7gY+JbIaSl+TX6YVUYWyFo/yGdt5f/+4Xb
	f6Ys/qBLSwoUy6PYded+6aUqTv6+NjjYkbzmvokMXga2t2EWRXJVXiPmilPnB1LovYRr5gbMzs8
	Vgk1axxThxqse6d7+//B8IykVGQRp5Sn/7Z5O/ANby0W1HVXYFzJGYi1VC7j/htIUF2xgJyQZwL
	XbeZuxOqwhjXvYhoXEQ+rlWgMK3UK35r6k+sX7B913p5lmDZNCiflkQHfbxMJ0uocjQvrq7m11I
	3inJ+RVKhowf7wnq6LIwVeB+Ss+sKRJmyKWBMXRwThsTJw6w/OhXm6AZs34xdJ4p0sW/HNWSJRL
	WNWiD8F0498v8Dv9+VfVoIbX3J2ZccwR5GHUAYchBw==
X-Received: by 2002:a05:7300:89:b0:386:c880:19b1 with SMTP id 5a478bee46e88-386c880248emr14240710eec.10.1795916942208;
        Sat, 28 Nov 2026 17:49:02 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:49:02 -0800 (PST)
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
Subject: [PATCH linux-next 30/33] dt-bindings: clock: mt8192: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:42 +0900
Message-ID: <20261129014745.3375923-31-akkun11.open@gmail.com>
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
- CLK_INFRA_NR_CLK
- CLK_PERI_NR_CLK
- CLK_SCP_ADSP_NR_CLK
- CLK_IMP_IIC_WRAP_C_NR_CLK
- CLK_AUD_NR_CLK
- CLK_IMP_IIC_WRAP_E_NR_CLK
- CLK_IMP_IIC_WRAP_S_NR_CLK
- CLK_IMP_IIC_WRAP_WS_NR_CLK
- CLK_IMP_IIC_WRAP_W_NR_CLK
- CLK_IMP_IIC_WRAP_N_NR_CLK
- CLK_MSDC_TOP_NR_CLK
- CLK_MSDC_NR_CLK
- CLK_MFG_NR_CLK
- CLK_MM_NR_CLK
- CLK_IMG_NR_CLK
- CLK_IMG2_NR_CLK
- CLK_VDEC_SOC_NR_CLK
- CLK_VDEC_NR_CLK
- CLK_VENC_NR_CLK
- CLK_CAM_NR_CLK
- CLK_CAM_RAWA_NR_CLK
- CLK_CAM_RAWB_NR_CLK
- CLK_CAM_RAWC_NR_CLK
- CLK_IPE_NR_CLK
- CLK_MDP_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt8192-clk.h | 26 --------------------------
 1 file changed, 26 deletions(-)

diff --git a/include/dt-bindings/clock/mt8192-clk.h b/include/dt-bindings/clock/mt8192-clk.h
index 5ab68f15a256..e9d4711f37c7 100644
--- a/include/dt-bindings/clock/mt8192-clk.h
+++ b/include/dt-bindings/clock/mt8192-clk.h
@@ -164,7 +164,6 @@
 #define CLK_TOP_APLL12_DIV9		152
 #define CLK_TOP_SSUSB_TOP_REF		153
 #define CLK_TOP_SSUSB_PHY_REF		154
-#define CLK_TOP_NR_CLK			155
 
 /* INFRACFG */
 
@@ -289,12 +288,10 @@
 #define CLK_INFRA_FLASHIF_PERI_26M	118
 #define CLK_INFRA_FLASHIF_SFLASH	119
 #define CLK_INFRA_AP_DMA		120
-#define CLK_INFRA_NR_CLK		121
 
 /* PERICFG */
 
 #define CLK_PERI_PERIAXI		0
-#define CLK_PERI_NR_CLK			1
 
 /* APMIXEDSYS */
 
@@ -314,7 +311,6 @@
 /* SCP_ADSP */
 
 #define CLK_SCP_ADSP_AUDIODSP		0
-#define CLK_SCP_ADSP_NR_CLK		1
 
 /* IMP_IIC_WRAP_C */
 
@@ -322,7 +318,6 @@
 #define CLK_IMP_IIC_WRAP_C_I2C11	1
 #define CLK_IMP_IIC_WRAP_C_I2C12	2
 #define CLK_IMP_IIC_WRAP_C_I2C13	3
-#define CLK_IMP_IIC_WRAP_C_NR_CLK	4
 
 /* AUDSYS */
 
@@ -358,37 +353,31 @@
 #define CLK_AUD_I2S7_B			29
 #define CLK_AUD_I2S8_B			30
 #define CLK_AUD_I2S9_B			31
-#define CLK_AUD_NR_CLK			32
 
 /* IMP_IIC_WRAP_E */
 
 #define CLK_IMP_IIC_WRAP_E_I2C3		0
-#define CLK_IMP_IIC_WRAP_E_NR_CLK	1
 
 /* IMP_IIC_WRAP_S */
 
 #define CLK_IMP_IIC_WRAP_S_I2C7		0
 #define CLK_IMP_IIC_WRAP_S_I2C8		1
 #define CLK_IMP_IIC_WRAP_S_I2C9		2
-#define CLK_IMP_IIC_WRAP_S_NR_CLK	3
 
 /* IMP_IIC_WRAP_WS */
 
 #define CLK_IMP_IIC_WRAP_WS_I2C1	0
 #define CLK_IMP_IIC_WRAP_WS_I2C2	1
 #define CLK_IMP_IIC_WRAP_WS_I2C4	2
-#define CLK_IMP_IIC_WRAP_WS_NR_CLK	3
 
 /* IMP_IIC_WRAP_W */
 
 #define CLK_IMP_IIC_WRAP_W_I2C5		0
-#define CLK_IMP_IIC_WRAP_W_NR_CLK	1
 
 /* IMP_IIC_WRAP_N */
 
 #define CLK_IMP_IIC_WRAP_N_I2C0		0
 #define CLK_IMP_IIC_WRAP_N_I2C6		1
-#define CLK_IMP_IIC_WRAP_N_NR_CLK	2
 
 /* MSDC_TOP */
 
@@ -407,17 +396,14 @@
 #define CLK_MSDC_TOP_MEM_OFF_DLY_26M	12
 #define CLK_MSDC_TOP_32K		13
 #define CLK_MSDC_TOP_AHB2AXI_BRG_AXI	14
-#define CLK_MSDC_TOP_NR_CLK		15
 
 /* MSDC */
 
 #define CLK_MSDC_AXI_WRAP		0
-#define CLK_MSDC_NR_CLK			1
 
 /* MFGCFG */
 
 #define CLK_MFG_BG3D			0
-#define CLK_MFG_NR_CLK			1
 
 /* MMSYS */
 
@@ -457,7 +443,6 @@
 #define CLK_MM_DPI_DPI0			33
 #define CLK_MM_26MHZ			34
 #define CLK_MM_32KHZ			35
-#define CLK_MM_NR_CLK			36
 
 /* IMGSYS */
 
@@ -465,7 +450,6 @@
 #define CLK_IMG_LARB10			1
 #define CLK_IMG_DIP			2
 #define CLK_IMG_GALS			3
-#define CLK_IMG_NR_CLK			4
 
 /* IMGSYS2 */
 
@@ -475,7 +459,6 @@
 #define CLK_IMG2_WPE			3
 #define CLK_IMG2_MSS			4
 #define CLK_IMG2_GALS			5
-#define CLK_IMG2_NR_CLK			6
 
 /* VDECSYS_SOC */
 
@@ -484,7 +467,6 @@
 #define CLK_VDEC_SOC_LAT_ACTIVE		2
 #define CLK_VDEC_SOC_VDEC		3
 #define CLK_VDEC_SOC_VDEC_ACTIVE	4
-#define CLK_VDEC_SOC_NR_CLK		5
 
 /* VDECSYS */
 
@@ -493,7 +475,6 @@
 #define CLK_VDEC_LAT_ACTIVE		2
 #define CLK_VDEC_VDEC			3
 #define CLK_VDEC_ACTIVE			4
-#define CLK_VDEC_NR_CLK			5
 
 /* VENCSYS */
 
@@ -501,7 +482,6 @@
 #define CLK_VENC_SET1_VENC		1
 #define CLK_VENC_SET2_JPGENC		2
 #define CLK_VENC_SET5_GALS		3
-#define CLK_VENC_NR_CLK			4
 
 /* CAMSYS */
 
@@ -521,28 +501,24 @@
 #define CLK_CAM_FAKE_ENG		13
 #define CLK_CAM_CCU_GALS		14
 #define CLK_CAM_CAM2MM_GALS		15
-#define CLK_CAM_NR_CLK			16
 
 /* CAMSYS_RAWA */
 
 #define CLK_CAM_RAWA_LARBX		0
 #define CLK_CAM_RAWA_CAM		1
 #define CLK_CAM_RAWA_CAMTG		2
-#define CLK_CAM_RAWA_NR_CLK		3
 
 /* CAMSYS_RAWB */
 
 #define CLK_CAM_RAWB_LARBX		0
 #define CLK_CAM_RAWB_CAM		1
 #define CLK_CAM_RAWB_CAMTG		2
-#define CLK_CAM_RAWB_NR_CLK		3
 
 /* CAMSYS_RAWC */
 
 #define CLK_CAM_RAWC_LARBX		0
 #define CLK_CAM_RAWC_CAM		1
 #define CLK_CAM_RAWC_CAMTG		2
-#define CLK_CAM_RAWC_NR_CLK		3
 
 /* IPESYS */
 
@@ -554,7 +530,6 @@
 #define CLK_IPE_RSC			5
 #define CLK_IPE_DPE			6
 #define CLK_IPE_GALS			7
-#define CLK_IPE_NR_CLK			8
 
 /* MDPSYS */
 
@@ -580,6 +555,5 @@
 #define CLK_MDP_COLOR1			19
 #define CLK_MDP_IMG_DL_RELAY0_ASYNC0	20
 #define CLK_MDP_IMG_DL_RELAY1_ASYNC1	21
-#define CLK_MDP_NR_CLK			22
 
 #endif /* _DT_BINDINGS_CLK_MT8192_H */
-- 
2.56.0

