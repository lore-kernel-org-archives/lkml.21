Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969268;
	b=ldH502YK1GNR47A6bwLfkcHRleuTVjagSWsA3sooL0JJ3NpZCjSUxwgv2tZlz4V3Ol6i
	 hAzKtolCfiHuqs8JT7icrmwPaW0DtIZFTozZn7/CuAC1zu6KA9cUgEg4obrz/bTth26ft
	 QILfS7LeSRZaO5nDgBTtS29/mfIn6Qu2WA26G2i652b/natYfhX4BMbhtwaBxasX88Vou
	 5GRjWbhW1VqR4yGnTrMpEbIxKsy8VOWEVkCnWK7X61PrUom5A72t39In2uf15WRXhf4sg
	 5dS29TtK5NgQq7Rs6NH2NFge2qoju86zpTiBb+Zi9ReQ407OoSBPpWQ0CnC3sX799WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CtPurh9nP5v6J/PdC9q4yr2Kpc3EGfiQcCFQ/T/qOS0=;
	b=YawqTNg5nkRwfMAsAd5904G4X/0Ph0blhtcdVdcp20ewItAI99g9JqCg92xAJCKD+xZr
	 GnfJJRh83jRHiXksYkDkklCW/h8OTny2Bo3RTpgMote1YJ5j4Nvr63sI+jki3Wxxfmjdr
	 nbTquyOz6dqwCnYXhWRTG9MnHN1JfuBN2B1gyjrnkobTPIK1Qc+2fjGS+FDg6L/bmsqO2
	 Fsw8PEfpymTZ72rZ+aC/obq8SkbEvbtORsCMMsLKs5RNXB7IfnNmgLOQROmFMwNkon5nq
	 WxdXr6l65LrohkIAvyMNb92iXTLAKXIwJmAdQyoMQcUVnh7+ypG+nEPTnRw1yq49y9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EMgDoybe;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B144606A33E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B144606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EMgDoybe
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0414c1062so2039115ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:07:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796969268; x=1797574068; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CtPurh9nP5v6J/PdC9q4yr2Kpc3EGfiQcCFQ/T/qOS0=;
        b=EMgDoybehySc4Uvz43CbMPMNyYq+vrrNenhDcEwRSC6Ptsa0gvC//d9Ky8IaNizO4m
         j0XgWRXU81pd15l7gHsfe4uG0s62N+j645+9pQoXJH8gM8cBW/5RkDY29kIRWI8El6D2
         QDIN7uWkXqAA7bM2unl8QDP3+X00yiehBO/bTGyu1m/bYaTg7dJL+9+B9uZLcwbems7S
         At9uOb8fg7g0CNRddrPuEnBa+tqvB2iG2kGXUGQOA9m5yk/xqz63ALnwGb4TXUl4kmoc
         V6YSkjwu+nSWLR6lfy9FtLxcnmx6pwx0JDBNfqQEnZTk3VoHUWLjKr+jbahJT3jkmUfz
         hvyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969268; x=1797574068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CtPurh9nP5v6J/PdC9q4yr2Kpc3EGfiQcCFQ/T/qOS0=;
        b=a+Ja8kMYtlE5O6Ys6c1AteARyw6JPukqn/0lEobxFs0NT31lFHgR30ceyfGh65o18F
         GiB1u6c4MTXlTxWCRTCre+A/aLp+WcaVETy4mY3JkTSyUgmWozXOo08k1nwvSXaZ9VcX
         58Iy9LWjUDJnC+oQ+HnzffAM0fZVzwrFceRMaTCHpe6wK7QaqCiAY8alVsuCEFzgjlRE
         RkLKPlM1EmzNitHND87EZmKY1EFEVG9WOU44F73daFK2Kr8CGsoTpKcCerCcT6lBXNrM
         p/3vl7bCLygfCCk2DdSIOgOgsty5zQ2wpgqoICs8lvQUwvNP4mxgERcv7qnhizuo0zwZ
         tiRA==
X-Forwarded-Encrypted: i=1; AL+hErH3HHGCEqudbeH0/ZXBOE7qr5PscSAaukIIbsdQwzTXIDqY4Er43ig2ynMlHOusa79GYmNM1jCThXp9KKE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAjBVIb2LDbzRFWzxeDN691sVK2ddtm8opZYMM2AvxByrIkkp/
	avv8RNx/1RWMbViTiHtP9i35dz/TlnTOf3FGqq1hXYPEJbvsunBc4AlU
X-Gm-Gg: AZFdTZei8Pp0n+cheuHSvXNngBbSb0hXCYfoqlObC4P1BXMId8d4/XA/687twfZxYrW
	MLT97AZz3towcaDUxB5d2XH8qyenA4JteL9CA+AF3KjtTdRan9tcK9u7QNQHMbNIo08zvtcIdpx
	5JvMN0Y9H9ZSRLEs8+V/YC+yZcxOl4Xn/QEpHtiPq4P6k7InsFkcUKxtYv3OSIDOqA1HhyPpj+N
	MbzXYnXR7b8mEVNNDfG0n42hyiuUA+CEgE3LqU690ER8aWPl6rAcUOsLNvc/8KzTNhxxgotumfO
	AtN4gDr7nh+sT4nEV3VJgKPX1N+okqehf+eUiTSjWzlSYImqfvf9nq1EWjYSCNrfp7tGGQiV51+
	ArBBEsfnNtZRpBcyWBDMLRGa/sKz8FOVEtvBB0J6/qMqO17va/SsG+r4gka/Cr4HUUxt2/aRbRh
	NiZocje0sdyhed9zpA5Bov9OP4SHuk42i4SSOSLnY2izdj0O77oqMSXyOqr2MmoPDElh56X/2Fn
	QY4yXodvMMYx15ogUluhTzAV6BzE8H8Lmsci1dK8ClFH1t5/C6j/YsqPV63p8kekSKKRgLCBJWJ
	N1Tcir3t/osTyezL6ks60PCknWVUFP7Tt4ZKmv+7wa+3zfVfsBwy62ZSfvBTSLbwdoaONujkeEU
	dHRmLKFyHn8zQML6399hMAfM=
X-Received: by 2002:a17:903:3c63:b0:2ef:f61c:f72 with SMTP id d9443c01a7336-2f47bc7f622mr15109615ad.72.1796969267736;
        Thu, 10 Dec 2026 22:07:47 -0800 (PST)
Received: from debian.ari ([47.30.31.111])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d976640sm8705945ad.18.2026.12.10.22.07.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:07:47 -0800 (PST)
From: Archit Anant <architanant5@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	andy@kernel.org,
	nuno.sa@analog.com,
	u.kleine-koenig@baylibre.com,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	joshua.crofts1@gmail.com,
	Archit Anant <architanant5@gmail.com>
Subject: [PATCH v7 03/11] iio: adc: ti-ads1015: use local device pointer in probe
Date: Fri, 11 Dec 2026 11:37:07 +0530
Message-Id: <20261211060715.22557-4-architanant5@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261211060715.22557-1-architanant5@gmail.com>
References: <20261211060715.22557-1-architanant5@gmail.com>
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

Introduce a local device pointer 'dev' in ads1015_probe()
to avoid accessing &client->dev repeatedly.

Signed-off-by: Archit Anant <architanant5@gmail.com>
---
 drivers/iio/adc/ti-ads1015.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/drivers/iio/adc/ti-ads1015.c b/drivers/iio/adc/ti-ads1015.c
index 3c2f27f41093c..af3ba6b75c410 100644
--- a/drivers/iio/adc/ti-ads1015.c
+++ b/drivers/iio/adc/ti-ads1015.c
@@ -966,6 +966,7 @@ static void ads1015_power_down(void *p)
 static int ads1015_probe(struct i2c_client *client)
 {
 	const struct ads1015_chip_data *chip;
+	struct device *dev = &client->dev;
 	struct iio_dev *indio_dev;
 	struct ads1015_data *data;
 	int ret;
@@ -975,7 +976,7 @@ static int ads1015_probe(struct i2c_client *client)
 	if (!chip)
 		return dev_err_probe(&client->dev, -EINVAL, "Unknown chip\n");
 
-	indio_dev = devm_iio_device_alloc(&client->dev, sizeof(*data));
+	indio_dev = devm_iio_device_alloc(dev, sizeof(*data));
 	if (!indio_dev)
 		return -ENOMEM;
 
@@ -1022,7 +1023,7 @@ static int ads1015_probe(struct i2c_client *client)
 		return PTR_ERR(data->regmap);
 	}
 
-	ret = devm_iio_triggered_buffer_setup(&client->dev, indio_dev, NULL,
+	ret = devm_iio_triggered_buffer_setup(dev, indio_dev, NULL,
 					      ads1015_trigger_handler,
 					      &ads1015_buffer_setup_ops);
 	if (ret < 0) {
@@ -1058,7 +1059,7 @@ static int ads1015_probe(struct i2c_client *client)
 		if (ret)
 			return ret;
 
-		ret = devm_request_threaded_irq(&client->dev, client->irq,
+		ret = devm_request_threaded_irq(dev, client->irq,
 						NULL, ads1015_event_handler,
 						irq_trig | IRQF_ONESHOT,
 						client->name, indio_dev);
@@ -1070,22 +1071,22 @@ static int ads1015_probe(struct i2c_client *client)
 	if (ret)
 		return ret;
 
-	ret = devm_add_action_or_reset(&client->dev, ads1015_power_down, data);
+	ret = devm_add_action_or_reset(dev, ads1015_power_down, data);
 	if (ret)
 		return ret;
 
 	data->conv_invalid = true;
 
-	ret = pm_runtime_set_active(&client->dev);
+	ret = pm_runtime_set_active(dev);
 	if (ret)
 		return ret;
-	pm_runtime_set_autosuspend_delay(&client->dev, ADS1015_SLEEP_DELAY_MS);
-	pm_runtime_use_autosuspend(&client->dev);
-	ret = devm_pm_runtime_enable(&client->dev);
+	pm_runtime_set_autosuspend_delay(dev, ADS1015_SLEEP_DELAY_MS);
+	pm_runtime_use_autosuspend(dev);
+	ret = devm_pm_runtime_enable(dev);
 	if (ret)
 		return ret;
 
-	return devm_iio_device_register(&client->dev, indio_dev);
+	return devm_iio_device_register(dev, indio_dev);
 }
 
 static int ads1015_runtime_suspend(struct device *dev)
-- 
2.39.5

