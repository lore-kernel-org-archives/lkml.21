Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764781;
	b=WRF+hIb7OIxejgPYx1xsZnMn4UbBHArAF3YSmuaVrSblQJGL/ckWib5OHGCv+lx5At2H
	 DEmQ690PqNoW460f1iYJDOZrGAwP38El/YgTHyCnAk9WifDtj1QRT2zyUcy6TTMawaNOv
	 zQ+AGikomMxB6ooMRMQFf41hf8wYq8k6zCZgSBL80CY71rv6eSsOgKGlqkaamnFnXG5l5
	 G6HvTwF95f8AVQykd6EO/PVhSdlw1WW2QkuCZVJKnZ52QuIK215/fXTMqBrzkd6IV1clm
	 PnrCQnnmEAxVF6gkSWwPAt4GkR4xkYDoowZlqnRHS6BSf5tiIrwf7ZGHFfiDAsD8BRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=sFwfkJrvpnq5aBwxL8pvISiui21rA0lcAuPZfWOhRjo=;
	b=FD2txxA1tFxzpGlrFtVul6qxjWPkOGIx50mAPestxoGxDfyHbF1Xt0HfX8+toIWAnyg3
	 964NJElzPUubF1GyM2JMT5doN9FLePL+TVz96+NEhEq7B7RK5qoEn1cg0N3WXcOt7iRkS
	 /uDdA1JjeyImtOnr/71jz3WCXG7jHc2L2Id1o8xYveqNWSVf+4/3Y4fqQ7aFx6Inhg8Dd
	 4ynoWwfDW+bQqmvjW9BAqgV0dSSbyvxQyZS6f+AvzmNQIAxBe4SrAJENfQKFnrc4TLCu/
	 Kwyd1Rysu+LXDlZAoIKJYaMS6PjlwgYlhRcoTWXK7hy3UezKmL29Rk9ADqYQTztAS+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=VYBAItVH;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E2DE606A686
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:19:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E2DE606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=VYBAItVH
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so1301935e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:19:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796764780; x=1797369580; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sFwfkJrvpnq5aBwxL8pvISiui21rA0lcAuPZfWOhRjo=;
        b=VYBAItVHZQI+/jQi+i9I2Qto0IZEv9FhK2UGr3RFAoT77mxGeWP+tq/k8tsbbwn5y1
         fcu2czPJ3UWWDY3lI6dtx2GNLECRJ6YBPFlnPEW3bCYdwjlSldiN2GrZaGKO/7Nc17dG
         jrl/ltWAKU4zb66LRKdF4frXSHUhXiYsj1nklUgF5YGPrRjRo4ICpRIRmqk5+kFDHT4y
         uCnlG/bHdkVAXZUYRNx7A8eu68g03QRsddHtNBeW3pOVXTYWteOZkZt7/Mb+/MpQ58zV
         7Z4EN4FypZK6XSWB8VeS98/OOUxxiwv5VKR/lEcBYPXCRGz11HMVYiIZ5ucDYjmnw4ke
         Sfxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796764780; x=1797369580;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sFwfkJrvpnq5aBwxL8pvISiui21rA0lcAuPZfWOhRjo=;
        b=F937bZ4xU+0ngU2mUY+YFbS0ezj1nUrwZ6XKElyOANbXuhV9pbNDeaHO6OSIfB8UHf
         M+6Rs9vF6ion5P2Eefp6Z1xoemtt5jRgOnZ1GnkO0JIMsqrRl7X3xsLv3PxR6G9gg51o
         y1uZrE3ukl6jhdbK25LuIOAYf0Z6AFRm8uGAg8E48UeAsdfpaexiL+LhDw1EegZJEeB8
         a3VbEnqsTecUrVpjkGI+V7dwc14VKVmDU7q8OLHqNEIUvVqGNohpXFp+XsfYo5jTf5Dt
         Uz6dRy932gRhbdz9iQWHB6AWwnctuTZhVC5QshkDLKkjB9rs0Ij2bLYFHJbb6ZlFysZp
         bCww==
X-Gm-Message-State: APuU4Z8cFowZ1nEoi5XNwn/Lzd3sFp+CqTEyegIRv8lO0ODe8E29xnj2
	BG+IrD4bGta6aGZCn1QxWg+LwjAShpKDNwbgOjCXQv9e0ufkzI5YE19kW9JJgVFNw2I=
X-Gm-Gg: AZFdTZeXG5BRdq9XO0e2S05jKICrHatxBoBvkeYHPJxtPwkEjTm6JHDYK41Qddxt/yT
	s4U6EHfZJ5fE7ANegjP5maFV/dnueReCkKMA2dt27kxidVD50SlgY35bi8qN+9o6NhNceew9jEO
	vbsCf9SaxClJ9+Cdb1ZUxxgCcmtwSjA/2fLAXMQxpsfgauwOdeRB9HwSnaeCuffNq70zkUMagM5
	dgdfdXKslUxqLevTvYHpBRIXhZLwO9AQRimSlXq7wcpR35VfSSn3SaxW13t7+wPmEJo7o6xDK07
	uJH1CtN6lgcD53Zc9ZFOf6717yH8PM2xwmLDr+GlD01HKuAcct8yHdB+fcy7qBAKh6D+tYvcez0
	hjEG2GupD/+JfW8jSk6f6bHXpcM7utV48ZCxzfBlHMqcFZMRtj8oHDmMgqi99GHz2MFpZTYONzJ
	xFRH+cN36STAbHY+djeSxfGOfWdm/iTFuStSZ4yF+eNIJ1If+FOiSp+cHdPvM+32OjU9jzbF/0+
	sXnyQJz4Lk2JowGvXg2PN0aR/kmBohaDO56sL5lKNgJRGP6tXS9SnIkKiOnkmkLZcgAG4G25feS
	1yMlKD8+7YIZuzLTdWrb83XXI9lYMriMcQ==
X-Received: by 2002:a05:600c:34cd:b0:4a1:f377:5c68 with SMTP id 5b1f17b1804b1-4bc0ed594ebmr11437215e9.34.1796764779926;
        Tue, 08 Dec 2026 13:19:39 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc078c209asm92022115e9.1.2026.12.08.13.19.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:19:39 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Hugo Villeneuve <hugo@hugovil.com>
Cc: linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: [PATCH v2 2/2] serial: sc16is7xx: Drop unneeded __maybe_unused
Date: Tue,  8 Dec 2026 22:19:22 +0100
Message-ID:  <9f1dc490997ac0af03be7b2b2d703cde8c9e8aa1.1796764294.git.ukleinek@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796764294.git.ukleinek@kernel.org>
References: <cover.1796764294.git.ukleinek@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=1093; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=sbUf4HaetQKBuHSDptCUmsotryB6GxSyoW8htgiCsmE=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrGHRdQMkfkZta17rZ5YRd+VwTqSSpzB4n5UMHU poe4hDbEPOJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxh0XQAKCRCPgPtYfRL+ TmuPB/0czUBIbEyaryrXI8fym0y53gpt9D6Qfsn18dedOllXE3/i4r0Pyv0Ct1I2M8bR1B/NSw7 kg8NJdfzN4JRPw3N2w9Fey69MNGxzWsgbZ16aLJXS+Zq4j8NYddg8/xfOv+01Mkf9Ri+5FJVTUX 3zlSyJoPNozPZAO01SZ8o78flBC0E+U1wPZoLu/iRNwunfmaVmFp/CwNSf0SOW05p3hlWpodG+3 LYL77cc8a7AcKepieQnCG9bvHUAb2ySQlACMFwPMbq8INcn3BJHbZFv2g7eidmiMBUO1VCEZpA/ a+3O2HYOZTzphTCMuIaecRciKqQ+aLdfvkQP8Toa5itkQ4dV
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

With `MODULE_DEVICE_TABLE(of, sc16is7xx_dt_ids);` the array is used
unconditionally since commit 5ab23c7923a1 ("modpost: Create modalias for
builtin modules"). So the __maybe_unused marker has no relevant effect
here and can be dropped.

Reviewed-by: Hugo Villeneuve <hugo@hugovil.com>
Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/tty/serial/sc16is7xx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/tty/serial/sc16is7xx.c b/drivers/tty/serial/sc16is7xx.c
index dbf38825a78c..afedb89018af 100644
--- a/drivers/tty/serial/sc16is7xx.c
+++ b/drivers/tty/serial/sc16is7xx.c
@@ -1745,7 +1745,7 @@ void sc16is7xx_remove(struct device *dev)
 }
 EXPORT_SYMBOL_GPL(sc16is7xx_remove);
 
-const struct of_device_id __maybe_unused sc16is7xx_dt_ids[] = {
+const struct of_device_id sc16is7xx_dt_ids[] = {
 	{ .compatible = "nxp,sc16is740",	.data = &sc16is74x_devtype, },
 	{ .compatible = "nxp,sc16is741",	.data = &sc16is74x_devtype, },
 	{ .compatible = "nxp,sc16is750",	.data = &sc16is750_devtype, },
-- 
2.56.0.rc1

