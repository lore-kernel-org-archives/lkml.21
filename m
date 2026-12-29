Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798550535;
	b=V8JnK+is1Ug/0QQxK6bRh4m5UpNbw0y80dGPcSxlsaydKD6F1L9yexU2LX/gMaXYih2O
	 W3XZwrGx7aMlUM3T3lwI8xu0QjasiV13wKn+84zh/cEbnR+etwS7ckr+pFranEGwn0nK/
	 PAgcFRiv5PcxwVi60yZTaOoriFXNuyvvXT9N84uzAJlxpv72TAyPkeFaw2YO26IFjRKL5
	 a/O5KpgA1SDGbrGgz6OM19m8ARNqJY8R1kydx028AWCs8IeLouB15UbMxFOKGfBbu5sjb
	 y+CVrFBCVOaKBfGooWhF6tODFUx3M8dWlXh34gEi588eEk3vRWPhl6rjMJEGFRa2TWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798550535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JH1HsrkTpxumhGDTOgDWAN9bjDiCruZF7p0k7ZlqW3w=;
	b=T1lA5b2MhttcrxWMbO8pcquBCLLmmQ4ev2GnS+Mev/ffjPgiojNXCKqFQ/rUzQNN6rzB
	 +bCl9h2aVwCUSNzIGs7uPBmwF9DW1g/DpaQ3VQtJ5VFQwU9nGlP8/zu3lLn7uGD/ZAWZu
	 /o/jRxYTTj5PZ1+GXlLZIjmSv5SaDmE2NF+/ubVon1aJXXSEh4Cc+6smnPonGsK7n3AYv
	 hYcFgIVzy+rD9kApFp/CZZf0Gp2xCjqd39zOtwf8GjAl5k3k2daedGoyaHEiGE4/ysi3H
	 8koqBOv/JsiLSAacQVFFe7JVe3zE2rNn7sg7Qb6mSd+SOcT0PWst/y6NG17Hi3ddYCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qWxAUEbv;
	arc=none smtp.remote-ip=74.125.225.138
Received: from mail-wm2-f10.google.com (mail-wm2-f10.google.com [74.125.225.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D3A606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 13:22:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84D3A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qWxAUEbv
Received: by mail-wm2-f10.google.com with SMTP id 5b1f17b1804b1-4bdb8f94074so14025175e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 05:22:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798550534; x=1799155334; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JH1HsrkTpxumhGDTOgDWAN9bjDiCruZF7p0k7ZlqW3w=;
        b=qWxAUEbv18wQXmQIjsNK2JCUUcMiqsyQ5ZM3IbQJ+7BehFqXxl9N2CI0nwHLsOfNd5
         5wUU3bvSjkuoc20Z9WwlZNUEI+GRcsyXc4tGLWO9Kj9kiNoGENi1rnHD6+Znt4GyCEBc
         f+Bb00k4os4mOiw4A6RUKNzK9PneHNM291DXigtKW4HHPbi3xmhQ2zQq+tdRdZhzY0V4
         8xW1w5Oo6LwqPrCUw8tZH4IqGR1AI394yNeV7trwHiuvSeh+mVETV6HynoglefI/vWT7
         5yQ/pB2V8vvCf9Nhco2waSwFRXlnoG9Qy++tIAAqcK0EW91fcAtANTYUzHY/eAsITI5H
         UPuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798550534; x=1799155334;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JH1HsrkTpxumhGDTOgDWAN9bjDiCruZF7p0k7ZlqW3w=;
        b=ZLPN86S4Hn+kA85fszLp2bsR71mReTUBdzJ882QrkoGMVn2vWhragR0+EtyIHHgy4T
         7/MHFj6swESlZtAnbE+VTRZuBuNrooyh5JkKg1+abJIBtSLSVd24n5Zcs/L4KnKdp8xe
         2IIj0ISMoV7IirRMYtjwihdHyxjYkVHJPzrdMdfRiKcd1EZnHiIjaBUp6SC/JPLEQheO
         NVDP2W7Irei2z0kvDvJjs7I6FCFazGmqXIC9BMe2mi7YS41qEcWf+5cZjMQr05CVTMMG
         MH3Wqf9X5ejevvHSWzDBjF67t1MVbNsYfBlYqG5ZNC6SiueACXBvdiggFN8ec/XqFTd9
         gPyg==
X-Forwarded-Encrypted: i=1; AL+hErHLdSnKulj5LDRWMQiG/QnnYC8sXBgOzcmwExH5hdr5MOd7uKSo9A6bIp/wPD1ub5/nkqE4V6j9sNfhEX4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHX4EUfsnyCgqUiGYyU1xdwcFd1+L4mxJKUIWSg0gIkuJV/KisA
	brhxMDEI9OouxQidtGIEBYBOQvx0pCEA+N7BTdURI/Fh+Zllfqz9S672
X-Gm-Gg: AZFdTZegA2i0Qw5+SmXToN7ZuL4q3R6dpNkBJ/SmFgjLZW7KBZVl9RW6W8yFZPKolph
	HK/QLEYt3Y52DSgLBYc8Xb4WmSBIJJA4PYmxAp1yRbNf5+9Hnb7K0Pptej/OszVoobiHCzKCHqt
	PS59umHpq6W5nlx62TET+Y3vBVCk0WkAvNkimW3KeFAgxiY52pX6DOlBDKKZExyVF46fTiPj5Fr
	fdCuyw6DDoC7RyrN0REH+U0B8tTPJgHnHZmvdKa/PZGi9EFLqS5nFM6Db3ZqFFqocevZveBGSlB
	EP0i1nOBeOuwPJ2QO5Eb3uyuzvimyN7E4MwAIMENlm9RChod8uwf9F843OZTTb0jR/c0fNKKPps
	okhFrxxLKHjfl2oaT06pdcgEYuKNvRgFVk3p7Q3KNUttotZOWbOSaDKrp/WGo2rooyIAE8TAnNh
	BxIeKF5t0pCDfpWVpcpfjrnpxsx87RXuuyYTu4ZmuykjDYKjuIp97bQL+CHkNRTZ1oGaZN5XDng
	/w4Fcm+c5kDgNlKNGiGSP+PdPMVB+Kvhsar0frWOsIh68I7KD1jgskVN7K+/F/xeo2jsvCA0sFO
	dvOEJo21Z1Jp9d+rSUzt7Hb++/q7BDzWKqIv700KxXMLccogwlConEdGBEtR2JIVvT+8m6k6nQQ
	tgZcsUfDSY2rzkozZumR0Om9BESAx11TR
X-Received: by 2002:a05:600c:a086:b0:4bd:c0fe:1d5d with SMTP id 5b1f17b1804b1-4bdcf8b06f4mr380174215e9.20.1798550533700;
        Tue, 29 Dec 2026 05:22:13 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm711887075e9.8.2026.12.29.05.22.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:22:13 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: alexandre.belloni@bootlin.com
Cc: linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Grec <alex092lap@gmail.com>
Subject: [PATCH v2] rtc: hym8563: report the alarm to the RTC core
Date: Tue, 29 Dec 2026 15:22:11 +0200
Message-ID: <20261229132211.1408577-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The interrupt handler clears the alarm flag but never calls
rtc_update_irq(). The alarm can wake the system, but the RTC core does not
hear about it: a program that waits for the alarm on /dev/rtcN blocks
forever, and other timers in the core's queue are not handled either.

Report the alarm when the alarm flag is set. When it is not set, return
early instead of clearing it. Writing 0 clears the flag, so an alarm that
comes between the read and the write would be lost without a report.

Tested on an Orange Pi 4 Pro: poll() on the RTC device returned nothing at
the alarm time before, and returns the alarm event now.

Found and fixed with an AI coding assistant (Claude).

Fixes: dcaf03849352 ("rtc: add hym8563 rtc-driver")
Signed-off-by: Alexander Grec <alex092lap@gmail.com>
---

Notes:
    Changes in v2:
    - return early when the alarm flag is not set, so an alarm between the read
      and the write is not lost (found by sashiko-bot)
    v1: https://lore.kernel.org/linux-rtc/20261228211838.468045-1-alex092lap@gmail.com/

 drivers/rtc/rtc-hym8563.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/rtc/rtc-hym8563.c b/drivers/rtc/rtc-hym8563.c
index 62726eaf57c1..051c062d10fd 100644
--- a/drivers/rtc/rtc-hym8563.c
+++ b/drivers/rtc/rtc-hym8563.c
@@ -428,6 +428,11 @@ static irqreturn_t hym8563_irq(int irq, void *dev_id)
 		return IRQ_HANDLED;
 	}
 
+	if (!(data & HYM8563_CTL2_AF))
+		return IRQ_NONE;
+
+	rtc_update_irq(hym8563->rtc, 1, RTC_IRQF | RTC_AF);
+
 	data &= ~HYM8563_CTL2_AF;
 
 	ret = i2c_smbus_write_byte_data(client, HYM8563_CTL2, data);

base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.56.1

