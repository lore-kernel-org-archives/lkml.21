Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811515;
	b=VDgKbP2t0br9PZslFixN9Ntxc++0/u3rXrm54hLzbmqKxQIenpEW/sJ9CFYUJ2LZZzuB
	 nhHjjxWCZ3SzYqUQfoYUs7FfU1GkTAiap8zZSyQ453Dams76eeRvKL2Q9CXhO3wUl16XO
	 w/KjTA92qwxTWJWxw918vMJ5E6C1qq27/pSMz5+JjPUd800/fXozKq4Ujg9MlHRFzTVCN
	 aVAjOfk119n8Czr8/SK1QrOvuyqga9AQZ2OvvL2LzU9fyiTb6o6LOhGQc4pHkNZ/jS1k9
	 PIQQkdjZ/CM35W61uRWeUhCqCNs2Q6wO8LW7y048v3wLqPh6Y0U3wKyCc0Vow3GJnzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=voGeAeIzQi/DZLfIhIvOjTgSslHkLy4SSHTvCOmPUnY=;
	b=j6f2iVqKCq0x3p4fxOaq1f/ZMV/lof4LL7TaKxh+K9O/YvIWe+9vJyflS3/UHlK9SbEC
	 inLROnWC6dNl6NuFhdNZevPSoW+QCWR7nWylpsMk8DsVk9LhqobP2bq0qAaYpZX1StA0E
	 oxknnDdEuloVPXoPW2Me6ibngAOy4az+LwEOZg0EQ+WqCaR/gMp6HxtApdNrx4fd9+11F
	 KRynbSOwnvUbfsCjHRiKDBz/pN1WTAXLcS3+tln5IMORNn7vMu3xAbUnnavxm8Rxu23V4
	 deCjHFohw/mkQY4QoiZpXr7HUThgVDAbVZ6VmftXleW3hQELt8g6cPNrrZ46dAr7ELQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EgdwrUIH;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E769606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:05:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E769606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EgdwrUIH
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso2147600f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:05:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797811513; x=1798416313; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=voGeAeIzQi/DZLfIhIvOjTgSslHkLy4SSHTvCOmPUnY=;
        b=EgdwrUIHCFCxZW03MjSwbZ0YuArDpxTQ+zJZbux1RUXobz5OkXE4pWxhLK41/iqNwb
         GawwHL15b+OdecrQBWlPALvvENkMT+mvo6N0kQEKUxg62LRDX2OfgvSij9cPFkmpH8L9
         lmt/bOODgaZwF1RuYSr70N+pJoew1FO95cun5FTT2s+nxcDaG/XOUkOXg8L3tjxqgU9L
         frhgjtR/iKULaZv/lBrr5WdYoBcpn2oBZXDZ1B7/UsxarYrFQimyvRJ3tJ0GmtP41Zte
         IJOkRiXZgwrq/UvAG1DZtfFCMsca0TxRpoTuKCl6EzZ94nB2b1YQVC97IHUThTzWA7vK
         igUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797811513; x=1798416313;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=voGeAeIzQi/DZLfIhIvOjTgSslHkLy4SSHTvCOmPUnY=;
        b=fJNNwUew3AANF9tl31m1Rt6nNHKm6cxKCeHmDs2Dp9Lxn6u9baKev8LK3VfxWEPgga
         D+KCFC5WC/l1i53k/IX0cOvoj+YovDXmPSvTNsb1VgpBDI+ynhRCDhsbiiG7g2HsjDGh
         ZGu9sKywZy7n3U+eVkrS3KkEr4s+lpGxJuJ0VLvHpuVb5sfDtGiJhr5Q3g8olRqTD9kn
         hwatE1YKcP0CSejFAFn2ps4adaSZHfM9dYvJ7OI+soiB6gcT8F3I3CJ1tesKmirVFAbY
         Yqb/J7ANBaArvfHgmJst4ZVwL59N5NyMlhjpmOAHAyF5VXiHLvtXigHZdzIO1VPPFAMw
         vjZw==
X-Forwarded-Encrypted: i=1; AL+hErF4KrpPSA47jd8UoSUwBAhxhPbJpkLZ358w2Nx51WSgYH8nBVOX6QA7+IMQv+uF6UJB01LqZVVvYw76fw8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaju2D2hmS7KGK4hNbWUekFZNbmE/slzK6TogFd+VmsNXuVrNl
	wiy2x1cmdfarvJ1YPhfOLU/ml+s8Nyi9123M7lk4e9K0spob2biM/gmbDnLSJA==
X-Gm-Gg: AZFdTZfUl6EozTLg9nvN5dpRFzdI34MVoAyYgn4iTSyTDtevSWMtg9P/HCE50nsta+G
	WdeKQDNwrtzvbw8Ec0e5MdaE2HYwxWIJS8jGdlzJ423d+xQz2eg5dXSbaDWAVIMgy+zkuu9WOvj
	3eyQUxNssPYimQOtWh/WjxT5EuwZR3NQieCtQbOtb+s7fo/s+mNCzqpj06S0AWAiWfiT10gWFex
	cEAooAZJaOkhK8UzIEiqBrUKjM7oYVOZp6Zi0FFoZt7FQYH/EedxpsrmfPWDsvxdaQtmWO4t+F+
	XTMYmK3PO609rTtpxjAOqg8Iu1U2VWu2FZPuafXVK7stvJO25ZkxtMoI/fVwoqpQCfBp8j0v1C2
	OJhlsAlrDUpg1GIFtoKZ5YRFEcW6NTdymxMwbNGaMyPuP/D5GXtp9qrpZSllj0c5PqT+EOa1RgA
	ERYNoCn5spslen0UN+m4tq/uvqOENDbNWV9S1BUHMXZEQo4YxQyRwfgm41RR20zxA1Qlr3Lk4d+
	QTznQVjaAlugqC/30s12Q6F2IKhvD2fZZS17/3wT8i4/w93zhy0Jbawl1IjcIxR4b/27hXusdoO
	tMwLOwDq7UhiXJj5BFSpnULqg5zDfB4lqfs/7SNhMF/stfi687VPUSQFbbJAjmLgomoHsSYHGSL
	nRy3c0Vk+VQ==
X-Received: by 2002:a5d:5f50:0:b0:4ec:a50f:faf6 with SMTP id ffacd0b85a97d-4eef4221518mr9059027f8f.6.1797811512959;
        Sun, 20 Dec 2026 16:05:12 -0800 (PST)
Received: from michalis-linux (adsl-75.176.58.251.tellas.gr. [176.58.251.75])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f46147sm13024236f8f.11.2026.12.20.16.05.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:05:11 -0800 (PST)
From: Michail Tatas <michail.tatas@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Michail Tatas <michail.tatas@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-rtc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] rtc: rs5c372: add support for ROHM BU9873
Date: Mon, 21 Dec 2026 02:04:59 +0200
Message-ID: <20261221000500.765193-4-michail.tatas@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221000500.765193-1-michail.tatas@gmail.com>
References: <20261221000500.765193-1-michail.tatas@gmail.com>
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

Add support for the ROHM BU9873, an I2C real-time clock used for
example on the MikroElektronika RTC 16 Click board.

Its registers match the Ricoh RS5C372B, except that the XSL bit is
reserved and always reads 0, so handle the BU9873 like the RS5C372B,
but leave it out of the XSL code, so that it always uses the
32.768 kHz crystal path, the driver's default.

Signed-off-by: Michail Tatas <michail.tatas@gmail.com>
---
Tested on a BeaglePlay with a MikroElektronika RTC 16 Click: probe from
DT, setting and reading the time in 24 h and 12 h mode, calendar
rollovers, the offset, and timekeeping on battery across a power cut.

 drivers/rtc/Kconfig       |  5 +++--
 drivers/rtc/rtc-rs5c372.c | 14 ++++++++++++--
 2 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/drivers/rtc/Kconfig b/drivers/rtc/Kconfig
index 73ec9230edfd..8792f16906e8 100644
--- a/drivers/rtc/Kconfig
+++ b/drivers/rtc/Kconfig
@@ -467,10 +467,11 @@ config RTC_DRV_RK808
 	  will be called rk808-rtc.
 
 config RTC_DRV_RS5C372
-	tristate "Ricoh R2025S/D, RS5C372A/B, RV5C386, RV5C387A"
+	tristate "Ricoh R2025S/D, RS5C372A/B, RV5C386, RV5C387A, ROHM BU9873"
 	help
 	  If you say yes here you get support for the
-	  Ricoh R2025S/D, RS5C372A, RS5C372B, RV5C386, and RV5C387A RTC chips.
+	  Ricoh R2025S/D, RS5C372A, RS5C372B, RV5C386 and RV5C387A, and the
+	  ROHM BU9873 RTC chips.
 
 	  This driver can also be built as a module. If so, the module
 	  will be called rtc-rs5c372.
diff --git a/drivers/rtc/rtc-rs5c372.c b/drivers/rtc/rtc-rs5c372.c
index f1416e9f5862..39ea474927ed 100644
--- a/drivers/rtc/rtc-rs5c372.c
+++ b/drivers/rtc/rtc-rs5c372.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /*
- * An I2C driver for Ricoh RS5C372, R2025S/D and RV5C38[67] RTCs
+ * An I2C driver for Ricoh RS5C372, R2025S/D and RV5C38[67] RTCs,
+ * and the compatible ROHM BU9873
  *
  * Copyright (C) 2005 Pavel Mironchik <pmironchik@optifacio.net>
  * Copyright (C) 2006 Tower Technologies
@@ -67,6 +68,7 @@
 
 enum rtc_type {
 	rtc_undef = 0,
+	rtc_bu9873,
 	rtc_r2025sd,
 	rtc_r2221tl,
 	rtc_r2223x,
@@ -77,6 +79,7 @@ enum rtc_type {
 };
 
 static const struct i2c_device_id rs5c372_id[] = {
+	{ .name = "bu9873", .driver_data = rtc_bu9873 },
 	{ .name = "r2025sd", .driver_data = rtc_r2025sd },
 	{ .name = "r2221tl", .driver_data = rtc_r2221tl },
 	{ .name = "r2223x", .driver_data = rtc_r2223x },
@@ -89,6 +92,10 @@ static const struct i2c_device_id rs5c372_id[] = {
 MODULE_DEVICE_TABLE(i2c, rs5c372_id);
 
 static const __maybe_unused struct of_device_id rs5c372_of_match[] = {
+	{
+		.compatible = "rohm,bu9873",
+		.data = (void *)rtc_bu9873
+	},
 	{
 		.compatible = "ricoh,r2025sd",
 		.data = (void *)rtc_r2025sd
@@ -777,6 +784,7 @@ static int rs5c_oscillator_setup(struct rs5c372 *rs5c372)
 
 	/* use 24hr mode */
 	switch (rs5c372->type) {
+	case rtc_bu9873:
 	case rtc_rs5c372a:
 	case rtc_rs5c372b:
 		buf[1] |= RS5C372_CTRL2_24;
@@ -872,9 +880,11 @@ static int rs5c372_probe(struct i2c_client *client)
 
 	/* clock may be set for am/pm or 24 hr time */
 	switch (rs5c372->type) {
+	case rtc_bu9873:
 	case rtc_rs5c372a:
 	case rtc_rs5c372b:
-		/* alarm uses ALARM_A; and nINTRA on 372a, nINTR on 372b.
+		/* alarm uses ALARM_A; and nINTRA on 372a, nINTR on 372b,
+		 * INTRB on bu9873.
 		 * so does periodic irq, except some 327a modes.
 		 */
 		if (rs5c372->regs[RS5C_REG_CTRL2] & RS5C372_CTRL2_24)
-- 
2.43.0

