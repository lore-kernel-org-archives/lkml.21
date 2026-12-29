Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554356;
	b=KE22+eUAE97x3zMu2OlihpgFuNTCFdhrlzqkqICfzlwAJTRAHkOodf23qc8FPvHKoXl7
	 FY8gOyNuI+kJhUz1SNA5Hox/SCP0CkZBz5Iy+0mkDDT8u/OIpi12+Xb1KULav7eY85Uay
	 5rZeXM0Da13jQEOPRIjCPxaburnUJ6HxvnYfb1cHDC6OyOSjgAkuvq1AKQFnh63V/S9DP
	 sYZ5PtWUd+Hbh/07jTFl94adOACu4N9fNGZ0ZSxapXWCA1ZF1UcD4G5YHn07vpFXFtrBW
	 Xz+SuvqsP8K8L876J5iUnTuU3zmPc8I/lsbtLiAhgA89Gj1NK47hrfTsfCFvRg3aO0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zy75J6Iyp2RgFMufrs5xoQSw1Hq+bCqmeMviwaHFejA=;
	b=fUtuD+i94y2EQEWceMZPZ2PKhFwfHvhdwlPTJqBbI9x33NrKNoiRnBP8kPpif1V+j/2r
	 Bg0j1qyIXacC+SY6ZrsBRk80ukBwMwHBCeLOtziV4qaeazDsEwytaBl+urqF69+6chyZS
	 cB/lQelQYKbm0AQFiULPkcfVW4VXKSLSgNQu4DSffgjszDzNY+JBp7s1uE/T59Xf3bv6/
	 U/z0twF0uBjLle25y90TTrC6xTNjUdjHCEZv/lSx3yE9m8+eTGDO34V2/rAH2FxXB/40r
	 Y6CD17Td+vyPZBjjdh5KOnal5QmhRh0usBnZ4FAtNLbkBwmRiTooZPWTedCaQwAV6Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SE4T4GkW;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6999606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 14:25:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6999606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SE4T4GkW
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38af265f23cso13853802eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:25:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798554355; x=1799159155; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zy75J6Iyp2RgFMufrs5xoQSw1Hq+bCqmeMviwaHFejA=;
        b=SE4T4GkWJT7fuHc7yFjUv6nxi33N2b0IYU2XDmwj9mR8YUeFSfl2uvoC3LKsfrc1kY
         UgJ0tBf1WIW5zL93vXIo9nKznJgimvhl72+3KKfRYGUuTI4aMe2TYZFyHrabxr/dJ4jK
         ceGnq5R02bLCWAfV8z6eKWwhC0iTsW3jOndCeVog088sRQqgUB/Pz2TSgy8Q7BQdpUM8
         5SaDJzyKyQUnGadExy4Lwvt3jiuANSrckV/VLrhpBpWmddJ8d3NmXmlwYHTSrw7uAk1d
         dPyJ95qIF4ZgqURwDP8uhQviEVj6Y6IfzDPIXaz68dBVGCrKGbqsCuA5KryJUD9btD96
         tzgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798554355; x=1799159155;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zy75J6Iyp2RgFMufrs5xoQSw1Hq+bCqmeMviwaHFejA=;
        b=dKKqoAi1cYFuQ09ckQe6k0m5nLoWzy/IYEr7MD4h/ExMP5R3lTGlLzbzxJqjh/nyDZ
         dwDx2vXCFZ1qTMqcDGe+F3Lg4H9rq9frkvNHZZirmxbUNeZuvKEoht2KS0tyxuRahlQB
         ZutF6Vxzc5WPK7qmPyNeb+SF2uHcaguuHipu7L+5belPaJ+Kzj2nFlR+jjh6/u1nr/ad
         /e0bjbpwFmhB7U/1+elCXF4N3kyQfzXJjROadoCeJJALKnlTGDIMAX75V7lI59kNK1fn
         ALTouE3vT/Mh6aa/Fztu4smZqyw4LzFK9FQK9e6IKTQMjhXjKqPf5ko5BfWTM/f/DznQ
         7qoA==
X-Forwarded-Encrypted: i=1; AL+hErFFuNt7c/jl1q1/xHwkz7Uo6BsQiC9GXAmnkvf+GW9KZ83g2eQW5ohuIwXQk2Ph5UJOhYZliYd3OQrWO4k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcYeiCvu8NpvmflZi0dAN/9PNg8AGek/hmK1o5wapXa9vZbiCs
	x02lhqd5TQhlZaGbb8vqqRthvNXOjd9kp6KW4ftbU1DVVHzTqug+asHe
X-Gm-Gg: AZFdTZfgPA+v6msx7xWloBC/EPwKvJnBccM5+J4NhAm5a7KnaDVV3yx9WP1V4XQCX4J
	14C2gpu5m8jwWS3Giu8+v2d2nvBAf8MuSqn8ZIhmHB8tqDKi6w+mBLbyQIxA95nsn7wcNJLTTxd
	QgeSibhQHFhhIKdqdRCVpaxDtQZZNyYzmUhNxOdd7QdtzrZD3JTOOQpvKflTCaWQbPy31MX4Q3y
	sZApmXhtxurEwPzC7QOYWLkJDF0xs2scYiCcL5k1FgDLyRYWPN5goYhQvjkBXTDPRzP33EBiotm
	Hj+3GW709i5wj3+2pdH0Gvuf0svTjQUnYZkAYkBLMmrkkrrwMqHUA3p6dBbqf2pO11yUccZA5gN
	f4gyXoR6/H21XfVuBPT6MHFK+2nxS7Rg35QxscFGapdpnatQZifQF5wtb1oXmSQyfE7H7BKM+X0
	ZY0ufloRE5n3ju+gJQj5FF50h7nFAzLSSYMsH9rka/JAHobH+qTXbYxYxPjawc/p8iuIrA9tjNb
	bH7UDD1sVvhgpl7OjOPotJ5pGw/JvIJJByTqHliFrM18DIHTrOtFoEWbiMWYh8sv42QSfSzaKfh
	68uAEe1CbAVvwZwwy80CwgMN0KZF4ludGikBkJR9jQEZrVx/RjQFnhiOSIQ=
X-Received: by 2002:a05:7300:434b:b0:387:717a:9086 with SMTP id 5a478bee46e88-38b277ec23emr32952163eec.21.1798554354864;
        Tue, 29 Dec 2026 06:25:54 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm74172698eec.0.2026.12.29.06.25.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:25:54 -0800 (PST)
From: Mathesh Velayudan <123v.mathesh@gmail.com>
To: mchehab@kernel.org,
	sakari.ailus@linux.intel.com,
	dan.scally@ideasonboard.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: git@apitzsch.eu,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mathesh Velayudan <123v.mathesh@gmail.com>
Subject: [PATCH v2 2/4] media: i2c: dw9719: Add support for DW9800W
Date: Tue, 29 Dec 2026 19:55:26 +0530
Message-ID: <20261229142530.553993-2-123v.mathesh@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229142530.553993-1-123v.mathesh@gmail.com>
References: <20261229091725.345469-1-123v.mathesh@gmail.com>
 <20261229142530.553993-1-123v.mathesh@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add support for the Dongwoon DW9800W VCM driver to dw9719. It is
register-compatible with the DW9800K (same CONTROL, VCM_CURRENT, MODE
and VCM_FREQ layout; no INFO register) and uses a default VCM switching
frequency of 0x60.

Mask dongwoon,sac-mode to the 2-bit field width for DW9800K and DW9800W
so out-of-range devicetree values cannot overflow the MODE register.

Tested on the 10or G (Qualcomm MSM8953).

Signed-off-by: Mathesh Velayudan <123v.mathesh@gmail.com>
---
 drivers/media/i2c/dw9719.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/media/i2c/dw9719.c b/drivers/media/i2c/dw9719.c
index 5d5da0439dba..740802720ddb 100644
--- a/drivers/media/i2c/dw9719.c
+++ b/drivers/media/i2c/dw9719.c
@@ -70,8 +70,16 @@
 
 #define DW9800K_DEFAULT_SAC		1
 #define DW9800K_MODE_SAC_SHIFT		6
+#define DW9800K_MODE_SAC_MASK		0x3
 #define DW9800K_DEFAULT_VCM_FREQ		0x10
 
+/*
+ * The DW9800W is register-compatible with the DW9800K (same CONTROL,
+ * VCM_CURRENT, MODE and VCM_FREQ layout; no INFO register) and differs
+ * in its default VCM switching frequency.
+ */
+#define DW9800W_DEFAULT_VCM_FREQ		0x60
+
 #define to_dw9719_device(x) container_of(x, struct dw9719_device, sd)
 
 enum dw9719_model {
@@ -79,6 +87,7 @@ enum dw9719_model {
 	DW9719,
 	DW9761,
 	DW9800K,
+	DW9800W,
 };
 
 struct dw9719_device {
@@ -144,6 +153,10 @@ static int dw9719_power_up(struct dw9719_device *dw9719, bool detect)
 			dw9719->sac_mode = DW9800K_DEFAULT_SAC;
 			dw9719->vcm_freq = DW9800K_DEFAULT_VCM_FREQ;
 			goto props;
+		case DW9800W:
+			dw9719->sac_mode = DW9800K_DEFAULT_SAC;
+			dw9719->vcm_freq = DW9800W_DEFAULT_VCM_FREQ;
+			goto props;
 		default:
 			break;
 		}
@@ -189,6 +202,8 @@ static int dw9719_power_up(struct dw9719_device *dw9719, bool detect)
 
 	switch (dw9719->model) {
 	case DW9800K:
+	case DW9800W:
+		dw9719->sac_mode &= DW9800K_MODE_SAC_MASK;
 		cci_write(dw9719->regmap, DW9719_CONTROL, DW9719_ENABLE_RINGING, &ret);
 		cci_write(dw9719->regmap, DW9719_MODE,
 			  dw9719->sac_mode << DW9800K_MODE_SAC_SHIFT, &ret);
@@ -444,6 +459,7 @@ static const struct i2c_device_id dw9719_id_table[] = {
 	{ .name = "dw9719", .driver_data = (kernel_ulong_t)DW9719 },
 	{ .name = "dw9761", .driver_data = (kernel_ulong_t)DW9761 },
 	{ .name = "dw9800k", .driver_data = (kernel_ulong_t)DW9800K },
+	{ .name = "dw9800w", .driver_data = (kernel_ulong_t)DW9800W },
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, dw9719_id_table);
@@ -453,6 +469,7 @@ static const struct of_device_id dw9719_of_table[] = {
 	{ .compatible = "dongwoon,dw9719", .data = (const void *)DW9719 },
 	{ .compatible = "dongwoon,dw9761", .data = (const void *)DW9761 },
 	{ .compatible = "dongwoon,dw9800k", .data = (const void *)DW9800K },
+	{ .compatible = "dongwoon,dw9800w", .data = (const void *)DW9800W },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, dw9719_of_table);
-- 
2.56.1

