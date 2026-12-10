Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927213;
	b=LDw7HcMKb3IWjYBYsUgx1JwO8mwTXsxgHwk8ambcdxE82yo4P3wrIqkxqUyCAOe2aoim
	 i87tj5/jfEXgCbtMkZjVo3CPYvCHCnFQDXdQIoWgDSxJqvOmO6SpfxdNq9H03Ge3WL4Kk
	 k+WC5Gy2t33mBARXrmF8q0mAEn+iLiklsKHrsyfuBozM6UlfU0yu1uhD9Kb7/N7G1gbFL
	 mQyLY0wNuB6F4TFVSAscisa6d/CMNh4e+fVQvtgDX09MR0HvnRR+mEcoPxBJKbSwRywvR
	 0vZ3rglCOATx9GsmkM01W/uLYJSlhU4Z7no7H6QJsdfw4PuKo+tRE/+1I/VJH+6LY2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AoagqWg2V4YQMTmf8tCQf42qkvceNPEA7D1LtyzRd58=;
	b=WsnEOcpelvyfCLW7tIG8VjBrlwWwnyQL9C57IDsds98z2Ev+L/e8Ic1unSIxUBPiJ/c8
	 Qwl00urTaaZOdn9FfOSDEaAaAL+4zJU2ewfPU7RNygUwxkbKvB0kxDdga/NUr+RbwUTmD
	 tCcRQGrnzemB8HsLIC49ng5llUmqjaKMmD3+4cwwyYsRk9605JJT2iChpxYQ33yTfvAPt
	 qiLJ8tp6ej61eErbafLdDI1PERp1Ld2uL3Gb3b0otf8U9y8hQjOJuZfD0qukN3AJwNWy4
	 cQpJia6VECwun+4ZSD4bHk24Fdc8fqdwKvNiDwee7gPoZ5DBFoNjs4IZ6LinrvLKWuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p6g4v7+B;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E070606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:26:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E070606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p6g4v7+B
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso915370f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:26:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796927212; x=1797532012; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AoagqWg2V4YQMTmf8tCQf42qkvceNPEA7D1LtyzRd58=;
        b=p6g4v7+Bp6s/Z8oyQ1VaSGcd1F1oBbzHTtSDMiEuSzpIglsXQvZcGid9JZUYNFoOzF
         l+ycXSwfLaUdW3M6XAwtk3q/Vq0v27iJjl7Nt9KciPaIsWlZIbBZ/OOEpUT263jqwgHX
         2rvQ44KEgDoFkhrBWvi9DziYbAqsIO+OKuWKTbGpmafWSCK2zXeTJkHnoCLDBcBkhH0l
         GBVETEOTXuXf7cGKNBwLvJ/25omRqsffME55mBOcpiPirPffKvi3eGpco6u48IOrIsxy
         Xu3deFocKfUiKf9Ky51v5QyRDSUJDnM7kcEOCpPVKrp6+Us0uYy23s/i/3AMlKkTl1c1
         6wKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796927212; x=1797532012;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AoagqWg2V4YQMTmf8tCQf42qkvceNPEA7D1LtyzRd58=;
        b=dWxHs1QmEZ+YZYEr6EmGDNHJcR59ACfc/ZuN+FYQ/U5peV596hAPMzvcG2cA5LMWcM
         rmkwRLgVnPk8XwviJJho5qxC4XoCA0Uk4LYgSKryTR7J8quC1q3K5DUznSGHrN9MJ+KR
         YY/0mLnfxLPXtj/aNd0TLLE2Zw/l+aczLeizPEFvANilRCpl1uISEU3F5iC/aPGcqUGe
         OuGp9WTTTIgk+f5W/2tcKajsMoXDrn8PuzQhjr6cTvaYrWRFXWwyFc1aAMBl5MgJic8U
         ga9Q2tJdV0ePjCL23dEJcX95OLEnIwpPOMuWIkz2rb9yMS9MjmBKh41kSHNXde/l6SuC
         /4Mg==
X-Forwarded-Encrypted: i=1; AL+hErGtAQtXSBo+qgeJazOV8L0dXWRjxPbINdbVuxizZgqX7bZN+6Vi82gXz5BCwLcBFiMSTERtEGNoCWC1lTw=@vger.kernel.org
X-Gm-Message-State: AB4q+uErJKt4cvN68NGxjqN4ef9UgP7AyJoFZTxS3eimJLo5ijbtBKmG
	YTUmU8uxLEaOD+eGUbhqYAHFE88kRSEimdtb2zLmW+E1qp38BI3K30rf
X-Gm-Gg: AZFdTZcPh6pAB8/fOQlmV/maUNfo2ReO7kpm/YHleiHUtPvR1mmFrQpmQYWpM9/dmyX
	tefdqgoRVt0/i4vpZdTD22lvD9Qp0BU2KCPrgmfOkxVQTGJHhHihZuvGNsDUL6O30Z9YCexkf7A
	wffrCTombXYJ9XklFBfQ20TsuDMOeEeHxgJMJREiyFWmITqSDtXLhM5RDNjjZGuZCNufIh396WX
	S0vSQKxLO0+FGi2/98e997dvi8Z8wRQjn5dhVmEF+sPD3rUb87p/xs9UwKyzwLmGXhSRTaL4j3b
	s/QQR6NODIYtZICxbj5fxpKz27ANIv4dLmcw9UtTxM9BjVBH6n+JZ2ukFEVjnP76YOWEJFf1el3
	j3o5JiclzHhQl8WGVVpbc/Uug5G8bnXfeb0PHWfwd0eljy512I2lfqBMPl9qm2OXkMrIi91o8Vu
	IhqxHs0DJlCkpihN+se+5D5hVH9MIwE5JXvl+iPwWLzivRiFjAblNtgBdco8UBMnlItrH9YQBwM
	D2ehlpxt3jHERoK7oCN8oAFPD1fOXAxmNRahtcAce8Bc5lEmOFr/KdqKJ5Cupkcan4LZgF8GctB
	g8IIPzaH+wkiTqZsN+7OhIfRIZV+uXAOkD736w4xGAUxqAIjOIZk21Y=
X-Received: by 2002:a05:6000:440c:b0:4ce:6b61:1405 with SMTP id ffacd0b85a97d-4e1b7328de2mr5262090f8f.1.1796927210310;
        Thu, 10 Dec 2026 10:26:50 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b7315sm29692f8f.52.2026.12.10.10.26.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:26:48 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Norman Herms <dockseed@proton.me>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH RESEND v5 2/3] dt-bindings: pinctrl: sun55i-a523: one interrupt per implemented bank
Date: Thu, 10 Dec 2026 18:26:18 +0000
Message-ID: <20261210182619.377618-3-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210182619.377618-1-pmazzini@gmail.com>
References: <20261210182619.377618-1-pmazzini@gmail.com>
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

The A523 and A733 have no PA pins, the A523's PA IRQ bank is not
implemented, and the driver no longer counts it. Go back to one
interrupt, and one debounce period, per implemented bank: 10 for both.

Fixes: 11f25ac56372 ("dt-bindings: pinctrl: sun55i-a523: increase IRQ banks number")
Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Reviewed-by: Andre Przywara <andre.przywara@arm.com>
---
 .../bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
index d7d0ba32ced4..c04b04acf6e4 100644
--- a/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.yaml
@@ -36,7 +36,7 @@ properties:
 
   interrupts:
     minItems: 2
-    maxItems: 11
+    maxItems: 10
     description:
       One interrupt per external interrupt bank supported on the
       controller, sorted by bank number ascending order.
@@ -63,7 +63,7 @@ properties:
       bank found in the controller
     $ref: /schemas/types.yaml#/definitions/uint32-array
     minItems: 2
-    maxItems: 11
+    maxItems: 10
 
 patternProperties:
   # It's pretty scary, but the basic idea is that:
@@ -133,8 +133,8 @@ allOf:
     then:
       properties:
         interrupts:
-          minItems: 11
-          maxItems: 11
+          minItems: 10
+          maxItems: 10
 
   - if:
       properties:
-- 
2.53.1

