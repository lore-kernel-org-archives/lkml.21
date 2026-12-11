Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969302;
	b=tPqsGMHZj/3yX2rDdD7X6okDnRuIZfr4OYGYQzbXy6mWRvXZq1ii80P0TthT7hPjlbzS
	 xVjw6vaZGJgwUzAM0xflydz/y35Fv3dVoStU6DZ4fgzZBkNdVPvH7p0gDPU+9o08bwtkp
	 bXgiUrZNoCSiY+Mq48IaycN/udJKRt6SiiBStqobj41QmSTOckE7u9JNv12I3ropROwT+
	 vFRXQpoU90Y5CMxh7nVGZc0wogwd87SOy7eXW3xnvaBwGsgHacpZMRCCFqnloGkfAcxQh
	 +2TT50sNdtJ5n5JrhIwLjhl6ND4eJ+YVjgAW5Yn+6FhEfOQ8LAvmNos1ccfz+dFJlyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BphrqPYAjP+ul3iQ/a50MEu3UlabiW0TgjXyosHw7L8=;
	b=mmV2ygf2cDpfbRhn8vskq07pGJ3kyRTjMTTnx39rrdH5IcJivE27RR8xfxAViVhYxBEX
	 sBtf3ye0SkcwMbu3jvLYjH9YVPCE9cN/oE9EY45/w2JFhRnppT25MXmju6/RtCUTpZT2l
	 EufMBXVpd/Om/oze/ISluOStAW2y1MzGMM+cU1fDve4mz3XxYf5ar6jRZrAkhJBc5a90x
	 vY2GvCYvuSVr/g+m7QCqeBfWsO1IhvXv2pK31W3IcTsYV6vd2rugxHlP1mYqFs2x5zJU9
	 iESbAtixxUoHZWaNn7OLqXRg4bulwUhLhiYYV7tL3xfN6Ah3uqapd/+J3dyVORYBNCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZ3stSLK;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42962606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:08:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42962606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZ3stSLK
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f037bc348dso4268575ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:08:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796969301; x=1797574101; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BphrqPYAjP+ul3iQ/a50MEu3UlabiW0TgjXyosHw7L8=;
        b=FZ3stSLK6rFcsfigRGZXE0gWU5sXehs1eDM7L5aHlrNk5sPE57Uc+Cj5qtuzQvjsUR
         aacX+W9ZdSYRaF8dzXLC+Ml673FNUESz5oj8Ti1oGYMGvyPCp04I8Xi1YiK9bLYa6lxJ
         M8h3HObGk8EdpR/XrtMp6Q+FtSgyH5Nq5wFVWMJuF7C+mEtaNblv43RMkdOvmRTcfHnp
         m1SI3sYz9mRZvZHGLNcp2el8bq1RN3i+64wXV6WIPA6b/jnjp39mNyp350qisyOL2m8p
         mxqa50N1M7G9sX0zfrnIP8Vhqt6w7n+qck55ySf3gBUeFvPJp3D2CYSJG5Hswub3VSnK
         00OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969301; x=1797574101;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BphrqPYAjP+ul3iQ/a50MEu3UlabiW0TgjXyosHw7L8=;
        b=qshPveSheX6SiYEaIrY2259r+fXAYk9NtEP7sVqMEfEAade4cKomxMIeQbC204qu5n
         Rr0EXP/dq0wEQWWT5D1VViUlZl/mOOAEuppbCrAMfGQZTJ5e6byVqxR3IHOrgVHR6SVi
         /OBZGIw0e8jICwjoXOqhpqzRKxcku6hPyDo5l6UxcEQo7PcB8QL0b1AicbOXQv0D2SYY
         AQv2fTu9sHpH48rndGA9wlImiabqrc3ErKNSfjZNj121H0+nEF1tR83TnkHBBpOtRo8I
         OIYXdIqKJnCwtTTt3NETQ8nRarojfh7bbUVo/CZbM1wQMrRYAMNkyb2EUHN5Nu0Go0pO
         iA+A==
X-Forwarded-Encrypted: i=1; AL+hErFBqakJ73mPPCk5q1SAG70bCvUKrZ2BLASVtI8Ly93WkocOOUzsGrGByQ/6XCNeNh4PE/LrwSlPlOSUimw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkFXCjA8WnBijWrTZd139wIKfbQSeOVb3eiJCsb5kcS8ftuhMM
	L7Dn1Jr0o+b+lxWRfXPuE45OtYC7REzm5yAEkVn9bL+QJkeN1oWdw00u
X-Gm-Gg: AZFdTZdLYau1iFNr0CEjibVqpxaXLXWuOLNTq0HvHdA/GVc9sY+7qV6NgKoI7qFogm6
	aVR52TtPKZP5RYqaczE/NwTq/OJuBLQnzij9xuK6lWpMkGPKyR2pBShHRNy1lOCKAdRMDtcASPl
	BLat1O0OoP1qwqLMYuQEjLc1tsk9MSXalniug99FXO1XaJ2QcFUUhyNiKkFzdaBY4mdQWsVMYOT
	VO9jxTWLjE3WAZG7O/CR0uq06zbQfbDgtur+syCZRI11p1tKCr/Wu4OrEa1Cb0IfgaiNj27WrbD
	S4MaT5OcfJ+MvbKl6MDCT8Qx98CP0bNofSrGVkJIIFb90z6oyhtGPKYtx+kXWn95THakZI6l/pQ
	M0DMYEfIPP/HPwnl4QI08D9NhlleMNggbAwrVb7VSF/iO9NlNp2oxHVS+YbHmkGcbxVTZfArt0y
	7NHiUdhL/VTRFlzC47SJqOvr9w5s59SMASTKM9M5LNSFxbaFCOU9vbV8fd1eXQcfUCyjQAZWUaK
	wF4bRaiOJaNgKaFqHiRvfBpZa4ajKzn73B/Fh2/EOoEB6k3OxxY+NUQCJ34vkwT0fR2c73ebrHn
	PXItns43hUliNfcLVy5BuM9cTdZhjfL3KzvrY7T0xkAH7ufXiaXvTcbgeq1wa0UxWoYhoxAYqIN
	BGA==
X-Received: by 2002:a17:903:160c:b0:2f0:4200:7bae with SMTP id d9443c01a7336-2f47b595177mr15596165ad.7.1796969301433;
        Thu, 10 Dec 2026 22:08:21 -0800 (PST)
Received: from debian.ari ([47.30.31.111])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d976640sm8705945ad.18.2026.12.10.22.08.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:08:21 -0800 (PST)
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
Subject: [PATCH v7 10/11] iio: adc: ti-ads1015: inline ads1015_set_conv_mode()
Date: Fri, 11 Dec 2026 11:37:14 +0530
Message-Id: <20261211060715.22557-11-architanant5@gmail.com>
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

The ads1015_set_conv_mode() helper function is a single-line wrapper
around regmap_update_bits().

Since the function is simple and only called during initialization and
power management state transitions, the wrapper is unnecessary. Remove
it and inline the regmap_update_bits() logic directly at the call sites
to improve code readability and traceabilty.

Where applicable, introduce a local 'map' pointer to keep the
inlined function calls concise.

Suggested-by: Jonathan Cameron <jic23@kernel.org>
Signed-off-by: Archit Anant <architanant5@gmail.com>
---
 drivers/iio/adc/ti-ads1015.c | 39 +++++++++++++++++++-----------------
 1 file changed, 21 insertions(+), 18 deletions(-)

diff --git a/drivers/iio/adc/ti-ads1015.c b/drivers/iio/adc/ti-ads1015.c
index ba5593887a445..fd9897d81da10 100644
--- a/drivers/iio/adc/ti-ads1015.c
+++ b/drivers/iio/adc/ti-ads1015.c
@@ -929,21 +929,16 @@ static void ads1015_get_channels_config(struct i2c_client *client)
 	}
 }
 
-static int ads1015_set_conv_mode(struct ads1015_data *data, int mode)
-{
-	return regmap_update_bits(data->regmap, ADS1015_CFG_REG,
-				  ADS1015_CFG_MOD_MASK,
-				  mode << ADS1015_CFG_MOD_SHIFT);
-}
-
 static void ads1015_power_down(void *p)
 {
 	struct ads1015_data *data = p;
+	struct regmap *map = data->regmap;
 	int ret;
 
-	ret = ads1015_set_conv_mode(data, ADS1015_SINGLESHOT);
+	ret = regmap_update_bits(map, ADS1015_CFG_REG, ADS1015_CFG_MOD_MASK,
+				 ADS1015_SINGLESHOT << ADS1015_CFG_MOD_SHIFT);
 	if (ret)
-		dev_warn(regmap_get_device(data->regmap),
+		dev_warn(regmap_get_device(map),
 			 "Failed to power down (%pe)\n", ERR_PTR(ret));
 }
 
@@ -953,6 +948,7 @@ static int ads1015_probe(struct i2c_client *client)
 	struct device *dev = &client->dev;
 	struct iio_dev *indio_dev;
 	struct ads1015_data *data;
+	struct regmap *map;
 	int ret;
 	int i;
 
@@ -1001,13 +997,15 @@ static int ads1015_probe(struct i2c_client *client)
 				indio_dev->channels[i].datasheet_name;
 	}
 
-	data->regmap = devm_regmap_init_i2c(client, chip->has_comparator ?
-					    &ads1015_regmap_config :
-					    &tla2024_regmap_config);
-	if (IS_ERR(data->regmap))
-		return dev_err_probe(dev, PTR_ERR(data->regmap),
+	map = devm_regmap_init_i2c(client, chip->has_comparator ?
+				   &ads1015_regmap_config :
+				   &tla2024_regmap_config);
+	if (IS_ERR(map))
+		return dev_err_probe(dev, PTR_ERR(map),
 				     "Failed to allocate register map\n");
 
+	data->regmap = map;
+
 	ret = devm_iio_triggered_buffer_setup(dev, indio_dev, NULL,
 					      ads1015_trigger_handler,
 					      &ads1015_buffer_setup_ops);
@@ -1038,7 +1036,7 @@ static int ads1015_probe(struct i2c_client *client)
 			return -EINVAL;
 		}
 
-		ret = regmap_update_bits(data->regmap, ADS1015_CFG_REG,
+		ret = regmap_update_bits(map, ADS1015_CFG_REG,
 					cfg_comp_mask, cfg_comp);
 		if (ret)
 			return ret;
@@ -1051,7 +1049,8 @@ static int ads1015_probe(struct i2c_client *client)
 			return ret;
 	}
 
-	ret = ads1015_set_conv_mode(data, ADS1015_CONTINUOUS);
+	ret = regmap_update_bits(map, ADS1015_CFG_REG, ADS1015_CFG_MOD_MASK,
+				 ADS1015_CONTINUOUS << ADS1015_CFG_MOD_SHIFT);
 	if (ret)
 		return ret;
 
@@ -1074,17 +1073,21 @@ static int ads1015_runtime_suspend(struct device *dev)
 {
 	struct iio_dev *indio_dev = i2c_get_clientdata(to_i2c_client(dev));
 	struct ads1015_data *data = iio_priv(indio_dev);
+	struct regmap *map = data->regmap;
 
-	return ads1015_set_conv_mode(data, ADS1015_SINGLESHOT);
+	return regmap_update_bits(map, ADS1015_CFG_REG, ADS1015_CFG_MOD_MASK,
+				  ADS1015_SINGLESHOT << ADS1015_CFG_MOD_SHIFT);
 }
 
 static int ads1015_runtime_resume(struct device *dev)
 {
 	struct iio_dev *indio_dev = i2c_get_clientdata(to_i2c_client(dev));
 	struct ads1015_data *data = iio_priv(indio_dev);
+	struct regmap *map = data->regmap;
 	int ret;
 
-	ret = ads1015_set_conv_mode(data, ADS1015_CONTINUOUS);
+	ret = regmap_update_bits(map, ADS1015_CFG_REG, ADS1015_CFG_MOD_MASK,
+				 ADS1015_CONTINUOUS << ADS1015_CFG_MOD_SHIFT);
 	if (!ret)
 		data->conv_invalid = true;
 
-- 
2.39.5

