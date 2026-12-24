Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798133146;
	b=AmOy4nVrUNPd9dTxV+1mKx41VW6AbTTbcVVwAlwCB0grBA72KYpUF1/WBJJuCvxlGwbf
	 jsm6XZyk6tpCM0FDA4GFDvougM+sR2ORAC1wCtdNb9PjlnubuMna2iBxq2imhorAMoFTa
	 XfOI5J05pcXgvDV4xSBOc0RL2DTcpd3kC71ecmsdudAinWrjq2nrR7B1dh7UUEFREevgN
	 SJ7OUxBGDU8zDvgw9wSdX5cyC/LzRkCFxPIGo/6VDJQcXHpo4yWY6lMFRYpGSZY0ReZ5O
	 8tIx+lrxdht4hTfU4gJ6TvTNf8tkoiNQmk7WVLnauxDMiPb3VdDe5zfsqJuEKFBvtig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iqNbPLjSzOEhU5QQNDGn30SoCkA2Lk4Z9G9ywF2BSw0=;
	b=YCgHRdfVXSzehe5oxQGX9EVducRPdOgNsEA0+tUrp/ZMxgangXvsG3dpj3mbV28wEMyO
	 tlj5L/1U7zuTrcpI3ehV07rRmcSeqEPN34qxlcUG/T7/vfuRnRhXlYEF7eJbmsOlKYyQJ
	 gds3IaVoWj/94yIaPBrg7nLU/Ddz37Ddek9APz54HnGsDDdhyLx3DWPrRrp4mQJ7gWrd6
	 dQtAHCBX2tZT0nmxlg1K0U4j0HGwYBvyiYt/pzeZhv0yF5xF9sbWKEkIn5NHciO/pWipu
	 wz9WogpOOK2NkloOe611u2+aw5qlafHSZn8gA/4YQMKoq0WN5feygPB7j43uAg82glw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bi1QVRvO;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F023606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 17:25:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F023606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bi1QVRvO
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38adaf3b69aso3202346eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:25:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798133144; x=1798737944; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iqNbPLjSzOEhU5QQNDGn30SoCkA2Lk4Z9G9ywF2BSw0=;
        b=Bi1QVRvOCo2BfGXAl3Ns9YHmFp3AKQWBy8VlT9ChfAY2Ar5+7zl5t69Kt32qq28kmU
         Bft6ub6Usqg+cR2gONy7n6FG/vk++GzxUQRwKu+cWZJWaQ8gLB8xOQIAskaVNt2V4xLL
         2Nf2yi2LlbHLGhAeDz/PDRsVGDt4fnOLe2/R8gzrwvIXL+atQ1Gsyr0ImfD5zp1D+N+j
         KQhM7yu9Y3p5oZ68vjv9PS977wJYLNMw+X0gTwejZ66OZZE+Jh3y4nPXU66wdUA/1ppQ
         nH/ao/bCo5nEa1q+sqGLtsKtNbx2KiPNjzT6HNyrAsBIsYNU5OzlAnHOLHuZgEccFNRA
         meCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798133144; x=1798737944;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iqNbPLjSzOEhU5QQNDGn30SoCkA2Lk4Z9G9ywF2BSw0=;
        b=NpIPd3c6ei/8WNLMaJcJiqoZQm8WVSqgOwan5x1B9N4JDX4D/G1o+DSlrFF7cYAuAG
         Ln5c2amP+CR02fjLz5vES646aEUyKMGgzPghyEORhtK3Es29BG7qjmSRTBkDQAjnJNTC
         COwPRq8D7KybD5z6Q0exhLEqZcU73l0ueQNF/S4M9WWARVQCXuegeDZVXw2SGUOUvAt2
         db2QXirgPG99m9GML787gikktHXVWmLjGwhH9gKApQgBksKsPzKSVup7kC8t4AL1R8Qz
         en74eTeIcH9zXg1qeAZ1HKwsMBzAVl6G/iMheyi21CyDTgUOVpalFMtdJwMaN2OD+gH+
         Pxwg==
X-Forwarded-Encrypted: i=1; AL+hErEQsuDG+w9p6HVJGI4N+2gwBhRr9SPQj9ZFQGsgS46VBByObfqPHC5+/J9YheVh9CwefCQVKupm5CBrSH0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTsrF35jac8bqAoWAjf9eGkOHJCx8vYnDS07MVFhzblJVFKcfd
	ZB/vj5Th/0/8qGS55dwd9FIj3dJ/f9pQZAOduVulSWxS0V55x9OWWWY8d81Drw==
X-Gm-Gg: AZFdTZdAeIfeTEzHzPQ8MJjTPvi6+DCd983oIet9i6LlmrSA+I1XcRHn7SoN08D8sji
	owVlWoumUOubEXz9DihJzthT9RRvPkS00042WcXVuYYvHJEZN8VOptquAgVnJmVCkh0zrfMZF+E
	ECY7CaEPlADodP09o0+4vArSLHWJ110ptT/TsVjzTBQu6NFurUJjZSmP5Q1uI12WIvd/E1zC+LI
	sR2JKunKEhJhbiWDk8wMe0U8/iKYIZnLsZmOyS/1hPwVGS9zdaZ5XszY9n9/zpj7WkYvxv7hvWi
	vEJyZYeznzk/vjgmcZLxIvFGeUAU3I/VfHwxuJ7mmTwQn0DArYVDa3YGLzHxIODh2l98gjNHKqc
	2pIXFc0czyRvbTj8rSdDZP7+DdCirjyQKdAJPezboZXqOdxEE3Om2YO6n1HkVfLzwXg4YuJVgHh
	eYm1ZT+3cqgxtHitMk0u+0lg9WEJqZRVOWCw6rAHp/a/V361vMI4nVO7HdT9Vu060YMRcaR1XvY
	0JjY3IbpTAXqpA3b+zrbqAON6Soo7it812noSx70iQnMGSQSk1dPgWmMhSEFAun9xNvo20MAbUa
	qhPtMxGMgQ/UHlwtc1YzBZP+q3K3LmbUcJyrq2IWYsVD6Q==
X-Received: by 2002:a05:7300:434b:b0:383:1bfc:f1c0 with SMTP id 5a478bee46e88-38b277f529amr12913190eec.32.1798133144297;
        Thu, 24 Dec 2026 09:25:44 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm54839438eec.19.2026.12.24.09.25.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:25:44 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] iio: accel: mma8452: fix unbalanced regulator disable in remove()
Date: Fri, 25 Dec 2026 00:25:38 +0700
Message-Id: <20261224172538.1920205-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

mma8452_runtime_suspend() puts the device in standby and disables the
regulators. mma8452_remove() calls mma8452_standby() and
regulator_bulk_disable() unconditionally, which causes unbalanced
regulator disables and I2C access to an unpowered device when the
device is already runtime suspended.

Check pm_runtime_status_suspended() after pm_runtime_disable() and
only put the device in standby and disable the regulators if it was
still powered. With CONFIG_PM disabled, pm_runtime_status_suspended()
returns false so teardown remains unconditional.

Fixes: 96c0cb2bbfe0 ("iio: mma8452: add support for runtime power management")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/iio/accel/mma8452.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/accel/mma8452.c b/drivers/iio/accel/mma8452.c
index fe62a903f0e2..2653b97e9f00 100644
--- a/drivers/iio/accel/mma8452.c
+++ b/drivers/iio/accel/mma8452.c
@@ -1717,16 +1717,18 @@ static void mma8452_remove(struct i2c_client *client)
 	iio_device_unregister(indio_dev);
 
 	pm_runtime_disable(dev);
-	pm_runtime_set_suspended(dev);
 
 	if (client->irq)
 		free_irq(client->irq, indio_dev);
 
 	iio_triggered_buffer_cleanup(indio_dev);
 	mma8452_trigger_cleanup(indio_dev);
-	mma8452_standby(iio_priv(indio_dev));
 
-	regulator_bulk_disable(ARRAY_SIZE(data->regs), data->regs);
+	if (!pm_runtime_status_suspended(dev)) {
+		mma8452_standby(iio_priv(indio_dev));
+		regulator_bulk_disable(ARRAY_SIZE(data->regs), data->regs);
+		pm_runtime_set_suspended(dev);
+	}
 }
 
 #ifdef CONFIG_PM
-- 
2.25.1

