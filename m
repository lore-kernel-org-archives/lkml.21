Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796453059;
	b=47ire9z7BfnUlk7JDawBT5HTeazBn9NNs9z6Q19RtIYkmX+Ejs2NICL40ld6nIX1ov64
	 bIvEbdZT0b4gQCWCNNyZSd+9EJsCLNFOSJCAeeIcguz0CFdCCYMPorZU0gLOJxN+sGq3m
	 72NdVPY0+j9CG9lL6lcr5BvtUuRuyZNtItkQKtSoqzWBIuAo28772ujSgVjhoWNCXDJlp
	 HPJAW8NMBpxCAu3akM+amjD8bQ19R2fCNVxb+gLz6TTi4Mcoym13ofOlQ0fpH9k1uNKMp
	 xD0Mbnat2qnR5SeKfMNz16DuOpMVQRwsyyJh0N+CgCT8bKRB253mbsMfckyqsU93cAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796453059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YrfRtXIkwl5+6NMdVgXF42nNcxIh1JawTrvxr2MHpBc=;
	b=3d1/nyP0rmdY5C56w7tNrWxFDiWOn2mRTh7z0X++B4pgU8pNGc/z2Xn63MgBs80w8Vwd
	 lbq0IoDK3HfITx6Z67mlFWHfrf/brJ/idU6ekxSARVjH2MjJsDJhg3xPvGL6Qsv1tMTPz
	 gHeD1MAlJwDnoMFp9Pqbdn1IMkqXBxi0BYrMWFkwNNkt9CGqtXVkUOT/hT+2LXH+h1jIz
	 cQpSJQ2lG7tLmlLBd6laXC6P4LFtR2wFP30vhv7KPg4bkHQbkcLE3x4DoHB54IIMv0ccC
	 BrHV1QzsG/eeacCRqAKHJhlP/Fzt/CNP6kBjHz3he7Br581GMIWyfJmLK+j7beu4LmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nrLUQ1VW;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F4B8606A334
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 06:44:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F4B8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nrLUQ1VW
Received: by mail-pj2-f10.google.com with SMTP id d9443c01a7336-2effa00323fso6741685ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 22:44:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453059; x=1797057859; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YrfRtXIkwl5+6NMdVgXF42nNcxIh1JawTrvxr2MHpBc=;
        b=nrLUQ1VW9D6CHsVaZ7pDBDujBGyllsxtG5LWWPYr3gU02af6CB+hLyT2cG8/DV9Z9u
         GZZmplTgGS/23ToU6zheyCRxyYOlDSZreoOAsdG2AB0OTMKghwx79Wc4u5pgL6kPLZnm
         tvZ7i+LX/W0yzQQAzaxJjzsfXhgyV7OehN+J/s883vPus6iKc3kJzXLNsC0JM4jv/ePI
         VvJRah4+QZW4fF0SeVT5fcf2646vUr8I5j80TQ6HH0Qjm12mhfCXWFCVl24upLS0wNiI
         fn9kS+1zhtBVZd1u6wO1d9u75xWmdoipOGpF9wvpkQJH2lZK09IYIF0kPUj8IX0duZoy
         rlqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453059; x=1797057859;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YrfRtXIkwl5+6NMdVgXF42nNcxIh1JawTrvxr2MHpBc=;
        b=C9yba5nDvab7uEK4hlSs0EzQudnG5FM7L0yww5too4aa10XrlqXAgB+0WIK7zUokly
         M6EvV9RvrjTQ6XsvJCOYlctH/HsXIKmvaiZM7QQuMaNEYEnVL0SrJ7xYXpCL+HyhvnAX
         EXZ00//wwxmpBF7QSiL9t14P1/Aa+4nEDDcLCEHT6QC4trn0+zc57lpgEkdUKo/Upb+b
         SrNH4wff1OoGAizabN/kC5Z2kMbryPyFNJsvandCzpSBj0kSYV/kWYvuUz+iusQCaRur
         A4YXYAi1c40jCTG0vIvp20aVL12XlhadmPU7oeAzc3IiLp6sjUXGRJxvqCgGu+H3XFmW
         UewQ==
X-Forwarded-Encrypted: i=1; AL+hErEGuCpAt5W4hSK/2XUXp19FpQzHPWyZ7IOT9KBgs07ka3nCOv3KIjzzmOuSlITpGHz2vZgaTvUvdWLAJSg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9hhInRe/o3bZPU5Afw84rA7SOR5obbHABR32K/jW0ynEa4tqPw
	qmeF+wJacqtIaMtU/f+e2m6k9t2UrTKeTa2Gno3HBWsbO2kQxtswaIok
X-Gm-Gg: AZFdTZec26o/dJbe7w0F+iPJXYPIpjhmAI3Sy9TKcEjfglWMoYPdQ01eRbfvSHYSi7d
	Fz04a3VU4xzuFh23YrCCqCXzw1d/d17UFURjEoit2eXXR8cNUnu47CJFf/NbxhXLVzsrrRI57Rx
	Nwo3qeKkGx0vVKiHrx71EaAHrNPPZ+fey4i4p6x32bhqo1FWwmWCGTyYhGT9Zgltqo+2tK0ak0m
	KhUnUVStAUPjUyRDYWni2aTQ8M0P9uKKilFn+ljNHXMiFNC6fS8B3KmyqaVIwKc4b2iSlWeytBr
	uFvKKvePNEtF9QnP4RZfdYFI0ENyZRnMMdsx+y8FCmd1wLLdJa/2PX2UceBJreIGuFC3oTDcEYl
	LFtn+CW/6gJvOglOJmSKOWVkAB3zlzdMDTBenlnm7h9FpdPyMHZjsTaB89ep/NLasDKbR6pWQaa
	BTE2cW5lrRHvzOzP3tJvBij/mas1xwTuYfFwz4kiWO6ve0kivZfmUszgIRRcXHP/98QbLaFv9Xf
	VnvpJflH0iug4ml/b7M7c6KTWDALSn/CmGDV9XZoJ+pcsEYaYd77oEYDdl0TT+TDwpPagiwZ0to
	HGMrY+7Ulgwnbj184Ooe0aRSv8vtKtGKBqdBfJS+U94HA0HhN8w=
X-Received: by 2002:a17:902:e752:b0:2f0:22b2:bfe2 with SMTP id d9443c01a7336-2f1ba10967cmr39156875ad.31.1796453058735;
        Fri, 04 Dec 2026 22:44:18 -0800 (PST)
Received: from AERO17.orionisli.com ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78f9d99sm23235125ad.16.2026.12.04.22.44.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:44:18 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 4/5] reset: gpio: derive fwnode_reset_n_cells from platform data
Date: Sat,  5 Dec 2026 14:43:54 +0800
Message-ID: <20261205064355.137581-5-cyan2254650260@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205064355.137581-1-cyan2254650260@gmail.com>
References: <20261205064355.137581-1-cyan2254650260@gmail.com>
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

reset_gpio_probe() sets priv->rc.fwnode_reset_n_cells = 2. When
drivers/reset/core.c supports devicetree GPIO controllers with cell
counts other than 2, __fwnode_reset_control_get() hits
WARN_ON(args.nargs != rcdev->fwnode_reset_n_cells).

__reset_add_reset_gpio_device() passes &rgpio_dev->ref_args via
adev->dev.platform_data. Set fwnode_reset_n_cells from platdata->nargs,
falling back to 2 if platform_data is NULL, and guard
reset_gpio_fwnode_xlate() when nargs is 0.

Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/reset/reset-gpio.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/reset/reset-gpio.c b/drivers/reset/reset-gpio.c
index d11d1d6de4..661ab672b1 100644
--- a/drivers/reset/reset-gpio.c
+++ b/drivers/reset/reset-gpio.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 
 #include <linux/auxiliary_bus.h>
+#include <linux/fwnode.h>
 #include <linux/gpio/consumer.h>
 #include <linux/module.h>
 #include <linux/property.h>
@@ -48,12 +49,13 @@ static const struct reset_control_ops reset_gpio_ops = {
 static int reset_gpio_fwnode_xlate(struct reset_controller_dev *rcdev,
 				   const struct fwnode_reference_args *reset_spec)
 {
-	return reset_spec->args[0];
+	return reset_spec->nargs ? reset_spec->args[0] : 0;
 }
 
 static int reset_gpio_probe(struct auxiliary_device *adev,
 			    const struct auxiliary_device_id *id)
 {
+	struct fwnode_reference_args *platdata = dev_get_platdata(&adev->dev);
 	struct device *dev = &adev->dev;
 	struct reset_gpio_priv *priv;
 
@@ -71,7 +73,7 @@ static int reset_gpio_probe(struct auxiliary_device *adev,
 	priv->rc.dev = dev;
 
 	/* Cells to match GPIO specifier, but it's not really used */
-	priv->rc.fwnode_reset_n_cells = 2;
+	priv->rc.fwnode_reset_n_cells = platdata ? platdata->nargs : 2;
 	priv->rc.fwnode_xlate = reset_gpio_fwnode_xlate;
 	priv->rc.nr_resets = 1;
 
-- 
2.56.1

