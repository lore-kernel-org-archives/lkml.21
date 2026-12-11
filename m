Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969258;
	b=hbR/s9ErveOViImTvOdtDHQOBJ0mop/NTQSW7j71NthL7hw6L/ZS1Yp+aH/WLcwN6FI8
	 O8lzldC5TssosBgazjg3XENp7z/LPW+5z5qrXvABkDq27uGaOueCGn5+prmowRZQjXFCs
	 3i+799exq25cUUcqqt6uC/9JZVE0sCfOQbCDd0wcpxh8YMZEeZnvsZC3RfYMe29A6iNah
	 dpKie8WZ7A+OQhoDv6LWcGrZDngd9i4pSioCj1bsYhIdfv1E11vFN5LAp1c5RgiW9F4A6
	 ic1tzC9EWxSBn2WD20dlFJJ8xqRUS46MFdjts4+cLb8VqrFYucvWcyvcsRoG42BGQ8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iW5Y6DSmv3mo4M8j1f3fncvFLgJhUVoqDVLP18y5N8Q=;
	b=xeOAX6+uhCoZrYnfmkjboLM14ILGvNdDKvZmVxFUGvY0Cmlk9fQqC513xozkcRU1iKwE
	 LBHLis9nqDcbnGcwM+xBQNbyktRU87Ax0nFH8wlRSIKTV80D2z2sZg30+G42jbyDdwsI1
	 ZodD0yzjSXScdGnFsRHnEkRrVfp046eIele9gMAJIpncStZMZ1hJYyXulj8v1HO5N1S2v
	 aSC8xDfRPgzsw2B1e/UiOsOWfO02SRI5bYDBMMiy2cXU5W7iBa06Ov7moaxR9JtK+a8HO
	 KMkGiIgn4wUWn7O0vQY7HiJ0BQQXKz3tdNGNWrLTNyqrX+rN2WLuqV+PrNf806iXVIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nM6Ngqjl;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A63606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9A63606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nM6Ngqjl
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0481b35c9so2311255ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:07:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796969257; x=1797574057; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iW5Y6DSmv3mo4M8j1f3fncvFLgJhUVoqDVLP18y5N8Q=;
        b=nM6NgqjlfoMlXrlEzL0TWWwrfbv5XnvFY+BjzYsGwszoXY+cdZ/ANs/UTDkgaWmY57
         FAulKzG1J1BQ+BOyePg+s5PD5oQvCMvpzliKHns86X2opdZYyhYcSWKTREILLqsfEfZx
         0CV0JLqkb9/hRN9g6Fp/VFLxDV8tpHwdRlIb2ssBp4Qtgd1E8/1CJuAexhFYrjfpDy/d
         AJyBLiRXkw0AZSSzgQlMdLolnyLYBMsbG5rqS6U5ybKHVFgaEkvM3fz37U8a4JvTFgVO
         cltHWwYj7Vz/w2/nZ8KDixTStOrXYfCpDuTQ11FdAjXLJCOZpmtr7l8HL+jRtXQV3IFo
         B/pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969257; x=1797574057;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iW5Y6DSmv3mo4M8j1f3fncvFLgJhUVoqDVLP18y5N8Q=;
        b=AQuMHuNgXHsUOO0b3t7k2/bzG0eEVr3/4/EN6Pz9ikUDUKpP2syZhdu/u/L0BVn490
         QtbD2fEdH7BZY9bwht6zQcTytBXpBx39Jru1vSmiKnbtEA3RwpT7dYLYorrdRXPWyYc6
         q8EjONa8zISwfB7Hyryh+uvAoG3hAajEMzfZw1DMM1RUn9wk1gkXKLV8pV1+wBYc9nIV
         3tJC+t+bNVFLbYYKS9ou/uq4FBvAmKdAYifqbFzmEoCU8p4/0U4oKNO7GWRbzx0IpuHR
         frs8vxPRTwbHP2I+mejmGe5kJGlVVF7ES22g7vmSbOvrD+FD5FrODrdxp4OGTSX1SEfz
         eKkg==
X-Forwarded-Encrypted: i=1; AL+hErFGMjUZgWb+SsdqFsVZOcR6ETj5hfv/xcQTRqmxc/6vahy9E0dR92UvJfbfRyOfqgvVSEcqd9jlXE+spfA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiUgNTCrjI0rh0ftRWeLiVtEgUXRNWMTgGbe7minElhfmG3uuF
	iiziGWVNWZ3xE7WQQE1ZqbyMua6rbRlznuNFNuN5mBfVKwXCQ5ZLd3t2
X-Gm-Gg: AZFdTZe5lxE/YJEVLc2xL/LTbmORZXiVXdh3QBgiWTXm5NhPGqC2/pqyQ/8HyRW/nwg
	7Z0MSnJHmfs60S7jxTgfKBCQUD7EPfzrIIQqn/WWjh3wpPu0/+f0Kac2NYMmLcuCv1CTelyLkeE
	QJ3hUtvtFtv5k8Et8rJ9k6tVATtgnrIr+rh/kiB7Oy1RXGhyIO6HN+pjPzgA3IX+8FpcsufoHU7
	snV9CkKXTQax69sw0dK7sxt7LFpvaTgIjwJER4YHjOdP2ziF7nXCqCynnKX5sDXyrLvmXHxENLC
	a2SYry5Ci8aBhW7mJjIGBf+EoShzbYUW8xvx9UmFI76vYQ4LDqTxjbeKw19bYuuWpFNUf/4j5Ca
	6r3MWptZ8udHj5UknppuK+fyB5r1A5LycsIXJORRepJ+y7MtdZ8Utub1BwlbHxBNJF5nVDlW+w3
	k/zZnS5eCVLk9Ca12rkrNzTVEh5iMXwXWZUq5NY4tT/Jz1vPjVZ6eb+JXd6Gv7EewxFzCTb5LNG
	brUsZwBvRqguHSHUZMC77YHT3wXWwjUQ0/nFaTQAKfIvdvoEq0gzv+kFXQEt5IAcwmwghE10k+2
	BWwLxkzmQcNhzumyt7Cn3HGAavJmsUQU5t0c6j8QBYLMD6Wdx2XTeG4f4U71rEiv7nKiqAUjw6X
	utw==
X-Received: by 2002:a17:903:1c3:b0:2f0:4dea:d2b9 with SMTP id d9443c01a7336-2f47b8fb9d2mr16625815ad.28.1796969257159;
        Thu, 10 Dec 2026 22:07:37 -0800 (PST)
Received: from debian.ari ([47.30.31.111])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d976640sm8705945ad.18.2026.12.10.22.07.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:07:36 -0800 (PST)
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
Subject: [PATCH v7 01/11] iio: adc: ti-ads1015: use DEFINE_RUNTIME_DEV_PM_OPS()
Date: Fri, 11 Dec 2026 11:37:05 +0530
Message-Id: <20261211060715.22557-2-architanant5@gmail.com>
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

Replace the deprecated SET_RUNTIME_PM_OPS() with
DEFINE_RUNTIME_DEV_PM_OPS().

This also configures the system sleep PM operations to use the
runtime suspend and resume callbacks, ensuring that the device
is properly suspended and resumed during system sleep transitions.

The new macro also handles dropping unused functions when
CONFIG_PM is disabled, eliminating the need for explicit
preprocessor conditionals.

Signed-off-by: Archit Anant <architanant5@gmail.com>
---
 drivers/iio/adc/ti-ads1015.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/drivers/iio/adc/ti-ads1015.c b/drivers/iio/adc/ti-ads1015.c
index 0f9244107c6dd..7211cefc731d1 100644
--- a/drivers/iio/adc/ti-ads1015.c
+++ b/drivers/iio/adc/ti-ads1015.c
@@ -1089,7 +1089,6 @@ static int ads1015_probe(struct i2c_client *client)
 	return devm_iio_device_register(&client->dev, indio_dev);
 }
 
-#ifdef CONFIG_PM
 static int ads1015_runtime_suspend(struct device *dev)
 {
 	struct iio_dev *indio_dev = i2c_get_clientdata(to_i2c_client(dev));
@@ -1110,12 +1109,11 @@ static int ads1015_runtime_resume(struct device *dev)
 
 	return ret;
 }
-#endif
 
-static const struct dev_pm_ops ads1015_pm_ops = {
-	SET_RUNTIME_PM_OPS(ads1015_runtime_suspend,
-			   ads1015_runtime_resume, NULL)
-};
+static DEFINE_RUNTIME_DEV_PM_OPS(ads1015_pm_ops,
+				 ads1015_runtime_suspend,
+				 ads1015_runtime_resume,
+				 NULL);
 
 static const struct ads1015_chip_data ads1015_data = {
 	.channels	= ads1015_channels,
@@ -1170,7 +1168,7 @@ static struct i2c_driver ads1015_driver = {
 	.driver = {
 		.name = ADS1015_DRV_NAME,
 		.of_match_table = ads1015_of_match,
-		.pm = &ads1015_pm_ops,
+		.pm = pm_ptr(&ads1015_pm_ops),
 	},
 	.probe		= ads1015_probe,
 	.id_table	= ads1015_id,
-- 
2.39.5

