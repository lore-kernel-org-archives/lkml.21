Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993758;
	b=w7ZqjQ7HOnnka6lxj2nR4TJ6nz8qMBvy0Bivz2T0iE+yqIdbWujXVG4RPXrdLD2MqXbG
	 KTTHhumcZOnUWZ2oxlexeUkxKF2jOP1mIq1JycqNtCxNDGJ7Bbdkym9sErOXjdfw2rxMn
	 qCSWHmI4r9R0gDJEisnowRKdk5fo43MJOMFV+vRY/Id4f7VAY4qo1dAWR0aihiC8Tdi2t
	 EA5cmOCkK1IHOkqvTV08X6Z5wPTagnaptuVBk2FwKZe3OsAIWiYsjft0oihsj5ED6gbss
	 AOINxGYQ/xbwBwXQl4xO3/v9oq6BssZfl0fVJB/8DOX/cKPB6pcujHzJwmv2aYfY5Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=9F/6QI8rc4stAdhJcod2nE9uK9lRY8qS/OWE0HHoOrk=;
	b=puWA2vXIp+FtYy1drsP98ScP+jdY+yMPaI2f0UWbC4fM4HJubMXdmLQPLY9zMncoasuE
	 99vBd+U9bbgkS5TZA0fJp4JkDPgwrNddxkaZh5YtG7Ha9VAY4pgNc5qhBWnaPE7rdt9cm
	 AMPa+Vnnu28y+wDVhpPF3nchXGNkFuks5HOSEqb9HGmX0vWAuhTqKZtVraktKu+T8fUtT
	 CGU7FHyx18MXOIuk1GCNX452dWx2kVI9KguA7mQ1Rrn3aNnwpwaiztRJb3UvRzJ2hNfb1
	 aL5MwlRmHYyW1DlDs2j/QabvgvFvj9nwV8tibxusiZ/I0MruQt1kDARcAwDKfOqiiZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xQwz8XvT;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D60FF606A6AA
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:55:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D60FF606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xQwz8XvT
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0621eec70so7930175ad.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:55:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993752; x=1797598552; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9F/6QI8rc4stAdhJcod2nE9uK9lRY8qS/OWE0HHoOrk=;
        b=xQwz8XvTGt3sk2pc3iZgbx6b8tih3SIivUgFLMNqH6z+vgu722n/+CrLhvEcKK5rco
         ixzmWva1u1+EFiWX8RAzQrIrilrq/w5AzwdLfShi/q7TQrsyjuWFeFpIIqi/z5fz7IZr
         DjMN2HRXKZ8ikMA5vU2Wx+rWic6oyyI7YVz3GChzBo4et/HodEbIkDF3jj9JrbJlxAbe
         /FMLf0kgGPyoxfxS+Nexl+2La1P7YZR02kzLHBewqKJoNJR6wbR7BUI85KMQE8VnadAd
         hQo2NNdJMX9IxgW4YOywi82+2MT86Nvc2nZczEF/JriW6GppdqswwQlNdPfTyUzo7O7U
         Q4fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993752; x=1797598552;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9F/6QI8rc4stAdhJcod2nE9uK9lRY8qS/OWE0HHoOrk=;
        b=hsay+LiQSnoxGf0D7sY98ochcTIcl40yQLxrye39RzvblOHr9NlnojdZ8EQ0Fe9RjJ
         Fsh1ySxisRaSihc8B/eN3VfI8rhJGOXQWrJAHj63LFhWM3Gt7qoihnwWAVmGdB0s9TAI
         gwTAwCI2Eq8/gBLlpp7lgUgQ4aO4MpNvdEqMpD26SWVqjuu8ByrAP5Ff6Tn4ZenxZGsW
         CwRzLhYhXjcudtaSU8HSGYSaex5zZbUqXz67SuSa+LV15zLwL9DUjd5nY9EdGjaFxs58
         ozckEyBOyGQzZHRLokKTLedfywvXxg+wUVaTZ9f45naPtfcMJmEr+q3ndvD1JYXCei6P
         qKUA==
X-Forwarded-Encrypted: i=1; AL+hErHIqmtg1HAqH50uVNIxQtgu4yqfpXekCyZ4J23/BCLGU/fLmZEfhMBhpGzE2TDA54tZDQQWcoJ2HUGE1Pw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3ZhJSVDR1yYZEvrJI/E6bcW6rIaeK8Dzc0R8426QEfNpLDtK7
	QPmLRFpJtW0CwAoaTH6XcusSfAdwhw7qbBg7c8YZveYLFwzgk3JJ80n1
X-Gm-Gg: AZFdTZcPy+AcoPMCt8lmmzlpQiXd82/3qpNy6zAgyJxrg0/TrF/rVpeCcBK0fMwMJmC
	x/K8pNp9uJB/x+aImXEk+0iDx/XvltMSM1hyWgsanMLuQ8lrkem95prnRx07s94lKwiuUeHxnBy
	1p/wF50AqaSr1INdLY0j0dETgOjQs8gymMa51Vg1MW9KCsIvQYUOLxYB8uez6UHEgGcWAZg2MAX
	l6IPOYS9FDfTf14jq+8LVwZDlyyd7UHATZenp/i4yiNhV/sI49C+lxhwoDy/IEsnNDpHjN4Tbgo
	4q4YnzRo+0qZgfX3fGGMiiQugIImllvGGMxTi8KhiiJXs6yt6UxlSkFr4rIKpr+R+Y5vWZqx083
	lqL3T/z1hgi6WJxQBypz+aGQpjhEVUflJjSdzwXbwerB5/KyKLFq90CpE7IQdKoRtc40qa0gMXB
	B9R4kmfHHT4M2TOk9aYTOrZcOsMW0s8L5+KiXpI06tvnY+T6zhvBIgkWuPM3gie+6D9AEa6oEKL
	8qoYhtpIHQXmZeA7ltXc6E/LxUUVsPrlbXdm3+ky9TauW6WWZCbOTCzyj9bOGiGnGMHiFUyJOeU
	BzMyD4fRwBitgvPcda6IdScM+6LKPIMiTgaib4wrQX7YIGZnshU=
X-Received: by 2002:a17:902:f601:b0:2ef:f2b9:d1ea with SMTP id d9443c01a7336-2f47ba0eaf2mr26555075ad.39.1796993752267;
        Fri, 11 Dec 2026 04:55:52 -0800 (PST)
Received: from [127.0.1.1] ([150.117.174.129])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9909d8sm17664545ad.29.2026.12.11.04.55.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:55:51 -0800 (PST)
From: Gary Wang <is0124@gmail.com>
Date: Fri, 11 Dec 2026 20:55:30 +0800
Subject: [PATCH v6 1/3] pinctrl: upboard: fix I2C pinmux-select set CPLD
 GPIO OUT not function mode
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-upboard-pinctrl-add-intc1057-intc105e-support-v6-1-fbc3c9808073@gmail.com>
References: <20261211-upboard-pinctrl-add-intc1057-intc105e-support-v6-0-fbc3c9808073@gmail.com>
In-Reply-To: <20261211-upboard-pinctrl-add-intc1057-intc105e-support-v6-0-fbc3c9808073@gmail.com>
To: Andy Shevchenko <andy@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Thomas Richard <thomas.richard@bootlin.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Daniele Cleri <danielecleri@aaeon.eu>, 
 JunYingLai <junyinglai@aaeon.com.tw>, Louis Chen <louischen@aaeon.com.tw>, 
 BillyChou <BillyChou@aaeon.com.tw>, linux-gpio@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Gary Wang <is0124@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.13.0

The CPLD I2C pin mode setting through pinmux-select is not correct.
Should be set UPBOARD_PIN_MODE_FUNCTION on AANT0F04 devices.

Change UPBOARD_PIN_MODE_GPIO_OUT to UPBOARD_PIN_MODE_FUNCTION for both
i2c0_grp and i2c1_grp. Additionally, replace the check variable `mode`
with `modes` to prevent the value of `mode` from being 0.

Cc: stable@vger.kernel.org
Fixes: dca2f73cf19f ("pinctrl: Add pin controller driver for AAEON UP boards")
Reviewed-by: Thomas Richard <thomas.richard@bootlin.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: Gary Wang <is0124@gmail.com>
---
 drivers/pinctrl/pinctrl-upboard.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-upboard.c b/drivers/pinctrl/pinctrl-upboard.c
index b9af6dd93c34..bb0fd404f2b2 100644
--- a/drivers/pinctrl/pinctrl-upboard.c
+++ b/drivers/pinctrl/pinctrl-upboard.c
@@ -289,8 +289,8 @@ static const unsigned int upboard_up_adc0_pins[] = {
 
 static const struct upboard_pingroup upboard_up_pin_groups[] = {
 	UPBOARD_PINGROUP("uart1_grp", upboard_up_uart1_pins, &upboard_up_uart1_modes[0]),
-	UPBOARD_PINGROUP("i2c0_grp", upboard_up_i2c0_pins, UPBOARD_PIN_MODE_GPIO_OUT),
-	UPBOARD_PINGROUP("i2c1_grp", upboard_up_i2c1_pins, UPBOARD_PIN_MODE_GPIO_OUT),
+	UPBOARD_PINGROUP("i2c0_grp", upboard_up_i2c0_pins, UPBOARD_PIN_MODE_FUNCTION),
+	UPBOARD_PINGROUP("i2c1_grp", upboard_up_i2c1_pins, UPBOARD_PIN_MODE_FUNCTION),
 	UPBOARD_PINGROUP("spi2_grp", upboard_up_spi2_pins, &upboard_up_spi2_modes[0]),
 	UPBOARD_PINGROUP("i2s0_grp", upboard_up_i2s0_pins, &upboard_up_i2s0_modes[0]),
 	UPBOARD_PINGROUP("pwm0_grp", upboard_up_pwm0_pins, UPBOARD_PIN_MODE_GPIO_OUT),
@@ -710,7 +710,10 @@ static int upboard_pinctrl_set_mux(struct pinctrl_dev *pctldev, unsigned int fun
 		return -EINVAL;
 
 	for (i = 0; i < grp->grp.npins; i++) {
-		mode = upgroups[group_selector].mode ?: upgroups[group_selector].modes[i];
+		if (upgroups[group_selector].modes)
+			mode = upgroups[group_selector].modes[i];
+		else
+			mode = upgroups[group_selector].mode;
 		if (mode == UPBOARD_PIN_MODE_FUNCTION) {
 			ret = upboard_pinctrl_set_function(pctldev, grp->grp.pins[i]);
 			if (ret)

-- 
2.43.0

