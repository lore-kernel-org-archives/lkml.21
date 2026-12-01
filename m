Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131189;
	b=SmgUK1cOPOt0ACyDCrG7gr2yOPyHdGko6hs2h15bUlD9mhdewsYXg0LtIsm+kMYU7V2f
	 23bvrGGqEo2SDTmRBEjeqf4BVByszEjjS1kFP5/iczU0PvPbeyEkp/I4BcWuC2MLgIAcg
	 wQzfJv5e2Z4FkmyL0ubBysyHu60H1doz9ByXBg9uW27YLK45qJGgzTcVBQTC1PCY08idP
	 VuuewzMm23vsNGzwLkco/QqL3vXdEPtM4MMxnmylHpi09KtCIeQcdiCFr39vSdZ2SYPzF
	 6aj97v3dVE988V7aqvqeDAbspb5OUL1f+IBMzXi5a1UoMjlMvCOibS+5UtqFoSGFrQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=hzcNdq+LKjA/8TIdvw1XlDMPlFi4AXtfe4yhVP04TEI=;
	b=NQT5XxBzwMA+F0tiN0dUd7e4IfmG2gASgL2KP4QJt6mRzSg7yNbKdq4YuSyizLkWTeXS
	 F9uw3S1WiFDUlmGwSO/keeuV13n75WFTqj6Gz98Vzas/vKNezi7UVRe/HyjSrfMpPsMuU
	 LJYux0o3p37/wIJQAFm2RZuNt8qslC5BYowgxopX1w/trzqdRMQImm26JjRbJzxiFgTwo
	 dRXk3wRM54B/4SMo07fqET4pYW+atm/Ns0nNs6/FFeXhc7JNbWNAGpGO7Qzag0oXV/hN6
	 oh6fvNr6FcQcvI7akbIQgv7kuUMfKxBMn73oGd+0MyfvQLyjmhGSyAf4olkjx50hfAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="E/Fb1TnG";
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 126AD606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:19:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 126AD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E/Fb1TnG
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c513a854320so937428966b.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:19:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796131187; x=1796735987; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hzcNdq+LKjA/8TIdvw1XlDMPlFi4AXtfe4yhVP04TEI=;
        b=E/Fb1TnG8qMQsZ3RRM/PPyB9i5hD0DDmLChpSKyRPzI33lLXPbsgz0wleiGk7gABUa
         8bJCEdc+JiaOBTNb1V1kH9BXAu6c4KQqv7KsC2N0ctbZfiWVQ94KRIidVgtqNXQ9qXgn
         7l2W+conRqadtlTtT1CwnNYYyXCiW1yAvxN43xUxr2kR7omyILT0FV4kXRzeLImcYlLC
         FU/zKm9LkyMJ5M8eTjlO+n6JTmn1AIhFSrHQgwNG7FyxgTeA9DJuQ/7BVMxPu2iVFbA/
         C6jaC/KKb7U1K4RGow1W/mRJZ29JfDn7okrVn4LZf6PbpJ/VO6r65sJcicygZdMVR738
         yd5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131187; x=1796735987;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hzcNdq+LKjA/8TIdvw1XlDMPlFi4AXtfe4yhVP04TEI=;
        b=ULOlu3fIsNrzVke8tt4t1R+W1eGLVxiCZx2O4PDfv5u3NWtyqhLIY+3wtaLREMW/Lk
         bcZktFJy5KB0Lv/YbA554+h22BYlZ5uZPylfPq59IRrmxoK2vscG77YqhE/H3VXJ2I7W
         BxiqKcGM+pzgnYz4AJk88pbXVoPTNg46qhUAkV8fxUQP7rJH3001faBIqb3Zv2taQwfZ
         PDvdCHfYJzGGSLZQkVUzBnLmmVPgqTpsj2TB47/sB5xLEgBBvyqrG92SWCyxMC2k3+0B
         LYk/iYJ1D36rYPePzCjJpkkj0/6S6ge6ppCOTpzoRHaG0s0sRQGFJ6ZAwonBdRMtsHOf
         1fhw==
X-Forwarded-Encrypted: i=1; AL+hErH4wCa2rmlY5RdXrN48r/t4AFywd962IlQ2gGg46hmlzU0QXf/4UD+My5ixxLiV4zLO1szvfHsRzgGHlFw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+d6J5g1gzE586rINph2x1Rngb5L572jaG0g+F3wcXcrBgYqHxe
	KsDgvoy7pngwUEwx+W1bd+ZHDaglbuc17vUxzSoqtbjgCtNiqlPgJS9zw+viKEK1/T4=
X-Gm-Gg: AZFdTZen3aSmOpBA2YiZvx+11Jr9s2z65oUNRzpqYnmAmhV/RLfvvIRITtgKokdQPIv
	gzD14QqdPdhnwQBbhDDp14Ja+rCtKEJPfBKvu2lwL9rOTf5xTpfSnhfyhQM3gkETxauiv0GSEl+
	H4+7RYiLsEmcI6NLYLX+GLkI7ZI/IAxs2GwoQXETsp8KFpvN/Ikr7D6GpByYLdBVYaklgy/66Zl
	/Lq2Bnqyve+3p3t4FjKtbtCktnNyr1QPhpYn+sOuxykt9rnZ+pN9MV+o6FSwEBwEPRFu/O0UNrZ
	pgdirCpkjxz3xwK+NQ+JmHBf6ZqEUbnKpSL632VvMstCbWVNkiLjPMd3GCRAnrDiD0YpHS1xtWt
	niKgsklRUSehWB4lhJh7Er3lfLto7G4Z8wtHufDWq+ZGCwju0x2vnkWeLc6d2IZI+K5XUjO/xmj
	+K8mBEoLpBALpwz+izJFJTqllL/MZEWtj3H8xuBx0NQH0LCBIC8SbrDo7PuknA0Z7laYCQZ0DqI
	qJFN5l28guA0KZz3UI72J/gDVfs0LB4aE9j0riAwWEf5/FHKSkAiw4uFfCTRqKWO70PP6qfs5/x
	VvULfciDwCxROaFaZkzEgHQe0tNhZCIplpaBTcRtbncHVvgZEYTxqRye0xO3xA3NBwSOcnUQQzl
	G1J9jgkXrhoYFBFYFwjg7klqg3mgWt6K0Im3QKrM=
X-Received: by 2002:a17:906:2445:b0:c51:257b:6c3e with SMTP id a640c23a62f3a-c513a84d6dbmr2365707766b.10.1796131187585;
        Tue, 01 Dec 2026 05:19:47 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc6fb3sm1243292966b.62.2026.12.01.05.19.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:19:47 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 01 Dec 2026 13:19:45 +0000
Subject: [PATCH 1/4] arm64: dts: exynos: gs101: raise critical trips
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-b4-acpm-tmu-irq-storm-v1-1-265039ee23d5@linaro.org>
References: <20261201-b4-acpm-tmu-irq-storm-v1-0-265039ee23d5@linaro.org>
In-Reply-To: <20261201-b4-acpm-tmu-irq-storm-v1-0-265039ee23d5@linaro.org>
To: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Alexey Klimov <alexey.klimov@linaro.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

The critical trips of the three GS101 CPU thermal zones are at 105 °C,
only 5 K above their hot trips at 100 °C.

The acpm-tmu driver programs the hot trip into the TMU as the
temperature at which the hardware throttles the CPUs, so a loaded
cluster is expected to reach 100 °C and to exceed it briefly. On Pixel 6
with all eight cores loaded under step_wise, the big cluster zone
reaches 101-102 °C within 22 s in four of four test runs (two boots,
sampled every 100 ms, load stopped at 101 °C), leaving only 3 K of
margin before emergency shutdown.

Raise the critical trips to 115 °C, matching the temperature of the
final trip of these zones in the vendor kernel's gs101.dtsi.

Fixes: c916d3263609 ("arm64: dts: exynos: gs101: Add thermal management unit")
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi b/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
index 5ca8360ee97e..b81c332e6c42 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
+++ b/arch/arm64/boot/dts/exynos/google/gs101-tmu.dtsi
@@ -46,7 +46,7 @@ little_hot: little-hot {
 				};
 
 				little_critical: little-critical {
-					temperature = <105000>;
+					temperature = <115000>;
 					hysteresis = <2000>;
 					type = "critical";
 				};
@@ -86,7 +86,7 @@ mid_hot: mid-hot {
 				};
 
 				mid_critical: mid-critical {
-					temperature = <105000>;
+					temperature = <115000>;
 					hysteresis = <2000>;
 					type = "critical";
 				};
@@ -126,7 +126,7 @@ big_hot: big-hot {
 				};
 
 				big_critical: big-critical {
-					temperature = <105000>;
+					temperature = <115000>;
 					hysteresis = <2000>;
 					type = "critical";
 				};

-- 
2.56.1.839.g22a8290db9-goog

