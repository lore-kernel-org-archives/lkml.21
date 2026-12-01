Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104364;
	b=WfSoTkTbfbDMQkc4/FQyHTt2NqLGZYe6gGUApvWg6JaaqIUuzr32rgViSTAdtfE+jEQn
	 ZunP8N4F/359F0tt2qLpLyw4BD25gmJB5Mr2BHmkVn4lziLFLdCh2tWtZ0eiDzuJdSZWd
	 WdZ3cIG6NXEq7IrML0CxnCpnmW9evBgfl6Wwg8029DNrq2MJCWEIhd7kiaLc7PyvEvvLy
	 XUxHunbSa5t9K/Vf8ZCdnYLvZHNQMf1k0AP2Is+142hlI+B2UMWHGkWPnygzWSZ5gM0s8
	 m60bQVMt9tpHUpg1TUNdr+IfKBTwh7Od1K6fDSADLaUYLJUhY9LE9mci7jsx5PMEXYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=adguTtf+Z4nZNEq53TnsGh9z4eClLy1P82AnxExSukI=;
	b=lJj2V60nFqtVQlHcW9KsbOYt56YFPjoHksu2zYhGczvG3EQtCeq+WCOnZJxn+5hm9s9Z
	 3i8fIiQmMzNUOPg1hVpcnrRCq33yUZJvBRkWG+T1u28Ict2Ju5wF37ZgivVxFFpcUPLKJ
	 t5+ykCskk+atKHLKWw6DZvF06qhWaT2VGeFS3TqhVTLYySZFq3UKwX+VmfIQvXfoggMel
	 i3brXpT5xGNPJfXs+P2BQJyN5s7HWVKSBxtO/87dFFulyHsdMnKiXuZo75PKCKk8lNJ8/
	 MNSQsRGHxXTdhJZKmnqe3i77FnAvDZkdFnIef1TtCRkuSYUnWaVt8IqmkgnyW2JcgcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pZcjwCI6;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD143606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 05:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD143606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pZcjwCI6
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386c4d2e2ccso11059554eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:52:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796104363; x=1796709163; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=adguTtf+Z4nZNEq53TnsGh9z4eClLy1P82AnxExSukI=;
        b=pZcjwCI6pp0lC77BKkS3s3tNBSuTjUobcwEZ7Ty/8oiCJ8GL9o5otlNfNDMfAs5eI9
         k0bYUAA1RDvoUi4WFCG4Y0tvOCF/hX2+vOJA76OsIg3uqwD/lY4CazstFpnADZUa22Dn
         GbkpHQNlfD3p+GLfjVqwXt9J8iVbIxhg7cvIIAD9SoqOosUSZDDctkS64C9R42WJHbzM
         wuIRbG516vWXEv+izLv7vFDDa84XdyghtPrSOTmjW8iaFCjLVYH3H96SbxUZVY6wmrLs
         PuTLznHaD22DaolR+n0LTdo6laWElk3Py+U8vnw7g8JDgFj3g9/8aIJiN4omzIM44EKO
         pj0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796104363; x=1796709163;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=adguTtf+Z4nZNEq53TnsGh9z4eClLy1P82AnxExSukI=;
        b=rDglkmDFd4T6akQNqUZ5vROByzEkdbJUHegV1VahhqvetFTIaDbiCsOcSU0EhAEQVE
         d+GOx05XD2KC9fRSYZFL6iC0YjJqzWbzCsgVnKqP2f/LAzl+WhgQ/N80wh0QBZqHD5M5
         CHZW75ph/sQa01OAQb5Q0bEX8im9x6KxHMrW05psvIhwBWGx/d4F7EzliVTW/FPhSqvi
         RdyLIGVBGYcWao0ebB4inZtpcC4dnMsDfNcsF2NzZxK5EGuE4kQiuw2zagRVZY5aNm6M
         nR+1HAy+h0iVLNyP1yarMj7XUC4NTdKzELOAt/Fnt4OoO1UuFuV8UG2Yczkd/WDRs5t2
         zHUw==
X-Forwarded-Encrypted: i=1; AL+hErGIc6HWQRnKi3fnEHPjPguTmj83lX982XXEE6XqOp0z/STOTl3s4Jw2WYsev4e8G84qp43wkIGdNs3WZFs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8wORHV+1ryuVOeucTyvLrg1zsROmkDrJ3OKbS2/WLPTNVtpxKl
	s8gZk6fOvCW9zAwKu8pA0DdnsFenX1zPplqmwW5VIsH5jWkMXT0Y7+G4
X-Gm-Gg: AZFdTZffvrhSsUt1iB1h31228FlRM2v6/RUgQNdaKimJCpUbgfa00nlxnMvsEY29e7N
	r9a8oS7cKuv+X5gKdXbmGqEfs+2H/r+eNgGkUJUp17Z7/JkOaHVfjO+XLENtDXda+og2BmSj2XO
	5xKSB6J4w1sQj100XVsSBrh6k8xMDSbJi1OHfA21FyyLKw0g0uf9R3k4nNPQ4LVZ/9SHZr7XZ/h
	x05gPWY/pomWWMe+bI7POQJ5Gr6KroSh/R+30tvhjQhVhVwOgcFypoC2oMcurIdIsFewrEd1dXd
	YncKXIPPeXRv/04oi0X9S45Bu+38rKaedg/7PwkrqeZKnDljmYTDsFtUK9Nr02Yx+rx4Ay6SsAV
	yQNfRR+kjl2x+gOqAZHga5zdc0tPdGXPdNIGq8T8RXBDH5Xtd4jVkxx/chCDYp5HJKm9tq6YErT
	DFnuQ65TIzNWimFUVAMtLAUZeuJyj0UdZ8j8AjstEEcn9xakEnMjllTTg//F6sbqsnTeaSl03dQ
	JkGeRtF/bktIPpG4JcZ3uljGY4oTlfi5mK9d33KNuOd4A3IjpM2V9ojbM6N0IRZd3O6OE1dGSLq
	qzdvxYRk9a/J0REA1fwcJGV0K9wz4sbfLstvjUfZDxi8ZZQQoxbrxE8E17vjKUkOLSOhFRoig2I
	qEb4vBbg02nLFfHwboA==
X-Received: by 2002:a05:693c:8859:b0:386:b494:864e with SMTP id 5a478bee46e88-386b4948821mr20831213eec.15.1796104362712;
        Mon, 30 Nov 2026 21:52:42 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:9f42:1ffe:38c8:d6a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3866f299d0bsm92083886eec.19.2026.11.30.21.52.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:52:42 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Mon, 30 Nov 2026 21:52:11 -0800
Subject: [PATCH] regulator: devres: release enable GPIO on devres_alloc()
 failure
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
Message-Id: <20261130-regulator-devm-gpiod-fix-v1-1-24f25d1486f3@gmail.com>
X-B4-Tracking: v=1; b=H4sIAIpgDmsC/yXMwQrCMBCE4Vcpe3YhGyUHX0U8NM0YV7Qpm7YIp
 e9u1OM3MP9GFaaodO42MqxatYwNcuhouPdjBmtqJu98EDk6NuTl2c/FOGF9cZ60JL7pmyVAYgz
 +5EKkdp8Mbf6lL9e/6xIfGOZvj/b9AxcQ1wt8AAAA
X-Change-ID: 20261130-regulator-devm-gpiod-fix-16e1bb62406b
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

regulator_register() takes ownership of the enable GPIO descriptor
passed in the configuration and releases it on every failure path,
including out-of-memory errors. Because callers cannot distinguish an
-ENOMEM from devm_regulator_register()'s devres allocation from one
returned inside regulator_register(), they cannot safely free the GPIO
descriptor on error without risking a double put.

Release the enable GPIO descriptor when devres allocation fails in
devm_regulator_register() so the ownership contract matches
regulator_register() across all error paths.

Fixes: 0edb040d416a ("regulator: core: Track dangling GPIO descriptors")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
Fix an enable GPIO descriptor leak in devm_regulator_register() when
devres_alloc() fails.
---
 drivers/regulator/devres.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/regulator/devres.c b/drivers/regulator/devres.c
index 62c67b9fd0cf..cab1d2005102 100644
--- a/drivers/regulator/devres.c
+++ b/drivers/regulator/devres.c
@@ -7,6 +7,7 @@
 
 #include <linux/kernel.h>
 #include <linux/err.h>
+#include <linux/gpio/consumer.h>
 #include <linux/regmap.h>
 #include <linux/regulator/consumer.h>
 #include <linux/regulator/driver.h>
@@ -469,8 +470,11 @@ struct regulator_dev *devm_regulator_register(struct device *dev,
 
 	ptr = devres_alloc(devm_rdev_release, sizeof(*ptr),
 			   GFP_KERNEL);
-	if (!ptr)
+	if (!ptr) {
+		if (config && config->ena_gpiod)
+			gpiod_put(config->ena_gpiod);
 		return ERR_PTR(-ENOMEM);
+	}
 
 	rdev = regulator_register(dev, regulator_desc, config);
 	if (!IS_ERR(rdev)) {

---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20261130-regulator-devm-gpiod-fix-16e1bb62406b

Thanks.

-- 
Dmitry

