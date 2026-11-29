Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916910;
	b=M/ol3QTdGN6VKX1j3HpZtMm/kC5tHmcFGKHpFBxjBJFUH/f3W9NgiF3BxsWFf6BfzoDu
	 xhdgdwSq0Dhb1P4ZryOFMlCk0RUaKYgjHKDkBDuNlul01tjeWthB+RtFofqc1gComsrhd
	 xFH/HIbQDKEMUVK9Sz2LJ2h3HQEl47hdcZVVDk1XtxluVXzpxSc5MldIZotRW4xE1lCRi
	 VMjvN3/iWYZf7AL9Ai1xSMX6q625/OSo783vFpBkes3GAlHZQN7n5oCtrQA8VeLN4AjuK
	 EIu5JDnmJghoPSF/efigApvgio163ZCNSblbgpqyz2SZL2ryVCQbzMMoroe/BQqodoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5sNch3Ca1VuSpi19vPNmZ+YS4QK7HNNzDOVsuo9bbF0=;
	b=LvCBEzjE2CYVfNK+P72QQkpJ3MQlUVZ11KIJmBxi6Fg8BQuU9LOIKPljmClSnGwRbRvK
	 6ydRXvWbK+lBnrwlzDsMEAGZtQxiPQBA5CvUNhrnlaMv4iKFw9OZ/wN0hBiFtBEb0lGgV
	 jaAtQ2VuSmPcGehWMOSufKTa515ILc+F9CVP9ec7K9rKSRHwvJWaZO8CBEoaURs2qjelP
	 7c7rw/IxmPtCBxsFiyjnGBxKu4wKHyqrfVMsYTxxSKAs6Jl0JJdQgk8IdUr/nAuXj+APq
	 q9+VDvpIebY8buPEuw/r9pJrWazQ/H6deOoAVACusfDaogD7RX5flhhQlS4dT9A/Jjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GM/YRUo4";
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0802F606A32D
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0802F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GM/YRUo4
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386c336eab8so5971427eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:48:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916909; x=1796521709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5sNch3Ca1VuSpi19vPNmZ+YS4QK7HNNzDOVsuo9bbF0=;
        b=GM/YRUo4IZIqNNoUOsGoq98aQoGgt+jTb6zP6tVqD+Y86u+Wz5J+pTvl7tqeES+Hk0
         DEMqv4KkipsDVApqGnQGPGRlE4po0H266vWn2bbdpP4d65/Aq5M9WHCqxYIeqzFmDQny
         i2VxF13u9UtwERY3c2/u86Ty8HHfWauBcYjtaHvqbbB0BzRlzfcNF30nigZ6YHUdKpqu
         qLH350gB13dD6DEEU1fgtbgd8EaXA6xd11TCoa9ME11bXyct7Lna+CWstk8G5wPTyh23
         /bV2Wi8aR/zDwUIsqt4UywYFJZdMnt/onM8lTx8vsbfnMD9KN4Uc2h5ivmlmKyVm5iWs
         jPpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916909; x=1796521709;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5sNch3Ca1VuSpi19vPNmZ+YS4QK7HNNzDOVsuo9bbF0=;
        b=BWIc1kZRhVbQ61GoBy70FSZHwQFnzmvL1PmP+RzncnBNQgwtUu6bAOD7n028ckK0o3
         zH2aBacKqGD35JUaKVynviS1/t4UjVULDr4l3MWdHC3TnoejlyVT3YBMkPx8AQOCw6vU
         L4WX1VUhKgSp+B4kpHSIORdYnD7z//qwMmhtEB5lcYNnHgci70aObBUOYIOegSQcfISb
         rFhN/IBFZpOOLinrdh80vuDsMUXBt3ztDqu3n5kXfXNf5UE1cYaFtqIoJuhQM+v1yGFL
         6QIT2vtMvEVCoTnpeA4MjGh/NO8CbB4axTLxeN9A7Qz/EBoVnOSgS4TrS4/OyXChGSnX
         JjZQ==
X-Forwarded-Encrypted: i=1; AL+hErEW/u4Zt9Znak/DsFlO3XhlBf9AP4hyzGI4393mUuH5/2ZA4uzCidKs6tISazb+CvTRiLuAPLPX+gVVf4U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/lNzD3lVjgJagsSqCGs5wlCEBhHJor6uOHw03GT1YUZDC3qXPp
	E9Qi5LKWU5dTW89a6udtuVYsjLUypPBvNyodmGJSrsXm8koAS5kSinUd
X-Gm-Gg: AZFdTZd+aGr3o1lGvyElTuE4GYH8CVkKM1h8xI9LHD+97wnLoWQvNypb6+pZyDQlBaF
	NZiYPRnKBPBBmzage8tNk+OyEVqBAkf3J4Nl/HdgOo7RlCqn4g4K7PdrDz5oqgZCMtGDHDzI0Oc
	DIjE5mqkaiumDpnuxkre14fL6heBY3cmsMz/kLMxBv1qqqGOr8gbG+hFDuUK8x06wQpUjMab23E
	dEKvBjZxeRDyNQZyoaxi8hEDQToMcmzQkXChqCJfVdaCfrdLqAJcomVmtCqBdob2aqkcQrZA+x6
	qdSdjThsWjVHMFbIB8lnFXGVSU19km2u6jDGFmnTlqzDASQ3y0zaog/aFIql/z08EzBqFT4xagK
	trqB8Mxpb+CcakXcvBRJJrE6MdazoNltSdGzJqi5IFojcHMtT4tk7TbBPQc8BGWcK1Xdu9uvVEH
	nWICS5N4rl014CQcnGBb6rTQmaIgoupol+8urmW7l9Ui5CJ66dwungoGcynogHlZA0OB84W5Mh1
	KK2UK84ePqFi65q7Cs9Q7DzDqQZkCAiBMKRwhqK9UQwGQoRm7HCX4A4TifP/GjuDky9kgCHxSZJ
	MmFoEBbNifuZg4zZHL0wSTobUblYCuCoDA1WNwxVIQ==
X-Received: by 2002:a05:693c:884d:b0:386:d9ab:5cf4 with SMTP id 5a478bee46e88-386d9ab6c21mr8890374eec.3.1795916909176;
        Sat, 28 Nov 2026 17:48:29 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:28 -0800 (PST)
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
Subject: [PATCH linux-next 18/33] dt-bindings: clock: mt6779: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:30 +0900
Message-ID: <20261129014745.3375923-19-akkun11.open@gmail.com>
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
- CLK_APMIXED_NR_CLK
- CLK_CAM_NR_CLK
- CLK_INFRA_NR_CLK
- CLK_MFGCFG_NR_CLK
- CLK_IMG_NR_CLK
- CLK_IPE_NR_CLK
- CLK_MM_NR_CLK
- CLK_VDEC_GCON_NR_CLK
- CLK_VENC_GCON_NR_CLK
- CLK_AUD_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt6779-clk.h | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/include/dt-bindings/clock/mt6779-clk.h b/include/dt-bindings/clock/mt6779-clk.h
index b083139afbd2..f8a4475fbc1b 100644
--- a/include/dt-bindings/clock/mt6779-clk.h
+++ b/include/dt-bindings/clock/mt6779-clk.h
@@ -160,7 +160,6 @@
 #define CLK_TOP_ADSPPLL_D6		150
 #define CLK_TOP_OSC_D10			151
 #define CLK_TOP_UNIVPLL_D3_D16		152
-#define CLK_TOP_NR_CLK			153
 
 /* APMIXED */
 #define CLK_APMIXED_ARMPLL_LL		1
@@ -187,7 +186,6 @@
 #define CLK_APMIXED_CLKSQ_LVPLL_26M	22
 #define CLK_APMIXED_MIPID0_26M		23
 #define CLK_APMIXED_MIPID1_26M		24
-#define CLK_APMIXED_NR_CLK		25
 
 /* CAMSYS */
 #define CLK_CAM_LARB10			1
@@ -203,7 +201,6 @@
 #define CLK_CAM_CAMSV3			11
 #define CLK_CAM_CCU			12
 #define CLK_CAM_FAKE_ENG		13
-#define CLK_CAM_NR_CLK			14
 
 /* INFRA */
 #define CLK_INFRA_PMIC_TMR		1
@@ -313,11 +310,9 @@
 #define CLK_INFRA_SSUSB_XHCI		105
 #define CLK_INFRA_SPI6			106
 #define CLK_INFRA_SPI7			107
-#define CLK_INFRA_NR_CLK		108
 
 /* MFGCFG */
 #define CLK_MFGCFG_BG3D			1
-#define CLK_MFGCFG_NR_CLK		2
 
 /* IMG */
 #define CLK_IMG_WPE_A			1
@@ -325,7 +320,6 @@
 #define CLK_IMG_DIP			3
 #define CLK_IMG_LARB6			4
 #define CLK_IMG_LARB5			5
-#define CLK_IMG_NR_CLK			6
 
 /* IPE */
 #define CLK_IPE_LARB7			1
@@ -335,7 +329,6 @@
 #define CLK_IPE_FE			5
 #define CLK_IPE_RSC			6
 #define CLK_IPE_DPE			7
-#define CLK_IPE_NR_CLK			8
 
 /* MM_CONFIG */
 #define CLK_MM_SMI_COMMON		1
@@ -388,19 +381,16 @@
 #define CLK_MM_DISP_POSTMASK0		48
 #define CLK_MM_DISP_HRT_BW		49
 #define CLK_MM_DISP_OVL_FBDC		50
-#define CLK_MM_NR_CLK			51
 
 /* VDEC_GCON */
 #define CLK_VDEC_VDEC			1
 #define CLK_VDEC_LARB1			2
-#define CLK_VDEC_GCON_NR_CLK		3
 
 /* VENC_GCON */
 #define CLK_VENC_GCON_LARB		1
 #define CLK_VENC_GCON_VENC		2
 #define CLK_VENC_GCON_JPGENC		3
 #define CLK_VENC_GCON_GALS		4
-#define CLK_VENC_GCON_NR_CLK		5
 
 /* AUD */
 #define CLK_AUD_AFE			1
@@ -431,6 +421,5 @@
 #define CLK_AUD_3RD_DAC_PREDIS		26
 #define CLK_AUD_3RD_DAC_TML		27
 #define CLK_AUD_3RD_DAC_HIRES		28
-#define CLK_AUD_NR_CLK			29
 
 #endif /* _DT_BINDINGS_CLK_MT6779_H */
-- 
2.56.0

