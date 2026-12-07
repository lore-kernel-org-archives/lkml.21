Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662392;
	b=gH5oyMUFmI45tIwnw8XCdelLrIBAs1Lm/omJPDkUSXxc9Fes0OCz1B7uz0SzmZSyJhTU
	 f9tIFvZ9SM0Qq4UYDlf/HNY94UJI6jgySQNvoF5KmDIguJF6sdCaZUqkm4z2lf8IGf56o
	 M0JIIZkBIyKs+9m9i8OMy1dqA+YeThIio19qfsJpKtyCerklMnew3c5z3C99Ebmyr7IF1
	 aM2Cs4Xmrxmgj8OCu5ZUEGBOum3QA4qn23a+oT15YO+wYVSB9UbcmTdGo6G8BDkVxL22c
	 sdMWs4x0ShFXhpxoU5PyONw/GV9lXeWFVzyw/Wsjl5Ns+1qddpNkdMGNHZT7kfe5Vrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=nu4ymHyKef7yNnw1EVIF5WdsATqwOR3tHHntKKPYH/s=;
	b=bwJe5iXgLrlNkNJWbY2rCaP2krj2bZJYXvOHi1zsT1nUf5F4tMYTiQe9zrSXJ6IKuzk0
	 W1wIT8l/vUD6Wu4RdQc3Tk+uKlIdf7klOkeaAcQ6vKDAoDhJgZb0wtkgFhW0X5ErERwj2
	 lpj0w5ZO51GbAeCAF4KMwDMDk2pytiQzBiYNP2hSCRTHfHxpD0KPtMrT265G/8Bge7/dK
	 Jb58xcycYJpmX57vUTC2WxLyf1wu/TrQ3HdbmIgQeaBERopJt55Oghpl0otYt4q/aMBnl
	 9Wt9vEcCqC5w9jvr0sNHEDU6nuFarALzAkm7hYQ1RWfvDijVSiFBJQ/uVLno3izXq1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TVkbRIWy;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CBEC606A33E
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CBEC606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TVkbRIWy
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so3719358a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:53:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796662391; x=1797267191; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nu4ymHyKef7yNnw1EVIF5WdsATqwOR3tHHntKKPYH/s=;
        b=TVkbRIWyLx3m9qf5wsIcTXB/JON8Uns820W0gPrF/fqXcyjVecrWKAayhPNEmDTGob
         hNPp4pgejOHJcvqbGnrVeD3Cdbt5s0HLccO3/8G4701jrRIFC/bf++L9A891lJ+ssTfV
         cBQxrPAnnBAEHUtAGmqqhyBlj4qRFMZrJjKNtnYWGKhSbiOYIA/9lUO/0p/0eoGJ8xNK
         qdQ+Yoxenl35OSSSz5O4UUFSZEE/sKTy8QnSGPxLKMmnPvUjsLvtVDolyneBU6Sqak3g
         N1UL4kSKYSMvfHvqV7b2ZEcDlIrPn05CJFL839MluPgjs3NcuMClYj/a4EoBgLg1vWN4
         jCVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662391; x=1797267191;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nu4ymHyKef7yNnw1EVIF5WdsATqwOR3tHHntKKPYH/s=;
        b=DlRWWs8SgWJsjxXYzEwg5Dm2FChm+v8hqV7zGHYgKdLlSxKM7xIhY2ETlYBqvYkFF8
         x2vhBmjTxBrGxJuA0/QuVweJrqw35x1Ka6moJb4I2bAI5hJAzsD+qETjj0T9OOsl7v2S
         9337i9wmjPY9WexkIuON3Skn9lk3q7UPTBYAOYcFgvnTvXQMoLLljtuiz84h1S1JImgz
         4qc9ix7B2o3URbnM5KSRHlIiV/+ctAyd3jzqDP4VZuiGio3CEHFoyhN+wo+HcDMtNGME
         UpHxtDnCKzbXzohdYXiF3poZcrst2XoucrtQh+5qQb8kSLrqu+4wiW91qcrhnWtf0QCr
         tLug==
X-Forwarded-Encrypted: i=1; AL+hErGsTJQfZHRIdVU9CC+vlLpPa4GOqUgkjQotuff+AYfkUDIRSA/uBKYqQkqvYR7WR6tZBjnmdlaRimDHgsY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGu1V250PGq+QLDZ3md8sxQqyxPVFZhkR7J6CzSgKMB57BaP6m6
	lN0LKp372u0mIjCHBFMRBxubKYKpJOlxmdmKqRp2NLhOTJWspclXZzztMlsSuSUYhoY=
X-Gm-Gg: AZFdTZdONHcVz4XCIaQnfH0ehg5QQn6hxAksd/NdTvC9ICfXPD/989xe/GpXBceasYc
	qwi7cngt5bfNRNNuD1uccZbMK+kP8tcn8HgNPUPS/8ko/OtveHTcOoNJ33f5zD5PAHk6W2p9CkJ
	9zsQdprf6nimZ/OmegcChzEo/7vWs1PuboZFBmhBthfhz9aYfX9Ct9Eiy7coERSPE3n42BrzGgI
	32GQlJhTR/gsNLTHS/4VfjwBd9Z67qHI28O6VED42drjUD3m3AdQi50dBrXwB6vyk/BHXT8Qh09
	4iIHm6lVw0duZwVhL6o9DmMlh/t5W648dBz+q8DIY8ESg1/jxjTFdjmXgiEZyUhOqORotbrsGvb
	Yh1y/cQaHnkKMw8hKXP2WIgdYZyXRCch8rigXWR5memQT9iJmHLQ9lFAKwyrmRR49thS95AJR4F
	qi5TmghXXI4URD2rhRHzbDaxUKx2c+tUmls8mz45p8WPnNcqwD2CgqeNTmZwu2s7ACOt0qKRF6I
	klm37BiZEexbmtKRpPHNAExxq/dCH31zFLi0tgFL6TpTNWZSKkMtcjn1Vntth65YVt6WlumLqHU
	dxhP4xHQD/1hdtv6128n7z5ybBPZwGUkdIjs3WsyyDFrcxkWevyHAh0a6bJfbDqRma4gZOWVuV6
	/DTdnDSMjAcieZAo2JQ==
X-Received: by 2002:a05:6402:4443:b0:6bc:550e:f9ae with SMTP id 4fb4d7f45d1cf-6bcc1645d72mr6251335a12.19.1796662391081;
        Mon, 07 Dec 2026 08:53:11 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00ed87sm3419771a12.34.2026.12.07.08.53.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:53:09 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 07 Dec 2026 16:53:03 +0000
Subject: [PATCH v3 3/7] firmware: samsung: acpm: add TMU set_hysteresis op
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
Message-Id: <20261207-b4-acpm-tmu-irq-storm-v3-3-cf7a288d17cb@linaro.org>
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

The ACPM TMU protocol has no helper for the ACPM_TMU_HYSTERESIS (0x16)
command, so all eight threshold slots of a zone keep the firmware's
default hysteresis of 5 K.

When a zone is enabled, the firmware programs the falling comparator of
each slot to threshold - hysteresis. A client enabling a slot's
interrupt therefore always gets a falling interrupt 5 K below its
threshold and cannot adjust it.

Add acpm_tmu_set_hysteresis() and expose it through struct acpm_tmu_ops.
"thermal/drivers/samsung: acpm-tmu: fix IRQ storm" needs it, so this is
marked for stable as well.

Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/firmware/samsung/exynos-acpm-tmu.c         | 29 +++++++++++++++++-----
 drivers/firmware/samsung/exynos-acpm-tmu.h         |  3 +++
 drivers/firmware/samsung/exynos-acpm.c             |  1 +
 .../linux/firmware/samsung/exynos-acpm-protocol.h  |  3 +++
 4 files changed, 30 insertions(+), 6 deletions(-)

diff --git a/drivers/firmware/samsung/exynos-acpm-tmu.c b/drivers/firmware/samsung/exynos-acpm-tmu.c
index c68d60b4c0b3..c92ab9a00e2a 100644
--- a/drivers/firmware/samsung/exynos-acpm-tmu.c
+++ b/drivers/firmware/samsung/exynos-acpm-tmu.c
@@ -26,6 +26,7 @@
 #define ACPM_TMU_INTEN		0x12
 #define ACPM_TMU_CONTROL	0x13
 #define ACPM_TMU_IRQ_CLEAR	0x14
+#define ACPM_TMU_HYSTERESIS	0x16
 
 #define ACPM_TMU_TX_DATA_LEN	8
 #define ACPM_TMU_RX_DATA_LEN	7
@@ -115,20 +116,20 @@ int acpm_tmu_read_temp(struct acpm_handle *handle, unsigned int acpm_chan_id,
 	return 0;
 }
 
-int acpm_tmu_set_threshold(struct acpm_handle *handle,
-			   unsigned int acpm_chan_id, u8 tz,
-			   const u8 temperature[8], size_t tlen)
+static int acpm_tmu_set_data(struct acpm_handle *handle,
+			     unsigned int acpm_chan_id, u8 type, u8 tz,
+			     const u8 *data, size_t len)
 {
 	union acpm_tmu_msg msg = {0};
 	struct acpm_xfer xfer;
 	int ret;
 
-	if (tlen > ACPM_TMU_TX_DATA_LEN)
+	if (len > ACPM_TMU_TX_DATA_LEN)
 		return -EINVAL;
 
-	msg.tx.type = ACPM_TMU_THRESHOLD;
+	msg.tx.type = type;
 	msg.tx.tzid = tz;
-	memcpy(msg.tx.data, temperature, tlen);
+	memcpy(msg.tx.data, data, len);
 
 	acpm_set_xfer(&xfer, msg.data, ARRAY_SIZE(msg.data), acpm_chan_id,
 		      true);
@@ -140,6 +141,22 @@ int acpm_tmu_set_threshold(struct acpm_handle *handle,
 	return acpm_tmu_to_linux_err(msg.rx.ret);
 }
 
+int acpm_tmu_set_threshold(struct acpm_handle *handle,
+			   unsigned int acpm_chan_id, u8 tz,
+			   const u8 temperature[8], size_t tlen)
+{
+	return acpm_tmu_set_data(handle, acpm_chan_id, ACPM_TMU_THRESHOLD,
+				 tz, temperature, tlen);
+}
+
+int acpm_tmu_set_hysteresis(struct acpm_handle *handle,
+			    unsigned int acpm_chan_id, u8 tz,
+			    const u8 hysteresis[8], size_t hlen)
+{
+	return acpm_tmu_set_data(handle, acpm_chan_id, ACPM_TMU_HYSTERESIS,
+				 tz, hysteresis, hlen);
+}
+
 int acpm_tmu_set_interrupt_enable(struct acpm_handle *handle,
 				  unsigned int acpm_chan_id, u8 tz, u8 inten)
 {
diff --git a/drivers/firmware/samsung/exynos-acpm-tmu.h b/drivers/firmware/samsung/exynos-acpm-tmu.h
index 8b89f29fda67..960bbc86afc8 100644
--- a/drivers/firmware/samsung/exynos-acpm-tmu.h
+++ b/drivers/firmware/samsung/exynos-acpm-tmu.h
@@ -17,6 +17,9 @@ int acpm_tmu_read_temp(struct acpm_handle *handle, unsigned int acpm_chan_id,
 int acpm_tmu_set_threshold(struct acpm_handle *handle,
 			   unsigned int acpm_chan_id, u8 tz,
 			   const u8 temperature[8], size_t tlen);
+int acpm_tmu_set_hysteresis(struct acpm_handle *handle,
+			    unsigned int acpm_chan_id, u8 tz,
+			    const u8 hysteresis[8], size_t hlen);
 int acpm_tmu_set_interrupt_enable(struct acpm_handle *handle,
 				  unsigned int acpm_chan_id, u8 tz, u8 inten);
 int acpm_tmu_tz_control(struct acpm_handle *handle, unsigned int acpm_chan_id,
diff --git a/drivers/firmware/samsung/exynos-acpm.c b/drivers/firmware/samsung/exynos-acpm.c
index 15d2f708b0c7..383b27235eb9 100644
--- a/drivers/firmware/samsung/exynos-acpm.c
+++ b/drivers/firmware/samsung/exynos-acpm.c
@@ -689,6 +689,7 @@ static const struct acpm_ops exynos_acpm_driver_ops = {
 		.init = acpm_tmu_init,
 		.read_temp = acpm_tmu_read_temp,
 		.set_threshold = acpm_tmu_set_threshold,
+		.set_hysteresis = acpm_tmu_set_hysteresis,
 		.set_interrupt_enable = acpm_tmu_set_interrupt_enable,
 		.tz_control = acpm_tmu_tz_control,
 		.clear_tz_irq = acpm_tmu_clear_tz_irq,
diff --git a/include/linux/firmware/samsung/exynos-acpm-protocol.h b/include/linux/firmware/samsung/exynos-acpm-protocol.h
index c6b35c0ff300..8d4d3f5a33a8 100644
--- a/include/linux/firmware/samsung/exynos-acpm-protocol.h
+++ b/include/linux/firmware/samsung/exynos-acpm-protocol.h
@@ -41,6 +41,9 @@ struct acpm_tmu_ops {
 	int (*set_threshold)(struct acpm_handle *handle,
 			     unsigned int acpm_chan_id, u8 tz,
 			     const u8 temperature[8], size_t tlen);
+	int (*set_hysteresis)(struct acpm_handle *handle,
+			      unsigned int acpm_chan_id, u8 tz,
+			      const u8 hysteresis[8], size_t hlen);
 	int (*set_interrupt_enable)(struct acpm_handle *handle,
 				    unsigned int acpm_chan_id, u8 tz, u8 inten);
 	int (*tz_control)(struct acpm_handle *handle, unsigned int acpm_chan_id,

-- 
2.56.1.915.g69d5ec7298-goog

