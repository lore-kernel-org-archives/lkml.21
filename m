Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339454;
	b=oDtvCJP4ksce/wSzZlUnISlgSflBxt6wyIZs6O0IJfqsyAG0wKI8rz1tMMhnnUBuvm4t
	 B7EEY9041jcjFo0h1W+TWAU2qtbGFuuGCqGPiIEYprDdXj0OF1iPKWNZWdZqSX9Dr/mht
	 rdvo/0qTmW4451cGMoBG20Rf+YCROExsgNkKXzRuqlgdyx8dCz6wiNek3TzdpitmyC9qf
	 3cbMd5VUVKbRJfGjJN3ljtxPGghsvLMSDTGDXA4vqbbgaAiIugZv3nyQw0JX77R3Ah5Az
	 tAQrvdMKduoJorUWGZLP1FHrHhnfBF/R5+cRzBMBpHuVy/avfQr9WXllWjMadhxlEQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=/DednWtx5/15+B8OI+MtKKhIBDfBbctJH8JMVZ891Yk=;
	b=eUfnouRRp/bwhCmKzKPp2mM1g9V6VgcBJpsvvJT1tVliNh5UWochFHYb/xAnS2n6fPLa
	 xsbycxRFajhCOZCdYYWCCxx+YQgclKzfaoIJT+nJ99mgGUjXYrPOEMjl5VtpAMce2LjT9
	 IWhcbmmN3UN6U8YQy4nk0X5QSfo9aEEyNzN1wIliNRJn44WmvLHNlh+heUtl+lgVdaEup
	 sWv8Aam54FyVdiaPY4Z/5TYm0RqIpm0qasYnRBBb7HcyVPiJRqRtmgvVyQusnZvsXA2GJ
	 o/IQ3bIR8t6jT9WXHWDqgPh9DEd2o1HBH4yV8t8ykBov79NKy8YF1f2oqgbXlSrFY5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=UgXbyAs4;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C1C2606A686
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C1C2606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=UgXbyAs4
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1e8so801820a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:57:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797339452; x=1797944252; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/DednWtx5/15+B8OI+MtKKhIBDfBbctJH8JMVZ891Yk=;
        b=UgXbyAs4bzrpmK+sgcIC5J594gugtMWwJcl5//WJMjp6d8I/4FTNBFbDie35lIMkqE
         VV1KWAdIVmsDpWw+GFIphNqINi/E2a2xc0Hg2SG9rTfJRszeY+BiMwpu6yzTaAoT1oXY
         X2JUs++nf2mLqMxzPCwj9PSuo5cY1gnETG06+poHC9qh8dz2dKxbelvDLXeziXWTdEVz
         Kj64NECndy2W6oCG/JDO52iKSFLw8lyeLb9zJzFY6wVpwQBWOTnY/5b9DRda8/C/ICVa
         CfvBD8S7l3Nld+88Bi9cWWxYUuOluzyhf650hL2zjZ0foGWehdKi1IY2N3nqrz100rcm
         mtdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339452; x=1797944252;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/DednWtx5/15+B8OI+MtKKhIBDfBbctJH8JMVZ891Yk=;
        b=wVcglVqXY36iyFJQ02k8/eP1ql29XRnHkHpcj0VsmYqbjtk8ZqcYRALSc/lp5++Nii
         xvILkP9vGDq/sdvyWzNVUC1Yu6MkJFBRqA6ipy6YCATr7m/6rc9gGVyjY27XJDNCqIHf
         O20XPBLq0UP9MWoMcHyFKLrxrwIHCueda7uuN3FNfWA0Bef1Fx1p/nOOSpXq4tC4ruxL
         XLGVcHc0k96jIpqMYiocOiFyN61j+EEt4MBTkrPV+SAnBdt34TFl5LxlZsCMuNpsQmSz
         QEr4WUSEg+tzuJU+g9bHs+jvL//eRiKGwiOeaENlubBsQLCHq1kmcsjtiQyBLjKJ4TdV
         xRMA==
X-Forwarded-Encrypted: i=1; AL+hErG5gA9gySjnQysfkbKGel5IfBm2InOr7LBnRONEtpIRIE1KwbSMP7OR89x/k3WYcOjVYYwp40IqFPn9XXA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMEBGwCVkBf+WcvArcL2/jvUhZdYctWawDR6teMpHwl9qVQyXG
	qR0qetyAePJg99i3cHAnu7nr9fSNZoQAFj/S0isCQu7qbYQFroIJhOza/wt/ANV/x/Q=
X-Gm-Gg: AZFdTZc1bdziLjxyM1DzAdUHVliIuvHkJWVxMTyjftBtMhz9FSIK7h9ll/DgMDQULuJ
	5aog2afkAAb6oRYecg98HHZM7fbYIhySX3UdSHWehGbuOOwE5U9xLqcJkQb4FDc3VczLMmbUTYk
	ADgEdLQUQG3+DDITuXP3HPUvQwGUoGyeF5X4pLy7xOHQFJmxXpBn71LDLRIfXa8D6DpuEPYih6R
	hBX3gUF9kMvZMe0p0yXHgdKqSGghzHRsaeYpzcoc5g94rAjFecRtPkwLKk5Gxq6k8jAOWpPtY5+
	OjcefHjVBzrriNyOqhtiZ5XmHJoV6teHtFvcMBHFnNcFMbd1BF0HHWKldcCNwuBA31HqHD9m6ZR
	tTIpUVs+N2L/XPHweRgeau6FxbWILi1ptKVqoqYwGcjN62eAc5HDJMJ2izAQD9gDYkUrQ+DogaJ
	GO1N/oDxJVoZi7M3ayBC8c6sq4NEOWyAelA7iL+zVmVmlVpVU4ZecRQpdLuGyWep66xGDzldusq
	RxSsex2iejoTBXG8oH5HUHIDqMOtoiR6HDrTcq020jJWVErChMxS4MqqMZYlJU1baQzYVZrrx0y
	EEULB3qtQyecSdgf7ZI/321XT0j7B5HO+6NU8W3+MDvkfBquWJ4CN9hHXVOVVxUW4OFPqGwfEay
	wd9O5vTMgoXKVkx9j6v3Z/gY7mhKKoBNFV0Z5oP4=
X-Received: by 2002:a05:6402:28c9:b0:6ba:b1ea:398f with SMTP id 4fb4d7f45d1cf-6c3c5aee06bmr5265443a12.10.1797339451494;
        Tue, 15 Dec 2026 04:57:31 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650f89sm617405a12.12.2026.12.15.04.57.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:57:31 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 12:57:27 +0000
Subject: [PATCH v4 2/7] firmware: samsung: acpm: add TMU set_hysteresis op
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
Message-Id: <20261215-b4-acpm-tmu-irq-storm-v4-2-46402d9fa4d8@linaro.org>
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

The ACPM TMU protocol has no helper for the ACPM_TMU_HYSTERESIS (0x16)
command, so all eight threshold slots of a zone keep the firmware's
default hysteresis of 5 K.

When a zone is enabled, the firmware programs the falling comparator of
each slot to threshold - hysteresis. A client enabling a slot's
interrupt therefore always gets a falling interrupt 5 K below its
threshold and cannot adjust it.

Add acpm_tmu_set_hysteresis() and expose it through struct acpm_tmu_ops.
"thermal/drivers/samsung: acpm-tmu: fix IRQ storm" uses it.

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
2.56.1.987.g2ec0ab4260-goog

