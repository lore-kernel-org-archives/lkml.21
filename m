Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136163;
	b=s3BfAbozYm7Rz2/PTqZtSYMf8HgMCeilSjJ1M9+R1oqxyQ5OMu9nVx6pfp2WdLExGQUr
	 cMBpZzs76KR9L1Yrm4VTdxM3HMFZQpODwd3YQYc8Vw0wNaLXBhvi6AzFeQpRLLmrY9/MN
	 7aBypUqYQpNVRDIWG3cj6v77CC+CvJ7Psvl+Qe/zNUpNXUNapgpiO4TpHTKI0BWDFczA1
	 kiNFFzzmAYIBZoualIPTLdZpoSr2+Xk9QQyZ+RoddWBpXjXXMMa60upxzkFmy4agZQCVR
	 sqGg2Q3W5YZ3ssqXb25BYNWZVJZylZx1XBYHJa4ws/1d03qfhK6gPAGdBkgDCYagGCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=BDfBT8/d0sbSCmLaj4hM6JgHJXcau0zwFymqaugkSVo=;
	b=SuPOst5f4RsD2uaiwdd+Oh+HdwjQpfcabDDlWTdCnKBHRy7OfFI7h/DU1flpIl2laM8X
	 9rFoQechsnFpEofoTfjBQ8u0VhhhVhqZxJZsaseA5zten89rCq8E8PeSqDWkOqahNBK/z
	 k6fVWzR4D1y1ltnQQc3HlAlO00ylN/rLDeQTcznIo4u79jDcrHpw3qB+wEPPAxseghEuz
	 xR4EODCEgBSexrMD/j4xirFPd+ZtHxuORjfb8AGgfDSlJK0QEH0KGC5o3y30jkz4lpDk2
	 dqmUbPEaqQ+IzgiPQyNNeOVIzhK4989HGzf2yJ/vt3Cy3GP6vRu9o1q6CLIVOLzlEKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=meyEqrPu;
	arc=none smtp.remote-ip=209.85.217.50
Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BB86606A32E
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:42:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BB86606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=meyEqrPu
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-7cc2bb73cd9so4459608137.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 06:42:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796136162; x=1796740962; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BDfBT8/d0sbSCmLaj4hM6JgHJXcau0zwFymqaugkSVo=;
        b=meyEqrPuv3Nm4YyTe0zHg9FWkzYU4/QsE0HdCKKF8hrhVFiy69VrZoiWBDsoSbByHx
         PvvxeabDfEmpjOa4x8IujL0MrkTTVVxRJABpjNjnYYF9rULITswil6Xky9Za47CJ7hmN
         EPImGcLymg6+KYMzGddqPtBhirGpjA3Jxk/AE6HcoRM9+QnJ2cLbCmE9ooaDuFdSRyX0
         j6yXCfG7wFJv8IWNmT9TY9yzcqq9TpO44nAIJP/ximWqUgaxWm4khoJEOPWmeAaNg0wN
         win13koxvcna9F2Ld7yeNVs2+YTa19vPioYWWKaRnVyTlfK4pAfYtQzkD3dt06hncDve
         g69A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136162; x=1796740962;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BDfBT8/d0sbSCmLaj4hM6JgHJXcau0zwFymqaugkSVo=;
        b=B2NlnuyK0h6EiCWA7D/AN8qaS9yG51RGFfsSs6wA/h2x0GFp5BLRKCxPXtA4v5NMPl
         EqL9tBt07XbaSGezibA9jBNchjFS0BvuwbFk07gGEjrKS6BJMnkq27JtuFjFOdz3hOSg
         xfD9jDMVlp4flX+ft8WVkvBXFO/kdILqvTJYyGbmgr7ML04DQ3AGu+iE0q4LGSbMYp4u
         /oJJ7mM8ulhC6N6vnAIt6RFmwTV537wgYfetuYLfMyZCQluS4SUZdRVdEdpo8ERp+i2B
         eVkzJrMcjfWV3BhJeq+9yMqoZiriz3SBY4lQkkRq0cFrx3o7lBoVns8x1l20yjOmlxx2
         DeQg==
X-Forwarded-Encrypted: i=1; AL+hErGT/vG2Anoia6qGwMGPwq+ApwczVEYYW3chGKQNF1Rp4e1XlRYTN4ucoyAGtRGni9U5ukMrzkEE9TwCkCs=@vger.kernel.org
X-Gm-Message-State: APuU4Z81nOww8QzcMRlDuVJ+7oLoAFIw1UwmBNvimwYJJP0zYR7GXGDo
	u9C16M5gve5dTKtEQiIdtsovDDDSvJE6I9Wvc62/MJ2FKg1GgQ7qyfUSOTitU8zypEg=
X-Gm-Gg: AZFdTZdAwULM5wuLk0zNLt1yRIs7MAassqlmZlfipHjmj4FXzI66fUD8EoToLsgHG4E
	Td7zr8eMkNnz3Q1wVx/L/+ajulzJW/OFOe1i30roAVgrGLMqECrCWJKYvNNkI/Gf60U8f1Rtb1q
	QFXnaB1UG2Qb/w4QZzR48kxRZZXRb9vR9hsACCkN4n4xQTpVRV5uSpiE41oXBw4Y9+LnrBCf1CM
	3UmkTFaqEYm+HZv/ND6PerB8l07Y/5HoPqMVLKRpfWpB5/gBvRc8gfBZ9mB8bCptVqXKl1AhMza
	M7DAerQcEcEpX8Pk9Kf6AFe2SjS+jr6HUreZy5z6PgI6cYnEVsDOxmDQ0L09lmzpn+nIZ8WZPOn
	FyuOe5UHKmnCkLqQyxhPc/YZqqgJ7HuIfmPwe1bT9vemlDRoYxdI5nzXlh3vQab6Qg6+E7760U5
	DV05bje2qmP2S9n0YSX6Fv3/JQGmSLWLOfnFnpipt8kx1eNiOVeoR7PVzvJfRlolZurx6oEnzm2
	nvvkJ8tkenJfIW9VQQidbgtXdOdUHuSVNoo99RKyB27468rAiSa7WvRn5jZhiH3o8hNz/UnQyGC
	ZdGjNyZGnbJ81uwjJ9bgwRYNgcPc5BiLxOwp4tQiFX+iMHG7IZLaFQ/991asCv3b+sDQWoMYV5p
	0rixTt15EIQ==
X-Received: by 2002:a05:6102:5813:b0:7b2:508e:3d57 with SMTP id ada2fe7eead31-7d72b3688c2mr22848097137.4.1796136161898;
        Tue, 01 Dec 2026 06:42:41 -0800 (PST)
Received: from [127.0.1.1] ([2804:14c:4c5:8bf0:2981:b589:f3d:704d])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d8dc6cfc97sm18513522137.5.2026.12.01.06.42.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:42:41 -0800 (PST)
From: Hiago De Franco <hfranco@baylibre.com>
Date: Tue, 01 Dec 2026 11:41:40 -0300
Subject: [PATCH v2 1/3] dt-bindings: pwm: sophgo: add PWM controller for
 CV1800B
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-milkv-duo-pwm-v2-1-8878b93f0db9@baylibre.com>
References: <20261201-milkv-duo-pwm-v2-0-8878b93f0db9@baylibre.com>
In-Reply-To: <20261201-milkv-duo-pwm-v2-0-8878b93f0db9@baylibre.com>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: Chen Wang <unicorn_wang@outlook.com>, linux-pwm@vger.kernel.org, 
 devicetree@vger.kernel.org, sophgo@lists.linux.dev, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.2

The Sophgo CV1800B SoC has four PWM controller instances that are
derived from the controllers found on the SG2042 and SG2044 SoCs.

Add the "sophgo,cv1800b-pwm" compatible string and update the binding
title to cover all supported SoCs.

Signed-off-by: Hiago De Franco <hfranco@baylibre.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 Documentation/devicetree/bindings/pwm/sophgo,sg2042-pwm.yaml | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pwm/sophgo,sg2042-pwm.yaml b/Documentation/devicetree/bindings/pwm/sophgo,sg2042-pwm.yaml
index e0e91aa237ec5b7e917b86d132a2c1a356d0616b..11544b47c1b373f55d984c0b0452a22c1aa26be5 100644
--- a/Documentation/devicetree/bindings/pwm/sophgo,sg2042-pwm.yaml
+++ b/Documentation/devicetree/bindings/pwm/sophgo,sg2042-pwm.yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/pwm/sophgo,sg2042-pwm.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Sophgo SG2042 PWM controller
+title: Sophgo SG2042/SG2044/CV1800B PWM controller
 
 maintainers:
   - Chen Wang <unicorn_wang@outlook.com>
@@ -18,6 +18,7 @@ allOf:
 properties:
   compatible:
     enum:
+      - sophgo,cv1800b-pwm
       - sophgo,sg2042-pwm
       - sophgo,sg2044-pwm
 

-- 
2.47.3

