Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551544;
	b=oss9+pyFloXtTt44LjSDMD2b3xkdVrtw+qH5+gjJmgfRXFFg42V+clhyXbES0pgJaUc2
	 d7jOHWFKZyqLVqBQIY0a6vLA+w6SEqH3ZUNXA2hnDJ4295vFnuNNyO98o2UP/V2nIfjzB
	 1SlC7XFGFOAW2YEJNkxFbHpASnAwJr7IiYr+4wvpDdBtsbj7tQiyg6hzb6Gi8Hj0Xx/l7
	 drQCY3XleZrnjvRgbYWZ/xQv0QCAhQLOyDe5Xh0O6VYHmwRKslw+zjt1+ep8t06K6cro7
	 p7QLhs5XUyHRqgmame3bGn0z55OkiI4BdbUEyKD2FWRYbvNGYapUHfke5KRbRMNqW0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2k7iWPyPRrheqdxd6JeJQqaUUlXWHZVJFFiD9oIGCmQ=;
	b=d5VmYXwOf0dGlIbkGcOJAgjnrNsYx4ltivnsKfQM7PctAYXevfKldsouYCgnm70424aA
	 y4wNnDaKVvjUpBYaqTiVP83P90c8Zjr+7o8zVk9EBNs0piE2BJ2EstbCCPtEKmst9VPFp
	 VuYZ38Y+UppHXj/aFcDs23DnYoxZTxmyUjeBxz/uMyOhIHZ66kRVG8YYQVw6CB3vnoVm+
	 KIV0ctn+gnLDoJA9YHX654ML1Fpioc9WVny54fsH8OKCHO1AM+xaaKeyuMlow7VAKf/vy
	 65KuSuM6p14e7BaE1gXL55zbjBb/su2PaMBzsh1gYq22PLnSWDxf8+c+M7EDry7c18g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KeoI6qy9;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 496C8606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 10:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 496C8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KeoI6qy9
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so8006a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 02:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551544; x=1797156344; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2k7iWPyPRrheqdxd6JeJQqaUUlXWHZVJFFiD9oIGCmQ=;
        b=KeoI6qy9DYOtqDvHU28gTfgcMx0wr2UtPWlhYepZDDPU9PeMrTpwuis1wHNkxHy4vN
         DR8/idyKU0wnKq4PsEjTpsjnJ0oySHAjlRQhpzcdfhSlifktlts7aM9XdZiHJbpRPm7X
         tzRnE56YunAsOwiuqzh1nqBOe+y+FFp+6dB+jfTARC65eGG3X06dUW44iRZipvqai6C9
         nvgYtDypD7JuYAlquRx3M7kggIFZan2yVKnzHCqqYuYeZzRpdh/NHMrr5XkeLnI/vRgS
         Lvbai2wuaOTZeh6G5yMSYmSiEPH4nXA9P5yd4Aly1KhyvdBbo2RZgXK4s/T2Qu1muQCL
         LHUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551544; x=1797156344;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2k7iWPyPRrheqdxd6JeJQqaUUlXWHZVJFFiD9oIGCmQ=;
        b=cpfMAhfUDMlC5R9prv09YT7kdoSQQRt+o1Kz9vaMQR/rba2RTOOfdVaAxYIY42cDUG
         ESKWEDc3qd7ZekwFceKx07URC3qu0zozO8SsdAvCo8ZiKvdJFRk3RGoTEd3cROPRYvdZ
         mbtKPYVUFyP8Io4suqxdV0Jy8uruhfGa3qgwgBPIjyZeIoC3BirQr1uSb21HDVVw7VDL
         FgpVHq70HCsovPk8hv/BfKnhcyKn27Hwl6NPnsaMlyb3ckRV8yommGRaaG09k+ftT6lM
         i6i4RkEzLuj59kfj+bq8aYOS/IEXetU6hSEJHcsynYRmhXCgRbJh5k5HiEbiFEhTFTWM
         22+A==
X-Forwarded-Encrypted: i=1; AL+hErGWTyfJcVbJ6Pu6GH1DmK2uOdtLDWoSSM5pJ7+9F48TJwekQF0d14J82nKQKJeLMIQTuPEKcu2X1yJHmvU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/csGQYUjTeRvuIPd5Sz6MuBL9uNX33fdxlDRt+JzZPQOlQs48Z
	NWWzPBK4H1o1nsO22aMswD74/7HzeA2bHadNllZdLFOERVX0hOU0lZ5X
X-Gm-Gg: AZFdTZclF1qEe2mcV6dJ/6eYIG2NJWwy1YeWvmK6HLfqe5Q4xcyUwm5LKdsxeBTDIMR
	Fx5u7a/2fqufggL6XrUBpo/Ygw8xAwvW08UWccKZpL0Ej/b0EevoIBVmJ2nInBpupvGF2K/usXe
	NPtOtN6l1B9x6ke/T57t0TwZKZb+V5FgLLcJzYsJQWH+u0Pv/55V9jkYSnemumbEfLkTiuQhwJ1
	ya7jsQILxkg5iPAoq3ykArrgAv5DG34A7RKT6IdvoOK3vTY505O9EfvpJk2MaS8pmJ9kD9gs7PS
	3Pr+PrZ6wAurP1ABEqlA/o0VJu9cyhMWTWfdLPXy3CX8oB6grEnWUQV/spD6JI9cDaaRuVg+Igi
	SGwPBslaogkLkC7UKBVGNH9HfrBVngJctARjBgiBXFbeoHvvHCK/Ae+uVCVUX/JXKYaVSnakU25
	JAPJcK02U1maJdY8iGz3X/6SsAn9ArCeOUB25Lf3JO4u7QgacUsXpLNMkwPGRp09sMkvf0KitLq
	NoI8UKoVb8SwCLmXkRg4DXJ0PZ2kHy2Cdt37FR2VQ5b40LSCVN/KjrboAxppdIoCiJyZy16Ty8U
	hzHGrdaM+URbymB7riXfwcmigu+Jf/73TJLu9IpxXU6taWlPG29r+b4+f/nGIOQ=
X-Received: by 2002:a05:6a21:6e97:b0:3fa:df2d:d3e2 with SMTP id adf61e73a8af0-4156193a7d7mr7242787637.16.1796551543712;
        Sun, 06 Dec 2026 02:05:43 -0800 (PST)
Received: from localhost.localdomain ([114.84.101.251])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce123809ea1sm3773783a12.30.2026.12.06.02.05.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 02:05:43 -0800 (PST)
From: Wenqiang Zhao <berringtoni36@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>
Cc: David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Lothar Rubusch <l.rubusch@gmail.com>,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wenqiang Zhao <berringtoni36@gmail.com>
Subject: [PATCH] iio: accel: adxl345: check ACT_INACT_CTRL for activity axes in IRQ
Date: Sun,  6 Dec 2026 18:05:13 +0800
Message-ID: <20261206100513.89195-1-berringtoni36@gmail.com>
X-Mailer: git-send-email 2.50.1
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

In adxl345_irq_handler(), checking whether to read the volatile
ADXL345_REG_ACT_TAP_STATUS (0x2B) register before ADXL345_REG_INT_SOURCE
clears the interrupt mistakenly tests ADXL345_ACT_XYZ_EN against
axis_ctrl, which was read from ADXL345_REG_TAP_AXIS (0x2A).

In the ADXL345 register map, ADXL345_REG_TAP_AXIS only contains tap axis
enable bits in bits 2:0 and TAP_SUPPRESS in bit 3, while bits 7:4 are
reserved and read as 0. The activity axis enable bits
(ADXL345_ACT_XYZ_EN, bits 6:4) reside in ADXL345_REG_ACT_INACT_CTRL
(0x27). As a result, FIELD_GET(ADXL345_ACT_XYZ_EN, axis_ctrl) always
evaluates to 0, so whenever activity detection is enabled without tap
detection, ADXL345_REG_ACT_TAP_STATUS is never read and pushed activity
events always carry IIO_NO_MOD instead of the triggering X/Y/Z axis.

Read ADXL345_REG_ACT_INACT_CTRL into a separate variable and check
ADXL345_ACT_XYZ_EN against it. ADXL345_REG_ACT_INACT_CTRL is non-volatile
and initialized during adxl345_core_probe(), so reading it in the IRQ
handler is served from regcache without extra bus transactions.

Fixes: 66a1af6d8a63 ("iio: accel: adxl345: add activity event feature")
Signed-off-by: Wenqiang Zhao <berringtoni36@gmail.com>
---
Testing and limitations:
- Linux kernel Kbuild compile-tested on x86_64 (Linux v7.4-rc5, GCC 11.4.0,
  CONFIG_ADXL345=m, CONFIG_ADXL345_I2C=m, CONFIG_ADXL345_SPI=m) with
  `make W=1` and objtool:
  * drivers/iio/accel/adxl345_core.o, adxl345_i2c.o, adxl345_spi.o built
    with 0 warnings and 0 errors.
- Host reproducer extracting production adxl345_push_event() and
  adxl345_irq_handler() compiled with clang -std=gnu11 -Wall -Wextra
  -Wno-unused-parameter -Werror -fsanitize=undefined:
  * Unpatched fixes-togreg (23c47e17ad8c): 6/14 passed, 8/14 failed (all
    6 DC/AC activity-only X/Y/Z cases lost axis modifier, reserved
    TAP_AXIS upper bits triggered spurious status read, and
    ACT_INACT_CTRL read error was not checked).
  * Patched: 14/14 passed with no UBSan diagnostics.
- Verified clean apply on jic23/iio.git fixes-togreg (23c47e17ad8c),
  testing (27bae9cc834c), and Linux v7.4-rc5 (fe6ff8d5d675); full-tree
  checkpatch.pl --strict reported 0 errors, 0 warnings, 0 checks.
- Not tested on physical ADXL345 hardware.

 drivers/iio/accel/adxl345_core.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/accel/adxl345_core.c b/drivers/iio/accel/adxl345_core.c
index 6c9080d88..66d96c230 100644
--- a/drivers/iio/accel/adxl345_core.c
+++ b/drivers/iio/accel/adxl345_core.c
@@ -1789,6 +1789,7 @@ static irqreturn_t adxl345_irq_handler(int irq, void *p)
 {
 	struct iio_dev *indio_dev = p;
 	struct adxl345_state *st = iio_priv(indio_dev);
+	unsigned int act_ctrl;
 	unsigned int regval;
 	enum iio_modifier tap_dir = IIO_NO_MOD;
 	enum iio_modifier act_dir = IIO_NO_MOD;
@@ -1800,8 +1801,12 @@ static irqreturn_t adxl345_irq_handler(int irq, void *p)
 	if (ret)
 		return IRQ_NONE;
 
+	ret = regmap_read(st->regmap, ADXL345_REG_ACT_INACT_CTRL, &act_ctrl);
+	if (ret)
+		return IRQ_NONE;
+
 	if (FIELD_GET(ADXL345_REG_TAP_AXIS_MSK, axis_ctrl) ||
-	    FIELD_GET(ADXL345_ACT_XYZ_EN, axis_ctrl)) {
+	    FIELD_GET(ADXL345_ACT_XYZ_EN, act_ctrl)) {
 		ret = regmap_read(st->regmap, ADXL345_REG_ACT_TAP_STATUS, &regval);
 		if (ret)
 			return IRQ_NONE;
-- 
2.50.1 (Apple Git-155)

