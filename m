Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378729;
	b=cTxpxDKy0EdQmjWUTqi8AvzBaEhsNGfQVLHvRPN3OP5/7Z92gkS1Mug7tMkDP1xuvhBL
	 TdqiytmC3UzVhrngQKtGAblzoCNr4z89KiZb9QNcM3Nra6pxjoUfI3HCtIgO3opI6zYBc
	 xJ71e5BQ9YaIvcf43e2X0IVGozxp3RLXme21ALdep7cJq+78Ndrjn9CJtTXHJlqEX0GNT
	 YLqD4f+DCHddVrh/KasGoUxIPyzMgiUTsslNjTo8RzDNdgJpQH2mML8OQMy4/b7WAFuvM
	 Wnhvtd1K1RXwuNetHuf5WYdiGlplg/DZ9unAuaqqKKtlHtzdtO+hu/PZiOlaXY4qc3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kfS1ESzQwYUOfzQ1Cz+IVHAYy8Ld7cc1nY9KpExek+w=;
	b=JaJA442cdg9dLIdhNQTvMg/OkxXzfmZ+JIIxg8HeyQ5pP9dxqS53Nt6c+gulNtarIasK
	 U6G1IbuOkY5h6QbQVxpfI/A1+PRx2WL0SW9hNkPvuXXNIPZwlo2e55HNonYRJEDIV8BIT
	 6a82fgTg3FoAlH6X4GOtcDmcI4NN2rc+/QkBVmPJVtitOxr094VMJFxL+B7vi+y9JVAlW
	 tkjPRwUs98GWNEzVWVAOYa/3KA1XiuwS9mRfaYJ0dixHUTnQrg0BCDQuySk+R3OK3WzvZ
	 9AIBTIo0wGR+o1YjJIBM4hSfFXvU9tAkHT8RY7VVCD0cH2oT6mtZQSrRaA1kNoVv3cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Y39w3al5;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0BD9606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0BD9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Y39w3al5
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c525b413cceso131460766b.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 02:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796378727; x=1796983527; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kfS1ESzQwYUOfzQ1Cz+IVHAYy8Ld7cc1nY9KpExek+w=;
        b=Y39w3al5XKFveGOgpAeiRvE8BikiDf/S6ED7q5TtNfjM0WNtzEmOVHfRtwuVm6TOE5
         e+syqqRT0rFA5m+tafj8fy1ldQh+LlKr2FAF3s0WItyYbA/yWkDcEssCHHrCVR+XEDbI
         vjXe1PDzmiKFUR/QdWsQzd938joRuSJruWOKvb8mIWkZchaz4+J3/N4ddnQEcF3VX4Yp
         U0IQdHuk9TK0WqWZ6PmqkLxNCcjGcdhzyz/jvbK7ckm+zipfYDTU5o+/1z4B35qePkLs
         islPADk9fvT5epJijPC6+lH/uZmqu9KWuZKh8jKN4ktTkhxhiARSbM2szuUjLkUh95xF
         EbcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378727; x=1796983527;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kfS1ESzQwYUOfzQ1Cz+IVHAYy8Ld7cc1nY9KpExek+w=;
        b=iMmwYYe4blG3a+OQ07mX8f39E7DpazDWGJDnE1VqvFzovVwYh4QNFJsbY2IiztRmgr
         iP8cC1Srb/npfbVEb3C7c9ura0TsXTO9b2EvGs28TznGwufjOTG89zVVSPE8t5T6HX/u
         in3WRI0gGinH6nmlcvz4FnCGO0/ay4XjSio13drbk2ZMehpBKwvd5m2+nR0JKDC3WcUm
         qr1lghS0JVqfG4SuI/SsV0pbeosk8XdRVD0uQa08bfqpClbYUOiYJoKEp5icYPhoZH7Q
         7tiEULPAy7JF2ycz645GBlAmkCH5tO6Mt1f+uTlG5sSf+ihhTPQfaYdqx9hx0sVde7IF
         yhqw==
X-Forwarded-Encrypted: i=1; AL+hErH0MhCgFggg3jJkxMPyOlUi/3xvnbrq7GixMPqYBfZl6HZ2RxYUsyPIVKMriJfDN96+0+LYkqeXHWrNcow=@vger.kernel.org
X-Gm-Message-State: APuU4Z93ectuX17FziPVywvR5imkdjmP8zT8rj9kuJzLVn4l4mFK2Jwk
	SNRPTtO0jcUojzYRnxauatLuQFfSdc+Plzt6p/7SfvBBMPneMeoYAkKJiVgDxBGBzZY=
X-Gm-Gg: AZFdTZf1E8ESt0/olxYbrfJhViwO0ENJjd1juJbdmWcFQMPjwSeJJSYD9jGb9twvJ3w
	YDW/BDxwl37w62tzseuCIW6I/fvGldxkFWQs/pOsl0UyC5n4c3RbwBpWy836ruTpJ4+7Z3zDNLE
	6MEEp8dzhbXje25jE+/Jp/5yFV7IXjIPJYv95bUoHFlAXOImHO4epyAfBr9SJp03bw1KzpeftWh
	xsFNGnVfv6T9nU74uTOhBD+YMunGyx+0cCGkVP0hJsGTVrlSjc33v1ijRxtLKRzwOukrFjdYUTe
	oeI+ui/Rd4iZjOK0PLWmJ4gEOB1Hos0FQO+RddZJZeNeAhoTSoMQ3qK6xpd1hZReBLMVTbJrwwl
	g7aVV1r5egRgh7xnikM939++g5UbxCMfQFkfxuCTVeo79RnSoLdgLoAxVqLZBlblQJkxn28qJxh
	3oObYdvcAlXKqgIFoQjhIzOVOhlK51KrsK2pkvPERLyUuMpan+TVUYQQswggQf8qICOMVU6ISs9
	viVnwtEzvJgAdGffT9KXwYS43TJDXBP16g8drQFyHGeSTcb6GGa1XoDHS5elIj5+ovXCnjYqz6C
	STEkY/PEGDQaCUfpKt+aEB1lJ/weWMoXi7LKS9vqDMElUFf8aX7gfyi7sMjWFAELDcNWGp/0Wnv
	h9oCWECuNTeXMK845Lh7Yjw+dQ46/8b92edn5PRk=
X-Received: by 2002:a17:906:f5a2:b0:c2e:4292:d27e with SMTP id a640c23a62f3a-c5262546a01mr101250666b.22.1796378727362;
        Fri, 04 Dec 2026 02:05:27 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b42be89sm96229666b.59.2026.12.04.02.05.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:05:26 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 04 Dec 2026 10:05:25 +0000
Subject: [PATCH v2 3/6] firmware: samsung: acpm: add TMU set_hysteresis op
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
Message-Id: <20261204-b4-acpm-tmu-irq-storm-v2-3-614fe39140ce@linaro.org>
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

The ACPM TMU protocol has no helper for the ACPM_TMU_HYSTERESIS (0x16)
command, so all eight threshold slots of a zone keep the firmware's
default hysteresis of 5 K.

When a zone is enabled, the firmware programs the falling comparator of
each slot to threshold - hysteresis. A client enabling a slot's
interrupt therefore always gets a falling interrupt 5 K below its
threshold and cannot adjust it.

Add acpm_tmu_set_hysteresis() and expose it through struct acpm_tmu_ops.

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

