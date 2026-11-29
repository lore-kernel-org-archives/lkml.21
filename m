Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916907;
	b=0o5FKrRa0j+wF42E/moAdsUtcUZW4IWgzNj3/SvXzDTVzIjT8jPxXmIrkU/XNUY2KdwO
	 qBCsLg8aKLGtQwj06jiDhHPQVcZF+hVDCqeWFiZVuSOrFj1U3gVEsTdh9+d5PnFTXwKNu
	 ceID1HyNqk3xiH2QkwkrtfIuxil6n+zi3gZiG8D+F7PkGNtcuGCzEuhQDkmtvCgzjwTAW
	 6V8qny2515pOh++iiX1ELq/AuGypagKi3iBMy6yVGBG1KP0+jeTLRyTW8Oo9eMzzFAXGy
	 bBu5uk4VEgHuCHbpQVRuYK19Kqm5ha8Hi5m0nreljDrquHDlKib7FZz9HCXm2iXHPyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WytHXh1lj+GKIYVq5Z+FIANt1xKLauSAjBE2TA4Tdcc=;
	b=AGB5cPtD2rSdCsicSf3kAZFJDEPUrJLz6rPCiorV63dPEoSp//OqLvDCppSGdiiMKBDL
	 L77fpoGLH8HKBUahDEA28b+ybe7mHmZM5ycaTpVgYPqNpRo3tTKm0lSv1Rcn2gLGgjTDf
	 oKfqfzR2rOr4A7TqXzPpCig5Ujretgp0fOzRTQ+DNA8BWmFvzq6roTEDjc5ViUkdmHKqm
	 HbWnJV4iFlhO4IOjHxrd4MfjzFtCo90xbsB7Ge7e8yqbyZAUdGLDBXS/sdX+aabcY9aBZ
	 7kiGWp30VvgN/ZVnK87OWWdOpwRMpTr7fz1Jjt1klMVuYR2nQ6KLs5smw7ZoJZjoLEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mVYtpNqF;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A13D606A32E
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A13D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mVYtpNqF
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38644aedba1so15130610eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:48:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916906; x=1796521706; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WytHXh1lj+GKIYVq5Z+FIANt1xKLauSAjBE2TA4Tdcc=;
        b=mVYtpNqFvAMPEdZoqkETXtdvvLaY1tG/TJfwBgBWXBDMy+hhOdDUmOvRqJ1F7R2F4U
         If3M6TCD1VY3DKwkDj4YbbFUGGhbn2XiYygyZmPFjKSRS2BwOKzXm1bOCk43kEBBN6PO
         fWsvr7stlTMInjjMwcPTH7VZdGk2dEX/qaRhHS88eyakffUxP1+IB6MJLj0FnLCuMrG1
         yqvV4SpGHIcoHicXax5pMb8Q+qF939J6d0dNuSt3TnNXrsH1JpAPalA7IEbH09LhK4nk
         quS8DDViVSmHhjH4X/22JnMzKTIYMebzC/zKE/yrWitlvSygnLnMrJnlu+Db5fY8OZVk
         fufA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916906; x=1796521706;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WytHXh1lj+GKIYVq5Z+FIANt1xKLauSAjBE2TA4Tdcc=;
        b=eqjEng2eWLbAig6Yk2ZIYK8XxWBUeS3M8LFPyjiRB6PZtKJwDL+I8PcTpwEnLCPn9g
         6qvb4gQVl3zB/Up5BcyXngE/MUmUHJ+bAGGUH1GSrrl91xy7z4VBbBLwbZcce7wxKM5l
         3Umg1NdQ2W65Jufsuw/ljwUbwOLmsmwa2/3S0IiII3xdWzaaX0gPmasb86UKs2FXr0/J
         GGCqj4UDw82PtIecD0mLif/h/wqRVlP85totqhcEa3BOCpjpwPtBydWklrXsnhygYsx/
         Y6lzk8l6DmiIrX50M2gXwmHDVnPvgQkx9H8zpNAhLFC23lRy/2bXehKnVR7K2vU6I0Zg
         iwxQ==
X-Forwarded-Encrypted: i=1; AL+hErHniq+rtb2yXBKJhGsJJcd84kSlofvaO4gFnqw81lH2Y4DY9YlVt7LnqSU6i42tde6BHy0Eo+taUcgySAc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Gm/1Gc0r2ndxtLmOuMJvlv68X2zm6erNryNsOuNvjltPcMaZX
	1CMXyigy9xPvQCkzu4ZjhvkHWdtNAOMbTiM0mfCV0CvnqcsUrON4ia4z
X-Gm-Gg: AZFdTZc7igMY0Kqqiu5J65X1gk4Nr6NkpgItc8SG2oRJQqWpHu1j0NoCQhR5TwG8v1p
	fiertR2a0C9iutyYf8FxdWonOxdct5V+XZDdklNawS+9HuVk3uylbbpAuNqc/dLolBMlkVOb2in
	W4KOzMVWC7w6nJa0NfTMdjD3JYrnQZ+10PKlB5aYXK0S0Tzwp+1CG8eeXhnbUntXs6+AD+oOSKo
	Vpq7eVDRWr1K+O0mNBPw3MPpWdTRv2HiNg1xF70o3plEt1c5guao1VE6aj7NAMLAQoOQV7+pEji
	NK6/IXDt/hiZjSobJVGYd04RRVhjl09bNyS8k+IqOsQRfjFKeSgyJFgujR3R6pwTy99xJltahPL
	6HGhELBA1Fsho/UV4cBAk8A+9rksHn+n8RGlnhrz01aONxOTxdIYByEwbxpYqfZvJEByML/mgzl
	qspmiwy4y+MWn3rpMVhLeL10816G0UrOdWnfnIgBLA0gWZ6FoaWHQN7y3dcZTo7hGmrVj18TsgQ
	GAXM4/q9K2caJfqiQiydB9QoXtrwZK0BFVaRjRGzpmB1T1cGPvjda0ZNq2BQuVRBJbxnCn4746z
	1nD0PUhvLdkgUyGIxFXM9PqkIJSqxhnue1LVDVPheV0=
X-Received: by 2002:a05:7300:c01b:10b0:386:c3c2:a37b with SMTP id 5a478bee46e88-386c3c2a444mr17417506eec.4.1795916906369;
        Sat, 28 Nov 2026 17:48:26 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:26 -0800 (PST)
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
Subject: [PATCH linux-next 17/33] dt-bindings: clock: mt6765: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:29 +0900
Message-ID: <20261129014745.3375923-18-akkun11.open@gmail.com>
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
- CLK_AUDIO_NR_CLK
- CLK_MIPI0A_NR_CLK
- CLK_MM_NR_CLK
- CLK_IMG_NR_CLK
- CLK_VENC_NR_CLK
- CLK_CAM_NR_CLK

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt6765-clk.h | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/include/dt-bindings/clock/mt6765-clk.h b/include/dt-bindings/clock/mt6765-clk.h
index eb97e568518e..22b46efb4000 100644
--- a/include/dt-bindings/clock/mt6765-clk.h
+++ b/include/dt-bindings/clock/mt6765-clk.h
@@ -239,12 +239,10 @@
 #define CLK_AUDIO_I2S2_BCLK		8
 #define CLK_AUDIO_I2S3_BCLK		9
 #define CLK_AUDIO_I2S4_BCLK		10
-#define CLK_AUDIO_NR_CLK		11
 
 /* MIPI_RX_ANA_CSI0A */
 
 #define CLK_MIPI0A_CSR_CSI_EN_0A	0
-#define CLK_MIPI0A_NR_CLK		1
 
 /* MMSYS_CONFIG */
 
@@ -278,7 +276,6 @@
 #define CLK_MM_IMG_DL_ASYNC_TOP		27
 #define CLK_MM_DIG_DSI			28
 #define CLK_MM_F26M_HRTWT		29
-#define CLK_MM_NR_CLK			30
 
 /* IMGSYS */
 
@@ -287,7 +284,6 @@
 #define CLK_IMG_FDVT			2
 #define CLK_IMG_DPE			3
 #define CLK_IMG_RSC			4
-#define CLK_IMG_NR_CLK			5
 
 /* VENCSYS */
 
@@ -295,7 +291,6 @@
 #define CLK_VENC_SET1_VENC		1
 #define CLK_VENC_SET2_JPGENC		2
 #define CLK_VENC_SET3_VDEC		3
-#define CLK_VENC_NR_CLK			4
 
 /* CAMSYS */
 
@@ -308,6 +303,5 @@
 #define CLK_CAMSV1			6
 #define CLK_CAMSV2			7
 #define CLK_CAM_CCU			8
-#define CLK_CAM_NR_CLK			9
 
 #endif /* _DT_BINDINGS_CLK_MT6765_H */
-- 
2.56.0

