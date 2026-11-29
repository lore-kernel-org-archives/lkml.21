Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916902;
	b=UEkwVGHs9YJS3p7S+3GwWxKdSbMtpBI/6Je72r1OESjT0djf5+SfoGkrxctlAElrD+hS
	 wXfBAVSrT+uQRhicZpXZN16QbJ0kynGlbRbQIgbeZpcG9fZ1RripZHI/HFNJbGEvvrzSD
	 6TvHI/BLyhLfejl0uowNtIHeFlr55tjQLZDXCMc01rFkGMhlzIcw0MTJu7lDgEQ9KZDsF
	 HnAmtJ7hFXh6SP4ftQNS1gDgX+QeuoBhKNOGcrJ90ArYxZmFj67WpsjRjhIZbi7gZJkVc
	 NutnnGP9Si95Fxx2AD4d09bPW4/SSUmJJeq2J/c8H85RNKPyMT437mTidhgSzfdve8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CZWtmOcCphh/kfp5JF7aCO1J4sI4WqOXHRjpcgMnWCQ=;
	b=qEct1QmXw+2uWOJOdipeLvCRuhghb0dUlFRi149Z+cVqM+Np1kQSLZmDoafWADsDuMCL
	 bdjGBHlDHyqzwOZdbqLqQSZ/nb+AD5mHtggVR+5LJXnqwDsGOyZa3iUeoy1n9rHfF+zjr
	 tNITdxNItUK98wUL5bGK13Xzki8eGwBojf85LxsH0beuYFJb/cHaIyWSO9IzLWY0FSxc8
	 YbgMnVHPVeoNfPvlmhkVCuhV5VY9iNYWgpaA+HxpxMOVulstXxxsUGpTqDTyXnhCZilUu
	 NqcYy97Tz8GNH7ohINbYyomRgA2ONHrQyYavnT9SkA6C4NEupK0g8do8WMBg0BHeXpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WMwQXdbn;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7997606A335
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7997606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WMwQXdbn
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a2761c69fbso14466905c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:48:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916901; x=1796521701; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZWtmOcCphh/kfp5JF7aCO1J4sI4WqOXHRjpcgMnWCQ=;
        b=WMwQXdbnndAEMlxqQHR+xGdb5wUl3FicX/5JBkkrTANqCw/ppvfoqDPi6gxMl46LFK
         9XyktUMaTzPAAf0TlYeF0ALKqn5aMsteT3s/oaj+M+pfSjrwnFMcfNyuVD92WyO1AmJR
         TTtPYVnDk2+pKLa69TBcJK0yoLSMkBM8kyA3bmaphMrXhTgZrbjm83kYOazMKK0QTHDS
         2hjE6gPZkix01be25sK29X9E3oT+eYYJJL7AXn+JKIR1tYOM3cwM8WPWRFsdyH0El5Ig
         fPU1OArSsnzqdCYZV3dl9N85HlmrnZzQ3e6YJdtgo+OcUhwGxKYsM0XITS33cVbsuvNM
         shLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916901; x=1796521701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZWtmOcCphh/kfp5JF7aCO1J4sI4WqOXHRjpcgMnWCQ=;
        b=FX83kVqO91Req1BNAdGCiU+/RE4wFjm9p4SbbI6+5hZ1EQ4b5Q0jjusZyeZKO+2xbG
         RUWb7sHPRLYf1tIBj63nB6INsGj4IApBZD9VqsgiHKgSRUbIRJrsTnpj0BMvuiR2ceb5
         1VsaCIbmTtmaZSUTUQc9x88ktaa1mNSlM4VrEjFBdrJ6skAyGcBO7ZSOY12LoTZPsFw6
         s2T/QbnMGFCDUZmiMX5tAz9954L/fe4MKbOMmbA8hgiA0wy2Em2rtlSHaujUFC7refS4
         PpiEYtz2HF5GgQvyU1ET/AMbk6ouyDgTskRzSaN3T6OWz6DpFsn7YyCDoPK9g4j3eBk/
         k6rg==
X-Forwarded-Encrypted: i=1; AL+hErExEsGOupgBqpsDDzt6luEqWVXwC6bHpKDdIxWJZYzDddIj4qbkl/clBwKpI1DbxMa74CNzUmzYvWQ64F8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9hQCK5RnD4kngWNfiK038LZlVRaH1LKjvGZ0bC3v9Fiv6B64ou
	B1JRSlZJz0SVRJwk16r5uR2yeVNwz+fiOgH5T3Iib2+pMFr4ZMykVv/AdzR3MDUY
X-Gm-Gg: AZFdTZc2+Q9PzgutRwKXEcyyDHXPJQX9wfkbjlQHQDO2dHaVCemDEQZt1QvcaBCqVKD
	8qcf+T+PN1Hit33umo+5MjGTYIL9EOwWgnSFSLYLW1nZ9xz6jccltnUIMMW22Swpv0zCwoTUI6a
	wS4tPjfdcGBzK/m+YmnI/xLwiszmEMaJ5+dKxxRcR2uRinUtAyMnVoOF++5geg2z/LnsscY3Dkr
	I1wzbGEFtgiQVJI1A/sk/Xl9My0ork7c1kuiCvrt11GjBaFQG5YCsBKNj0WFcKOh1wH5pmgaf6d
	uRDpFwQZPa0kFi4hFQaDwpXBSii5/LjIE7pDXjOBZtOzz7ctShsK3zEvwe8D34PwSXFkCiLY8gf
	v7q9g0L2lRtl79d9dam22uiOH6Xxc49M7LIZfLpqQjw2dpjfK8J29xqkltSJ5jvVXibYUVlKhuy
	FU7urkjAeqAMGU3lp00EXIFq/r0IusJuMG1PLyqAAaN96KGTP8+SYLE3ckS+azG0KFYHrKUpP5w
	YWKjFTZBCy4Pt5zZXYT5PVgomlSqUKYec0KO631NKBEcMakHykULMCU/p9s9yD9hT9ccBpoToJ+
	Yfyr6TMhumro489lr75tUsMdbPU8QrdX+56RUEy5ag==
X-Received: by 2002:a05:693c:61cc:b0:386:98bf:c6c1 with SMTP id 5a478bee46e88-38698bfddfemr27287414eec.26.1795916900802;
        Sat, 28 Nov 2026 17:48:20 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:20 -0800 (PST)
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
Subject: [PATCH linux-next 15/33] dt-bindings: clock: mt2701: Drop unused _NR macros
Date: Sun, 29 Nov 2026 10:47:27 +0900
Message-ID: <20261129014745.3375923-16-akkun11.open@gmail.com>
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
- CLK_DDRPHY_NR
- CLK_INFRA_NR
- CLK_PERI_NR
- CLK_AUD_NR
- CLK_MM_NR
- CLK_IMG_NR
- CLK_VDEC_NR
- CLK_HIFSYS_NR
- CLK_ETHSYS_NR
- CLK_G3DSYS_NR
- CLK_BDP_NR

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 include/dt-bindings/clock/mt2701-clk.h | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/include/dt-bindings/clock/mt2701-clk.h b/include/dt-bindings/clock/mt2701-clk.h
index 6d531d5ae065..df501373f2ad 100644
--- a/include/dt-bindings/clock/mt2701-clk.h
+++ b/include/dt-bindings/clock/mt2701-clk.h
@@ -168,7 +168,6 @@
 #define CLK_TOP_AUD_EXT2			156
 #define CLK_TOP_NFI1X_PAD			157
 #define CLK_TOP_AXISEL_D4			158
-#define CLK_TOP_NR				159
 
 /* APMIXEDSYS */
 
@@ -186,12 +185,10 @@
 #define CLK_APMIXED_AUD2PLL			12
 #define CLK_APMIXED_TVD2PLL			13
 #define CLK_APMIXED_HDMI_REF			14
-#define CLK_APMIXED_NR				15
 
 /* DDRPHY */
 
 #define CLK_DDRPHY_VENCPLL			1
-#define CLK_DDRPHY_NR				2
 
 /* INFRACFG */
 
@@ -215,7 +212,6 @@
 #define CLK_INFRA_DDCCI				18
 #define CLK_INFRA_CLK_13M			19
 #define CLK_INFRA_CPUSEL                        20
-#define CLK_INFRA_NR				21
 
 /* PERICFG */
 
@@ -269,7 +265,6 @@
 #define CLK_PERI_UART1_SEL			46
 #define CLK_PERI_UART2_SEL			47
 #define CLK_PERI_UART3_SEL			48
-#define CLK_PERI_NR				49
 
 /* AUDIO */
 
@@ -346,7 +341,6 @@
 #define CLK_AUD_MEM_ASRC5			68
 #define CLK_AUD_DSD_ENC				69
 #define CLK_AUD_ASRC_BRG			70
-#define CLK_AUD_NR				71
 
 /* MMSYS */
 
@@ -385,7 +379,6 @@
 #define CLK_MM_HDMI_AUDIO			32
 #define CLK_MM_HDMI_SPDIF			33
 #define CLK_MM_TVE_FMM				34
-#define CLK_MM_NR				35
 
 /* IMGSYS */
 
@@ -395,13 +388,11 @@
 #define CLK_IMG_JPGDEC				4
 #define CLK_IMG_VENC_LT				5
 #define CLK_IMG_VENC				6
-#define CLK_IMG_NR				7
 
 /* VDEC */
 
 #define CLK_VDEC_CKGEN				1
 #define CLK_VDEC_LARB				2
-#define CLK_VDEC_NR				3
 
 /* HIFSYS */
 
@@ -410,7 +401,6 @@
 #define CLK_HIFSYS_PCIE0			3
 #define CLK_HIFSYS_PCIE1			4
 #define CLK_HIFSYS_PCIE2			5
-#define CLK_HIFSYS_NR				6
 
 /* ETHSYS */
 #define CLK_ETHSYS_HSDMA			1
@@ -421,11 +411,9 @@
 #define CLK_ETHSYS_GDMA				6
 #define CLK_ETHSYS_I2S				7
 #define CLK_ETHSYS_CRYPTO			8
-#define CLK_ETHSYS_NR				9
 
 /* G3DSYS */
 #define CLK_G3DSYS_CORE				1
-#define CLK_G3DSYS_NR				2
 
 /* BDP */
 
@@ -479,6 +467,5 @@
 #define CLK_BDP_LARBRT_DRAM			47
 #define CLK_BDP_TMDS_SYN			48
 #define CLK_BDP_HDMI_MON			49
-#define CLK_BDP_NR				50
 
 #endif /* _DT_BINDINGS_CLK_MT2701_H */
-- 
2.56.0

