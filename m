Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916929;
	b=hD+5nQa1ALH/PhULzWo2I+JRpxk5VvjImIp5FhsIpZqaNP2Gu4ldGOKFnq7ftnfbLGkH
	 8r1T4yBR/xzmh8HQoh3eK18Pwmzzmnr3LvXQOLWYBNW6UQXtK9aVf9kJq+EPX3EsxAuYi
	 6GKdmBZaNzrhrS6kFdbS3okUC8YHU6+HDgPN64GPnSMWZyXKtBaTXD7sHLZRsJP4Ry0Rc
	 rkwDfpVERKXpg1B9ydPaU3E4Yg8sBoZO/HeNMpVAroldGjBRMzIbmP26bP2tFCsja7zdh
	 w9fcf7D6oxq2KUoFAdDdu1kv570t1eb3bSRwX9pkEsRXInmc4bAuyeZlfqEqq7lGIWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NVxgdPs0HnGUKRuXON0NzyykL4TpVeXN33zn3BPhgZc=;
	b=3RSiBuhHeb3Cym984OhbWU6CdlvOC/Mak9f9EK8ZsGZAJ6YA+0I5KI5od4IYP2TzGaLx
	 aCg0NflWSBN/SUuBIR40W9r3F46L+TzQnmowon+C5BBOlpLBT28NtTypBdRWY8KWtx/oP
	 7IyvhzO00ZmGVD08LIc37OxYYSHYH0t4qgYRkAROWsA75I/G7JzRfxOMNTIWzk9sXgdrP
	 RytPEcaPAl0WDNdOByu2St233ebnzRV9a0+Aq5a0y8bacb0VZ73qaAAapO35T6oa9LJqV
	 CuM39h1SV6KN222DWeuNn0ln3CnSuSY7fsy7knoUrbjFuC/ZfITMTcl7nJ3221PyUAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RT6zikMX;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43CB1606A335
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43CB1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RT6zikMX
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-385c497bf94so10914720eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:48:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916928; x=1796521728; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NVxgdPs0HnGUKRuXON0NzyykL4TpVeXN33zn3BPhgZc=;
        b=RT6zikMXfVVljN/S+CqsK6JTzKWW9skeMXK8Xcubg7XYRJWFXqdqNNH4PQhkIzoIPX
         Vd17Wm3tspa4JrmkZaK3m7TaNHr7P4lidluBAjf4C6lpRTIBjuMTCSVpakyn+wvqpmHa
         wCdf3CcJyqV/rIXFdsCEtMK9RLi8H5/D1SsGyswecI1NvOmLrg/cPVb4JFhQJnx8vy9S
         gdSE+XiLslq9w+9BHzhLgRb7S255/YpG2Sg5ETkgJV8qdKKv6eMw5xzgdt67PwLUpP4R
         BrST+K0hq+kt1q+eXr/ksygc8e7LJ0m+/MBQMyJQRxf/9QgLFpMEIs0OSEYn/sJYnzHu
         YwLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916928; x=1796521728;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NVxgdPs0HnGUKRuXON0NzyykL4TpVeXN33zn3BPhgZc=;
        b=pWZjga5DFvQNBM0Bc6kw+HCJgeKjcV8j/EU5plrO5L+CpE8z63I5ib5N5paLEIFktE
         Tvy1G0NMQ8dcsaCkOS7j7c86F5GR83eKuQURGgQpR46WC3QdimQ/JS6I5E0PsYhV817X
         3sz2qDoybdhFIY4O+cOTxwRMbxt7gkx7fvMOZBmX9fd75kQ2RrONHh1UwyxrweGGtbxY
         kAkYV2Zro3ELNn8PKpFAmT4bziz8j8MoV4ppAle5PPruBcim+HjOWOLyySO6P7AyGNTX
         Wci3aUpaoOmPXdchBe30mo+VbDgFxVVArbqzyd9dLbmZRsBDo6ekXnvbg6C7gzLGtvjF
         VavQ==
X-Forwarded-Encrypted: i=1; AL+hErEnUXeA3LW0zS6jt8w/9AH0LzTkX1VRfbYrONJ7KcTMowe70Sn3+YrQlmRaVhWwh2wwh/KD8TVoR7HmM38=@vger.kernel.org
X-Gm-Message-State: APuU4Z8lsO6RGpn2GPXpVrZ4eePr+NqE2/Rz2Xbo0j4YmMVsqXoGKYoX
	FDLz4Q6vj6gztF8qSSOrAp1mZNL+rsCq6HYKTcUvC8AqpFoZDOHfW8Ku
X-Gm-Gg: AZFdTZfTIz9dGp484EF6NgK3ftxVt5KvxfiUphIr/MGKUG6mNReCjyV4Q4bGniitEfo
	b6XLzoI0IyGLtAc+im2WYfGjwlue7VPh5wzHLMbwXfkJGn9NcXM6L9N0rQOzlCvJwx9zuwGhIsK
	2rMi4AX+mQ3xeH/n2Zec7Ro7wX63Sfqol9i9k++nNLrKV0l7zCYGB5UYYTIqz8annbYxzgkJZvj
	gapUfJgfRe3AxH4LDGh4K/+C99LKXZMgzPCdF050qZGVbjCvWHtDIPLo9sQSj/5HWhCCqQtAA4z
	IzbeE4hNVMZg409da011IVhX5yUF4vXe7XVSyGtguSfJccXAyAvWYCJk1etfNIiln/dyR8RQM/k
	qdeHdYQMEGrx6xLZG4GbSvE7gNFiTvO+b65c6Tlbf+Phc6zkw/7UJKkr4meUqF1VXGyc7vzP0qU
	MKKtM1Qyqj+4H2C2ka82YRXO6+zqdpj35l52P87KzAuBKdAFkNx/Ro6Y2EIN3r/CLSCjzkuFycj
	s8bsxqyBWKBAjZz+dFaOQefOO4Re62O4b/Iic6Shbo1sqlumsph2238ZarSeuJRsqsZgWLNBxTx
	TXz1IDpXUTYR8IEK67iJ5qRc1MPmFrInuw46vILKyqk0316Js49ymQfRZmNSkhY=
X-Received: by 2002:a05:7301:1402:b0:386:119b:731c with SMTP id 5a478bee46e88-386119b9d83mr32141325eec.35.1795916928419;
        Sat, 28 Nov 2026 17:48:48 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:48 -0800 (PST)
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
Subject: [PATCH linux-next 25/33] dt-bindings: clock: mt8167: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:37 +0900
Message-ID: <20261129014745.3375923-26-akkun11.open@gmail.com>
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
- MT8167_CLK_APMIXED_NR_CLK
- MT8167_CLK_TOP_NR_CLK
- CLK_MFG_NR_CLK
- CLK_MM_NR_CLK
- CLK_IMG_NR_CLK
- CLK_VDEC_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt8167-clk.h | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/include/dt-bindings/clock/mt8167-clk.h b/include/dt-bindings/clock/mt8167-clk.h
index a96158edd817..527186fc592b 100644
--- a/include/dt-bindings/clock/mt8167-clk.h
+++ b/include/dt-bindings/clock/mt8167-clk.h
@@ -17,7 +17,6 @@
 #define CLK_APMIXED_TVDPLL		(CLK_APMIXED_NR_CLK + 0)
 #define CLK_APMIXED_LVDSPLL		(CLK_APMIXED_NR_CLK + 1)
 #define CLK_APMIXED_HDMI_REF		(CLK_APMIXED_NR_CLK + 2)
-#define MT8167_CLK_APMIXED_NR_CLK	(CLK_APMIXED_NR_CLK + 3)
 
 /* TOPCKGEN */
 
@@ -64,7 +63,6 @@
 #define CLK_TOP_DPI1_MM_SEL		(CLK_TOP_NR_CLK + 40)
 #define CLK_TOP_AXI_MFG_IN_SEL		(CLK_TOP_NR_CLK + 41)
 #define CLK_TOP_SLOW_MFG_SEL		(CLK_TOP_NR_CLK + 42)
-#define MT8167_CLK_TOP_NR_CLK		(CLK_TOP_NR_CLK + 43)
 
 /* MFGCFG */
 
@@ -72,7 +70,6 @@
 #define CLK_MFG_BMEM			1
 #define CLK_MFG_BG3D			2
 #define CLK_MFG_B26M			3
-#define CLK_MFG_NR_CLK			4
 
 /* MMSYS */
 
@@ -110,7 +107,6 @@
 #define CLK_MM_HDMI_SPDIF		31
 #define CLK_MM_HDMI_ADSP_BCK		32
 #define CLK_MM_HDMI_PLL			33
-#define CLK_MM_NR_CLK			34
 
 /* IMGSYS */
 
@@ -120,12 +116,10 @@
 #define CLK_IMG_SEN_TG			3
 #define CLK_IMG_SEN_CAM			4
 #define CLK_IMG_VENC			5
-#define CLK_IMG_NR_CLK			6
 
 /* VDECSYS */
 
 #define CLK_VDEC_CKEN			0
 #define CLK_VDEC_LARB1_CKEN		1
-#define CLK_VDEC_NR_CLK			2
 
 #endif /* _DT_BINDINGS_CLK_MT8167_H */
-- 
2.56.0

