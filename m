Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525119;
	b=zkb61cszxXwob6LiNYv9fyJGyz480fl1mepmGufUvjJov1IKOkaOMl9AOj/86GHYGQqL
	 rSpRG026JBZigy+nFDrRLDXkuwNS1VD/SQZA3koJNM+rxw+DnKxuf/ZztUT5FUn39yloc
	 Rct33rIKno6LRwelqJJVjEGJdeGEnNpj8Lwb+OdE3scvenK8LdymHfTobYi9E2v8L6lrN
	 oPH0zEOLGt1RmC0ZBQF+vbIqwY+KvoW4S3sB9VUPk+540BLhgY0tHb+VTZPrktjOZGQX9
	 vMG6RKJyjLxG+F2F2rWmpCEeSI3u9RkS3t+eQzH3k8qCfoEFApza9F4sZuxMr8vzi1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p5rnA0p2L/aIR63JtLjJrAu3uU0XwfScvP8KSP56v8k=;
	b=XBb7iej3IfMOY/U4J7JZ9PDoa1nOYCzD7o2PJUMNPzhSjkRgPdG3CpaKROgd7AdynPGE
	 pizTVK/rhuyvHQiw7ZMj3iS8oyB1yJe4TS11GYGZRlMWc7uAk5xH5eXspJxpSAA2nVPVN
	 ZlehxKdxGlXgWA4oqL7aU+XRHtKRPV+LQ9fLN1uphp4SuEvoPY+hnIs3orb+Qk0yXJpV+
	 0fO/9pr6Si05q9d7xwxpqONP+KvYr2R4E3eUMUxujTwlSavLyEQ4E8Vm6a21VIeuwfNhs
	 /9c5wby6rL99dnS4TlQBB7VAE3IFhEd1yfD3gxnunIvEvqvU2QMMnRY5doCUkHv1KnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XxSU0kus;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC0AA60A2636
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 02:45:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC0AA60A2636
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XxSU0kus
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3874cf36e63so3270422eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 18:45:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796525118; x=1797129918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p5rnA0p2L/aIR63JtLjJrAu3uU0XwfScvP8KSP56v8k=;
        b=XxSU0kusVKUVafM1yjMZsGqaJAknahCdS6dPKsSvh5VkmkToc7LX4U9T8kJMUnIKUE
         fgIqw4UEJgaCwH2YKPt987SV8ZVoapuo8x8bynQBhtpOBobodhtWnFngGRayK/H7CJ7L
         2iagVKCmvtY/cbTHLWJNdSk6GiZslMWzTq7QKtRwzy5SHqCq6P/LgkdHiEihOMZ5CLrz
         zq7JYPaAMjunHs75pxU3O/7a+1S6jo7flzTpEy0c5odiOAOXDQRvitNi7VecrFMhBBOp
         rAZe6if1gq81ADQz0NDYho5r1/Dp21DZ2dGUDvyvY1Yg98vafa91NufLJ7KbMQw8sWH/
         +KQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525118; x=1797129918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p5rnA0p2L/aIR63JtLjJrAu3uU0XwfScvP8KSP56v8k=;
        b=MI+0TMn+wsdzr41L4FGaZ5NV5u1ZbtGhal4hJQfpHPqlGFlexXkcbMrTOq28aFW6fq
         OF4pqIuGCShxa7+27XG75FnxWK1tgnRtZ7t6qrEAy5/8Kub78hGcP9BguYtod3YXELUy
         LmKfZzu7bhFKf+8gJMp5OtcDw4PmZefUeYuKtS2VV6ShYjrvqebLAG4hNwYpIneNmzFQ
         Kb7poUebGqeWR2aCeQEDcDJ4NKdnLzjZim8IXuVwrkz497w+ktJPlcwhXHn514rGHW8b
         Hgz2Khi9uivZ7E1qhOK1d0bPj7DUM05swuWh7SpB2cXs2YdcscFMCLvoMd7Q0TUrJ2yQ
         4KcQ==
X-Forwarded-Encrypted: i=1; AL+hErE20JE8CLVbcwIumzpjzpRvtINsKM2CCmYZitUc6uRIVt2TrPYpz6+BY8UAjfj/e61dsb1+OgREkVren2s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmqi9KPg6zMj4Bt09SSE3WZy44BnhDExuYw42eKaevTUWplBeO
	12o5YwbGT4GhBX4wMd7W7mA45A2bW4XRohVLPzmzojaJnwxt1lBpt5TY+KaNhQ==
X-Gm-Gg: AZFdTZfV9RLvZbt8oJMbLqgSXyWANRdWzP08TA7IfDycLhqscByDeagk41rpaXLha+6
	02wtLnbKZzFH5egi94EN2PC/1unOIhnzq0Oxb/wS0WyR0EThXpAH1t15QAKM41raDnoIL9c8TmJ
	X4geGvN1V6T+tSQ2jP11mRsI3TY1yHj2lFRvR18obIgp8YyPOl7ugc7m8doBCRlhsKfd6+AEfUy
	ongdoW/X+GbMZiA5pJZAuaVOGSec3hSYpi25NAZAyXHdncHlWE173K1xjLo9ZPIxeFmYCijZ+y8
	84etj/UojK+X+yaiZ8GD+rHAiZG1SYu/4EZ0JX+QSexQDRakZxTVeGimnZ9I9omkoR3C90UleEp
	eWq5WNzLs+nxdUVU/7OtU/aT3yu4S+iShemG8+jw5yI4UQ/ji/6Dl6d1NwNgGJQ0vBRyA1tTVT9
	M5FmmCsT/+ytsW0bM0R4KYRo/lMvlGOvFVur1Kzt0XfRKw1fm9Mh6dM2rfEZHYNeCVC8uuDrd9A
	HLHKYMcFDhV6aQoIUimbyYNf9XaU81rICcPLdsQIuJYk1AXrzCAZ86McP1oDb5v/TdeYn2pWiaK
	n6raHezZBJAEl0MxakA3oR/Y5EGhCHO+ugUQvsT56QOkicppBhxuXw7oCD/MfqYCi2FKZ82QvOF
	ZkGPXBm3fyyiZZSgS8ezmIYbHy8CsdNqwwmoMp5gAS/92XFiU7Tgm6THVh2srQCGJ5u8UaqmSSu
	XyDQ==
X-Received: by 2002:a05:693c:69d8:b0:387:435c:c223 with SMTP id 5a478bee46e88-3875218f94cmr6280398eec.32.1796525117900;
        Sat, 05 Dec 2026 18:45:17 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm25637026eec.8.2026.12.05.18.45.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:45:17 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Bastien Nocera <hadess@hadess.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 08/12] usb: apple-mfi-fastcharge: Serialize charge_type access with a mutex
Date: Sat,  5 Dec 2026 18:44:52 -0800
Message-ID: <e9975a8ccbb9de751a58992b60e943d100020b45.1796524906.git.rosenp@gmail.com>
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

Concurrent writes to charge_type from userspace can race: both
threads may read the old value, send their USB command, and write
the software state, leaving the cached charge_type mismatched with
the actual hardware state.

Add a per-device mutex and hold it across the USB control transfer
in set_charge_type, so the cached value always matches the last
current sent to the device. Update the cache only after the transfer
succeeds, which removes the need to roll it back on error. Take the
same lock in get_property and in the resume path. Initialize it with
devm_mutex_init() and use guard(mutex) for scoped locking.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/usb/misc/apple-mfi-fastcharge.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/drivers/usb/misc/apple-mfi-fastcharge.c b/drivers/usb/misc/apple-mfi-fastcharge.c
index 85cf970e5f5e..fb4b975a62e9 100644
--- a/drivers/usb/misc/apple-mfi-fastcharge.c
+++ b/drivers/usb/misc/apple-mfi-fastcharge.c
@@ -7,6 +7,7 @@
 
 /* Standard include files */
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/power_supply.h>
 #include <linux/slab.h>
 #include <linux/usb.h>
@@ -44,6 +45,7 @@ MODULE_DEVICE_TABLE(usb, mfi_fc_id_table);
 struct mfi_device {
 	struct usb_device *udev;
 	int charge_type;
+	struct mutex lock;
 	struct power_supply_desc battery_desc;
 };
 
@@ -67,7 +69,6 @@ static int apple_mfi_fc_set_charge_type(struct mfi_device *mfi,
 					const union power_supply_propval *val)
 {
 	int current_ma;
-	int old_type;
 	int ret;
 
 	switch (val->intval) {
@@ -81,20 +82,20 @@ static int apple_mfi_fc_set_charge_type(struct mfi_device *mfi,
 		return -EINVAL;
 	}
 
+	guard(mutex)(&mfi->lock);
 	if (mfi->charge_type == val->intval) {
 		dev_dbg(&mfi->udev->dev, "charge type %d already set\n",
 			mfi->charge_type);
 		return 0;
 	}
 
-	old_type = mfi->charge_type;
-	mfi->charge_type = val->intval;
-
 	ret = apple_mfi_fc_send_current(mfi, current_ma);
 	if (ret < 0)
-		mfi->charge_type = old_type;
+		return ret;
 
-	return ret;
+	mfi->charge_type = val->intval;
+
+	return 0;
 }
 
 static int apple_mfi_fc_get_property(struct power_supply *psy,
@@ -106,9 +107,11 @@ static int apple_mfi_fc_get_property(struct power_supply *psy,
 	dev_dbg(&mfi->udev->dev, "prop: %d\n", psp);
 
 	switch (psp) {
-	case POWER_SUPPLY_PROP_CHARGE_TYPE:
+	case POWER_SUPPLY_PROP_CHARGE_TYPE: {
+		guard(mutex)(&mfi->lock);
 		val->intval = mfi->charge_type;
 		break;
+	}
 	case POWER_SUPPLY_PROP_SCOPE:
 		val->intval = POWER_SUPPLY_SCOPE_DEVICE;
 		break;
@@ -176,11 +179,16 @@ static int mfi_fc_probe(struct usb_device *udev)
 	struct power_supply_desc *battery_desc;
 	struct power_supply *battery;
 	struct mfi_device *mfi;
+	int ret;
 
 	mfi = devm_kzalloc_obj(&udev->dev, *mfi);
 	if (!mfi)
 		return -ENOMEM;
 
+	ret = devm_mutex_init(&udev->dev, &mfi->lock);
+	if (ret)
+		return ret;
+
 	battery_desc = &mfi->battery_desc;
 	battery_desc->name = devm_kasprintf(&udev->dev, GFP_KERNEL, "apple_mfi_fastcharge_%s",
 						dev_name(&udev->dev));
@@ -212,6 +220,8 @@ static int mfi_fc_resume(struct usb_device *udev, pm_message_t message)
 {
 	struct mfi_device *mfi = dev_get_drvdata(&udev->dev);
 
+	guard(mutex)(&mfi->lock);
+
 	/*
 	 * A failure here must not fail the resume: the USB core would then
 	 * skip resuming the device's interfaces. Fall back to trickle so a
-- 
2.56.1

