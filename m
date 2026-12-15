Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339456;
	b=267yjuyJaVCJQ/hkirgGyowSW/2a/yET/5WDeb9ijicdN3qnIF75ypjdD9P2QOSWoOCy
	 ujpk6zoseYr0BF6xSCJF21dtb7XKUHS+vJILbnTV79DuXreJoNwBvK2CmywT81s00HSYJ
	 0E9nD1tonYdnaBvqmlCBNWLO8Koaf6an+7wySlUbItqjxPzgyOdQwMpIBTbl5jVxYMmcV
	 9FtQFmWkbAfQqgeeVzBxBGYu5tqmHVyokoNP/VekODSEkeHoZaMfkkpEywlNqsvYVFk59
	 NV3oQiCkZ2tcLf3GAQmWUGzeNovWMXjtX+u3YASMfh4UHwd3RUGTMUEN17u0FFPREgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=wz6Xb0RR4+l4Bq4EhLoG9QL7dwVITCphIb7tutDEAos=;
	b=GPskCuKzqLTdObGSV0L4nGWxWusXlYldo/0IKclzuDG6b7RK+U+h50aEWtDbaqzuwVgz
	 E/5THh6oaNVJ8QLU/NyW5U21EWVAlfQ3l+rPZ3fZS7ixRanHNOYpPilIiBkgSyaJN0ACz
	 jDTaJDrZuYSbhQpyjlyLpVVxLX7908j7GKqi2sprbVWUDxl80LDUB0soMxNFQBymjiw9E
	 V8Meb5+h/I1bEd/PGB9/0E3u2oBl94fUfUOOd9FScgzspKPwoFGNP26U36bZLlEbijCy/
	 wgPkpvHBAEYojNkrYUq8xQaAnzy0K6nw3Gnm8/2yjDB3Rk3HXPRNDh5TNGdY9bFPVmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dR8WtBdq;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C7EC606A681
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C7EC606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dR8WtBdq
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso734591a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:57:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797339455; x=1797944255; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wz6Xb0RR4+l4Bq4EhLoG9QL7dwVITCphIb7tutDEAos=;
        b=dR8WtBdqC5WShi+2sZA5af5cPyT5w31XItBI7+dQZSCXdmlAAgsuJgT76sBZ2VnAET
         StXf4yRV0KiZU8DNyLDfJ86te6oiABwmDbqsYf7ZB70AxnxYVkuyuoAScWMGg5KR1kc/
         W0iuBOiAVtrGAJvASnOW11A7c8MCXkI8gbFFvQEtQ6urZvKvlwWvp3mipa7W+Q2AE5lT
         EV5F6j1xMk4thlrDmSuZ/NljQe3RPji3L6jbNGqLjnxLEjk2vHVfbTQoyYyrLd+iiyvP
         j5je+IeZphBqj9cYNrYGcAEHTc6IJJG9FxawQAN414UWTsNv/iraE8uP27FO1We1v5Ub
         vs1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339455; x=1797944255;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wz6Xb0RR4+l4Bq4EhLoG9QL7dwVITCphIb7tutDEAos=;
        b=XYyKFM6zCyXJ75x8V5nZzksi0RkGpe07WcHZHPtzS/qG3/teY9Qax4zVtV9AUE22tx
         AkkVbS6it+IDkrdZCarfG2Mx2fdF/CYcxJZDkhyDzL5Dx/AhWWYmUa3zSmQY7g1VpjLX
         dqLa+LMk6dlFr6EIGnsOKMYrE0MGWohbwRDqhbvGpCp4HXAfPtHSXU8iFWb3TuzX7qkS
         voOaYxXdGPCIuQeEtloE+L0tfxOfetXKa6NgBmHIxhrH84/zKIYNm43b40pvNCgZhbg4
         RI3xNWkBR01JHnmqtO/ORVpiKb+QGJlwgVzcEG021Wq6SXN0HGuACyoaur5wVATXeHlX
         XlEA==
X-Forwarded-Encrypted: i=1; AL+hErE/7r6KAjZ2rlFhzyH92fRYnRjt1YjI6GUfGoWjqhoYNJ1RZzt7+lyhStRq2Z8tmPzR9n253Odi1K8nDJs=@vger.kernel.org
X-Gm-Message-State: AB4q+uE08R45PdyKLMQ6tk8IxCIZW/Akz6LYfuW1e2uui1HyfVI0xKyB
	CcbYSYGOH6qyygNrmyanh9Cn0EOAMJa2hljvP0UI5edPhToc6JU1qYHhpLflb5wz/eg=
X-Gm-Gg: AZFdTZcdkbk8LfoP8ik2evKtpN60AtMS69wDEa2AOEMcoPsVHk1RUVhQgoudY/xI3KM
	zOZ+9BCUJSJi+0BOQaII3dKZDlaBfXfeesg/6raD//zCLO8xCNEkQF4v6tWqHfxV15wjSIsIMJZ
	HbDTjzCKPaC96kmjV6GxJulc3QWsJ+2/SY60O1l/xtLchePcEjcm/b2FCtQhwfFR2v8+pjhnOLw
	qmXCvbjHNG756prrArL6D140PH0LONT9YoWIo5O0wrR8Bq+hkpYp44yWJLx0btSk2LrpsLxZwTO
	IDXFTh9ljlu+PN7X7eJYIpmEYx/aaDdRlz/Go3M6UUh4qrkmj709a8AfI5uIg0m93jrK6oiUbF3
	GT6LaydRMRaSzyG3zaBmO9tX2acpyuxW7xaE/jRfchFuph+3WD7qKQ3OnAgE/sPpGtVSDvXom5b
	aYNkdBeWUhlgWqSK1+WYTwo+buGCCQ738yjZCsY5DG+lXpm8qcs2PtXamBlt4bAflxB2bbxe4Cx
	Dq+PEQr0xGlZ1YVQKD5cNI7BFRwXPU+1HwpMp36szpcfGLURaVsFqaKTt61rrGFBSR2PUGp/UIj
	GaU9MRfYgAQf4FHwni+RVK1+3egSBoS+DL7bp4i86nPSJ+qxeUZipOWdIVcTR61fM05Rttesdgd
	cMhiRsPgTARWBJ9oeMtxL4BFmnYy3D4/dp8vaYqQZoE4wsP43FDQZtNB71Czd
X-Received: by 2002:a05:6402:ce52:10b0:6bb:1354:220f with SMTP id 4fb4d7f45d1cf-6c7fae8209cmr965433a12.36.1797339454471;
        Tue, 15 Dec 2026 04:57:34 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650f89sm617405a12.12.2026.12.15.04.57.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:57:34 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 12:57:30 +0000
Subject: [PATCH v4 5/7] thermal/drivers/samsung: acpm-tmu: OR pending bits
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
Message-Id: <20261215-b4-acpm-tmu-irq-storm-v4-5-46402d9fa4d8@linaro.org>
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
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
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

Each probe of a sensor group has its own pending register, so stopping
at the first non-zero probe in acpm_tmu_clear_pending_irq() prevents
the interrupt handler from seeing which comparators fired across the
group.

OR the pending registers of all probes of the group and return the
result. No functional change intended: the handler still clears the
interrupt and notifies the thermal core if any bit is pending.
"thermal/drivers/samsung: acpm-tmu: fix IRQ storm" uses the returned
bits to decide whether to notify the thermal core.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/thermal/samsung/acpm-tmu.c | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung/acpm-tmu.c
index 4490602fa182..00e43746945d 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -419,12 +419,12 @@ static const struct thermal_zone_device_ops acpm_tmu_sensor_ops = {
 	.set_trip_temp = acpm_tmu_set_trip_temp,
 };
 
-static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
+static u32 acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
 {
 	struct acpm_tmu_priv *priv = sensor->priv;
 	const struct acpm_tmu_ops *ops = &priv->handle->ops->tmu;
 	unsigned long mask = sensor->group->mask;
-	bool pending_irq = false;
+	u32 pending = 0;
 	int i, ret;
 	u32 val;
 
@@ -433,16 +433,13 @@ static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
 	for_each_set_bit(i, &mask, EXYNOS_TMU_SENSORS_MAX_COUNT) {
 		ret = regmap_field_read(priv->regmap_fields[i], &val);
 		if (ret)
-			return false;
+			return 0;
 
-		if (val) {
-			pending_irq = true;
-			break;
-		}
+		pending |= val;
 	}
 
-	if (!pending_irq)
-		return false;
+	if (!pending)
+		return 0;
 
 	ret = ops->clear_tz_irq(priv->handle, priv->mbox_chan_id,
 				sensor->group->id);
@@ -450,10 +447,10 @@ static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
 		dev_err_ratelimited(priv->dev,
 				    "Sensor %u: failed to clear IRQ (%d)\n",
 				    sensor->group->id, ret);
-		return false;
+		return 0;
 	}
 
-	return true;
+	return pending;
 }
 
 static irqreturn_t acpm_tmu_thread_fn(int irq, void *id)

-- 
2.56.1.987.g2ec0ab4260-goog

