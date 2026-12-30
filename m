Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619107;
	b=erv1L1k38+2FzC7WUTr88y8zb+ZeihGmTUB0R8W6e4Q2A44oFZW8yJGRUGsTHMav7UHo
	 msntdy8dMKbtkw1HlpIF00kmWM5AvJlGTphHzK5fx7fvVlFtCskho4GnZ+AXJOrPhUT61
	 snn7AmL3MTpOtJ6jTMfN/yQVG3qKFYra33ylDiQQxkZBdy7iEI3BERDW16JS/O/eNFPI5
	 dbuQc/uKDGv2l5TNKISiUzbw2gazb8Mhq/8vg0CXZP7aaWgV0ruiq3q/DOIv+HDHfbnA6
	 3in/y821oVxBXiLHkmJjHhbz2rrtmRJEzSKk8FxjHSrIA54wrIbNhfppf3eHkL+4AIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Yoosd5XRKcnNUKvyH50QjLQ+DTO+3XtY+CH9Iy+lrAw=;
	b=YY2eDkCgXEXlYSYmXn3qNfWIOd7ZNifjk6GrItaTMc/labJBHjyRBCjQMBPUKFbFF1z7
	 5Hk6rCC7GQRa2klGciEmYFjH9ssYQeBxMVOQXy5GEN8QdcnGdq7M9ZRbaX3RsyyGwOmsj
	 +EijLqiGfdQ+r/2W7C4/oOgOTwsiGI7oUo9ID9ezUZmP7V0XzBS7eombOPRki0sO7tuB1
	 17ht7plMOBMdc/3YaWZb5EOElHVWbkpPpZiCNVYCRScnjOXEK1ycgo2rC4yK/OI9ng8GG
	 Iibfn4/bVTbPcoiaWkl0Z1b3I0wPONREtXaUw6iHJAGckfE1vF8QMR29nUveDB73iAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u4PNmdr7;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9525606A68A
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9525606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u4PNmdr7
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f712c0186cso40755195ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619106; x=1799223906; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yoosd5XRKcnNUKvyH50QjLQ+DTO+3XtY+CH9Iy+lrAw=;
        b=u4PNmdr7R0h6A/y0T3S5+Z12ibBGClG4QzOJfOynrePGqidaUq7itX0QC1OPKkQ5/9
         25HuAk4z5JtIAzVca+Cv8BCACcySzLyd6InBuBkfh0Jv2JL7UBcQkMMciZZvLhCP4uZE
         SRrnvQJb/5KUICCAHNuTzH/8YpDEMizt+Ja1pjPEBPAfYpKl6Y1hBkzYRv8UEy/TMV/1
         Hb5Vj6s1DnsKr0u/tH8YjKAhPzD7I28ZTQVmIMh35nJt1bpNWmEqWy0ArSHMDTKnUmDc
         7SZlH7XSgBaT7Tbh837Xw/jme13Iq/8REDo9k7a875gJhyS4P/+MumxTAuLi0xAze8wa
         AaDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619106; x=1799223906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yoosd5XRKcnNUKvyH50QjLQ+DTO+3XtY+CH9Iy+lrAw=;
        b=ocflJK7opVMddYvRnU0U1lCZXNBWRqgFmKCAUrOc2jibzlWGLqhueVg8lQ1QHAycyJ
         FcNsTvCNL/s8hyvS4cdLj/wYHfhUV3gd3xn023vnreffDrI2IcSwPnQDxna9zO3bjwI+
         KwRXrBFnf0qveC8rR5YsNc8ZXZPUOvPI6lqPtsTkSZCACelLJqOGC6OO+kY26tIviBKk
         DWkXNY2G9rFIEITGh34n+4ak6QQQdv24eJJLcFwW2P0Yr0ByqwCitQi6ApPnmnzuhdnl
         Yxt/aFr1e6zUkh0u3ntnomce0qz7d7wAJgVeeFRJy5ygI8M4mrboFZ9mBKa71WHz8Eu6
         byfA==
X-Forwarded-Encrypted: i=1; AL+hErFCxND3TSDPEsTgYWgL5zJOAfKfbwM1YC9rdMNMzLjK7V31OP4xB27Kr5rmAZyJsQjixKB787lXNk1wu3k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvGJezqXIgvgf/JczQQVB/+EcWJbosdLDLyYJ8Koc00fAh2PNz
	ZO6pD1VBPytTukzJLPWXq8RaqKbxEnDiq0YT8oZ8mcHOcYjJd+QtX+yf
X-Gm-Gg: AZFdTZcKcmqBa0ovd2fi914lcwwM72WLJtIjURJVBa3Jvv9GPd2oa11w4OQZMl0u0Wg
	G3rkadU/6T+ac4GVTm6sJ5hKm/IitPQ953sM96t5bS8ck7SRbuCtZ1Br8fqZKqcMCQ8AlVXzJAC
	1qiIJf1q/Uk0SSO7/CZ2vJkCBMtRs7FLri9PJNsUoQYS4bzBMzRAhCwMPk7F3hU6ooil1+D38nl
	6l8lZUjVu2KqcVjnXEek5N+VcMvs8mVdxWbHVqFkl4j73OZjyPGC3Uu1PqVMWi287Ssi11ZM6Fa
	p9j37q0C1TV+1zsYuBlM4F+tmlvbjREnV+OEgYt52FerjjzUvfgtjeFkHR3rutklP/CgX1KYvYK
	4CiRPeyDFFLRLKzPhP11tvUyrI+jAisiJTyQfwficcsSkIj0slm4p5HwTMA4V7erHIA3lk3YdEC
	oi4q7gnEvsUUnEERzspGDq6wsXjz4qqmIHD63JHcNAVOq21WBROjQSZiBZeVcmW38xpRQMvzOk5
	W+xkVp+8Uto0/DfPk/4JI6dszdDSM/DN9LQjdVWn8IUZv4kZEPmt0oOYAq1tSYZsmOF7MyHtE73
	uWmVf0MLQnavm5BE+H0zPmkv4+oA9lGUNUv6Hkk0gRH3VBybEfAHvm3ihd8Z1xf/1f00mUP+65G
	VyX/C+MjeQN9lSEX8M2RRqw==
X-Received: by 2002:a17:902:e5c3:b0:2f7:3c06:465e with SMTP id d9443c01a7336-2f7722eac7amr203251775ad.44.1798619105946;
        Wed, 30 Dec 2026 00:25:05 -0800 (PST)
Received: from arch.localdomain ([152.175.35.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm213826705ad.28.2026.12.30.00.25.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:25:05 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 10/12] iio: gyro: bmg160: move trigger setup into a helper
Date: Wed, 30 Dec 2026 16:23:31 +0800
Message-ID: <20261230082334.1664618-11-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
References: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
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

The trigger allocation and registration are currently inlined in
bmg160_core_probe(), while the interrupt setup code is about to grow
with trigger type parsing, interrupt pin selection and output mode
configuration.  Move the trigger setup into a dedicated helper to keep
bmg160_core_probe() focused on device initialization.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/iio/gyro/bmg160_core.c | 91 ++++++++++++++++++++--------------
 1 file changed, 54 insertions(+), 37 deletions(-)

diff --git a/drivers/iio/gyro/bmg160_core.c b/drivers/iio/gyro/bmg160_core.c
index 4246042606a8..cb2c9393aa46 100644
--- a/drivers/iio/gyro/bmg160_core.c
+++ b/drivers/iio/gyro/bmg160_core.c
@@ -104,7 +104,6 @@ struct bmg160_data {
 	int slope_thres;
 	bool dready_trigger_on;
 	bool motion_trigger_on;
-	int irq;
 };
 
 enum bmg160_axis {
@@ -1059,6 +1058,57 @@ static const struct iio_buffer_setup_ops bmg160_buffer_setup_ops = {
 	.postdisable = bmg160_buffer_postdisable,
 };
 
+static int bmg160_trigger_probe(struct bmg160_data *data, int irq)
+{
+	struct device *dev = regmap_get_device(data->regmap);
+	struct iio_dev *indio_dev = dev_get_drvdata(dev);
+	int ret;
+
+	ret = devm_request_threaded_irq(dev, irq,
+					bmg160_data_rdy_trig_poll,
+					bmg160_event_handler,
+					IRQF_TRIGGER_RISING,
+					"bmg160_event",
+					indio_dev);
+	if (ret)
+		return ret;
+
+	data->dready_trig = devm_iio_trigger_alloc(dev,
+						   "%s-dev%d",
+						   indio_dev->name,
+						   iio_device_id(indio_dev));
+	if (!data->dready_trig)
+		return -ENOMEM;
+
+	data->motion_trig = devm_iio_trigger_alloc(dev,
+						   "%s-any-motion-dev%d",
+						   indio_dev->name,
+						   iio_device_id(indio_dev));
+	if (!data->motion_trig) {
+		data->dready_trig = NULL;
+		return -ENOMEM;
+	}
+
+	data->dready_trig->ops = &bmg160_trigger_ops;
+	iio_trigger_set_drvdata(data->dready_trig, indio_dev);
+	ret = iio_trigger_register(data->dready_trig);
+	if (ret) {
+		data->dready_trig = NULL;
+		data->motion_trig = NULL;
+		return ret;
+	}
+
+	data->motion_trig->ops = &bmg160_trigger_ops;
+	iio_trigger_set_drvdata(data->motion_trig, indio_dev);
+	ret = iio_trigger_register(data->motion_trig);
+	if (ret) {
+		data->motion_trig = NULL;
+		return ret;
+	}
+
+	return 0;
+}
+
 int bmg160_core_probe(struct device *dev, struct regmap *regmap, int irq,
 		      const char *name)
 {
@@ -1073,7 +1123,6 @@ int bmg160_core_probe(struct device *dev, struct regmap *regmap, int irq,
 
 	data = iio_priv(indio_dev);
 	dev_set_drvdata(dev, indio_dev);
-	data->irq = irq;
 	data->regmap = regmap;
 
 	ret = devm_regulator_bulk_get_enable(dev, ARRAY_SIZE(regulators),
@@ -1098,42 +1147,10 @@ int bmg160_core_probe(struct device *dev, struct regmap *regmap, int irq,
 	indio_dev->modes = INDIO_DIRECT_MODE;
 	indio_dev->info = &bmg160_info;
 
-	if (data->irq > 0) {
-		ret = devm_request_threaded_irq(dev,
-						data->irq,
-						bmg160_data_rdy_trig_poll,
-						bmg160_event_handler,
-						IRQF_TRIGGER_RISING,
-						"bmg160_event",
-						indio_dev);
-		if (ret)
-			return ret;
-
-		data->dready_trig = devm_iio_trigger_alloc(dev,
-							   "%s-dev%d",
-							   indio_dev->name,
-							   iio_device_id(indio_dev));
-		if (!data->dready_trig)
-			return -ENOMEM;
-
-		data->motion_trig = devm_iio_trigger_alloc(dev,
-							  "%s-any-motion-dev%d",
-							  indio_dev->name,
-							  iio_device_id(indio_dev));
-		if (!data->motion_trig)
-			return -ENOMEM;
-
-		data->dready_trig->ops = &bmg160_trigger_ops;
-		iio_trigger_set_drvdata(data->dready_trig, indio_dev);
-		ret = iio_trigger_register(data->dready_trig);
-		if (ret)
-			return ret;
-
-		data->motion_trig->ops = &bmg160_trigger_ops;
-		iio_trigger_set_drvdata(data->motion_trig, indio_dev);
-		ret = iio_trigger_register(data->motion_trig);
+	if (irq > 0) {
+		ret = bmg160_trigger_probe(data, irq);
 		if (ret) {
-			data->motion_trig = NULL;
+			dev_err(dev, "Error probing trigger\n");
 			goto err_trigger_unregister;
 		}
 	}
-- 
2.56.1

