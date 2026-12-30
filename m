Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619071;
	b=eyGTW1LckpN3q99K/pK+FYEJeuNRvcdBM65G+b0cVKJXorpWBgtcfDv+OHbT00L4eNmr
	 dNL5YNYMHe50pA30lpeHd9tulT+t0nyhcGfOEll8pNUevuM/o+sPejmKZymveaXL5UU5j
	 NiLmcJmR/3mujQnN7Y/sFTHfulljpwZu4NWCapLO4IEVvVdhD4kHIvrnNL7yM7WgOMMTh
	 8CPMprGbt6vcKSpRSEa1aDDW5Hc3pqNjpROZRjORqVT8xmYc9fjz+CgPx5ihRgjvya2H/
	 7teAeqFQd41SPLHmw6tAtDpYvT977ybZdngaBwG+5vRP2qtHIe1CEpGBXH9L/TGROBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8MYPzEFS9EUzSjigzvWeDQ0lmmCfs2NbxYhFblPak0w=;
	b=lwU8OAHYIMi7t3hqQ+sqx3Bh1YqzfL4jyEVqEIj3MTRgDdiNztBpJbiTyWibVQ4O0REP
	 Dqd0lOCiLLwSCN40ZhwuccajdWOj0XkWF0QTb/tm6PNEPUrhP7axEAsZTDttKg1GSUPct
	 LE3F3Uytrb1CdvihKcnqBVAZ8yPkgxG+oLzPgCnMd0OTrP/67a/IJkAqPS4rNlfzKjlcs
	 fXnkP9u+Iql03MbGjOxLj2Skfu+JYYr1Ud4oetqJFLvqW9c+Kd7SDp8yfMwk+RAGfrnpY
	 mfLVHDH3VU8FwfNIByPA6TXycMvnKb+q+fyhKWbw4kLI6X9HXHwbRzv9D0AyRlEFhiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eY3eHbf+;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C851606A684
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:24:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C851606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eY3eHbf+
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f715e64388so42035095ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:24:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619071; x=1799223871; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8MYPzEFS9EUzSjigzvWeDQ0lmmCfs2NbxYhFblPak0w=;
        b=eY3eHbf+LAts62C4/vcd6/Ug8etgHG30y3aBpc9Wl1Ga7i1rNJBJyY7nkBqLAYZ15s
         Bb3t5wHdDP6jEbK8jIku14UhUPBS2HD2+wpT+csVQTQonDW+A6qi/ErTf/dI91+HDJhb
         Mvf/nx1fqdNhp4+z8Z0EW69sMaug30D14tFZR27YuRwUWtdoJtPzzw0QEMRlqmIXyC/4
         DZY9Cgq5lP6fZcLKpFT4oufX2D0E252qaHeRyY7rRQxVwJjDngQZFyuc1nfMQubajmnx
         tFYbO0i4NEQawzvssr6xLGXSMIOYlAJX0+hTIGAqYoGTUcDDc58R4X2lkqYuY98Mp7E2
         nKfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619071; x=1799223871;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8MYPzEFS9EUzSjigzvWeDQ0lmmCfs2NbxYhFblPak0w=;
        b=Le9mv1gy5zwemdkskAR42l53eCpa66qaiYSSrSiaTAWxRKXoeERU48bYgWP3GyofOS
         IhqlIT9kkG3zBTnnhXJshg+S8KBH1ujpGGzFn+l9mOy5+dk2vlXQ1wl7p073Ip2f0RXr
         apfHSk71dI3U7tocbSLaFSpCH1rDqNv2jl3WdH1DfMR37lwes6UKjKaWDNHKr7etfL9y
         fUbt9mdGxJb8csqZr9twW27P/DBIM60jjNirCVAsulnQPt6o3MMyT45iKyAp46rzPOZa
         O2aGoH+qgvN21Irp41EPlDL8t2iWqgmFgXKWvKqZm0O8hL2woLL9t/Ta80zWsR+8XrT3
         I5Ww==
X-Forwarded-Encrypted: i=1; AL+hErGrd7w1k2U5GpZFvznRbOQlIE7GYcuqJco8NkMhAi3XRbDCnZPmLFR2eIU3tU/NKff/D3Wsp9Ty1MXYnVA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFX7PEVcn+ikFQByOV3MQz5gBZmNbx6GTp7X6fbcKyIpbma1HpG
	QL4ahCMu9j/WRlZCWko/Kb9QU1ieLdAJ8GScT3dQUWRH43P6yTe23ffW
X-Gm-Gg: AZFdTZer6RHmXk1yOqsRsoyPzDbI6Tiw3K68bEQCQZouheRvM++4hrVzJGpRQFVKbCA
	ViWsXwITxdoiQHZBnQFqj4ohU7fbzQNMaDvPAnxOKH6N8NZXauMlop6N5ufOCjVq/oU6bw7CwcE
	Sy3XdQ6fWSsPheddwiwJSlzRsCBhWXWnbIMK6aP4KnBXZGoAtApj+ae0M2YiDQAYnpZPbQBhY1T
	PorWl2ykoCqEU5BwZpZKnMFnbj/F1VDYTa1RNQdQv46tQE/wRF0EiUcRjB4/aLCm9M+sqozK+zi
	M+ZozTcXT7ySQ1bTSvcULGnOONDXkMV3n4lTYspjCzhuVJwDNKDHNsXWyeZrxeAgQhZ18m8y1UK
	iD6rEiCKNJCHILhOqze+G5hLAyqvm9hrdL+STDsQXesL5R6HeP1fo1sxbEABLImuYpnj617THPY
	p3jROTD83wx21ycLNU0e4cv5jpDdeCoMI1MMnG2hzkxbNF0A03ig+OQom/Aqtmrk4rAGj1JST3v
	E5d+vBm8d1eatd4YJ7slygnhVx1EHCBJB34ROm8ZXSqp38r7lbePnYXk4VTLlUAwmFcI8dZm4is
	Xem8xYXLfNyleLfZO++qd2BYu58qWguYLEXjq4BCQyktsz1gt7ORlqRr6pkrL/6cWBjkwjiF7TZ
	aVVhAJAYUlc4MwvOpe5a8vA==
X-Received: by 2002:a17:902:db0a:b0:2f7:2ec8:a78f with SMTP id d9443c01a7336-2f7722fee7fmr183142595ad.48.1798619070718;
        Wed, 30 Dec 2026 00:24:30 -0800 (PST)
Received: from arch.localdomain ([152.175.35.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm213826705ad.28.2026.12.30.00.24.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:24:30 -0800 (PST)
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
Subject: [PATCH 03/12] iio: accel: bmi088: clean up runtime PM on probe failure
Date: Wed, 30 Dec 2026 16:23:24 +0800
Message-ID: <20261230082334.1664618-4-jerrysteve1101@gmail.com>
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

The driver enables runtime PM and autosuspend before registering the IIO
device, but if iio_device_register() fails it returns without disabling
them.  This leaves the device in an inconsistent runtime PM state after a
failed probe.

Add an error path that disables autosuspend and runtime PM before
returning the registration error.

Fixes: c19ae6be7555a ("iio: accel: Add support for the Bosch-Sensortec BMI088")
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/iio/accel/bmi088-accel-core.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/accel/bmi088-accel-core.c b/drivers/iio/accel/bmi088-accel-core.c
index c7da90af0d2d..995eaba4784a 100644
--- a/drivers/iio/accel/bmi088-accel-core.c
+++ b/drivers/iio/accel/bmi088-accel-core.c
@@ -580,9 +580,16 @@ int bmi088_accel_core_probe(struct device *dev, struct regmap *regmap,
 	pm_runtime_put(dev);
 
 	ret = iio_device_register(indio_dev);
-	if (ret)
+	if (ret) {
 		dev_err(dev, "Unable to register iio device\n");
+		goto err_pm_cleanup;
+	}
 
+	return 0;
+
+err_pm_cleanup:
+	pm_runtime_dont_use_autosuspend(dev);
+	pm_runtime_disable(dev);
 	return ret;
 }
 EXPORT_SYMBOL_NS_GPL(bmi088_accel_core_probe, "IIO_BMI088");
-- 
2.56.1

