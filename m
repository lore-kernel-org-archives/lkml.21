Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265759;
	b=DkuzKKmnzl2TfaFFaD2vVCDdCqCrvfO3n7xeYEGYUH3Zbht8qSk+OhzsgkZO2bzN0QAy
	 FYtpjl8feIY4NLtT8nYPk9LQoRhtFl+eQ3Bh+c+2Z4cSrCjIIoXZorR1xhqcINtg2AkGy
	 SQgV4ochpdU7b/TCc8F6609wqqNjHBP3IxL3h97jggPnIJDoNZ3f6GWvFHSUG95YBwzRG
	 XauqQS6WUCYVW3JrvK1Cw1nF00pld2Q5zGRqITGZP8JfcKp7QdL3xC2X8fXAK4SDDKHcn
	 GBp7sR7mj8oV7Xy1sQR+odABjStyUe/GA43pqOyVuG/hs68fWftxivvdjF8JU2vakvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=C6Rzx+kSGGggKmyVTg1UHcCHmTqotMz80jaNsmZwaLU=;
	b=mbX5Op9U7LX66/NDTBnJyeIFVFBJ++mvxGWmnFSfNLjBNu+6fXNLwosMMlNpW758TAv2
	 53yOkcWunMDdDMKburPgKwqhbxtWbsu8y80c14QIC8c+RzdK+awoDwmXlcg8KzjlvDDEy
	 cFecsO5Bk2vk8Uu1njez8G7NKtP8qgqaDP/3rCo/N1Fz5eRTf4zB28vu5CFzUNdsJZoGN
	 hLgtvDcGOu+7rUtK4kDgslt3IkPbE8V0q2HtYvkkwF6aBXwj43K/WszPQqbOHb/yhHTY0
	 HXFn90nmO2aqYtOq+lkzV3wO1ofHOIarhZoGevz9oFuyz0ATJlgQfDg/by8qsYiLLdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eWPG1bL8;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6C1D606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6C1D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eWPG1bL8
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so4029732a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797265757; x=1797870557; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=C6Rzx+kSGGggKmyVTg1UHcCHmTqotMz80jaNsmZwaLU=;
        b=eWPG1bL8IBW4RDz8iKopq0IR5X2rIvfS6ayFZEugEGdYh/0R+/wIAOBhRTEow/DfIa
         OHLmXWOfmAqU+V58/U7rFNKQPCGJN+y5a2UoXGWMIa3c1b0ZTK/Op25HPqy0cVhq9EJj
         uvskGapUC1IYwfo3vCxN0Q2u0ShWVypAvxC4Tl+4DY2qBD8RxlhLj796ninBTcnEINGm
         ZzxqM2kT9yCcN5j7Ew+LdWVTkExyymHtlaBWrz1aheUn1rzWUOkX7UFtkSWugXQP08LV
         axXW4DzkOl85cBgOzTba2IDnMS5M34FuWJWzqFl2gZBu4pM23Y2fZpkDtKaCzJCiAr4B
         LREw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265757; x=1797870557;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=C6Rzx+kSGGggKmyVTg1UHcCHmTqotMz80jaNsmZwaLU=;
        b=kddxSfBZLv6do3z4jpzhE5ex3o9ylzLI8VJuR2/JVEohhCqkecFkbGK+lLEgIHpESO
         wiOw0bSIttaPmib/88apKhsa3gxbOzw0TyVqYaj/w966VnPCAA2hysDmzE/spL7wPfsA
         xq6CwTuvdmfe7XVsStrfy5SH5NJAh5DCbadlXX8Xpkpof8xIKXS6Ui0iiRMsDWLi4G7P
         dXt/AKk37QqKuY9sEoqn/y3Eas7TfIy/W9Rbqmtb4GKzHeIFNDWRfFm1zW5hBD229y+T
         YUDFiNS2aF/rR4rRaSdOY2GErL5uXggw1OMwCFBdz83P+JLwIfcErWZ/SMxwnermhif2
         w13A==
X-Forwarded-Encrypted: i=1; AL+hErGD1j+zXGbEaxiP7giAcKYxfWEZU5U3nd51vlObC7m5kUSNwZTsjvLpY9NEmSSELry60OTCOv5JsZvWroM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqdZ4wriRrkl/Vuw68Hyv1aN6fLhEQYThnaAoYJppN/ZNkMt7i
	IF4V3PFl0F2b4s8oNyGhRiM53oCukNsZGCWEC9rUh2W/BKAbFpVuCb2UOuryBRGVhZk=
X-Gm-Gg: AZFdTZcsc/0Q6A+p5MGDgY9RFFGdDANO4FAM251ou05TOX86EM1PkNmSqYq3DGpZVy5
	glIp4QCQzZmjLji+TQHxi6uPhTgO6vV1290x23qjSKx8Nuy1ITMg7whu6E83jxg5aqYHiHvOquD
	aaxSSLTPgvs+4LLmvzSO/1Kx8+94mK+D1XLPH5t413utXDALrF+g25NkfLzrLOzMBgYx/Fht+i/
	VitGDwPavimmXSVK+ZBpriVV1uSDBuZKX9EqV21mfLIdB13Raj7Xba4Et3tQb3D18EzRNsDhKPQ
	2nPrP/fV5Hentlk/CRSHG2bpOGtmfHRMLpB3EOOA5Wo3xumVHWB25WJTvR78YUSOF6HkQ20Vexg
	sfV2UKQ7HHQjNLllqjFMsPU7FQNnZn98jlD21akFuXAY+BGgqIeZprVoQy3FpHuSb2dHwd3Z7so
	8C1k5QOfDpm2XMiAtiYKLxxCTWb+OKB5abL6o9B1VgAQqSiK70oa13e5hfcLi4uzwecEAVMXA4i
	a/DwbB7sbpbV+FUO/WjsBjf6abtXoo55M0AXI2C6A9lAbqENk5u8wyYTh5/5058025jivDrQpps
	BeHIiSPkJk989I5xPDKnruHHmD+Jhk8iNeS69hOO4k/dFOIWnc+dvOo7lsC7EK8XrL3BEHXUTUz
	KtCIt6IhcNfFapxBtiw==
X-Received: by 2002:a05:6402:e99:b0:6bc:9f1e:9f38 with SMTP id 4fb4d7f45d1cf-6c36d5efaf7mr4458980a12.43.1797265757289;
        Mon, 14 Dec 2026 08:29:17 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40acb9de7sm2281110a12.4.2026.12.14.08.29.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:29:16 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 14 Dec 2026 16:29:14 +0000
Subject: [PATCH v4] arm64: dts: exynos: gs101: raise critical trips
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
Message-Id: <20261214-b4-gs101-critical-trips-v4-1-83e9ff755291@linaro.org>
X-B4-Tracking: v=1; b=H4sIAFkZIGsC/0WNyw7CIBBFf8XMWhKGUlr8FeMC6FAnsQ8BjUnTf
 xd14fLc5J6zQabElOF02CDRkzMvcwV9PEC4unkkwUNlUFIZVNIKr8WYUaIIiQsHdxMl8ZqFDT0
 6Tco3KKG+10SRX1/z+fLjRPdHDZT/6F0mEZZp4vKJeEuGWqVNG6zp0EcpTYNaanQ29nFoVddF6
 xH2/Q3ZDRxbuQAAAA==
X-Change-ID: 20261209-b4-gs101-critical-trips-9c81a4e2b310
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

Pixel 6 can shut itself down for overheating shortly after boot. A
debug kernel (KASAN, lockdep) based on next-20261123 with
"thermal/drivers/samsung/acpm-tmu: Fix spurious CPU throttling" [1]
and unrelated pending fixes did so in two boots, 67 s and 68 s after
the kernel started and about 12 s after the login prompt, with no load
test running:

    thermal thermal_zone0: cpucl2-thermal: critical temperature reached
    reboot: HARDWARE PROTECTION shutdown (Temperature too high)

The critical trips of the three GS101 CPU thermal zones are at 105 °C,
only 5 K above their hot trips at 100 °C. The acpm-tmu driver programs
the hot trip into the TMU as the temperature at which the hardware
throttles the CPUs, so a loaded cluster is expected to reach 100 °C and
to exceed it briefly. On a non-debug kernel with all eight cores loaded
under step_wise, the big cluster zone reaches 101-102 °C within 22 s
in four of four test runs (two boots, sampled every 100 ms, load
stopped at 101 °C), leaving only 3 K of margin.

Raise the critical trips to 115 °C, matching the final trip of these
zones in the vendor gs101.dtsi.

Link: https://lore.kernel.org/r/20261125173959.2198116-1-christian.loehle@arm.com [1]
Fixes: c916d3263609 ("arm64: dts: exynos: gs101: Add thermal management unit")
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Now that "thermal/drivers/samsung/acpm-tmu: Fix spurious CPU throttling"
has landed in linux-next, Pixel 6 can reach the 105 °C critical trip and
trigger a thermal emergency shutdown shortly after boot. Please
prioritize merging this patch.

Changes in v4:
- Split out of the ACPM TMU IRQ storm series as a standalone patch and
  rebased onto next-20261211 (which now includes
  "thermal/drivers/samsung/acpm-tmu: Fix spurious CPU throttling").
  No changes to the patch itself.
- Link to v3: https://lore.kernel.org/r/20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org

Changes in v3:
- Start the commit message with the two thermal shutdowns that led to
  this patch.
- Link to v2: https://lore.kernel.org/r/20261204-b4-acpm-tmu-irq-storm-v2-0-614fe39140ce@linaro.org

Changes in v2:
- Rebase onto next-20261202.
- Link to v1: https://lore.kernel.org/r/20261201-b4-acpm-tmu-irq-storm-v1-0-265039ee23d5@linaro.org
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

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261209-b4-gs101-critical-trips-9c81a4e2b310

Best regards,
-- 
André Draszik <andre.draszik@linaro.org>

