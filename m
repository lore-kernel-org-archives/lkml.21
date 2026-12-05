Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796453056;
	b=kPLy8O+CstWrTa7vJVxcHdGEVz+tAtU1WZK3pHAMEthY4uRj1NjU/kqe2kfyz3DXUYHa
	 Erkt/W7hej4NFT6yQxZ7MJBsYf1B1cbi15+d4biAV62wOyVAaTkKnukmsfkkwoLOQcU1S
	 Nn2qQvMWGnDYCX19CzL5EUL0coebYPv2KGzyEF6FIoIGiJ1Q2tKReHD4QCUNcfi8nCYjn
	 ISxyIZNuXYiCHwp6x33uGUHXt66Zhezv0BuKl+tmQunPJTpg9eH2icQZ9eJN75TXBnD5i
	 sxHTt5kOXzFJUyyM3/xEhgzprDQ4BV7razW+FNY5oFb46OZzSJQxpFxIBctoDIeQh/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796453056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E+4F9ROt/Zp1yBBJN1Kl8RoxhRQzyWivR6HVNROYkp0=;
	b=tgI20aX9TNYYIBZhtbUFagxNKfLMYj8BRowDdjLG0ZxqCl6IfuLNXZ1l3d/8OmzEEOyT
	 YhwelDQtudRzlgDs1tX0GT9hda3wWp8Juq67/2uo0HmoVBwTtPWZexmcJIr6AHsVZvc9a
	 UrrdGu6vxvBB7zJDDXY89KU1p9bXhJxqXWUTGShPE18oKSU2e3nJE4LROag1VIP/nLe47
	 1IgoH5IJs34D6UrN4CvKFunzjAyyi8ND3VeCiK5ONtMEumklGl4vGx0SF1Vr8ypKKnfeE
	 K9X7wTaxV2ywDUqqaGpLKvRC1tGvzBgRkHDnTOwRSVQ4ZceB5PrtmawkzvFW4ZXPt6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w4EgCrRL;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE20F606A334
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 06:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE20F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w4EgCrRL
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f1ae9cd0a2so12668175ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 22:44:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453055; x=1797057855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E+4F9ROt/Zp1yBBJN1Kl8RoxhRQzyWivR6HVNROYkp0=;
        b=w4EgCrRLoaxued5zRxjWIKXlKwnNesXfLCzhbEZ1Q/K5QLzesaBxaOndfR2nL43bWA
         Uz9PqNUvcmZASNKBbBGVdpB2Mp9b/O5j+4MY7NVrDayNhnZpZ4eh1PaLGpX3yFt/jksx
         Uz3YmE2Rz+Z1K624hEErIM+TFEMQE7OduNFh0WrZw1EptHEH8KRZaCKcHQAlXNaQgyZo
         SBUaGvpOBiFXsp4eVLbiwbdUthhw04aGKP/2SrOzoLY1ox5MVsaXIvvv5y70eun4gT8m
         joVuhrvbIXycZlNPQlQug8F5VSiesW0nCWPyoU/eKv8sUs+B9RcpjKtk146oDXNodOJx
         ngcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453055; x=1797057855;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E+4F9ROt/Zp1yBBJN1Kl8RoxhRQzyWivR6HVNROYkp0=;
        b=cdFJtuEsXxMUlulyCTO+fSb/AqWPPL9vvF69VbeuW94cDGizhcl/v7ojo6nQsDDftI
         fdnwXp7U/gGD5259tcTyqLY/NouQQTQcPqg8QjPZsRxN4r49HQWFx1oXewH1jH55IEoi
         E/c4H5YLCK++tfgQn4/xPVkdaA+I5wBWOGlSXgp+tjzj6vIfcJ0PdBZqFUGeA82T7aFK
         iQdOvYAwrigJ4WFaAQWExhqTkWaEwcIRrR9CDVrgWAZUDqbTKgmurr+epzc9TTBFc/zg
         h/3A35ilQ20Ws6PWKQgerYKKknXH4EhEVKpSv4lq8IiX36vwU655mizDTDHDD+jSjS77
         B8oA==
X-Forwarded-Encrypted: i=1; AL+hErFSWtD54HQdcmseMqYZVRC/Q2HxkPUFA1M5i0pCs4f/LVeaiMBQGJMkoHh6+YHgPj2t6C8XQUS58Q1jPd8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoo7S6l6QRm6n7bFLGx5/19+N5GGqWKeZ0E/bBgPwjFXZynkJB
	O00DXN4cFS1VnM9rXo5U+Kucsfi6HeZ4KVIzE9zEqJIGf++tjREt5vSM
X-Gm-Gg: AZFdTZfFrv+JvkMI0yUJ2hzyPTeHPBltsrY3W8Ys+LK/f0wp7uM3kpj9UGNNIT4Nr+X
	R0BmEkeHiylnzGifkFVib1ZWHz7V7yZrKJPZtjMrS2hvVaKsyYW6OBLg59RoF5SLxRqT087qaQ5
	KTDgbXCppH5BkYU4mfBRy++ess6HDD35Q8iBjXsIhI5fo2EFtQFP8akGy8Zz2UNXQLueMuFjZUk
	DazEVNMP5vI1HWkxS8+1la8BQOvS0UK93+45YLxDXpIOquNqcu+u3vSKlPXYphv/YdH3guVOQzk
	N4UV3+Ewss4g6LyPWRgq6/cYTD4I3WH9ffYd55GBL2aqOHa8Nl7uGRNn5TK4odRTGbDqJhniQS6
	XpNNlZ3tyNe7JrKBoEEGbMXEteZR9wSThJNlkmC5PhZgc0Mk63um5KP0aTNmsWrF44OTnSJiD3p
	sogHsaL9LoHLREkWoDJKoUviyaPTx90uXQB7Fzr5GFNNj7RwcDIyyQUn7WfrG8nbRizQS/aery6
	BBxYx4s9lP5kFp4BokuWlf6GROCoQpPb6DogLrb48Edmi8TgX513+hzqMy3nta+r5g5maxj37Fx
	K/2al7Dyr0PbmZsO8wmqgna4gvq6SA==
X-Received: by 2002:a17:903:2286:b0:2cc:6018:f030 with SMTP id d9443c01a7336-2f1ba139d5fmr47733375ad.14.1796453055114;
        Fri, 04 Dec 2026 22:44:15 -0800 (PST)
Received: from AERO17.orionisli.com ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78f9d99sm23235125ad.16.2026.12.04.22.44.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:44:14 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/5] gpiolib: shared: match reset-gpio against translated entry offset
Date: Sat,  5 Dec 2026 14:43:53 +0800
Message-ID: <20261205064355.137581-4-cyan2254650260@gmail.com>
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

gpiochip_setup_shared() translates entry->offset via gc->of_xlate() when
an OF GPIO chip is registered.

gpio_shared_dev_is_reset_gpio() parses the consumer's devicetree
reset-gpios specifier and compares ref_args.args[0] with
aux_args.args[0] from the reset-gpio software node. When reset-gpio
stores the of_xlate()-translated hardware offset in its software node,
this comparison mismatches on controllers with custom of_xlate()
callbacks such as tegra186-gpio, and gpio_shared_add_proxy_lookup()
hits WARN_ON(1) and returns -ENOENT.

Check ref->is_reset_gpio and compare aux_args.args[0] against
entry->offset under entry->lock.

Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/gpio/gpiolib-shared.c | 70 ++++++++---------------------------
 1 file changed, 16 insertions(+), 54 deletions(-)

diff --git a/drivers/gpio/gpiolib-shared.c b/drivers/gpio/gpiolib-shared.c
index f34315a205..1753524544 100644
--- a/drivers/gpio/gpiolib-shared.c
+++ b/drivers/gpio/gpiolib-shared.c
@@ -361,14 +361,16 @@ static bool gpio_shared_dev_is_reset_gpio(struct device *consumer,
 					  struct gpio_shared_ref *ref)
 {
 	struct fwnode_handle *reset_fwnode = dev_fwnode(consumer);
-	struct fwnode_reference_args ref_args, aux_args;
+	struct fwnode_reference_args aux_args;
 	struct device *parent = consumer->parent;
-	struct gpio_shared_ref *real_ref;
 	bool match;
 	int ret;
 
 	lockdep_assert_held(&ref->lock);
 
+	if (!ref->is_reset_gpio)
+		return false;
+
 	/* The reset-gpio device must have a parent AND a firmware node. */
 	if (!parent || !reset_fwnode)
 		return false;
@@ -380,62 +382,22 @@ static bool gpio_shared_dev_is_reset_gpio(struct device *consumer,
 	if (!device_match_fwnode(parent, entry->fwnode))
 		return false;
 
-	/*
-	 * Now we need to find the actual pin we want to assign to this
-	 * reset-gpio device. To that end: iterate over the list of references
-	 * of this entry and see if there's one, whose reset-gpios property's
-	 * arguments match the ones from this consumer's node.
-	 */
-	list_for_each_entry(real_ref, &entry->refs, list) {
-		if (real_ref == ref)
-			continue;
-
-		guard(mutex)(&real_ref->lock);
-
-		if (!real_ref->fwnode)
-			continue;
-
-		/*
-		 * The device associated with the shared reference's firmware
-		 * node is the consumer of the reset control exposed by the
-		 * reset-gpio device. It must have a "reset-gpios" property
-		 * that's referencing the entry's firmware node.
-		 *
-		 * The reference args must agree between the real consumer and
-		 * the auxiliary reset-gpio device.
-		 */
-		ret = fwnode_property_get_reference_args(real_ref->fwnode,
-							 "reset-gpios",
-							 NULL, 2, 0, &ref_args);
-		if (ret)
-			continue;
-
-		ret = fwnode_property_get_reference_args(reset_fwnode, "reset-gpios",
-							 NULL, 2, 0, &aux_args);
-		if (ret) {
-			fwnode_handle_put(ref_args.fwnode);
-			continue;
-		}
-
-		match = ((ref_args.fwnode == entry->fwnode) &&
-			 (aux_args.fwnode == entry->fwnode) &&
-			 (ref_args.args[0] == aux_args.args[0]));
+	ret = fwnode_property_get_reference_args(reset_fwnode, "reset-gpios",
+						 NULL, 2, 0, &aux_args);
+	if (ret)
+		return false;
 
-		fwnode_handle_put(ref_args.fwnode);
-		fwnode_handle_put(aux_args.fwnode);
+	scoped_guard(mutex, &entry->lock)
+		match = (aux_args.fwnode == entry->fwnode) &&
+			(aux_args.args[0] == entry->offset);
 
-		if (!match)
-			continue;
+	fwnode_handle_put(aux_args.fwnode);
 
-		/*
-		 * Reuse the fwnode of the real device, next time we'll use it
-		 * in the normal path.
-		 */
-		ref->fwnode = fwnode_handle_get(reset_fwnode);
-		return true;
-	}
+	if (!match)
+		return false;
 
-	return false;
+	ref->fwnode = fwnode_handle_get(reset_fwnode);
+	return true;
 }
 #else
 static bool gpio_shared_dev_is_reset_gpio(struct device *consumer,
-- 
2.56.1

