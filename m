Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378729;
	b=GZy9xwIWfi8mSKfFHhc4qOqqjgmdeu4FLg44LR6PQgaHM2V9RqxdU2oInb6e/76oi9w1
	 +rHZZ3DKzduLShrgT8vDlO6ewW1Ea1tbrGiBSYD4D+ELeF7e/n7b8EdnaVqipBM8V9+4t
	 +Hz7XKjBRBv6Q7+QaFJ6NHS33JRWu+3mu4dq3b3Yhv/MMT0x/K76JkkoBmKt3kl8mrlwu
	 32+zbQy/eVzYadnbMqXZcWq9pBwXjEFqGrdQTiaw2rRt9Io8ZFT1v1D/GF9NgBSWGu66B
	 fKu+5NkdYyugid4zHExoOT5JY+Qg7nfzQGyTbB14SMkx0fWvBs5L6kTaTZrYs2JGfQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Jj4zbigrIJUiqQJfCinejQiXmC4HvKrpHgRDl8tDuUM=;
	b=40Iw6vfj8gdScLNyc9VR7CoaUAv1/9AaIXDvj4Cuc7lOqzPM/QxpxBy6kw213fPx/EkF
	 HuZkhAYxmRmC4qUir/7A8bJrGLFxcLlMWc61h6h4QaDHjYocNX+WJgvUKQMsfxEtd6U0o
	 YCwlZF7XndOnWvrya9NudTiE4QBpo8MdAChCWUjeYafFDyyB5ISW2FS2ApL2uJUTrUmzi
	 bzr5gg6bt8zy9UXQ/X+/DhdF8oHtACgbo0ageXQxfeg5u/CwYOHevKUcmOqf26oLzfYE1
	 Pu+l6faqtyqbBr2PZrUKCOLMqw1ZuN0F93uiSslL84RsdEr0ZXZ+7+tzAjaHy4hmg/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=w7qdH78H;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6836C606A6A6
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6836C606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=w7qdH78H
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so1076325a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 02:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796378728; x=1796983528; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jj4zbigrIJUiqQJfCinejQiXmC4HvKrpHgRDl8tDuUM=;
        b=w7qdH78HImvA7MyILWdE0dv7jGR4wm8XEBaNFzj/pAgfokKBx+IViAn9A5elWXv0wM
         3BdjPbYOCgbM/emYwOs3RslQ8hg4TO+fkKMnGFyLxQbv51icvSIPaJuax4MGT6DxHb4o
         4lnMvgylKehBuZTaUvX5J00m5agtW7btQD/RZTUP6CNx1ZTRzofcgwJKM8qZP01IfNv4
         hK0iwNCa4uQMmZd6hZVL5eduUQYHwBiWYGG8phihd1lEbjUgUtOIGa4xW+Ebwz3zBpwE
         j4SLjpnBAGiOYJqbHQDBIhwaO0k3OnEqAE4RRxDkqXAnQP2N8d4sNcapvG2JlFqdOJKc
         k50Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378728; x=1796983528;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jj4zbigrIJUiqQJfCinejQiXmC4HvKrpHgRDl8tDuUM=;
        b=2DkfeW1CjHYGyAiobQPHt4XtJZTsp81tpNh0POAaHuqrKdexE1osGDtIrWQfmlgzmQ
         TLp8eGTz6cIBJ+2b3LthK1jpz/0jnA1hlgeTqKzkwKvSbDXPxYGdjTJ8J/jFChj8SzUZ
         psKOM1YZJCdNhKu+6tYClemsaRN3MFI2pI6pHmZXVVUxJRr1CuSQISc9daridViG+Hfk
         88fLQMgtetSyAzL3a7+3j2bodt+Um4eEwJMScI2NWrsjwYW9GDGenzTvmG+OU+A0XV98
         tgrrCss/TUgCzYdDMVnu3Zyi0DfdFW6BY7xl+3FMcsrWw48Z3AVSjg5/JyC0T21ohyFb
         YySw==
X-Forwarded-Encrypted: i=1; AL+hErEHbc9yRTPdW/Mh1iVTkU7xZGbVRv8x+0Eh1elizcdNLg2H8+rbHRN0JV7PwgHmqCQiF8gasBUed1whLIM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/eZP+mPsb7m7DYhq8aWEEg4Oz5FNGEJhYYQmUW+Y/cI/rRd1pi
	/8Kyw80LSkmN8oDl+qdowbEyNn2Byo7ddHPQT28Aslmc2QTPdq2F7XVQoeIJtTIhLn8=
X-Gm-Gg: AZFdTZfhUN42MIzboQOQtKCro4ELJMk4nep2Vwod0hSQDeIXcs6lrZxdvJ7zkOSz3Qc
	FCjIOjOpEy7e2MJilKN8jBzFwxmlz5h5xZfLPa1/0TRdQvwuxR0pDnDmX7P2Q21GM3FdDrS/VGg
	ATek9iKWacc+bOmSQZEMEcIaaaH4URQaAyun3FQ6dTMD6GSC1clNUOL63qlmwDNAAeXbBQ0RXAI
	YF/VKTpO6XMfYCXyPk0b72Z9xZzSyUp617lzk/3293bLG185RGprOTAYLCAKMCHlWJTR+KphWry
	ZP00oCG5ElPaGjz4b5zikI3kRVocS1zWiSDy/CMqsIOHevnldJ28vmCbGgqU3hUEYc3eo4gQjEB
	2AX98DWRlPN70d6rbiUwoTLQQ8prwJ3yc5xLVj3KWOrFv7DoQdX4KHO4zMcjS3mczzEviQroypZ
	PVMQLiR/qETZ5L16T0EbRknrbCqGP/lwVvD5ztaGnJvChmUZTQfBzBBxLQZK6D8qGOUGBlglFWi
	Rvs2eFnw1YNJ3IHNUaAQuPNYM+2FJoT/KwVNxpMjLoywH4sy29OzpZSpA9OK3gptbrQUxUfLLp0
	78/SzP0sjRbR/CT6PEnmxv2xPLNraelZHowXgZNwx0ZNEusSLz5S6yeCrxUW3uDDoPj7gXERhY8
	GfICO7tG+TGX0d9BkLQ==
X-Received: by 2002:a17:907:a4cb:b0:c52:5bf1:f240 with SMTP id a640c23a62f3a-c5262544c41mr90376566b.31.1796378727949;
        Fri, 04 Dec 2026 02:05:27 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b42be89sm96229666b.59.2026.12.04.02.05.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:05:27 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 04 Dec 2026 10:05:26 +0000
Subject: [PATCH v2 4/6] thermal/drivers/samsung: acpm-tmu: OR pending bits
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
Message-Id: <20261204-b4-acpm-tmu-irq-storm-v2-4-614fe39140ce@linaro.org>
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

