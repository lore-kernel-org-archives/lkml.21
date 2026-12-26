Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304335;
	b=yzLWPCC9ATTsWSw84VR/hDXfNnGpZ/+54lfbMCsb4GyWwTtH80fNUOTxJHTs1Lru23ia
	 mATed1cGuAcNj018x0pXiWXCnvQmGTS1xgRpZsn6+/Jhk2IVFEDs7QuNRJOb2FD4GfTsv
	 GAWcE11gu7/cgJdzz0Pk6dTEht3DoRCxU1dBF1y5RgRu+ee/Ht02gCZhkh/UsIhXu84iQ
	 o5KGcN+FwI2eK1zyNOvCyjWAqAXIRWbWodzoge7mKTavwOkKgPkQkiJCNnFPHeOS777ZU
	 gcuO0mmvynrfFjquftvdFCXeuJWr8IxJoF0SxwrvhDSLIeCWVSUz47lppTrPlNM+yyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KKfq4GCLd6HUHyFmJD4fbQID4Un01+HtqpJPHb3tBZI=;
	b=gLrJsFZjEGTiIQXcQygP9EGtKgVNuSL6UBKLqGn9QYjVaHPFqF1YDF9eg8AFCPRiMznj
	 o4Kc5kcfSMytfU+gIz1sH4j1p9b1zr/ZGIHE+ejKOb/8IDmzevoTFVT9ZI3lsbE5CAnbP
	 b5B9ZBr6ktsaJD1Nr0xj81OmDA6ndwY+p2zpISGZI4QpPi0GHxMJIkR0EZp+xGzF+FL5e
	 K5Wd9o0+DmYNNIiSmgpQdRusJo3/W3pn19VK9JtprMYEFO50LcD595EAWFQT/XyuLkAlP
	 z+/5H/fMuWS0Cq3vgBlmTragxLqiXRVPbbkJk8m94hYuZ3R9hVCAIXmJlxiRjFmFL2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fuYqBFVk;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F3BD606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 16:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F3BD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fuYqBFVk
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-56081eabcefso32257261cf.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:58:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304334; x=1798909134; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KKfq4GCLd6HUHyFmJD4fbQID4Un01+HtqpJPHb3tBZI=;
        b=fuYqBFVklsyrw/axyd4f/LFnKsJ15A5DgUZOLy61Df8z0Me99mUyMeYPbPwcAVWLVc
         ypwCvTum+w3KQmo7xuFGodJeplcIINgfWGMVNqhs95Tag461DsiRFJDMCRHS6p1y95HA
         sWj79dk3Akif5Yi63zUV2fQfK/6/e2LuxW+H8ANZvUX9enrSL7eALojFG7MnqFMKLVr6
         8RU7/5yaXAA4wRs0OaB9EoyvwP58v8NiKpbfhtrIMw6+1vuzjAsavS9ZTz/vheDD1UEJ
         aUhFd4jJN60Wh5Fkh49HxwRheuZE3BlwDGLVJwx90PDBqMm035EaAxceMJZMdWSQs6Nw
         kxzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304334; x=1798909134;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KKfq4GCLd6HUHyFmJD4fbQID4Un01+HtqpJPHb3tBZI=;
        b=W5DDtrraGHpiwyjPZ1EiTsT+V1rBSTiitjJoPjzC39FSWisz8WMPpZSGQxsGRsgLq9
         r413/8ChUj0PfgeMOt9QqaASm7gM1IUvsxcJXPszFjBsLMMuQaSnVZ81aSJ71gpBnJRY
         RGkK0C22BUE497tUzdNPsnKqrW9x4tOyn04QJqATQS5l5igD16plYNxe4jYKBzsvdXWK
         vyTvyoR7I1ZROQaKZbTZej4ZwGk3hWMxt3bLNApDywLL2Rg66Pfvw8xXYX8ZaQNBYMrI
         j3YdkSQNcHiuVGdbMTBh/x5DwlCfYEtWUqly5y/YyJIPe03wECdEPiOydsb5bWuXGbcZ
         GL8g==
X-Forwarded-Encrypted: i=1; AL+hErHZ37o1IwLXB41B+//pFcSpZya2MfQDK9sHmKbFnTqkhlUeW0RKpQ8IwrV5I279R02ilJ+dBUP9d0GX5Vc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZPtATFwVYGe2M8+p4R43UCQfU91yakE4sY2wz698TvAEzAhdX
	z2nf+5rjP718JD9P3rdDkvja+Wl6hbH5rUeLvrEh2eNQAp/MoXYi5dTk
X-Gm-Gg: AZFdTZeIzHUjBtdsk7xG0beh+SRL+s9LieeGuPlw/D3vos0uWzlzpxIaLThYbdizoUy
	gozIP3M2C59Anl3jtL1Nat2Fwujh4Whojrljxp8KMOajDY+Zyj1JPX40yZ63Y5hRv7Y3qT3T7Qg
	6Te98AYzsZiiZvlAhuSfJpUos+j6BbwoP2JfqXtLqpX8r2r7QfWmGrQiL20TDf4BGcVPUI9vZ+9
	gJ2Tdv1ZKYBHfzRX8EW38IlCDAcb4ACu1gTtlx6JBfdKePY+pMyKA3tf+LtCOl2tnfjM1jaNtCx
	yihWEKV+WOgjrIqKGfeG8gNgG8TAMQh1ZHHo1gGtFySmQUNgPe5Yr47a2/3H9WS/4YZ3NS9nVTL
	PXJa1GH3xxtEmqKXF7egdQtToFk2RhctyOBYBgodxATva2Tu9/3e7wk7vvSa8dYizQlYNdMO9ke
	b82BQaptANcLk3DBNOQ968BWDfi4OuPAyFoBjM570UZN1+PgdZ3+aK1fUDk/zNkoXbXPGtPe2CS
	MPnfBfxt2moUm/lgHN10N//QKjbYJypoMcd3cswp9XYjV94voqM12rmeuIgrcW8lDRZEJm09Bad
	7UPuq2XlgjkWpurcn2GyUk6qHQFJxUd+t3oJAj8L482HNawJ8je1d/XoD5po5agqkAs2tN5hgzk
	BnciPQoYl/En59d98GYjT9ldbinXCx04ndHn7yYSp6E9yGjlhsb8/CnWholkkLATL3zNOs+o/tu
	ry+dvO7ii8LDHm919VUTG4laN3iRarUWocnUVst5AgCCZqsinUMyWEXA==
X-Received: by 2002:a05:622a:492:b0:560:2144:8d6d with SMTP id d75a77b69052e-5608f4a2cd0mr207196811cf.75.1798304334182;
        Sat, 26 Dec 2026 08:58:54 -0800 (PST)
Received: from cachyos-mpg-x870e.home (bras-base-toroon0418w-grc-06-70-50-140-205.dsl.bell.ca. [70.50.140.205])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264c9049a1sm113383736d6.31.2026.12.26.08.58.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:58:53 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/5] dt-bindings: pinctrl: samsung: Add zuma and zumapro wakeup-eint
Date: Sat, 26 Dec 2026 11:58:38 -0500
Message-ID: <20261226165841.95848-3-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226165841.95848-1-trijalsaha2012@gmail.com>
References: <20261226165841.95848-1-trijalsaha2012@gmail.com>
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

Like on gs101, more than one pin controller of zumapro has external wakeup
interrupts. Unlike on gs101, only two of the wakeup mask registers can be
written, so add a dedicated compatible for it.

The wakeup interrupts of zuma have the same numbers, so add a compatible
for it that falls back to the one of zumapro.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml  | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml
index d5200b04a1dd..008981a4ce77 100644
--- a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml
@@ -48,6 +48,7 @@ properties:
       - items:
           - enum:
               - google,gs101-wakeup-eint
+              - google,zumapro-wakeup-eint
               - samsung,exynos2200-wakeup-eint
               - samsung,exynos5515-wakeup-eint
               - samsung,exynos9610-wakeup-eint
@@ -56,6 +57,11 @@ properties:
               - samsung,exynosautov9-wakeup-eint
           - const: samsung,exynos850-wakeup-eint
           - const: samsung,exynos7-wakeup-eint
+      - items:
+          - const: google,zuma-wakeup-eint
+          - const: google,zumapro-wakeup-eint
+          - const: samsung,exynos850-wakeup-eint
+          - const: samsung,exynos7-wakeup-eint
 
   interrupts:
     description:
-- 
2.98.0

