Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916915;
	b=xCyOFErPpF1iGCV8uvji69kOBKA+beisNKtVuQiJ8rzKgq9SrSUyTN5xloxQDv7WqdB/
	 3HwWYDskgppL8zthFRfSh1QHYKZUyqNEyV/SBVtkbyX9lvHy6C3OO9QFOJPlfCfq8HezZ
	 FLzO5ZDE4APuixkJSNBorvve2fj1mCELUWZASILsgnsREdXT0F+5SF2qhvy3J+p3r1GAE
	 Dmt7YPFIdxp13g3J7huNalHAY49j5JUJPn2hBpQk7AYiZKqmZ6zlTZIlfBQZUHVUfW4p1
	 VuYXVmxQ+fbYM0GlsOgjcM4qIQfPirUmvWRY+F5b1Mz4oLQ0KNn+UZmQkZ3uDTk4Swg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b0UcvNHnFb1yCEzoig1DBwuKTTTUUlhq2x1TIpQ1F7o=;
	b=0sPoX/xMHF1I/y86NGcL8CHS5lp+Jq+ebseJNAUQMufAInXhfopJX0scDxbkMX1WCusv
	 kiC7HSod271Aodj6xaj4o1uU88sQ+Xktk+bePizAe4EjtXxqZRZAbZgcfVjoxmMfGNp75
	 G+lf2m7KlXNO4Vm47DRJnS6YLgGOktSgYk/lHZt4VG+sXPF+R2prKQWKms5u1oCb9KnG8
	 We7JpVxtnx8rzmLCPnklfx1CXU3QB2LDL1DkMLXyB9t9/2gu7dlU8Z3CVxeIUFEug7jK5
	 Bp/kCOB0bE2Ae+Uxs6RD9K0wXJCGMZZzHcFhO/Rh8cxVPLU20R/ttmmluapT/ChCnMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L6NUlKEG;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DEF9606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:48:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DEF9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L6NUlKEG
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-380c28f9e35so10179929eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:48:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916915; x=1796521715; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b0UcvNHnFb1yCEzoig1DBwuKTTTUUlhq2x1TIpQ1F7o=;
        b=L6NUlKEGnjL5YZj5rmHeW0Z0WX0KYO1WzwsoEaPn3NCSYSjY7KIaHib1n96Iwmmxzq
         ZK6Xx+om+x1ZoIjoMP3WzYHEwBVERot0H51uSioGwOYeIQ1/miO6jIFIQ/3tGeY4yV+a
         zEfSQCwzgPQPw4XHJyf+zlvsQ4UrsmoAcUqrC7PKHnLCgxost0KxYvwmHxLQf9lFfh50
         FVXy+mFHUSSeGJwZYPQoNFrarrjB9OW9YEsO55J3gWXAp4zXThiQSp8i3A6Lk6HQBFMS
         iF5D95CAR81nc3kFQcJcvRUun4XkLLYyyNAn0M+nW/1tjEKN6Vm8gselVUmek3abIS8U
         zFqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916915; x=1796521715;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b0UcvNHnFb1yCEzoig1DBwuKTTTUUlhq2x1TIpQ1F7o=;
        b=aT8WadDIAso90zXUpGhBtM2ZlzdQabLAK+IbTLRbNr8EqqeE1aR8/9T3XqB9mxiUgf
         8aDq6dTJ8lkqg6ahbm9J/EpndXjz3H1mZo/l8EZxewjZ5U+xJI6zdW3b6pcTpe7pdpwX
         xCrppw+jdVgwneVHk6rsHhJnTvVH6/sTAVuM+0cBazUmdcBekeRkZP3nq5a8fYAyX2Cl
         wPVSt4IoRtbnwmbb+ULCufrYJfWoEOcN8pPQOkDq6CEdV0DohWgi4kA9A3QXzjS96a9a
         XeKf5ud7R/xcAuYx9d5k5gf2aEr6ZnQqOc/uMqnsZ5w9VpWNm3mWR8I5QBtt3AROPfyy
         wbrg==
X-Forwarded-Encrypted: i=1; AL+hErEQ6clp3biXhlZ45qTXhEn5bAJyraAkq2U8fVgbqDxmYUbUvRfV4yBhoTuKJ8E3hS9VgNsvF6IBkvma57E=@vger.kernel.org
X-Gm-Message-State: APuU4Z+IhTSnXU/lJq7F/yl26arloj345vS4GFFuzNe3tWQmXRUVacDx
	KUikYtdGYfmvX0K0er53WPRM6bUJ1SWc4vY5EcMT7syPzHY+S82hiFfp
X-Gm-Gg: AZFdTZeB/P7C7Kt1n7icDdHbf7zNI6J6yH6Tb8bSe9KI9LmeJwlDWYHI75DdnVXO9AK
	BXfb7u+8UjtXCK1a3ZNfTrLjpzUP3xRDLyZxpsPLy1h/cgB1MTAoOCUmSJYPiSn/feUBLPOeIlV
	q7dmtaxuDX3SHpQZokqf8Uv3NJFa8NAOPRPv8LziWNrrZzzIrWF/qDucVXvC3yOebE1R7aVwCwb
	UCnbqZm4Za/qAMWBXOTGCaay7iThtcTHUvxvOvo7QmHC3QwNy98zJjUiqAE/nnHHNdkpsU+N38W
	e6ZXjswYjjOoQT0iFykKPeqSfGwloz8cefo0pc6LWBupoujvFzZD9IiwYb0iJFflAR+ZkLOBq0j
	WZp7eBGfvqj1OTVaQ6wwMiUt1x7vUc4c8I5npOD5Vvr+27w3jha8qi3ZYrICW0BWQaGekb9eJv+
	RNaIl2Jq6OOQkaxIT3qgIXqcIO25zkRd0qt/kC9xeJcwqgmOMMglgQ1BeCquqVUoxRNX5KX50XK
	XwgFwDOw49RsOkw3DoQnHZF9Djff4jt6Hquxh+t/S7RPUzLNqi6pWQktHSymvpwYcSzzZAnLnFa
	Q9jLzegSQJ++FjsCvE1Rt+OGYS30PT/5HfKwaixcsQ==
X-Received: by 2002:a05:7301:d804:b0:386:b076:a940 with SMTP id 5a478bee46e88-386b076a9e4mr19731186eec.26.1795916914657;
        Sat, 28 Nov 2026 17:48:34 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:34 -0800 (PST)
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
Subject: [PATCH linux-next 20/33] dt-bindings: clock: mt6797: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:32 +0900
Message-ID: <20261129014745.3375923-21-akkun11.open@gmail.com>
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
- CLK_TOP_NR
- CLK_APMIXED_NR
- CLK_INFRA_NR
- CLK_IMG_NR
- CLK_MM_NR
- CLK_VDEC_NR
- CLK_VENC_NR

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt6797-clk.h | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/include/dt-bindings/clock/mt6797-clk.h b/include/dt-bindings/clock/mt6797-clk.h
index dc23ddb754b1..195456c132c0 100644
--- a/include/dt-bindings/clock/mt6797-clk.h
+++ b/include/dt-bindings/clock/mt6797-clk.h
@@ -102,7 +102,6 @@
 #define	CLK_TOP_MSDCPLL_D2			92
 #define	CLK_TOP_MSDCPLL_D4			93
 #define	CLK_TOP_MSDCPLL_D8			94
-#define	CLK_TOP_NR				95
 
 /* APMIXED_SYS */
 #define CLK_APMIXED_MAINPLL			1
@@ -115,7 +114,6 @@
 #define CLK_APMIXED_VDECPLL			8
 #define CLK_APMIXED_APLL1			9
 #define CLK_APMIXED_APLL2			10
-#define CLK_APMIXED_NR				11
 
 /* INFRA_SYS */
 #define	CLK_INFRA_PMIC_TMR			1
@@ -202,14 +200,12 @@
 #define	CLK_INFRA_DRAMC_B_CONF			82
 #define	CLK_INFRA_MFG_VCG			83
 #define	CLK_INFRA_13M				84
-#define	CLK_INFRA_NR				85
 
 /* IMG_SYS */
 #define	CLK_IMG_FDVT				1
 #define	CLK_IMG_DPE				2
 #define	CLK_IMG_DIP				3
 #define	CLK_IMG_LARB6				4
-#define	CLK_IMG_NR				5
 
 /* MM_SYS */
 #define	CLK_MM_SMI_COMMON			1
@@ -254,20 +250,17 @@
 #define	CLK_MM_FAKE_ENG2			40
 #define	CLK_MM_DSI0_INTERFACE_CLOCK		41
 #define	CLK_MM_DSI1_INTERFACE_CLOCK		42
-#define	CLK_MM_NR				43
 
 /* VDEC_SYS */
 #define	CLK_VDEC_CKEN_ENG			1
 #define	CLK_VDEC_ACTIVE				2
 #define	CLK_VDEC_CKEN				3
 #define	CLK_VDEC_LARB1_CKEN			4
-#define	CLK_VDEC_NR				5
 
 /* VENC_SYS */
 #define	CLK_VENC_0				1
 #define	CLK_VENC_1				2
 #define	CLK_VENC_2				3
 #define	CLK_VENC_3				4
-#define	CLK_VENC_NR				5
 
 #endif /* _DT_BINDINGS_CLK_MT6797_H */
-- 
2.56.0

