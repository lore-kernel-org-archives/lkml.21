Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339454;
	b=0aLleZAN84p2ofdMVgPphmNuqorY/pVF0jJ6r/46UOT422C5VWlz81OPnKS9KRbGnBpY
	 b+nu32Y8OMzYAP5CZrQ9CZLgUbDdqFMscLBKbqistA4nVi6+9GkQ/kDP1J1rLJniSGzYK
	 HgkD/8JsYSf28moxd7LpFEyAs9E/F55AoSlLs83TbZ2PC3CoCnLE8yOc0EvwwSc6+m1kw
	 8FC56aj+eIIhF2ynOTlrAwXQdSPBpvzsnCICAuIcV03gRDvF87wyiG7JiR5nOyr1J/7DI
	 RFjkAtGxE4IzcC352n5KbOhXf/+9jW+1qD5aTJx0RADInbjaBGM6LyEpBe/7XzwSs4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Jjrbwkse/AjNdF4JJVPOED6ouZv612Inr56dijfIOuA=;
	b=09KnsrOr1WWa5Sq2nURCZNXySd5H82M0gSUzsiCaeEFkN/KFudwFwuIEYKM2PJ61n+L9
	 sHSAf0nkklg9x9+1MHBDpIoz+EKT99q6zbpaprpMcunmqnh8QQPb5GWZWf6HBqfKxNGrZ
	 2XytuW6GxvYZ2lEiKLoYrKlTHYmFKW8Z21K4wHGWJJbWlGgLszEb2mPebv1Ifn00TbFvi
	 +xFsgDxXH3Py5SqkkTE39vjnMit3VdHJC+pALH+ySKOVl9ebP49s6AQIic6CCT08bF7l0
	 Mw1tZABIwq1U7CKdEmnVjd7OH+ju95sqxGgRwqFRbb937Ndfrwo6htP72znOlP7F71A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dPPOt7B5;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E303606A695
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E303606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dPPOt7B5
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso734543a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:57:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797339453; x=1797944253; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jjrbwkse/AjNdF4JJVPOED6ouZv612Inr56dijfIOuA=;
        b=dPPOt7B5LyYf5z3556sO2qcU4RQYgkANfhSFl5Bk3fIvqSz2UXpXRkNDtgkWlJQEQi
         qrHMCY98u8Nf5njjkaC9H56g7ElCl/+gIT4fNztRdDAzgIM4bpqfASFwml62cOlSHIYb
         8ezF0EcaKlmQc082z1cKqj+TMBe+s88nuJBKABgtsrSkjopmgJkjr+OqPV4U5giqcyfr
         J4aU8zDXKOpIsoZ9Bw0v6nWGgo5IMNXSKX4wWl23SDP6/w0h1q223RbFM835dlxAIBRT
         WnLc3oZ/ut//94Ok5lOlwbMRTo0T4jL/vRjPPoKD0Vq+ZUtLxo0WSblArqgqa9++Ize3
         TZxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339453; x=1797944253;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jjrbwkse/AjNdF4JJVPOED6ouZv612Inr56dijfIOuA=;
        b=tywXDElYXm+AB9BoTo8fBpahGLOBaCn19rVLnxRtHH2QWG9M++rwGMYwhxWpdBvpTg
         MzBosuam7Q6VsjGeOlUW8IG/uzqaLOmrM+/beSMX3vIlumO7HNEE4Ojy0ZsaI0k9mJQa
         cHVqn6Y8g+VSvdJow2iozPNM9FGbXTtkgfgdw85lKlFuH+IpmtZYztyoIw2Ww3mn4Uec
         c0f4D2Iy6ivOzKYczASOKC9ub2NRHO8oz8kWv29JBSb+ERJKjW0ZxQMtGB4praReIk7r
         mUaB3cPIIG5dkCBL+zZHUCtj9EUqjWWUqnjQL/sD5Fb13m6Hv1byoZ5o/xVVWCjvT9HQ
         W5NQ==
X-Forwarded-Encrypted: i=1; AL+hErG91VY3zKFoJa6DA9/O4PCrk7bjVfzmhSUtoglYurP7Qk8e40dMmoUspYmCM2a0/CAcbsbWoP+0GJl+aO4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH72nKfny0W1B4PTvagJC9m+aGy7BL7zSBvWBTLk61z42FLQ7nF
	P3sipdUTCNo3/SbBFI3ORipdHwM6tz2lcgjxu7+s7xBckjdaKEGNS2Ijp289Caxip4M=
X-Gm-Gg: AZFdTZdz/CdtDfIJdB7bYFMVf+Kg6FDe2pE+CGehnwnfWDkBkeVKeFuKGOTtouZKoCS
	Tx589A/Psq2RliKZPYr8b8P5HLhk3+3/0D+Tvsx8V9fb/2PZVvV+ujK96u5/xChwBxlPIzE5p3Z
	8+CTbSldDomfEV3goE6Tx901clUrLHL67i7K/GT99MFkIzYit2VDrENdsCVyl4MSod+6RHP4cxH
	nZgKEkgGH6hYE9qCxrlDs9a5lx1wLA01rfDlMTPa+TRDWdCH4TlTIhs20vN0UfxTpAobbTjndr7
	IwRbCDGPofLx0eH2PIjEOdGr5cCLg2C4IY5oFrT8Fgz6W4x89rF+RK5yyMM99XnnirbKjWFnv6B
	5ZAmfHuxEYnpuc5vzG5JUYZp44K+eeL5XhI0EIRp+ogKKKK5dvgMpNMUKn8vJO5vUD2c3J8B/w5
	xND23VjlIN5x0KPJmmYyizdKIKEUDIhItx+DaHbT7e8SwwjVpMlMHME27nO7hfue4MsDu1EBPyI
	cE2ctjTggW7NFJpPYeRR8qFajT5bJHbQW+4vdXfwlMG/HjnGht26dsmcf6C7p3REkUJic6ggGEj
	SGg28S5zW+Th8PLoW5qrcgT14ExpdaNiGlFmw4AKnHjUrT8zAb4V6h4M9TZeL2JBOpd1MR5sCKS
	XIX4cTBu+Dcq8YFuyRpVRleDoO0xaRMmQXGsyLS8E
X-Received: by 2002:a05:6402:2812:b0:6b7:1c:eae6 with SMTP id 4fb4d7f45d1cf-6c7f9ec0f09mr1158346a12.10.1797339452659;
        Tue, 15 Dec 2026 04:57:32 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650f89sm617405a12.12.2026.12.15.04.57.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:57:31 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 12:57:28 +0000
Subject: [PATCH v4 3/7] thermal: core: track polling state and expose
 thermal_zone_is_polled()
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
Message-Id: <20261215-b4-acpm-tmu-irq-storm-v4-3-46402d9fa4d8@linaro.org>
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

Drivers that implement .set_trips() may handle boundaries differently
depending on whether the thermal core keeps polling the zone, such as
omitting or suppressing lower-bound hardware interrupts while passive
or regular polling detects cooling.

The core already tracks the current polling condition in
monitor_thermal_zone(), but struct thermal_zone_device and its polling
fields are private to drivers/thermal/thermal_core.h. In addition,
thermal_zone_set_trips() skips invoking .set_trips() whenever low and
high match tz->prev_low_trip and tz->prev_high_trip, which misses a
transition between polled and unpolled when a passive trip crosses with
[low, high] held unchanged by another trip or user-space threshold.

Expose thermal_zone_is_polled() (asserting @tz->lock, with a
!CONFIG_THERMAL stub) returning whether monitor_thermal_zone() schedules
polling for @tz, and record tz->prev_polled in
thermal_zone_device_init() (initialized to !!tz->polling_delay_jiffies
so tripless polled zones keep skipping .set_trips(-INT_MAX, INT_MAX) on
init and resume) and thermal_zone_set_trips() so .set_trips() is called
whenever the polling state changes.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/thermal/thermal_core.c | 21 +++++++++++++++++++++
 drivers/thermal/thermal_core.h |  2 ++
 drivers/thermal/thermal_trip.c |  7 ++++++-
 include/linux/thermal.h        |  3 +++
 4 files changed, 32 insertions(+), 1 deletion(-)

diff --git a/drivers/thermal/thermal_core.c b/drivers/thermal/thermal_core.c
index e8d4da0aeac3..79bbd9531c5c 100644
--- a/drivers/thermal/thermal_core.c
+++ b/drivers/thermal/thermal_core.c
@@ -294,6 +294,26 @@ static void monitor_thermal_zone(struct thermal_zone_device *tz)
 		thermal_zone_device_set_polling(tz, tz->polling_delay_jiffies);
 }
 
+/**
+ * thermal_zone_is_polled - check if a thermal zone is currently polled
+ * @tz: thermal zone device to check
+ *
+ * Check whether the thermal core will keep polling @tz based on its configured
+ * polling and passive delays and currently active passive trips, matching
+ * monitor_thermal_zone(). Must be called with @tz->lock held (for example
+ * from .set_trips() or .set_trip_temp() callbacks).
+ *
+ * Return: true if polling is scheduled for @tz, false otherwise.
+ */
+bool thermal_zone_is_polled(struct thermal_zone_device *tz)
+{
+	lockdep_assert_held(&tz->lock);
+
+	return (tz->passive > 0 && tz->passive_delay_jiffies) ||
+	       tz->polling_delay_jiffies;
+}
+EXPORT_SYMBOL_GPL(thermal_zone_is_polled);
+
 static struct thermal_governor *thermal_get_tz_governor(struct thermal_zone_device *tz)
 {
 	if (tz->governor)
@@ -1310,6 +1330,7 @@ static void thermal_zone_device_init(struct thermal_zone_device *tz)
 	tz->passive = 0;
 	tz->prev_low_trip = -INT_MAX;
 	tz->prev_high_trip = INT_MAX;
+	tz->prev_polled = !!tz->polling_delay_jiffies;
 	for_each_trip_desc(tz, td) {
 		struct thermal_instance *instance;
 
diff --git a/drivers/thermal/thermal_core.h b/drivers/thermal/thermal_core.h
index 7ef7c6cab437..9a85b9eca2bc 100644
--- a/drivers/thermal/thermal_core.h
+++ b/drivers/thermal/thermal_core.h
@@ -101,6 +101,7 @@ struct thermal_governor {
  *			trip point.
  * @prev_high_trip:	the above current temperature if you've crossed a
  *			passive trip point.
+ * @prev_polled:	whether polling was active on the previous update.
  * @ops:	operations this &thermal_zone_device supports
  * @tzp:	thermal zone parameters
  * @governor:	pointer to the governor for this thermal zone
@@ -138,6 +139,7 @@ struct thermal_zone_device {
 	int passive;
 	int prev_low_trip;
 	int prev_high_trip;
+	bool prev_polled;
 	struct thermal_zone_device_ops ops;
 	struct thermal_zone_params *tzp;
 	struct thermal_governor *governor;
diff --git a/drivers/thermal/thermal_trip.c b/drivers/thermal/thermal_trip.c
index 4b8238468b53..65501c695f37 100644
--- a/drivers/thermal/thermal_trip.c
+++ b/drivers/thermal/thermal_trip.c
@@ -53,6 +53,7 @@ EXPORT_SYMBOL_GPL(thermal_zone_for_each_trip);
 
 void thermal_zone_set_trips(struct thermal_zone_device *tz, int low, int high)
 {
+	bool polled;
 	int ret;
 
 	lockdep_assert_held(&tz->lock);
@@ -60,12 +61,16 @@ void thermal_zone_set_trips(struct thermal_zone_device *tz, int low, int high)
 	if (!tz->ops.set_trips)
 		return;
 
+	polled = thermal_zone_is_polled(tz);
+
 	/* No need to change trip points */
-	if (tz->prev_low_trip == low && tz->prev_high_trip == high)
+	if (tz->prev_low_trip == low && tz->prev_high_trip == high &&
+	    tz->prev_polled == polled)
 		return;
 
 	tz->prev_low_trip = low;
 	tz->prev_high_trip = high;
+	tz->prev_polled = polled;
 
 	dev_dbg(&tz->device,
 		"new temperature boundaries: %d < x < %d\n", low, high);
diff --git a/include/linux/thermal.h b/include/linux/thermal.h
index 306ad17aed89..b6f094bc462f 100644
--- a/include/linux/thermal.h
+++ b/include/linux/thermal.h
@@ -307,6 +307,7 @@ struct thermal_zone_device *thermal_zone_get_zone_by_name(const char *name);
 int thermal_zone_get_temp(struct thermal_zone_device *tz, int *temp);
 int thermal_zone_get_slope(struct thermal_zone_device *tz);
 int thermal_zone_get_offset(struct thermal_zone_device *tz);
+bool thermal_zone_is_polled(struct thermal_zone_device *tz);
 bool thermal_trip_is_bound_to_cdev(struct thermal_zone_device *tz,
 				   const struct thermal_trip *trip,
 				   struct thermal_cooling_device *cdev);
@@ -366,6 +367,8 @@ static inline int thermal_zone_get_slope(
 static inline int thermal_zone_get_offset(
 		struct thermal_zone_device *tz)
 { return -ENODEV; }
+static inline bool thermal_zone_is_polled(struct thermal_zone_device *tz)
+{ return false; }
 
 static inline void *thermal_zone_device_priv(struct thermal_zone_device *tz)
 {

-- 
2.56.1.987.g2ec0ab4260-goog

