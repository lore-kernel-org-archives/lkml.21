Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378731;
	b=42/qiJZwY2ToXqqS/mVVb1Vk3giynfH6AM72RscWX9zid6T4MvLOox0eUvY+/lEooMcO
	 W/itm3PzmWkw3FP0uFo1T+SnO94GorJWVNkmDHUwP1DfQ61c708fpH6L/Xb9FbVgaLYkw
	 i616ty/yNXzB1nYlWDkxkIXDRJT0mG96PHMiKbgX/B8VRzg6Oa8JMyF2cf8Wkf5SZr1r1
	 fK6lUbp71xuFRodel7/bY//9K8/LJ+qQC7JNv/g0VC3J1e6G9FwHe6edRBFsAFLsEc4OY
	 MqRagiu5xVbXRqy64LUJQV4dUE4ikt04vt7XuwFILgN4AMmgQA9TN7FUpAvI9wccoVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mMwC2R6Bas5j69prSVd13BJLcJR6cC5deLg5mJWvbPw=;
	b=Jh2Mii4a/+wjH5R5RtiC4z8P7TZWZkwsVQgay0uYUcCS3g2RXdb47K6qyQaK7PKYaeoM
	 6vt55epNu8G4TQXtqoOnMlR3iC4C4Xsqp4vBeD6fSDNz9qI9J04+uh9MRgRiRe3hekqfI
	 nU2Yt+e0AWKQDR2FzHP3Rj9dOO/2LTxN27X4zVJFnH8moVfPWxemF7k1lHWudHHsvbKD1
	 ntJ98XbrVoxdIG8aFSotott+ZMS169kqJue6gCNjaQhoJZQjmZfpzCEv91YwC9QlFoOyk
	 AvfGezn+zc9ngocGV/njDsIcW7uXMgYPDyHAOBrYcLy3+fVljFDYYYFTu6sT5orZ9YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GjWKwNxu;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D174606A339
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:05:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D174606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GjWKwNxu
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6a642495d81so808633a12.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 02:05:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796378729; x=1796983529; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mMwC2R6Bas5j69prSVd13BJLcJR6cC5deLg5mJWvbPw=;
        b=GjWKwNxuwRmmCuKjhLDi73m1qk1uSctopNuye6um4QiqBdmrUnRM9zaTB3rVdctNdw
         1uQ2QM8xB3PdTRRwcBNToLGOP1LZTomxhmZ3yek4y8QT34eTzXtjqOTCYh0NkG0MhImM
         JiWilhgmNFiyOJ/c2KTKBalRv/9Qwh8rO1Ua0d3s6BCsKZthmuK0pN35epe7r9lLmq4t
         WNLq4j+rhb78tMOTOAyykn+rwNS7W9xIHdLK7OLKQIe8vDCRyiZEDtL5Fj9LkA5wtO0P
         h0VBCG68bZSpu31iVpG0+0nwPE8V0JIfNRZd/d6KG7sPIsvjpEYBeK4jcUbKppdO1mQ7
         bkiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378729; x=1796983529;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mMwC2R6Bas5j69prSVd13BJLcJR6cC5deLg5mJWvbPw=;
        b=rMsjjwStZU3/OQsz0HYKAoo/VeJJG1o9r4MIKJ9SzJxkpDtpQTOnenRfs91uZ++qDe
         uO8r1VNf1Fn+Gl76gQbtRFdK9AqifH01faVp4L1Tc1L4rV8jQbkTnF64st9493736qRB
         /8SvzL4SRnzGGjis/71jf+dG4UJAhjPMfPuoHc5S15TeKy+pLx4XgcL22rglvPTVpKvN
         pu8eXlVhJtbovr4CRIaliUh7GPdJl7Za15dQx0fEaa8sdGIkASvesT0nFKErpNzpKBFD
         NgWTddUMows/IUdgCmAyV+tmpO5kWiGEGp2uck5KVPJKeBOQszgmlhLeVS+1iYISm3Ff
         iJ5Q==
X-Forwarded-Encrypted: i=1; AL+hErFHg0bmlWnvnprErNmLTrCL+NCEnjqODu6+O+tEsnzOVmpCDxmEHuktEf2cMtkqWHg3z7tMb31OXZQ0Hfs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/fc1Rt6foQziD8ZM+8yFl4U5TM0yVXwYzEAT1Y8WS3jsHpcmdL
	iYZt0n3LTHRZKFYCG881D/KYdUAoG1k8XE6wVXZAvgO3TJoMztdR83V2YdN7j7ropMg=
X-Gm-Gg: AZFdTZesAV1Otwt+uljgt6jD+qKTLf8glOcQsbwMZbUAjOFk5fcmTsz97irbA1Qxr51
	/jJlfz0lWN5pDcV7FE9jeox6GA8D3Jjt7rBmBOG/VyngfndMEFEizGe2fT9McWlCt7ZtkXk99TL
	NTgkBZQN5YCKMz2BK55o5voyBYa54kHookCd149Sw9kwhwHbT2L8S1Ld6z1mvwAijSkkPG9sJvP
	HchzfkA2mngydh+kutnzlL6cHnGowss9dH1zoD1HcE+waLMP/e7ATTdbpIMIBWDduKyou3HgYrK
	4csjiVPLi3amDqY9WTYcorf0cVd98ciw8taAnYzgdlJ9ZSZPxrfAC72Q4lCSkTuvKxp4GV80e+M
	tTDkGtdvRGSzJ9akyqEabejiTBtz4TMdaZ1Y6Wl3km1y3Bi0hNQy6fFhFsHtruHW4Wp1QUUQFnp
	yYWLWInbXX5ZNS0mKiCK6wiWsITY9PtH6+nKMc2AU3hzcpNsXktbhsTopQs+PhB8QtZv4nYH+q/
	dcQ0g8d56hz3bqKmuD+P/WRwWp/ggkC7Wpun0hHE5iXgMQJb5ROSVywsIV1zARnDwltW0C21PmJ
	fMoNzodgB/xqpuOacL2keolUGthZ4ICsZdC1WkXuW794KkCodMfx41Urn4djOBb/Q2KdIGiZ75Q
	5FtEPjX7SiSem/F1WRw==
X-Received: by 2002:a17:906:3718:b0:c52:6301:f577 with SMTP id a640c23a62f3a-c526301f6cfmr64155666b.30.1796378729053;
        Fri, 04 Dec 2026 02:05:29 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b42be89sm96229666b.59.2026.12.04.02.05.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:05:28 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 04 Dec 2026 10:05:28 +0000
Subject: [PATCH v2 6/6] thermal/drivers/samsung: acpm-tmu: add .get_trend()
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
Message-Id: <20261204-b4-acpm-tmu-irq-storm-v2-6-614fe39140ce@linaro.org>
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

With only the upper bound of the trip window armed, the thermal core
only polls a CPU zone at its passive polling period while the zone is
inside its window. Because cluster temperatures swing by 15 K or more
within 15 ms (heating under load or hardware-throttling at the hot
trip), the core's two-sample trend lags the zone and step_wise lets the
big cluster run into the hot trip, where the hardware throttles it.

Add .get_trend() to report rising at or above the trip and dropping
below it, caching the last .get_temp() reading under tz->lock.

Pixel 6, non-debug kernel, 250 ms polling, one boot, 2 to 3 runs per
cell. Columns are TMU interrupts, peak temperature of the big cluster
zone and the throughput of a busy loop on the two Cortex-X1 cores in
million iterations per second.

Both Cortex-X1 cores loaded for 8 s:

          step_wise                    power_allocator
  before  85-232 101-102 °C 0.87-1.10  28 82-83 °C 0.50-0.51
  after   4-6    98-100 °C  1.03-1.06  28 83-85 °C 0.46-0.49

All eight cores loaded for 60 s under step_wise:

  before  3700-4450 104-105 °C 0.64-0.66
  after   9-95      100-101 °C 0.72-0.77

"arm64: dts: exynos: gs101: tune CPU thermal zones" tunes DT polling and
sustainable-power for power_allocator.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/thermal/samsung/acpm-tmu.c | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung/acpm-tmu.c
index ff7a07dbd58a..5c3285f0bd20 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -77,8 +77,9 @@ struct acpm_tmu_sensor {
 	struct acpm_tmu_priv *priv;
 	struct mutex lock; /* protects sensor state */
 	enum thermal_device_mode mode;
-	/* Last requested upper bound, protected by the thermal zone lock */
+	/* Protected by the thermal zone lock */
 	int high;
+	int temp;
 	bool enabled;
 };
 
@@ -232,6 +233,26 @@ static int acpm_tmu_get_temp(struct thermal_zone_device *tz, int *temp)
 		return ret;
 
 	*temp = acpm_temp * MILLIDEGREE_PER_DEGREE;
+	sensor->temp = *temp;
+
+	return 0;
+}
+
+static int acpm_tmu_get_trend(struct thermal_zone_device *tz,
+			      const struct thermal_trip *trip,
+			      enum thermal_trend *trend)
+{
+	struct acpm_tmu_sensor *sensor = thermal_zone_device_priv(tz);
+
+	if (sensor->temp == THERMAL_TEMP_INVALID)
+		return -EINVAL;
+
+	/*
+	 * Cluster temperatures swing faster than polling can track, so a
+	 * two-sample delta is unreliable.
+	 */
+	*trend = sensor->temp >= trip->temperature ? THERMAL_TREND_RAISING :
+						      THERMAL_TREND_DROPPING;
 
 	return 0;
 }
@@ -414,6 +435,7 @@ static int acpm_tmu_change_mode(struct thermal_zone_device *tz,
 static const struct thermal_zone_device_ops acpm_tmu_sensor_ops = {
 	.change_mode = acpm_tmu_change_mode,
 	.get_temp = acpm_tmu_get_temp,
+	.get_trend = acpm_tmu_get_trend,
 	.set_trips = acpm_tmu_set_trips,
 	.set_trip_temp = acpm_tmu_set_trip_temp,
 };
@@ -569,6 +591,7 @@ static int acpm_tmu_probe(struct platform_device *pdev)
 		sensor->group = &data->sensor_groups[i];
 		sensor->priv = priv;
 		sensor->high = INT_MAX;
+		sensor->temp = THERMAL_TEMP_INVALID;
 
 		tzd = devm_thermal_of_zone_register(dev, i, sensor,
 						    &acpm_tmu_sensor_ops);

-- 
2.56.1.915.g69d5ec7298-goog

