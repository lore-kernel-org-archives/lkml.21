Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378727;
	b=TVoFnmEQMZTY7HfMXmoMYOvzIDt9mEbEGxGCrDnnSvjA0YcU6FTk4WuCvX1q8xaLRlLT
	 nE4Beu0XsCh9xGwanXFnECbMplFfPDQ7xpwL2uqSYalx1hogK+6+Ntf+pEjgNcHeXhkPn
	 hNHahyyfMwQ2dC+oCaYIzeUe0xz6fzBOsKNOeYME5ZZgoETky9u2wVNV9IXQNNntexVKp
	 f/JS67i8OBI90Sdgu8ETiULrHcYyJzOWYRXUPykqQ+5VuYMIMNFUsS+0jd4VBvPPk3PV+
	 sCMYDhaaXDB7CAkUHc2xtUj0XIufTGTOAJKadp1lmJ7VKOPsgKrBO/enrQgwYJ6i/Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=TEqH3Yo4M/9DyubuSiEa4uV7R6KbERy4FUP3UdyRcTw=;
	b=g45XzCMNDfI0koWOl8uSYtDm2UV4FIRMEJqoI/PUTZ+ttb6TwZL3fvOXU49T50ebXLOB
	 gaPEXZpZW5sT92sjzT7pdMTcALVa2S02LY1CucDzhHpn8B2fnQByEtvy7GctDvwUi6Y6A
	 Er0cE7WIm7oneDVjJG9hgntLlw7mFqusL25I+OnAnO+PhPlRFxSjyYM+kfulPJEFt+COO
	 KvrA1Phjg1Kwu0N1tPp1WdmjknYccdU1T4LW1qgHLOjSfKrWJcUJbke65JkJ2qtrBFOX8
	 cYL11wvTodqJit7Z7oLqDM39AFjfHCbUnT5nmx5gRuFPGMjxPHygCWsvbDm/K2n6iLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=p9OO1nja;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EE8C606A334
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:05:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EE8C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=p9OO1nja
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so123212866b.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 02:05:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796378726; x=1796983526; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TEqH3Yo4M/9DyubuSiEa4uV7R6KbERy4FUP3UdyRcTw=;
        b=p9OO1njayQNg5j3gdsF41CYVEL0i0UmRMF3J/PdIj33chE0PxRySe4Cc5azgeYvEV8
         l1kI3m0w6mtPnz0KaHJ76dPQsgiGnjJQ9ryQuSZyPjYGyhEQD97z2g3tnbmytpauw9xD
         arljujNu4IRi5NNHGOJxn83bSk0gaYr/0oGYNiSVh+cWVFRO1VINIejtCl7lu2vx0A6A
         sVkKhRMUynr8bsVvN1w2R8Y5eknddTjPmgyaSGXcRCZ6di80hdaXyDXxxZr82iG49J29
         c8qB8VvctJWziWTQQRU4hvFQPIeOvvaD7qz7isbpBl6GrT6KbH771WoLRM3XIklBisRq
         KTSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378726; x=1796983526;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TEqH3Yo4M/9DyubuSiEa4uV7R6KbERy4FUP3UdyRcTw=;
        b=tSCFl9YrNog3OfVmNr/NGfhF4m9i/6akya7FwxUMRb3I9RfGG8M811NycRN89ogOZw
         WrlNpeu2F01UYFq1C6ewIgmzKhmIbqAjZ0z6i604lCS640l/0b6D+5Gka1GvcZFYOjNd
         FRiuLG1aOFKqQ6p698sekccSYB0Y0PtI86E/KPyc8mMROV0gs++0bXgaGrmFl3FsZo7C
         UMDk4uq1Y+zWxpFiZrPnMoq/XUeE5lKgJmG7rw0ToSFZY3hyyUJbZA0jOfzqAD9TYyOA
         vK5vuAPYsNXrpF9i4GRsU/+qhApPrODglI1+yZsaTUsWd3ximrMTMzyrVVHHI5HphNqP
         P1Zw==
X-Forwarded-Encrypted: i=1; AL+hErEBK4ufGCWLPzzoucL1DxJcX4zqu07hkEVONNcwf7Tm7HsL/kiQLeCwVJG1TPVf+mCVx0KHcGb5D5gfbcY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+QJHEy/hgWSRUW9Tw0TjQA+JNxzSpq/j5KkH9GnRJFEy8aEtsV
	/RdfGAUVQkbUb6MzYyYuj4MFRv1XL8LmO0r2+ENpTEU5Sh3zOdbHe/BwZf1lZhz4SMw=
X-Gm-Gg: AZFdTZcUXdfxT5b0bKzcXqOxHX2jM1Gfvd0tW5B/cVXG8NE5HpXKuHXu1cMWQBuumMZ
	uHQIZ5oWUEhfRhl5+Kv+iXQ/9mqKLx738PmVGggcgLT32iFlBkxtzo0mD7Qm0YTHRuF6ACpqcIC
	Gnc4XgxXjILpWZLzV0oDhIgZ2+N0qQG6OL2MgK4XqWzjH+lfO4vOzUBc3R2VbMPnidqspe6lUDz
	3TNryoYJ50n22iNekG1i8S/65tjTOau5WZu94qtf2mBMHK1Li0ED+XxdFVIgnh5MhxMpO/Ap0VS
	RzIlHrsKxZK9N+2HMsBFNh8L7bb4XIbf0bvtzhQGZ4SXTyYyKXW57py+FII83th4AWjAP8gPyiH
	hQrS6yezLxlFK58xbNJ2nVBAOq0edCFodPXUHYG6fGoanFKerihwxGjoZRZBamZsuD5xDF6OEc3
	JHuxIOs+s89FbRAGHsHjBLi3oveSNBt7ezbTzHPVqD4VFvGBt+JPkebTCLy3UwzRUtBs7xf1DhN
	aSOtOH74rXgjch7NbHvWvnNKm7mIYQW+O323wLU3jz7vOk+BZVd1K4pvTepqBe1yi4P37po2nMM
	ZOWxe2t0FYHRkPIVZEiLmLUZvyWLu8134hLETACgtXOhPEVnlu7ssXDX+t38Ed7/FRG2VXlFnL3
	wW+F+gzGWcRmu2k/H6g==
X-Received: by 2002:a17:907:802:b0:c49:8fa2:4a22 with SMTP id a640c23a62f3a-c52624c4ea0mr97554966b.41.1796378726092;
        Fri, 04 Dec 2026 02:05:26 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b42be89sm96229666b.59.2026.12.04.02.05.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:05:25 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 04 Dec 2026 10:05:23 +0000
Subject: [PATCH v2 1/6] arm64: dts: exynos: gs101: raise critical trips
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
Message-Id: <20261204-b4-acpm-tmu-irq-storm-v2-1-614fe39140ce@linaro.org>
References: <20261204-b4-acpm-tmu-irq-storm-v2-0-614fe39140ce@linaro.org>
In-Reply-To: <20261204-b4-acpm-tmu-irq-storm-v2-0-614fe39140ce@linaro.org>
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

Raise the critical trips to 115 °C, matching the final trip of these
zones in the vendor gs101.dtsi.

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
2.56.1.915.g69d5ec7298-goog

