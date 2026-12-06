Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525123;
	b=4Jmlg2pZ9C2CMf4Pe/9D9pv1ZdoY+ZpYq9PgMQs25cKPAblZKRQJsgs+BfuBzgI+XhzT
	 Luxac96YJsoM99sfxLh8MJTNJa9PYcmXI/ruIIaK2XeyF9h0SGKdEyBScI9vOY5vB9HNJ
	 JEsp3/1g8IHgLls/ZACkSQ7v7FdenOsBkdJolLqXAfh1tXKhonXablh62ST4Gl8V8qzxr
	 DyqHrS478pUSZaTS0VSCq0rMtIQyYABBMvmH9nq2ELporTuxxSYdU7PoNsW5Hq1RxieFV
	 a98JoLIk/Ab90xp+Mygbwpx7cuK5j1ScfQ2gqf2Uwi8n2+8+UeVSU33Tc7RwZnpRqXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7dI3JwhR6fpsvHmKLySvJpb1hSL0baEjnxnqamYWGbo=;
	b=eX5DOcx3kiri4gp8tS16vuVCc2N456PkqTmHhp2/ZFilqI8wsuUGuQiBJEko4kMPJRES
	 ir0kSouIMk+KjzJQ4aTALWl/wOxJPeSzZtHkTyTgRKLZAQ3ufIlLuHXLhCrWS8h1etvRQ
	 vCUcXrtdfPa7e4BJaA+7DsCBdwsLdErayjuQl47clrDSnw5Q3xDSLeUvkZpzHU9jQGgNy
	 3lsw7PJyiTpOr3QZeDPTkgGFg0VkbQBJvPrV7pD9d/N52zEb+mS34ZXuUdK639O6BW1SF
	 MHF+0evQd90ux77NistEq6Hmj/GmhZkKesxUeWyrvw+G7wSBkNuW67v1EVImyAeRUcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G+TKITrR;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5D7B60A3822
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 02:45:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5D7B60A3822
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G+TKITrR
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-385c497bf94so5508055eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 18:45:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796525122; x=1797129922; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7dI3JwhR6fpsvHmKLySvJpb1hSL0baEjnxnqamYWGbo=;
        b=G+TKITrRK4EVxWmiS1NCz3C9li6Oj0X/pkH52dLoAs8HoOKpgWbGoyPME2PhptS/bX
         fH5397olsIQIr9qYNf7tIoiMyeuyalQua+xK5FST7ocaiqqyPZ8PmOPbMUYz4U+eMpDa
         QxxKBFor9S2WSz3hEyJFpZXhaLBnWCsOuBnIttxd4ImNsaUaRq9OcRVN0aO6kXmjYf/J
         iFAPHaHSCAxBMnfd2KkjMTncItgETO3NN/z1TKMg8NLMyoKWcDWZ93Suv7EleN26aQX5
         WbPAojWEz2H5SwdJlbQoKfYhvkEeZFA2SmyKA/Idx0JCNMb/Ypye1cJLT/u6dKNd1B7t
         NNKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525122; x=1797129922;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7dI3JwhR6fpsvHmKLySvJpb1hSL0baEjnxnqamYWGbo=;
        b=GuijE99VJOEE4cIXu4Ehsc3lP1ng172P+dLKEAoXqsB0ZYTwz74sT4UZz2HKAsMHgN
         xHKgxbmTQIODvuOpMUA0lxa72XXwVVircYEgyUrcNumiwe/40y83xGsrg7w8KC1gpoWP
         1fyiDPxMd3812qk6/BSUBq9aAaxsZTFW7UxJ/++q4g6s9DahUQCOwyxVIa7FlkWhx70I
         qQCs7KgRqtVhc3G9BSnFSpcqoafFVCb7Xe9iz/uxise3S4vJwlC1BPYxwDDf9pUA6Xn3
         FJIg88r22Ri3kfLgGJSkUWquoE18jZBH6NYX0c0J4QvR3GfTMi49JVU2QJscp3+WH8vM
         T62w==
X-Forwarded-Encrypted: i=1; AL+hErFddw33FxT7723EBB8Ccq5U3XceXDn11Jo6SnKkmKr0OtmzF6bM6ZVSw1+2xlBu8+GQIucFDQwQbstlmw0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmbboekLMRYxygtKttJEgxg+zBrTsgkzeZv053cNkeMBixxLVa
	faB78lOJ9DkpkkWV+Svgala1nedi/HD02E7jVw1Y4OKgCsjhyAu6mFaSWR7ytA==
X-Gm-Gg: AZFdTZdwKd9UwKxKzRvZaU4Z3ARpVfvvZW7WopNqJ2G0zOw2cw9dl/Rp63KYxoXX8mT
	0fX4AEMZzmMZzyU3f82baqTyXDL7SOGGyRwC5mWjualhx8/C8ZsNwpGwuyXY3vKSr5l4mijKXsZ
	QXa5/ioqq+MZWH9F34NPGbM+Tau4KjAgkHYES7s6t2kD5Q2W9+mcCCvdLHt561/M3YEVTODvPZi
	ciTS3gKsMTwt/CwyZalXIyJ4DAklx0pd2Sz/V0N97EyNG/5dajVaYF3J3PzTiYTk59ccerU++1R
	2WqH19tNnxTkSyrxmMqV9Xin5BxynyhhXxFCUHq9GJbgtnrqa1nIF/bQLxOf7gCUcm/YfYVhkNt
	NdNZ+8u9OxbFqa6j5qjOLqWdhUoP9+m2au0/Db4IvPuqe5gF6JtCrv5KlYOGEBjbwYoslu6kI0V
	HNsUuz/zGE7qZNhpnp0+GOkuePOIky1f8gQ1elV+AOumxscOt1eBVVHNmRkgGQipBaBF1arV6Nd
	/b6CIu5EkDVt4uO0qfpfSK8vw+/3LTvLra6TJks9lmr28nvWIUd6J03wlsryVahapx0fHSRICkg
	wqK1zs/9beZd993r/h5xM2GPrrTEpAzYuCxmPwQvki24IGL6ze9WqsGfhYn5TGdIQB8BSH28FZE
	J3oKJjwEwPRrcE1NpdZRqmpwQ340yQ6j/2o3t0ODVxssbVG+bGyT5ZVYpVAQvqVOSnSwbFIYP5B
	+b6g==
X-Received: by 2002:a05:7301:7183:b0:386:b6e2:9fa1 with SMTP id 5a478bee46e88-387521ff696mr7271310eec.34.1796525122066;
        Sat, 05 Dec 2026 18:45:22 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm25637026eec.8.2026.12.05.18.45.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:45:21 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Bastien Nocera <hadess@hadess.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 11/12] usb: apple-mfi-fastcharge: Rename battery variables to psy
Date: Sat,  5 Dec 2026 18:44:55 -0800
Message-ID: <2ccb008252a1b2f6916edc9bf3cbb1876139511d.1796524906.git.rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796524906.git.rosenp@gmail.com>
References: <cover.1796524906.git.rosenp@gmail.com>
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

The power supply is registered as POWER_SUPPLY_TYPE_USB, not as a
battery. Rename battery, battery_desc and battery_cfg to psy,
psy_desc and psy_cfg to match.

No functional change.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/usb/misc/apple-mfi-fastcharge.c | 34 ++++++++++++-------------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/drivers/usb/misc/apple-mfi-fastcharge.c b/drivers/usb/misc/apple-mfi-fastcharge.c
index 71dcf5f0bdc4..f6355db6ec99 100644
--- a/drivers/usb/misc/apple-mfi-fastcharge.c
+++ b/drivers/usb/misc/apple-mfi-fastcharge.c
@@ -49,7 +49,7 @@ struct mfi_device {
 	struct usb_device *udev;
 	int charge_type;
 	struct mutex lock;
-	struct power_supply_desc battery_desc;
+	struct power_supply_desc psy_desc;
 };
 
 static int apple_mfi_fc_send_current(struct mfi_device *mfi, int current_ma)
@@ -178,9 +178,9 @@ static bool mfi_fc_match(struct usb_device *udev)
 
 static int mfi_fc_probe(struct usb_device *udev)
 {
-	struct power_supply_config battery_cfg = {};
-	struct power_supply_desc *battery_desc;
-	struct power_supply *battery;
+	struct power_supply_config psy_cfg = {};
+	struct power_supply_desc *psy_desc;
+	struct power_supply *psy;
 	struct mfi_device *mfi;
 	int ret;
 
@@ -192,27 +192,27 @@ static int mfi_fc_probe(struct usb_device *udev)
 	if (ret)
 		return ret;
 
-	battery_desc = &mfi->battery_desc;
-	battery_desc->name = devm_kasprintf(&udev->dev, GFP_KERNEL, "apple_mfi_fastcharge_%s",
+	psy_desc = &mfi->psy_desc;
+	psy_desc->name = devm_kasprintf(&udev->dev, GFP_KERNEL, "apple_mfi_fastcharge_%s",
 						dev_name(&udev->dev));
-	if (!battery_desc->name)
+	if (!psy_desc->name)
 		return -ENOMEM;
 
-	battery_desc->type = POWER_SUPPLY_TYPE_USB;
-	battery_desc->properties = apple_mfi_fc_properties;
-	battery_desc->num_properties = ARRAY_SIZE(apple_mfi_fc_properties);
-	battery_desc->get_property = apple_mfi_fc_get_property;
-	battery_desc->set_property = apple_mfi_fc_set_property;
-	battery_desc->property_is_writeable = apple_mfi_fc_property_is_writeable;
+	psy_desc->type = POWER_SUPPLY_TYPE_USB;
+	psy_desc->properties = apple_mfi_fc_properties;
+	psy_desc->num_properties = ARRAY_SIZE(apple_mfi_fc_properties);
+	psy_desc->get_property = apple_mfi_fc_get_property;
+	psy_desc->set_property = apple_mfi_fc_set_property;
+	psy_desc->property_is_writeable = apple_mfi_fc_property_is_writeable;
 
-	battery_cfg.drv_data = mfi;
+	psy_cfg.drv_data = mfi;
 
 	mfi->charge_type = POWER_SUPPLY_CHARGE_TYPE_TRICKLE;
 	mfi->udev = udev;
 
-	battery = devm_power_supply_register(&udev->dev, battery_desc, &battery_cfg);
-	if (IS_ERR(battery))
-		return PTR_ERR(battery);
+	psy = devm_power_supply_register(&udev->dev, psy_desc, &psy_cfg);
+	if (IS_ERR(psy))
+		return PTR_ERR(psy);
 
 	dev_set_drvdata(&udev->dev, mfi);
 	usb_enable_autosuspend(udev);
-- 
2.56.1

