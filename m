Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662395;
	b=fIRAPdKmFXTrz9i5tSE7ELKsd2/GgaI4qMZIsKLq7Z0rjFI0MwJiDXGevDbBcdwKfrO2
	 qEeLxsRWJyzaefkXzeE5Wv00RGiqyfSmT6yLnWgTW1h+6bLbWO1HX5Fkb5HrbC453MF7+
	 /6Yy1mLDvbdutvEcN5NszpoENY1v4SQTqvXYkyHoEaPHr1+PuPnqXcGvfWOrbpwI5evhv
	 qgXlBy2lkIQJps63lKcAl2JUxu+IofiGXgsuuWBpdn6PupfbfRexW/gkuJi/U4nrPUbWH
	 hKiKE4FaIMNR1RbVHiYT/Wl026ii22TIbYV1LImDYL6kpTUTRbjMrDyRz1IR6cUH29Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Y5sPyjrXRYRfdqUvdxFZm4YrjB6b04SXsoeAWYGOMho=;
	b=mvvGBjRQ/gswkL1wPKZZcDmvqobMv7H9TrmifqkWJAWaqm/AGnt0rhaEZ0PklfETy8wu
	 kmtK8nX/ky3SvLa9IdICUWXwjiAchzkCl8Pfrm7OowoygDmR4n+PDgxjZiJWSfdQVxFmf
	 y3IeCqTupad8guZCRw4Gm2n2FEmrZcPkyGqlKwWR0DHZOboAUN9K18frl7bRYtzkN8YMa
	 6IIT8h2KWZOJcAk77WiF779+jVYkBXFs6B7rbHTPO44QMeMrxzwFLz9b5xfO2ykCj/Q48
	 IBA6Av/EjaDCChfCNPqnJIfI9QZhUTo7qAB6CqE0c6+UtPLmjp+azfWtvmXVfwWKtNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jVgOzlle;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2C3C606A68F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2C3C606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jVgOzlle
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso138639a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796662393; x=1797267193; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y5sPyjrXRYRfdqUvdxFZm4YrjB6b04SXsoeAWYGOMho=;
        b=jVgOzlleY9W6T3nn8CNl0j1nRm50vOdnQ3DeNciagtdC72NPyxSZDGMulau72eUfZk
         1zC7+Eyj1xmfnELuCsYiMGaJEMJnVuCxm6NqoT0u5u38jGyJsxvJbVj2GKii82JzL6oU
         V1dAwFUska+A7GX2IHXAK4D1Ki85ypI35MocIKRmv+qhoGQMlNNzKwLWR6GhFD2cIam+
         gOh9yZB5NWhnj/ap9yWzwjO3nvMCUwJbiZSHEoeaoJtwvlPlJ1ixl0kUcDHFZwjQF2NX
         7DWhIm51uOAknvyizg56fsOBRhUH5VJLWG0bVV3iQy1PJP+Emw9cgQWGF1Ik3rl8j+R8
         YuGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662393; x=1797267193;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y5sPyjrXRYRfdqUvdxFZm4YrjB6b04SXsoeAWYGOMho=;
        b=f5GUKZUAT4CXfCPZBdDodqkP7f12NrVIL6xeo3J5AqW9WW9H4z2Jljb2Pv3YM7353D
         hPMiwEfbjSJcvRggZKnui24r/34/Xk9Jjq1iWU1iZcdICtoSuy6rRdN2sc5U/l3JqNgM
         OZfkuNNRINsQOnBiBXhTx724tO93oSp4l6tGqmVJ7WyNWuKrVASxrsgWlZGbDgSbTPbq
         n32sgDgfVQEsIL8Qz5f7M+2EO80mvpsR45N8IMywXZMzMIgnwuMa/a6/TJf4rQHdSahx
         kzOZkjB+rUXWZ/EVYRTOYRvkxsl9zJQ7Dr+71a16GIz6ed53wgZqRbxrSY92qnr34Ip9
         DADA==
X-Forwarded-Encrypted: i=1; AL+hErFCgMpQYWzYL22yOFymV89gpJB29ErBni9KwmIWpGsmJR+pNXP4l4ZK5yf+BEzZyI1lSSj19l0JTheV+FA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGItEWzzUxJfB2lOgKxGDqNmN3k4ixLkT1QCLJiG+BiPenLlooR
	/OwMZGLJUI0YRwzO3N1P3zLSLNDNca6ASuL7iXpF9YG86r5jXWI3LNZlr4PWEvDDwEY=
X-Gm-Gg: AZFdTZfwXWR/Pb0CX8JDAxmoesmrHDaoBhX6HJcBKlx9gJHq+q9Z+EFnH3gSPWN5G7h
	wyg/hZAvPdu8a/Pz249fEgZebSKhnE+B9xU34mY6U0aRfjr/Alxovy9RiWZlPCmp2FY8z3tIdJK
	9Ij5D6scj/RGTmLbe4Xq6oLhVTZM2xnNXNkAgXXujv9SJI4/gZfOnRn0rQKjBnNTqhbiGIjJqfg
	SJQNolV8GZCg/J+o5rSxjPMlYISI6/kf2Wy/NY2e90D/Oe5tMmdaoZCyxqXj6OJZ6XnWentWcRN
	HFia+8hZmM+Gvt0MEL8Em79W6WW/sl0fOcMiGLmrDokf9tiAdPNb4FBZI7DeFMEaPUUtntXg3XC
	vgJyelCjJ62YS3vHfpBttTtUzKYU4fa9tTBlXMyjdOsonSlL4pE3xGrJiu/3F72VPz25SgLB/MA
	+vwiS6HKNxJdRp5+Fp0aiUlBYEsK7kE20sChwTW1fRxDJoz4ipcXDiXquOEe9vceYryCs9ZjTxf
	hGcjbNep3F8jNhj50Vw7jAM5s38o9+8GZJy168GDlZpGdZbqwFt7TC2KSfvQhBMhh+KwGaG6Ulz
	lI6YDN62G1huHU8U11k4LZSpUg8LL5yXkxN5HObKn+VatE2kVCR+TZ5ytqgdeg3hSi4Hac8PY22
	CjQiTBXAo45CV9FD7vZo=
X-Received: by 2002:a05:6402:24a0:b0:6b7:cb04:7370 with SMTP id 4fb4d7f45d1cf-6bcc0c4d1d2mr6491316a12.12.1796662393127;
        Mon, 07 Dec 2026 08:53:13 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00ed87sm3419771a12.34.2026.12.07.08.53.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:53:12 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 07 Dec 2026 16:53:04 +0000
Subject: [PATCH v3 4/7] thermal/drivers/samsung: acpm-tmu: OR pending bits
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
Message-Id: <20261207-b4-acpm-tmu-irq-storm-v3-4-cf7a288d17cb@linaro.org>
References: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
In-Reply-To: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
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
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

Each probe of a sensor group has its own pending register, so stopping
at the first non-zero probe in acpm_tmu_clear_pending_irq() prevents
the interrupt handler from seeing which comparators fired across the
group.

OR the pending registers of all probes of the group and return the
result. No functional change intended: the handler still clears the
interrupt and notifies the thermal core if any bit is pending.
"thermal/drivers/samsung: acpm-tmu: fix IRQ storm" uses the returned
bits to decide whether to notify the thermal core, so this is marked
for stable as well.

Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/thermal/samsung/acpm-tmu.c | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung/acpm-tmu.c
index 08856d713d5d..56f0b6c70519 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -393,12 +393,12 @@ static const struct thermal_zone_device_ops acpm_tmu_sensor_ops = {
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
 
@@ -407,16 +407,13 @@ static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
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
@@ -424,10 +421,10 @@ static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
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
2.56.1.915.g69d5ec7298-goog

