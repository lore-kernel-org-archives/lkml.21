Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820230;
	b=Ps4UmG4qITTLn0K3uruGEAtJRFNR6O7ZzVXsug4RhNZef3fr+mcf5vmx6/XnhD/mF/9f
	 Z9cHTCZm8RSTrpFOaw+EAcy9mI5FaWZVzSHQhTYtoZ9lg4E8Q9WuCgEzyaChYpymkVsdz
	 aoh7J774UBxRtRkcDmjZXmzXUNXvtqoFAq3/0DYHt1PC/qPtPU4UPg+WCS8b+LM/PIYG0
	 dqlink0rmLReq7LqgmzYgGORePtomIfyf4ibCg8VdyxHsLGDf+qDfE9wH15wtGcs6IQVD
	 ih9PUN8BTISBJS9PrUs+S5gevJd5qr3q+GC6Em7z1X5J98aXTD06A4BvxMJp6w1npEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MPltq+8iMv9ObWvN036ttRyROhbKMC3sPFiCrv6/gKI=;
	b=dm6JTBdpqcfdHapRk1Z3y36zGcoG4t5x+k1V8Nw/1n3yC+CAK3AnZ06fFOdsTN2IfZxa
	 16njElnY0CZHZRh9g+X+X8mBqBsX1Ew9tVMcZe+BWd4tOhO9zb+lY9kw4xdX8lz93wkX2
	 dsVa4eBGw/rs08SUxaCslEvzjU0kNvGzGdV7P8Il7R/mmVgcLGsHuWLszPm/UzGi0NQS7
	 N5Byf+bSZSTTRpTlNWcWC6V1Yek8cm0v9Juk8zxsk1S4kHmZetWty3qmCyzsmJ87LNyLb
	 cJSAbaMb2GzVSpNF3nZGaYpsFbB6OGqZ2zKJcdIfCiXluxUTi6CE2ZCTLzJqQjUbmqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UV5sgv6r;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B811606A335
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:43:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B811606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UV5sgv6r
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38190551625so1316093eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:43:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820228; x=1797425028; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MPltq+8iMv9ObWvN036ttRyROhbKMC3sPFiCrv6/gKI=;
        b=UV5sgv6rTlzfneMNbQkN8AZrrSLmlj9AEcqlFF7ljJLQiANOVKYw1EJhwvPwFWYXEs
         2Mz1Wiryp/uXjw/3E4HFQ3lX+5LM4u9LGP8FV5qsBL/OqUJ1nWeOO6UbNIzMM2VIi0y2
         d4YjuiSHGMIXsIQk/+NfPfi197Ks1Hty02mEz80XQrnIf18yNM0evEdWr2+lpuoniZCl
         3GM+yYHKKOoxUUQ3xISsx59+dX1DfRoqHpPX1VPckWaHug/NFNk9a/skR5jBMQZDqvnj
         YxCV+1OCsJvCjdypjPSrqeWU4VOZyufopC7zKIA3XBPKxKnZw7YE1eJLlbPCpilpJ/cV
         4sGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820228; x=1797425028;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MPltq+8iMv9ObWvN036ttRyROhbKMC3sPFiCrv6/gKI=;
        b=QzwKlkbSE74Xzjr7ZtAlFgEz8GyhgHf74xz2KSYv/rUr7S57ZqWgIhiFWYwr8xXvXf
         L0EFdOps//oNJyhktG8lWMcb1dnz5kmOX1hSd3SKvcly+lQEfWF1aZsaIMG7JhzL04+t
         euD5I67rjfjbE+y5EvxdqzzWFQiH/8x2NJMxeezfg0kjpoNJWMU7hlsEmubKTQ49yEzq
         zJSUVFkwnSJXHyoCebl1YGkn2kbb6gs8gBzwmEhiF9jkmB61UnD53G7HcVOZGFr+MBEn
         2JTf8QlaT9g7s048N8e3vcObOeWOUf7c5IE3eHYwoI3M0k+WgIm/E72ZVXf/HtUUn+aU
         hDDQ==
X-Forwarded-Encrypted: i=1; AL+hErGj/EMFCfytxMjvvvJFcT93P7eJ37OuDru2Utg/jx1KMa9jx8m0qD4q/utMq6RWrmJspeK+NJrPih4QnSU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF25gK6ZqjNLkSet2RDSKz+X3z62SxBAPA0u1Klz2PPmdFUn61k
	YMDyYhKVrXgqfnu7CJWpvjruCkricgilvl7nRHdyMkq5h/9/AR+47tg=
X-Gm-Gg: AZFdTZfrB6owh0zQNDXJruohPNxho3SQ1lAtVEgnLtFkesxLSQ9xkzuTSC1W/FfIVHx
	8XgwwOx2X+99DZFSVOl+H2WEMvf181WGbsWiRT9pY/0xedW78Ar8ZV+sk0h2NEZ+IIt21PJBbJu
	fKMi5bfJuLlzIXpTry5h87QuNVTzgEPxKdSq8+4G5fC0XlhoIrHOiaAb/nFIjZoIFGHRjjbv8bS
	aLi8pKyaD2xBkofN79svvteTxJ9c7JBPj24KBeXnIcc3Fn4IKahK7cm4u1i3BI1Utc/VRdxn8xt
	hPT66v8iAzw7yK3/wEC0mim+XCZak4Z5d3J+KCN2gGO0N8ka8sCPQPC4DwPBZmS/HwgeDV+ARi0
	fWhic/UM7pQLaZENNx1CN6UkRc9Bu7yPauvLxaRXXo6umdgh8Q14cDD8R+tJ30v6sRwzEUSFCVO
	rlbCErl1ez6oaSpmOCAoGOU/1lQ4lpOqoC90vlbI87qtKgoajRfOwiv+xTVXKGwO3Rq2y2yFjZe
	60+3Ne3vMRiac4IuoaCE7zreXi3ZrIbKlvzYlZcD4+AWaruoTfMw+yvFQAyjfTNb4enJvnta1Gn
	Sn9Il4TJXE84YfncSW/T0PfO4tv24LoaADd50ONtCkxL9rwaFWnXLFqfbyXasSBjwgzn
X-Received: by 2002:a05:7300:8cac:b0:386:aff0:6109 with SMTP id 5a478bee46e88-389bc42a672mr3575487eec.2.1796820228180;
        Wed, 09 Dec 2026 04:43:48 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:349b:8648:5d3a:33e0])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6af15sm8596959eec.11.2026.12.09.04.43.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 04:43:47 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: radio-timb: fix I2C adapter reference leak in probe
Date: Wed,  9 Dec 2026 20:43:42 +0800
Message-ID: <rc-900-20261201-vc-355-3b35855dca92@gmail.com>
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

timbradio_probe() passes i2c_get_adapter() inline to both
v4l2_i2c_new_subdev_board() calls, and i2c_put_adapter() is called
neither on its error paths nor in timbradio_remove(). Each probe that
gets this far, successful or not, leaves two references on the adapter
device and two on its owner module; this happens on every boot with
Timberdale hardware. The I2C bus driver module can then no longer be
unloaded, and if the adapter is removed, e.g. by unbinding timberdale,
i2c_del_adapter() would wait forever for the device to be released.

Get the adapter once, fail the probe with -ENODEV if it is missing
instead of passing NULL on, and put it once both subdevices have been
created. The I2C clients keep their own reference on the adapter
device until v4l2_device_unregister() unregisters them.

Fixes: 5bd8d2abe1ed ("[media] radio-timb: actually load the requested subdevs")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y, CONFIG_VIDEO_DEV=m, CONFIG_MFD_TIMBERDALE=m, CONFIG_RADIO_TIMBERDALE=m (object only, no new warnings).
Not runtime-tested.
Trigger: every timb-radio probe on Timberdale hardware at boot; repeating it (unbind/bind) and removing the adapter (e.g. unbinding timberdale) need root.
Found by our LLM-integrated static analysis tool under development.

 drivers/media/radio/radio-timb.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/media/radio/radio-timb.c b/drivers/media/radio/radio-timb.c
index 534bb40bbe41..a90e6d41e4fb 100644
--- a/drivers/media/radio/radio-timb.c
+++ b/drivers/media/radio/radio-timb.c
@@ -88,6 +88,7 @@ static int timbradio_probe(struct platform_device *pdev)
 {
 	struct timb_radio_platform_data *pdata = pdev->dev.platform_data;
 	struct timbradio *tr;
+	struct i2c_adapter *adap;
 	int err;
 
 	if (!pdata) {
@@ -121,10 +122,17 @@ static int timbradio_probe(struct platform_device *pdev)
 
 	tr->video_dev.v4l2_dev = &tr->v4l2_dev;
 
-	tr->sd_tuner = v4l2_i2c_new_subdev_board(&tr->v4l2_dev,
-		i2c_get_adapter(pdata->i2c_adapter), pdata->tuner, NULL);
-	tr->sd_dsp = v4l2_i2c_new_subdev_board(&tr->v4l2_dev,
-		i2c_get_adapter(pdata->i2c_adapter), pdata->dsp, NULL);
+	adap = i2c_get_adapter(pdata->i2c_adapter);
+	if (!adap) {
+		err = -ENODEV;
+		goto err_video_req;
+	}
+
+	tr->sd_tuner = v4l2_i2c_new_subdev_board(&tr->v4l2_dev, adap,
+						 pdata->tuner, NULL);
+	tr->sd_dsp = v4l2_i2c_new_subdev_board(&tr->v4l2_dev, adap,
+					       pdata->dsp, NULL);
+	i2c_put_adapter(adap);
 	if (tr->sd_tuner == NULL || tr->sd_dsp == NULL) {
 		err = -ENODEV;
 		goto err_video_req;

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
