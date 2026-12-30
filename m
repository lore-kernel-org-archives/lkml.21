Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798608116;
	b=CYCQbEJc8m13Ow5QRnCKf2TqCDC7aIZ2+hE8Zz2+7bUhpf7TYlmmzp4TVYp5PTua3Ptg
	 zMlnMYMMuUXo9gi6WoKFBlevQitjBWAMTXK5Atzq0+nVevu9hX95iJ0C6DS4sv5JAfw15
	 6lN4R4GshvjZnAblLPrp6Nn7Dp9fCm4UhpUyopfvapB52/ijG6ppx6Wll0s1cR1R3QADD
	 Uh3bnmQJf3JAZYZtiP0Jyuvq2sphdVBEMbMgGGBcesAhokfrvPaQTBtCXiCHxnIn1Y3ZL
	 p1WH4Ov7Ee9gwNGBUnV/XY7Ew7+7cN7fwRDjxWdkdi2Lq7gi63YA9XH5CmWJpmiDwZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798608116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WyA6yO6LePVy0TS8+r88Ws0nwtPsN+WNo0szh9ubZKM=;
	b=fYhthTK5pu98BEAcjMkZnjYLrZh1II+qUYDU0dYsJ52NaU6uPOzMWLUigwsi7NA7JuO0
	 8aT4Ed9nMrudnv1VnkwaM0dSnLjOMCeeL5dWTdOO3w3p1Fk/jmg9yp5VGVROqjJ+h2URT
	 hGv3dresxQzUVrczR0wa8WEq+8y4b8AfD8LTUaIgBCcBfHZItm9/YlhQxCc7Xh6Hxf2zV
	 aYS9LcQfPt7zeSXJfA2OG8KATJVbuf2YYTVjZ7fIL/oZIQhmjWbLpA7M0G/DdxDV6C8jp
	 pN4f2IvfK8csgHYT+zr3t40j2jOV2Z17xncrCBKcOA/39+EPnAD302lhPVQ8NMc9PJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WT/4/OnK";
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C433C606A693
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:21:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C433C606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WT/4/OnK
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86649c36fa0so6144851a34.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 21:21:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798608115; x=1799212915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WyA6yO6LePVy0TS8+r88Ws0nwtPsN+WNo0szh9ubZKM=;
        b=WT/4/OnKg+bGhi3GsbuTS4sNIk9GJI45WLaoMwOX6YfFZw3P61Mo5Ke4GNWyNyHTla
         v2BG568240n529UkfKSsuzD7l5CPi/D6SB1SSzKxTFTMy+BAvBiax/5NP9Yl7GuyxxJY
         PmQs5jXTcixqMYPLeFoqAvlDk2/bEt66Gw5m1gbnpfBq8qlosuZ/hp1PLOhN+3GKbAEv
         Mh0YeVzhO/xrhyh+AGc5PjNLy6p/dwiEwhtBdj62cx3MnHiMYEsJE2X4uQC29whdBVoj
         WLEn4hMAeTNTM8EMI2l0tfux0rszkoGsxKwAxzFc/3VZsZhimBxufZ0iOAc0N25lbN4A
         3itg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798608115; x=1799212915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WyA6yO6LePVy0TS8+r88Ws0nwtPsN+WNo0szh9ubZKM=;
        b=0L8RnQjLOfRn8YrStl7zHFhuj+HVm3aq3TJ3/LAKd4E/nwktezFgWasvFuWGyOIOJu
         XDQBNHoNwYhlN3HnPyyztg367YFMOZIOrZETukqKj9Sf4gx7Zuw7C2QauWWDM7Wmp7Pu
         7zNI/GFAaF5yIN6EjYnoHpjZBw5YRBnfoaMyjQpt7HzEvKJbuH0jCJ8ukLHff0l4jaHj
         l1KBErBE1kv6q362fKXcrBXab4XOGA7VYsmXHn7yCB3rYx0DAplvudTTU4D3igjseGVZ
         lGS1/5OOLaetD/xF/+rzxTZcZbvn0jlh0ZUwpxN7iQqeU4CsCdSOgh7MeQNM07wabSvD
         +1EQ==
X-Forwarded-Encrypted: i=1; AL+hErGXZnL9lGhnyOpYMvBUy1iTi3NjBffrXp3GX+KXU4BbKsVqrlWlqDQnF7I0L5tKlgAtB2KfsfUBrlGCgb8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYUgC+iGAu1upW51GF36Sypz553y7mfT+SK6CVC512N08L5cYy
	y6uTEUpz2izeHWL0xS9rMNlDxNw1E/HbgyAuDOZE+rrqFASUeN9yv6I+
X-Gm-Gg: AZFdTZebE+SjHzPhCFstTaaTtTzwOWbEWGpfQPcrGHX24AmKWdSkEd3sNOaTjSs61P+
	BX70ll50DELPcPwAbcVC3obC60cjRPRd1Rdjg+xd8B6ZH5cxtoq5Hwu47288ed1nQEjlTpXsDEs
	U7hN5NZgu2aMUpfBBQIDdcG15R3dTZaLzrFmiVyU6MO2l8xaoT1IZXjhX9nqLhIV6r8U+uE7bbd
	y3WjKQX+kdzamPPFLmpcZs6L0FVqid9XaRYjXFA0214nD8I9/JDSNN2fNpI5QNLj1Liz9RC9Eqi
	NVTeGVtiRg0kHHeZ1fVPL5a82Aw99Xv6qDDWqgNozfGmtUUwJvHWQJeTohGtFCQsHYywwTvp1sW
	NfsF9QPhrKRzVCy2HS7G2uo+5FD2GtEnQHKGzBMdNK8IDLSmz8kTL2gqgdp2JNvgOWbrwnq0wdP
	Ua/pPzLRn+Xi49OAnusHbKUkCfxQM+H4Jlm6uivkOVumjncFR0qSA11nOr4S6shWoe1ppv9fVPI
	LaginzN5b7qHdNP8mKq/Z3qTY5QNnx8UdWYD+tRR3EQ89RYT5NRXl5qB9Lc258Nht0MM5/r7/HU
	bgRui5snBh66hoZG5vSMKRCEiRpmALECXSWBZVPzmaKmEzxjgk6T3+Klq6kZhEbr7KTASaNm/VO
	K4HYXWpuOIRrY7bOeJQrBm+rFhRbRQhG0+V+RlgCKLNG+m7N9MFlectuGV9nfyC55/69VXzxSx+
	WeMmosKQiIMA6y
X-Received: by 2002:a05:6830:2709:b0:866:670a:c42d with SMTP id 46e09a7af769-8667b50e03fmr19145991a34.29.1798608114819;
        Tue, 29 Dec 2026 21:21:54 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1dbed4sm32576098a34.17.2026.12.29.21.21.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:21:54 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Crt Mori <cmo@melexis.com>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 2/2] iio: temperature: mlx90614: Disable runtime PM on registration failure
Date: Wed, 30 Dec 2026 05:21:42 +0000
Message-ID: <20261230052143.663096-6-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230052143.663096-4-oss.patchbox@gmail.com>
References: <20261230052143.663096-4-oss.patchbox@gmail.com>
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

With a wakeup GPIO, probe enables runtime PM before it registers the
device. When the registration fails, runtime PM stays enabled, so the next
probe of the device warns about an unbalanced pm_runtime_enable().

Disable it and put the sensor back to sleep, as remove() does.

Fixes: eb4b07dae4d4 ("iio: mlx90614: Add power management")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/iio/temperature/mlx90614.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/temperature/mlx90614.c b/drivers/iio/temperature/mlx90614.c
index 4f79da1f905e..e988a4faa681 100644
--- a/drivers/iio/temperature/mlx90614.c
+++ b/drivers/iio/temperature/mlx90614.c
@@ -627,7 +627,15 @@ static int mlx90614_probe(struct i2c_client *client)
 		pm_runtime_enable(&client->dev);
 	}
 
-	return iio_device_register(indio_dev);
+	ret = iio_device_register(indio_dev);
+	if (ret && data->wakeup_gpio) {
+		pm_runtime_disable(&client->dev);
+		if (!pm_runtime_status_suspended(&client->dev))
+			mlx90614_sleep(data);
+		pm_runtime_set_suspended(&client->dev);
+	}
+
+	return ret;
 }
 
 static void mlx90614_remove(struct i2c_client *client)
-- 
2.56.1

