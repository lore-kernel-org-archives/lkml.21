Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575818;
	b=CGtJOSnDy29j+KlWTR9MnDyWVjU8yaablTLPlgj4ip47B8p39k2xa3RBRE3sPNZf4EUO
	 +eh0MpxOmk5T6M6ej9Lowe+CPtXHckp50D3hl424nzTXDAqZpb4LGSLQL8DmTUtxuG+gD
	 w70bQbkXtmxnDCI+YAdP+8CpAh3j9s1y6u+oCBHRNqndPcs3Agb3Z9gA8Q6G76jpcy+/U
	 Na5awdNWKzREU2uBTPx0GsWG7kTITTIjvuTof+imaQpF5W3TaNPe/6jslL9kmWaO8AJeo
	 hoQTdVo4BE01SDLJ5iHSSpYnbElozvScnHpzRR3kv0aN/9PNhwndVNPi7PvEE1jkUVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DrV5hLP1C+FZfPCpc+CjkM1xEf3NbnuC20I6kxOCpfk=;
	b=GuGuisG/t7xpd24WEsIVtVBGVNhOKqxM5OI1JFwjsDKFLVkXpIQtCBhxEszIgMDJPef9
	 8J3znqAddSEoJffcXIM0obvv44W90dMBHhEKx37suuecvNz4zyos/P5nnkl5Vai+/k8Qm
	 QFNm7vA2Q8F5EJpBZIg04MLqhVJZKH3OonQOhBmihT5xfhyYrVAQmFglsRShFXkML0SCH
	 fez5WQZXJse9NQelkvvFDLr2Q2NY7s9iCF7ZQofMIUgZgnATEUb2Tx7Y+rLAH/KaMVc97
	 82J3dBr6p0RefoXLNfLEC36Pf59KGLwhbLux8UucjGupO2apPF9LKt9LWYCobloC+sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tYFIYQJl;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E58860A2608
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 20:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E58860A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tYFIYQJl
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5608ce4f308so68848221cf.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:23:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575817; x=1799180617; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DrV5hLP1C+FZfPCpc+CjkM1xEf3NbnuC20I6kxOCpfk=;
        b=tYFIYQJlGRsAmhFaTBUzeX00FbrDdmtbvMXqVeVi1psj9dm0GUplHNSp03+o6N2qAH
         fbOWhHQ1TJ18+S2F00Y7Juau7w7PHxrnjFot8yTjdvvs00/VVcLcCWnboN1AwEgv6AnH
         2jXuLKVK6tuhIxpdKd5masfn4zyidCH9ajm1M5rOK55fUUiXAb02rKSAXFhp5ACclYv9
         eemKtUKSfx8eDN8XHGe0fvIkPS56888FWHtBEdDuyluLXleg9OcK6mc4o2VfydBuXkdZ
         lAYCB4u5KmNGL6zISXPfbX3x7OjjWCat3xe/nVq6KAK8eiciNhqz399W8KhgGuQuAuik
         t/OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575817; x=1799180617;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DrV5hLP1C+FZfPCpc+CjkM1xEf3NbnuC20I6kxOCpfk=;
        b=l32NdAFaOCIWiQirBzBRJl7DuVxH4zi0t0mBgePEkkv9kjyOTkJksdsZGDlCnPNZyX
         pZrclwJrzxD6ZwinzFnOHmypNEcnsDEJd4p57tXFNZ/tzmUVXXHHnrYt9FJIkHzAtxV9
         IvFnxlFjH157hcVEn34uQpUPVmdUHyOMu3Jsybbb0ImYSsd86iLMobAaj28610D/fg3n
         hlH1KRinCiLx3ZXKoNeNLE3HNQGagi9FkO/QO2q/3gxCMoUuMPHP8t+utNRJ68bXaCRq
         mY6KzHCovHVrzJBU1rkl6utkTd/pdWjmvlmtDLWX0sVZ4ljvyFfJm/T7mXqZwhpHE6vJ
         g4Yg==
X-Forwarded-Encrypted: i=1; AL+hErHrM5dMKiUuqmbpno6hjpoFXgB8VNeXXMk83RFssl/42cMlWMy0jGqhM6nerMelu4/bky9yNjGVu1GC2Ko=@vger.kernel.org
X-Gm-Message-State: AB4q+uHab5CoXFfbCFeKTTyIiIZdHvz+FCxCbzSKOseKZL8/ckys2/gp
	m2zel5BKDn7wXMoFH+S3/Z+dpDUOYBZKdpauXNrS8Dwn/ZTsYYVT2mcn
X-Gm-Gg: AZFdTZfnATgLcqxVV+9tV7pAPsJq1RI1SIWH5xlYDGONwcx0UirnlBW0v3FBRvtFmO2
	T3HjuAZSi4OTEl37BxNOIME2EbpvNFosfKAsD0yiMevqdOQqQ8ik/R/LpsN27+c0AoCnBN5JUJl
	8VI8KsS35aV1/Pjdk3Ki6FjKE5WQeAB/im5i9dTlh4yCZtrXt4Q30DqLxJ8hPaLp2oDkhjA1u/w
	1RnasDlZ7FPGCvbiiEDf51AHG0zBgmPbwFOVrQq9li9SxcKILm2qMH8GZTsTM+ySYJiEHBtJR/v
	zn2DitKMeGfpH/+NSrceGPcXgdcQYt/bLk0v3bh1rchpq46Gx3W86wZQztlbqkP9oz41N4pJcOl
	lkdi5oUWNXna02vnutPzODeGqJ6nPZ9EX67dt59G58h+/OuImLt2xL3+oyP3+p+wDlm80Ku8bfg
	XmfwnIj6Cl8vHBKujDa61c5OcRvFReG3atNMywc+WxGehufMT5k9vCrGZ/TC1a+IKRQkcjV2Tqh
	9OEqhWWNN35hRwMFmPQ9cLlqZ6s44cnkn5sWU4KrjlzhBN9dCIuU++6tqU7eBofd6pEcwm3OKTr
	cP4WBztx2CRn4ovO1Keb5Cx/I4SDgFnECvwYM8zjAbXNymCeoxe5LcR0R1GC6uAtweR1ppCIt3A
	JQClaba2H/hlQI4t6b0rGzopSeGZhC89JtoQakd86BC/06t1yQQEBt7ijA2ffn24GMRUBQRP0Yf
	O/a6HfOQ==
X-Received: by 2002:ac8:5746:0:b0:55e:296a:d6df with SMTP id d75a77b69052e-5608f4a0964mr402401551cf.71.1798575817494;
        Tue, 29 Dec 2026 12:23:37 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm230888251cf.20.2026.12.29.12.23.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:23:37 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	Arjun Talekar <arjun22talekar@gmail.com>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 04/12] dt-bindings: watchdog: samsung-wdt: Add gs301 and gs401
Date: Tue, 29 Dec 2026 15:19:47 -0500
Message-ID: <20261229201955.731569-5-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229201955.731569-1-trijalsaha2012@gmail.com>
References: <20261229201955.731569-1-trijalsaha2012@gmail.com>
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

Google Tensor G3 (GS301) and Google Tensor G4 (GS401) have two watchdogs,
with the indices 0 and 1, and the same PMU register layout. Unlike on
gs101, CLUSTER1_NONCPU_OUT is at 0x1520 and CLUSTER1_NONCPU_INT_EN is at
0x1544, and bit 4 of the OUT register of each cluster enables the counter.

Describe what the cluster index and the PMU phandle are for, instead of
listing the SoCs that use them.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../devicetree/bindings/watchdog/samsung-wdt.yaml    | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml b/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml
index a32c47831577..cb37d489e72a 100644
--- a/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/samsung-wdt.yaml
@@ -19,6 +19,7 @@ properties:
     oneOf:
       - enum:
           - google,gs101-wdt                      # for Google gs101
+          - google,gs301-wdt
           - samsung,s3c6410-wdt                   # for S3C6410, S5PV210 and Exynos4
           - samsung,exynos5250-wdt                # for Exynos5250
           - samsung,exynos5420-wdt                # for Exynos5420
@@ -28,6 +29,9 @@ properties:
           - samsung,exynos990-wdt                 # for Exynos990
           - samsung,exynosautov9-wdt              # for Exynosautov9
           - samsung,exynosautov920-wdt            # for Exynosautov920
+      - items:
+          - const: google,gs401-wdt
+          - const: google,gs301-wdt
       - items:
           - enum:
               - tesla,fsd-wdt
@@ -51,14 +55,13 @@ properties:
     $ref: /schemas/types.yaml#/definitions/uint32
     enum: [0, 1, 2]
     description:
-      Index of CPU cluster on which watchdog is running (in case of Exynos850,
-      Exynos990 or Google gs101).
+      Index of the watchdog, which selects its registers in the PMU.
 
   samsung,syscon-phandle:
     $ref: /schemas/types.yaml#/definitions/phandle
     description:
-      Phandle to the PMU system controller node (in case of Exynos5250,
-      Exynos5420, Exynos5515, Exynos7, Exynos850, Exynos990 and gs101).
+      Phandle to the PMU system controller node, which controls the reset of
+      the watchdog and, on some SoCs, its counter.
 
 required:
   - compatible
@@ -75,6 +78,7 @@ allOf:
           contains:
             enum:
               - google,gs101-wdt
+              - google,gs301-wdt
               - samsung,exynos850-wdt
               - samsung,exynosautov9-wdt
               - samsung,exynosautov920-wdt
-- 
2.98.0

