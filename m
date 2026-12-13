Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797188237;
	b=RYwo+xLh1pbRU0jUYk1wj80jmZlBKls6ge3M0m5yfu+yNBEiohMqUc/0at8h0i9w1pJy
	 99yDpRucGJNpTF2JP1iK825ildDg85dDx3q0I8dJBmephYIXIm1rKZ7p3GuTFeM4L4fjd
	 nmXTSP8aPZDhFQL4Fts3xcQCSilJOn44X5/I9A/LLcz7Qh3DL23/5S6WY9O+Z8EZQyzpk
	 AZdAuNZu8Umu+CgmwrtZoda3N7mhun5RptukQmsmgVlKsaS7KSCYQtj16aH0c1XLEyazA
	 fE1xslVilGRcgiGMD9XcdO0SWLNwO4gZ/okPGIqUYXZGW/ZSopaP0C1WA+9lX9xfy7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9O4/gLYuxZn5B2COM2RW3llbIfuv887KdMMiKpxKgcU=;
	b=xW/H/p8C2T6Pryh80vr0pYfKVNALSZtWyLDArzj0rO5Q7tdNzkUFWoCNlCIO6NjbF1yO
	 dAqDQ/14Y9+aHKuG7yA2yVhQUg9Zon3C8VQWyrM5DIBOwvL70MwVSu0lcP1rDeCW6GjE9
	 HfNyzsCC7V6m5Z+Glvumpk7D4MBrkfj+FVseOBAGNzUKaYkuU5mqIH07CRo+M0YZVdV+J
	 RHBlQBqxU9EASw3twZ051v+KY5eYOWE05GSjumsul0rct3tYXqOuC1Hm+kMVPzCDqvmQ3
	 efm7V5r8ZVDZ0BTaxoDOg1PexlPRDi2ZEbhnkHO2N31ZyUGNr2z/nFnNEw6JxmTJVSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZtkerA1n;
	arc=none smtp.remote-ip=209.85.167.193
Received: from mail-oi1-f193.google.com (mail-oi1-f193.google.com [209.85.167.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F5F606A690
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51F5F606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZtkerA1n
Received: by mail-oi1-f193.google.com with SMTP id 5614622812f47-51f2e9e6987so1546658b6e.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:57:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797188235; x=1797793035; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9O4/gLYuxZn5B2COM2RW3llbIfuv887KdMMiKpxKgcU=;
        b=ZtkerA1nCkXFNikqhQBcqazGiEHWd4yVlQ/GJSFqGlMXW+AKmFdt8zvdtfTqb6FX0n
         ASojF0eb/Vnz13DWI/6/xDekv5bKETHX5B8kKMl7EEXjqHLRgA8zE5TPnvyOWeCk12Bj
         VlGQQfbhTzc0lEzUoMm2YQqTuTsnmIViFp6CU7i+Zh4z43zCp0AZ1tHwsW9kYKdPpvH2
         EOl63/fVDT7UXw5H1wmGUC3FVKFeRyvkztyfj8CiBLhD2Ddf6KPxedTtaZULx8RhsYi3
         g49anhbjCl3Anem5mHwvDMFg9Ay4szyXN70c3/VDVNfBxLe5SJJG8C76R9JOYmhVE9Xq
         swuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797188235; x=1797793035;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9O4/gLYuxZn5B2COM2RW3llbIfuv887KdMMiKpxKgcU=;
        b=ye0khScZUil1x1BUpIKAQ0QCt+8CTjRm6Ijx8SmVg1WBA9Uw+cURTWyG8N78dnP3mI
         dAFqbtHPKzi8sYPqvsfqdxa2HDPwyQE+g9HtTt1sjj9wVJhby8ZU1woPEgTHxp5IzPH+
         NWr+YNthXDXNGFTkmAYKAPPTPf42U2qDlm44K4Lv7WHVE81zTjS9skWlrA8MfGtGTzFp
         QPilFdRef/R3d4aWcg7Y6PXUrjWLV3O8asptp21w49u381t23v1s9RJ618EyKflCDUEU
         fRq8ktDfBhYvpzMk9cLdm+NZ3k0BYOFILigpaC0oDpYgH+G7fpfw/dmhKbv/k9quNU7/
         K7uQ==
X-Forwarded-Encrypted: i=1; AL+hErHp0N8ELV3eZBx3ssMHTzqpUdmoX10qEUFkiOgGjgsSEilt5Oiclxvzic8yydkrwGMpGm9kQAe42ru0lLo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8rNA1uB7yoVl9VxPGoQKjMWNR2BpTvrobu7Blyq62W/85/ghV
	IEzU0QIbXKKNnyce1h2vuSHaMtmlwIJqC5ACao58tr9eFUWR3hXSAjkZ
X-Gm-Gg: AZFdTZezGL1EGrB2HnlUs8ireHKwUDU2bKPCxUih8f28blHQ3+h99rAVgzy+VuPbRCW
	MeBDqQXK8K4wysBBAoXjXtJ/iZYt69Myl9ZwAN7MwpPDFB8JPiSbQGZchs/5Z/xMuZfWhRPbj1e
	YkDw2tzRdmGB2lDck6tmE8wyB+XaPLyZrAEhiV/Vd3M67K8EGU4UJr7C1u9wgDstVIanBZb2xkS
	gDT0w9SjRbECDGx5gbRykZehXEGTcn2x1w74KP8SUXqzDY+tnZRibH1cBbC8gI/SxDfujcx5uiU
	UAryHB27IQ0wg7c6Tqk901ce++kqgYslX32xqzs5BDwuQfUS4QVEAPBWpeoTKeGbOSR3Q4qgV/6
	zb25uQdzdhGEVVGJ4jgKDGQBrx/U914SqwPdw8nxlFTWhmpzEXKxbz+AqYvqhe9OQi1O62/8t/Q
	g95plUcz4Zy6Lj7c7wmlaeViLaakPGiZWESXZLBFHKJwSI3JHUAg5wUwsNcycLs4Lrhtoc47K/m
	9LUWKpUjXOQagQiYtrEGnl/FhRd2+xODnRN8zEgm7thpaVFGP54Of/1+fRtmE4NYscPLe7kax4O
	nDvZhfkEdyqmaW2sqs4av9dZIA==
X-Received: by 2002:a05:6808:3403:b0:4af:aaca:7be3 with SMTP id 5614622812f47-57fe1c29390mr7326953b6e.12.1797188235186;
        Sun, 13 Dec 2026 10:57:15 -0800 (PST)
Received: from AERO17 ([2604:a00:101:c:216:3eff:fe2e:ad51])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe7236f8fsm4356287b6e.17.2026.12.13.10.57.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 10:57:14 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 3/6] gpiolib: shared: match reset-gpio against translated entry offset
Date: Mon, 14 Dec 2026 02:56:53 +0800
Message-ID: <20261213185656.204894-4-cyan2254650260@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213185656.204894-1-cyan2254650260@gmail.com>
References: <20261213185656.204894-1-cyan2254650260@gmail.com>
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
callbacks such as tegra186-gpio, and gpio_shared_get_proxy() hits
WARN_ON(1) and returns -ENOENT.

Check ref->is_reset_gpio and compare aux_args.args[0] against
entry->offset under entry->lock.

Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/gpio/gpiolib-shared.c | 70 ++++++++---------------------------
 1 file changed, 16 insertions(+), 54 deletions(-)

diff --git a/drivers/gpio/gpiolib-shared.c b/drivers/gpio/gpiolib-shared.c
index 7625f0ba16..725ba70488 100644
--- a/drivers/gpio/gpiolib-shared.c
+++ b/drivers/gpio/gpiolib-shared.c
@@ -389,14 +389,16 @@ static bool gpio_shared_dev_is_reset_gpio(struct device *consumer,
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
@@ -408,62 +410,22 @@ static bool gpio_shared_dev_is_reset_gpio(struct device *consumer,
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

