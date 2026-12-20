Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761712;
	b=uzPx0FHIqGR8iZPT1DwUCOoGB+GEW7X7Oc5Y+iNLCg8e0tqk1eTdd4MjufAdj0FLPX7x
	 t8fSYt7/ioQZdBZq1vpsVk5IwqWWDqry3FaJphsY6oiIPfawD+fgqWCphzRCDZ9SzzyZ+
	 pgN6Zz7Sh7EzDPUV10LgA0wbZmQk2jMLH3XYJSf3X5wV2SPXZwmeBXAR9LaKnOUcqC1zT
	 xgnrztFysawWg5PK0fe8fuFtz5b6mqd8li6BVjRvdd3pm2Mm6Z5a1btTUsOX0LPa2k2PM
	 3tOba8EdldvxB19dtbJMqTHFpwMpLJJPAYNoEurk4LAZj6i5ozAtj3qiFc12smifOvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AN5Vi/LqMmIJu/3tdri+SfN7HtJhf/X1sG8JaD80Iyk=;
	b=m1WUanEaS4wUuifgwLvKHFG/ZIO5LV8DY96fhsuRUXhsNlbuVFU/1CqFz/j0r27xr0QU
	 kq+9WpnzJhtK8c+6nnGvx2UiViWtyg6RzSzI7UC4l/P2U/K76DENdv0sejGqB5tyDiGnN
	 B788wU1mwLPipe6ig+ERoa86HeoF20ulag0RzT1BPnc+/3JnHKi/sWexpWtiDN8+td0v6
	 2WE+n7ObX5iKfFszZCGknp44myod+NjUGo8kjmIKtpTeK7LJ3q4BemJthx+Pjr1bFJCAp
	 Ms9Mg2dBpJTLnI3qP0in4uPpEWvbktm87DwIr72vIOjwW4svhN4tp1604mEPLR3YXwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHF9IpjO;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6825606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:15:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6825606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHF9IpjO
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f47db694b9so15130285ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 02:15:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797761711; x=1798366511; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AN5Vi/LqMmIJu/3tdri+SfN7HtJhf/X1sG8JaD80Iyk=;
        b=bHF9IpjO7SqvyJNnRjjInwk9co/cwiLSpLTOAFPjLoqwoaJVoE+ztxww1AeeMlxnjz
         ehdKHx0DBC6V/Myuy6KMXSsG0OpO6TetfeuyxXXGpo0JDficlwVOd+20erPK+wOgFp1A
         SKyShStDW0/CRPIranQNYdjB3Tm+cRPgR1w/a9vkwI34Gm0RyQeLtF2hf6emTzOBMpG6
         UgM7jZqY0qsCxsYR1b4tBJfs04JjVNW+56/A7gu8vQmCuSujn7uBvupWlc5h4gLwjWLe
         iDdfWXRxRmM6qLf0brQqKCCHYwne6xgs5wm97/G15+zriImbbBTevVPl1l252vvVCnTP
         iqgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797761711; x=1798366511;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AN5Vi/LqMmIJu/3tdri+SfN7HtJhf/X1sG8JaD80Iyk=;
        b=oIPgwOM51yck5p9xHRucyPx/b8DYa90NmUFp4g6VwqN40HV8HgBov2+phQBlt4kEHl
         xV+tBrEG2/yUfd7frpnm6byCrad5eiKlFhYVN+XdRnWIxrFibhuu0miEEHdWsku6sWai
         oLaZ5UxXvYnlT++Ise2ZKFYBlb8izdbyv79nzpJ8h4QyElWNpay+3GYKI0VdpVmbimFE
         OUUeK/CUEJVtdsfC3oc//pxiOEsfbhnneLlVKK91iJMG5Y1JM46lmzS/lD0IZWardgnt
         YYPvfsZq8z669UFNj5n9IYkMHHUR7zRA2TbWDBpTsNykptOchUuuOkqcoBfvCKxWHq6B
         NRGA==
X-Forwarded-Encrypted: i=1; AL+hErGaY1opJlWrEWUNJ14Zeu83tkyFehQyqrbQgUAeSj4iWzFQI8MICeoLnbiLwI2HorLL3wL0rRiNXeEnlpA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHp2jyxecP9Ho2OU8tQUKoQ4ocCkfb/M8C64J/1mpfKpvt0eCqE
	p0BRf3W/nhyXvJv2wqPrymgZAIT4FZ+6g+IfygpIY4G0QqSC8P4oK07L
X-Gm-Gg: AZFdTZfGASHa1uoz9T8KU5JtA154Zo4PUOD24kHmReCmEPncicjMTFVD9x3iOdju1lE
	MTVpxk/zciaSA6g/mbySb2XKxXaRerQny6H7e7T6o/mcnacQN7VOKVz1GC0lg9Ir0le3EDzdh+U
	bSgzgjGOzod1d0EJN06sqpPfQissq7yaSpzNl2CVV2OdpHMOdmqjqukIVkdVfFUcyk+OHdRf0LQ
	xnhhtyJGPDhxJe9PG50PiaKPDhb5/dHjuYpTSX2A7NYsEq+3HnvMFu7yEPpjBTTwbDS03f8G8ci
	5u1U+pTBXRn/l9dn7sU3jmTTdmFsrnC50VI5Ur1ruBJoCAXbt/yC+Sch+3F1yi9H/HAJq5Bezx0
	wcnBjXkMJatRR6bf6qk3qPld6dEbxlCelzeb6tLJBLOLahK09oA+w3D4DeEK+deisKakBakYyHt
	LJa/oai9Ol8rI9djUbBw+T0/VlJ3ftPAaOW8zmPif15ZW6KToXR2KR6XppaBdY0SHIZzMDiw+7T
	k/rKt+jpg/NP8E9+VVrr+elZEz13On9dlLxWMF994WS0dzm1P3wDTgg4KcKyFNSMTw9JEqXIpr5
	d6F9nL6/gHwk6V7NtEGHacVKdDP/udH3
X-Received: by 2002:a17:902:db04:b0:2e9:7dda:bfc7 with SMTP id d9443c01a7336-2f58cfdb429mr30932265ad.66.1797761711110;
        Sun, 20 Dec 2026 02:15:11 -0800 (PST)
Received: from AERO17 ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm23808435ad.2.2026.12.20.02.15.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:15:10 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Doug Berger <opendmb@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Vladimir Zapolskiy <vz@mleia.com>,
	Yixun Lan <dlan@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	linux-gpio@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 6/9] gpiolib: shared: match reset-gpio against translated entry offset
Date: Sun, 20 Dec 2026 18:14:07 +0800
Message-ID: <20261220101410.70485-7-cyan2254650260@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220101410.70485-1-cyan2254650260@gmail.com>
References: <20261220101410.70485-1-cyan2254650260@gmail.com>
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
stores the of_xlate()-translated hardware offset (or a 3-cell bank
reference) in its software node, this comparison mismatches on
controllers with custom of_xlate() callbacks such as tegra186-gpio or
multi-bank controllers, and gpio_shared_get_proxy() hits WARN_ON(1) and
returns -ENOENT.

Check ref->is_reset_gpio, resolve the reset-gpio software node via
gpio_device_find_by_reference(), verify that the resolved gpio_device
matches consumer->parent and entry->fwnode, and compare the resolved
offset against entry->offset under entry->lock.

Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/gpio/gpiolib-shared.c | 74 +++++++++--------------------------
 1 file changed, 19 insertions(+), 55 deletions(-)

diff --git a/drivers/gpio/gpiolib-shared.c b/drivers/gpio/gpiolib-shared.c
index 8736045ef5..8c7562a3df 100644
--- a/drivers/gpio/gpiolib-shared.c
+++ b/drivers/gpio/gpiolib-shared.c
@@ -386,14 +386,16 @@ static bool gpio_shared_dev_is_reset_gpio(struct device *consumer,
 					  struct gpio_shared_ref *ref)
 {
 	struct fwnode_handle *reset_fwnode = dev_fwnode(consumer);
-	struct fwnode_reference_args ref_args, aux_args;
+	struct fwnode_reference_args aux_args;
 	struct device *parent = consumer->parent;
-	struct gpio_shared_ref *real_ref;
+	unsigned int offset;
 	bool match;
-	int ret;
 
 	lockdep_assert_held(&ref->lock);
 
+	if (!ref->is_reset_gpio)
+		return false;
+
 	/* The reset-gpio device must have a parent AND a firmware node. */
 	if (!parent || !reset_fwnode)
 		return false;
@@ -405,62 +407,24 @@ static bool gpio_shared_dev_is_reset_gpio(struct device *consumer,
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
+	struct gpio_device *gdev __free(gpio_device_put) =
+		gpio_device_find_by_reference(reset_fwnode, "reset-gpios",
+					      &aux_args, &offset, NULL);
+	if (IS_ERR(gdev))
+		return false;
 
-		fwnode_handle_put(ref_args.fwnode);
-		fwnode_handle_put(aux_args.fwnode);
+	scoped_guard(mutex, &entry->lock)
+		match = (gpio_device_to_device(gdev) == parent) &&
+			(aux_args.fwnode == entry->fwnode) &&
+			(offset == entry->offset);
 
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

