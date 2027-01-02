Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798894690;
	b=tSyjhCc1BFIPgxImOqF1eD7IMfcjhFiDqYhLTcervHewBkEWJjhABV7qImbQeZd9aZI9
	 TORMDU2oqdmbrf0X8ILHuF5HW4OMFNpGISfBysnXwmzRqTY5wTenS6OfaXdq0Aj86UO6w
	 qpAr5omWcSfnTTy/Q8LRQO3w+QW3O5nTg6xSmBXJgKhwGXK3iP5oG03IeNBqa1FnHBIah
	 Urmft1Nq3u4lZg0xN2UntkLztlQlTr4lTKOsBwUwRrA9Q+iJajg9TMctN6PuS9UY4RDb8
	 QAYqVK3+bvzwYuYJOQKyynIZCrzbOUdnGahGn8Jc9OZS5aBpQxwx3HATvgwss+6gfoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798894690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JLnwSpb59+66tWylQcCQCwD4Vaq7G+O6p3khJPqZoF4=;
	b=voFe/m/XHimy7lySvt+W+gBHGuQ7aGJT+DGwHoUKxggdGJbWceZbd4iziog5X1emMKFw
	 3+hXiIW9uvHO2Jct3NYYQrcFKTgD41d6TF3c0JiJaIHKAcBW1c8Na/mD1jy/uzAoP0D++
	 hR59GQJU8MNrdSXqJArX45kQVV3b6fXgEmtHmi7VyuD2dj4yJGUPqm4S2wMM1dwAsVsMS
	 YMtGHplfwBJczCOGr5UdZ1Sb9Fo6qRGKWYSq977tBRlqzwYSd90wZvUDhcDsacjV2Pu/w
	 3qIu1b25XMy7oUpDdsUMwmOqdINfx2duQ0UiD8ZqghTqoOFBKsv+P9agxxLV7jRxIUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tg7vaW14;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20B5F606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 12:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20B5F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tg7vaW14
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38ab327ff1bso5885087eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 04:58:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798894689; x=1799499489; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JLnwSpb59+66tWylQcCQCwD4Vaq7G+O6p3khJPqZoF4=;
        b=tg7vaW1454pljf8PG5Pwr7LQkXdJGTzA0iEejKZ5Ho++mtDNqTbzSCyXikac3AJsRP
         pFfwhEUFOfSSivsueMP3umSkRUvcxyX0X75YUDv+BDjtHuvSaGQ9XfjMPWk2TGI0onIC
         NHWoyGzWFUJEJ4Rug1MC2Q1d2vB9a8JdlCcfc0VABzIOXm8JJ8G5nxdQCQVGL5KtM+br
         bRik89jgED44bhxzTm8z+PTIGfiT3qT5Q9aSNzyXBgv2og39nU1Twbt9CeVD8orZFUx8
         sXM8v2mtpD6bjG01Slt86wpF5mKMHeHIZn65XMf07mo0h3T1tdLYwwMiJTwc4ET72+4O
         rtmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798894689; x=1799499489;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JLnwSpb59+66tWylQcCQCwD4Vaq7G+O6p3khJPqZoF4=;
        b=xK6utmmKa+z3fQK8XsBbpkTLk8rEP8aNQ5268Fe5eqtoYgZbqJmsuKmZBSpVPI7qwo
         pBswTmXhxTrtx6QlpjsHd1YscZrUYzp6G2H6Ok9QxrFGnz9yMpNsyKgYjiug/Xewaky4
         oEt5Ke7b/k+cIp8jGGALhPyfY82444aue90MMFrObeafdmq2UY2Mh6cMGbPAksOCnZxY
         OXtijj4OD4Phtl76IvNPzJ8gH30RXVFJZ4QcaV/WGLC+Diu/JBZulbeBCF7D4krne4tB
         hi1DBu9IEs8DCc5RPGWEuG0R2MgSSCxPAfubWi3a/iyi0eooEawH4AO+tysgcX5GREi8
         H2bw==
X-Forwarded-Encrypted: i=1; AL+hErFGqQKSS5yy6U4FRMf17Li6A80NX6ZbnRH0J5cvQrmgLtiNUUAS9ppm6VflTMvL9LeqvDJFgveB/TEYC7s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZsbrcDyme3XNmOyP8rdCR8PjmNStssTHt6iDZtjBd3zxMu2Or
	ionZzxb4WOPby0UtN6yftkmWsGGTfFZdrDqfTm3OpSVO09kgy+7WoUAc
X-Gm-Gg: AZFdTZdao2TJfny/iPrJ4e9ILLPCR/fjxyxf/JK6K5OlTuU+LlWXBRQJX7OX1kjrIzM
	6eISsfb7FjewjYT25+JNQ1u4jIaO12UyKLDt5AHNOQKy3Y1fFlk1yW1SyVSab4TDDa9y/cXGCto
	acVF5xEL8bpm7xbYaCw53zf9N0lB/5+lu91rp6Sb6xSuXoKH3GuSSjCYu2pXMqQ7lJRlnQz9rVf
	6iu93Uujb6fmUC/XaN0KbvujpKSyb0AMfTZsseulalQFeFUgWfpadsGqyziSbU49a/RVu+2Us8p
	8LXE7XnPkpvqv0KbERErWkxx+w29fYk5QLfAOuxoQEShtJK8Bxhd2pesr7xrddrLhdcjbUmR6RC
	IiMLqlvYrpB9n4JRgN68ii854niIjgeaojoCSAaNQh1DRhMj7bVsbGfZSRlkaVSUAKvv3hoAvCb
	mHBJOiHJHLC9wjwaPbAwnjK46Yd/pm0N+OB85A9XHtwmSAtkqb8Vmu84klbszFN4Fi8bVFDa6KH
	jNW9rxbBdpkERG3h3RCUV1WzZey4SHfidcrxsjh8Fao74UmYxI5fLgjzNbC0RyoGpvJyzLPNBsN
	2LG+59KjrETUP8Hfx1yFauXIXATyLDpZnLE7nEMcvcYVgb3vy0IoxN9Arecf2++I82oLOakxvOy
	uzYDFA7xPDiuhfkZOz3bExBHyUbWiLkf45imX/g==
X-Received: by 2002:a05:7301:d185:b0:38d:e85:e413 with SMTP id 5a478bee46e88-38d0e85e6bamr36704175eec.3.1798894689110;
        Sat, 02 Jan 2027 04:58:09 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm84210694eec.7.2027.01.02.04.58.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:58:08 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: Jakob Unterwurzacher <jakob.unterwurzacher@cherry.de>,
	Quentin Schulz <quentin.schulz@cherry.de>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Doug Anderson <dianders@chromium.org>,
	linux-i2c@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] i2c: rk3x: Keep the interrupt enabled during system sleep
Date: Sat,  2 Jan 2027 18:28:01 +0530
Message-ID: <20270102125753.d41d7510c9c494d1@lapis-mainline>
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

On resume, genpd powers domains on in the noirq phase, when the interrupt
of this controller is still masked. If the supply of a domain is a
regulator on I2C, the transfer that reads its state times out after one
second, and the domain stays off. 16 RK3588 and RK3582 boards in the tree,
the ROCK 5B for example, have the supply of the NPU domain on I2C and do
not keep it always on.

On a PamirAI Lapis One (RK3576) with the NPU idle, the log shows:

  vdd_npu_s0: is_enabled() failed: -ETIMEDOUT
  rockchip-pm-domain [...]: error -ETIMEDOUT: Failed to enable supply
  rockchip-pm-domain [...]: failed to get chain status 'nputop', target_on=1, val=0

The power domain driver then waits about 40 seconds for each of the three
NPU domains. With next-20261229, 6 seconds of sleep and the resume took 130
to 137 seconds in three cycles of s2idle and three of deep sleep. With this
change each cycle took 10 seconds or less, without an error.

Request the interrupt with IRQF_NO_SUSPEND, as i2c-imx, i2c-omap,
i2c-tegra and others do. Also restore the clock dividers in the noirq
phase, since deep sleep can lose them.

The same flag was turned down in 2016, because a client should not start
transfers that late [1]. Here the caller is genpd, which works in this
phase by design. Jakob Unterwurzacher reported the problem for the RK3588
Tiger in October [2].

Link: https://lore.kernel.org/all/1737869.ycGphUXI8X@phil/ [1]
Link: https://lore.kernel.org/all/20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-0-cb12621c1fb4@cherry.de/ [2]
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
The test kernel had a few more patches, for the NPU and the USB PHY of the
board. They were the same in both runs.

Jakob, in your RK3588 Tiger series you kept the GPU and NPU supplies always
on, because their regulators cannot be reached in the noirq phase. This is
the I2C half of that. Regulators on SPI need the same in spi-rockchip,
which I cannot test. Could you try this patch on the Tiger without
regulator-always-on for the NPU supply?

The 40 seconds per domain are a bug of their own in the power domain
driver. I sent a fix for that today:
https://lore.kernel.org/all/20270102121714.3e60f76134b803b2@lapis-mainline/

 drivers/i2c/busses/i2c-rk3x.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/i2c/busses/i2c-rk3x.c b/drivers/i2c/busses/i2c-rk3x.c
index 6eeab2aa2fb8..d0b9faa70b8d 100644
--- a/drivers/i2c/busses/i2c-rk3x.c
+++ b/drivers/i2c/busses/i2c-rk3x.c
@@ -1144,7 +1144,7 @@ static int rk3x_i2c_xfer_polling(struct i2c_adapter *adap,
 	return rk3x_i2c_xfer_common(adap, msgs, num, true);
 }
 
-static __maybe_unused int rk3x_i2c_resume(struct device *dev)
+static int rk3x_i2c_resume(struct device *dev)
 {
 	struct rk3x_i2c *i2c = dev_get_drvdata(dev);
 
@@ -1311,8 +1311,9 @@ static int rk3x_i2c_probe(struct platform_device *pdev)
 	if (irq < 0)
 		return irq;
 
+	/* See rk3x_i2c_pm_ops */
 	ret = devm_request_irq(&pdev->dev, irq, rk3x_i2c_irq,
-			       0, dev_name(&pdev->dev), i2c);
+			       IRQF_NO_SUSPEND, dev_name(&pdev->dev), i2c);
 	if (ret < 0) {
 		dev_err(&pdev->dev, "cannot request IRQ\n");
 		return ret;
@@ -1393,7 +1394,10 @@ static void rk3x_i2c_remove(struct platform_device *pdev)
 	clk_unprepare(i2c->clk);
 }
 
-static SIMPLE_DEV_PM_OPS(rk3x_i2c_pm_ops, NULL, rk3x_i2c_resume);
+/* The noirq phase can need regulators on this bus, so restore the timing first. */
+static const struct dev_pm_ops rk3x_i2c_pm_ops = {
+	NOIRQ_SYSTEM_SLEEP_PM_OPS(NULL, rk3x_i2c_resume)
+};
 
 static struct platform_driver rk3x_i2c_driver = {
 	.probe   = rk3x_i2c_probe,
@@ -1401,7 +1405,7 @@ static struct platform_driver rk3x_i2c_driver = {
 	.driver  = {
 		.name  = "rk3x-i2c",
 		.of_match_table = rk3x_i2c_match,
-		.pm = &rk3x_i2c_pm_ops,
+		.pm = pm_sleep_ptr(&rk3x_i2c_pm_ops),
 	},
 };
 
-- 
2.98.0

