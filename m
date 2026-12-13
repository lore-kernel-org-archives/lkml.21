Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797188232;
	b=vY4G2RWfX6rgDn9fUL3FQqquw2Um03AZ0Pe0OXHg+8kUsY8fGfADM3L19qBcrYdDwy4i
	 XsGWWDzLeXJcu63yDt5Qg5362sPA2/zz13YxLTRCg5oEJfLwlMSJBTWe0vBq3g+Ym4kAr
	 40Q54CQjwDuizxWSgWdxT1kKAvjFpNVP+xptdhiZEDDCR9P9aJ6uKGwFzR/DSpVa15hPp
	 Ge9kUOtbdDeLwKZiHvtr0vFSj4UONJ9NYH6M17qGBQXiWG1pEBlO5EQ8a6k1hmFyvTHDC
	 AFC1Pcq1at0ghduEIO3m05fA5I7brKWCQUYWodLY4Qk4oqpaVGAbYZw0piBzUs1Pkcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0tPWi0eHaZcL9cqZD4+xx7MW4D4CNser7Xg/qcEDMTI=;
	b=fQCLRabImbqwPURErIJxWwQyPQLKH3dXknUuGCVRyuZ8R26a1Z6xT1Z7W2lMctoVWW2+
	 Wj8GZQGjjkj3G7bBL4wWoruFnGmYArqgtcyKTanFjQs2HJTnQZ2YiFAvAnKAuxxu+wtVA
	 1Q7AcFs6+eY1cPjLI8g/hiCHsnuGGKkIbvUkrFywZAXDYUuAGAB2aqZTXnXLLbbEBaiok
	 +fwSoUbqAZA3HWWgyhZ9/jpjaOzQsWWFe9FJ4+YxP3clM9QG8ihOz8pZiJFA18mkni9dn
	 4WCK9wkE3EJ4AroLgT/kpd005HXhZ79BJC4qAtZQvrbvOQ4rjZ0OqRIzRHsCZdkf/LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zLeYks9+;
	arc=none smtp.remote-ip=74.125.231.203
Received: from mail-oi2-f11.google.com (mail-oi2-f11.google.com [74.125.231.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64A83606A6A1
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:57:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64A83606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zLeYks9+
Received: by mail-oi2-f11.google.com with SMTP id 5614622812f47-5734e8b3f03so412216b6e.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:57:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797188231; x=1797793031; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0tPWi0eHaZcL9cqZD4+xx7MW4D4CNser7Xg/qcEDMTI=;
        b=zLeYks9+0gKEpYsJRkH/F4BykP/NPNSPQ8Sing5mVHPaaXpp5rUwjH3hAVUOdqMVKy
         TLW62cNUrnB6rE9L3jUqszmF8zyuqvz3xOVXfbiZ1lYY8oc1McbMcneku1EZufjJEgkC
         iUWbYyeItIVRLyNiAoBvCAvDepeBnkTIDqM5TJSSvyyDQjL2Ym7RLTQJHWPAjbNKci1+
         ZzXYscXXdzpd/RF951jPsHjj+KIXo9AsxcfZIaVA7Ahe4cg+xI8BRtC6mfp1x5ctVQfn
         N/y45D9Lndd554MVXdoC1q4f6hLsTV0P5LkOiY3WHcZ5/octjV0YOtjIJzzVHeoCoyC7
         iRYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797188231; x=1797793031;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0tPWi0eHaZcL9cqZD4+xx7MW4D4CNser7Xg/qcEDMTI=;
        b=c1oRX2jsGHlH4455p0W/g7y2ZfQLz3UXA2bKkUesLNaofZ7nwj9cnxnQe92SBWlIX+
         PIprvG1lBFoQ8WfJ/k2UXp8Oor0lbOsSd5kRNMftzA673PDpmKLDzrjjhjfmg+SlfJca
         9XYk4+m/2KbG9yGM/y0s4/38JK8UhaNlh+Vl+ErRveQkIwx2nXXHpqZUV8o3njNL8ZAM
         JjZwlaU5r++6D3GpjmfzZ0ciEM8PUvmmxk+Mr6YLL1YSihu8axak0cXokCiCEIkSiQiT
         VHvzTmgdI2d/9L9Gcp0RSc/e3ft6XcvIagM7f+7aVCwUDEWi0JPJyQ/j6wUBvXJITkXY
         1dbg==
X-Forwarded-Encrypted: i=1; AL+hErFkm09MTs0iFNkye4G7KOxPT7VvoDFz6JYHH5sQV7Mz69QwvteCzMwWktno7R06XpL4z7WaoFh68i82lGA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8PC/7ZEv2D9xgndkkBxUV6ekzOGgetAQbuvzQOacKeZVDOE9+3
	xGtC1BJH+AcUYTYFseH8a7QL01ospdcOr/Qq/JsfiO+Pf4OumCqV6ciw
X-Gm-Gg: AZFdTZd8kwJETXHv7DLShhy3FojjXWVNMexjUoed7nRZUQnjh/KuJWuiab9oipLrFMo
	R0p8v0n8pEcKzcbRmOEtyDnWxw0SSo9ZlAOSo52R2l6OvsXWNc4Xxi0nDtxcB41rhaVf6vsCrOM
	2oCsvbro2/eHV0vF65oz9Xd7PCuaMzc8z4DyDsI4ZZwTEd/tR7tUxruMzfJt8+aULlraDPwi/e4
	IKle2AfZkliZxw06Z2ThrfvCc8e255VDpVkKg8Wp5USBtCWLOe6oPvtk56pmiO87nSuzOS1RzrR
	HhO0Lc3y4GMVXomzzaao49UAJl9dks4FJFrvYstm49LOh+SuPpii3j5xJVVh6GehJ0v57ojjZw5
	kg23ZaIieXqNyX5SRelRx9g3kxHUmLqOhjXsOZlsRAT+AObX1xx04rsih4d+7lVf+I0cVbGfxZt
	qmB1QGOPTZ/Tctb1TaXvP0nnmukZ79KgnuG9FV5JzE+vR9UVv1EfhYtH9rACvGN8YKBotq3t51B
	lGL2iypX9oXa8DcyYWt8bo0EDx+FtpY3ZlLCh4zCJWmPo9IAsqh2fErJ0whDIpDZq7YK31glGqK
	3xidIELEEEH5lc4LWsCS2/ctRA==
X-Received: by 2002:a05:6808:220e:b0:4f1:a3ac:a637 with SMTP id 5614622812f47-57fe21edec6mr5426898b6e.27.1797188231358;
        Sun, 13 Dec 2026 10:57:11 -0800 (PST)
Received: from AERO17 ([2604:a00:101:c:216:3eff:fe2e:ad51])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe7236f8fsm4356287b6e.17.2026.12.13.10.57.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 10:57:11 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/6] gpiolib: swnode: prefer matching parent gpio_device
Date: Mon, 14 Dec 2026 02:56:52 +0800
Message-ID: <20261213185656.204894-3-cyan2254650260@gmail.com>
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

Multi-bank GPIO controllers such as gpio-spacemit-k1 register multiple
gpio_device instances sharing one fwnode, distinguished by 3-cell
bindings and of_node_instance_match().

When a child device such as reset-gpio is parented to a resolved
gpio_device and references that fwnode via PROPERTY_ENTRY_GPIO,
swnode_find_gpio() calls gpio_device_find_by_fwnode() and matches the
first registered bank instead of the parent bank.

Pass the consumer device into swnode_find_gpio(). When its parent is a
gpio_device matching the referenced fwnode, look up that parent
gpio_device instance and return -ENODEV if it is no longer registered.

Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/gpio/gpiolib-swnode.c | 16 ++++++++---
 drivers/gpio/gpiolib-swnode.h |  4 ++-
 drivers/gpio/gpiolib.c        | 50 ++++++++++++++++++++++++++++++-----
 drivers/gpio/gpiolib.h        |  3 +++
 4 files changed, 61 insertions(+), 12 deletions(-)

diff --git a/drivers/gpio/gpiolib-swnode.c b/drivers/gpio/gpiolib-swnode.c
index eca25b954f..30fc798ddd 100644
--- a/drivers/gpio/gpiolib-swnode.c
+++ b/drivers/gpio/gpiolib-swnode.c
@@ -7,6 +7,7 @@
 
 #define pr_fmt(fmt) "gpiolib: swnode: " fmt
 
+#include <linux/device.h>
 #include <linux/err.h>
 #include <linux/errno.h>
 #include <linux/export.h>
@@ -23,7 +24,9 @@
 #include "gpiolib.h"
 #include "gpiolib-swnode.h"
 
-static struct gpio_device *swnode_get_gpio_device(struct fwnode_handle *fwnode)
+static struct gpio_device *
+swnode_get_gpio_device(struct device *consumer,
+		       const struct fwnode_handle *fwnode)
 {
 	const struct software_node *gdev_node;
 
@@ -40,6 +43,10 @@ static struct gpio_device *swnode_get_gpio_device(struct fwnode_handle *fwnode)
 		return ERR_PTR(-ENOENT);
 
 fwnode_lookup:
+	if (consumer && gpio_device_matches_fwnode(consumer->parent, fwnode))
+		return gpio_device_find_by_dev(consumer->parent) ?:
+		       ERR_PTR(-ENODEV);
+
 	return gpio_device_find_by_fwnode(fwnode) ?: ERR_PTR(-EPROBE_DEFER);
 }
 
@@ -54,7 +61,8 @@ static int swnode_gpio_get_reference(const struct fwnode_handle *fwnode,
 	return fwnode_property_get_reference_args(fwnode, propname, NULL, 2, idx, args);
 }
 
-struct gpio_desc *swnode_find_gpio(struct fwnode_handle *fwnode,
+struct gpio_desc *swnode_find_gpio(struct device *consumer,
+				   struct fwnode_handle *fwnode,
 				   const char *con_id, unsigned int idx,
 				   unsigned long *flags)
 {
@@ -88,7 +96,7 @@ struct gpio_desc *swnode_find_gpio(struct fwnode_handle *fwnode,
 	}
 
 	struct gpio_device *gdev __free(gpio_device_put) =
-					swnode_get_gpio_device(args.fwnode);
+					swnode_get_gpio_device(consumer, args.fwnode);
 	fwnode_handle_put(args.fwnode);
 	if (IS_ERR(gdev))
 		return ERR_CAST(gdev);
@@ -157,7 +165,7 @@ swnode_gpio_device_find_by_reference(const struct fwnode_handle *fwnode,
 	struct fwnode_handle *provider __free(fwnode_handle) = ref_args.fwnode;
 
 	struct gpio_device *gdev __free(gpio_device_put) =
-		swnode_get_gpio_device(ref_args.fwnode);
+		swnode_get_gpio_device(NULL, ref_args.fwnode);
 	if (IS_ERR(gdev))
 		return ERR_CAST(gdev);
 
diff --git a/drivers/gpio/gpiolib-swnode.h b/drivers/gpio/gpiolib-swnode.h
index 08c18e58a5..a58ec194c2 100644
--- a/drivers/gpio/gpiolib-swnode.h
+++ b/drivers/gpio/gpiolib-swnode.h
@@ -3,12 +3,14 @@
 #ifndef GPIOLIB_SWNODE_H
 #define GPIOLIB_SWNODE_H
 
+struct device;
 struct fwnode_handle;
 struct fwnode_reference_args;
 struct gpio_desc;
 struct gpio_device;
 
-struct gpio_desc *swnode_find_gpio(struct fwnode_handle *fwnode,
+struct gpio_desc *swnode_find_gpio(struct device *consumer,
+				   struct fwnode_handle *fwnode,
 				   const char *con_id, unsigned int idx,
 				   unsigned long *flags);
 int swnode_gpio_count(const struct fwnode_handle *fwnode, const char *con_id);
diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index 879dbee95c..546cad0dfd 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -1539,20 +1539,56 @@ struct gpio_device *gpio_device_find_by_label(const char *label)
 }
 EXPORT_SYMBOL_GPL(gpio_device_find_by_label);
 
-static int gpio_chip_match_by_fwnode(struct gpio_chip *gc, const void *fwnode)
+static int gpio_chip_match_by_dev(struct gpio_chip *gc, const void *dev)
 {
-	struct device *dev = &gc->gpiodev->dev;
-	struct fwnode_handle *node = dev_fwnode(dev);
+	return &gc->gpiodev->dev == dev;
+}
 
-	if (IS_ERR(fwnode))
-		return 0;
+/**
+ * gpio_device_find_by_dev() - find a registered GPIO device by its struct device
+ * @dev: Embedded struct device of the GPIO device to look up
+ *
+ * This function may sleep.
+ *
+ * Returns:
+ * Reference to the GPIO device or NULL if it is not registered. The returned
+ * reference must be released with gpio_device_put().
+ */
+struct gpio_device *gpio_device_find_by_dev(struct device *dev)
+{
+	return gpio_device_find(dev, gpio_chip_match_by_dev);
+}
+
+/**
+ * gpio_device_matches_fwnode() - check if a device is a gpio_device matching
+ *                                a firmware node
+ * @dev: Device to check, must be the embedded struct device of a gpio_device
+ * @fwnode: Firmware node to match against @dev's primary or secondary fwnode
+ *
+ * Returns:
+ * True if @dev is a gpio_device whose primary or secondary fwnode matches
+ * @fwnode, false otherwise.
+ */
+bool gpio_device_matches_fwnode(struct device *dev,
+				const struct fwnode_handle *fwnode)
+{
+	struct fwnode_handle *node;
+
+	if (!dev || dev->type != &gpio_dev_type || IS_ERR_OR_NULL(fwnode))
+		return false;
 
 	if (device_match_fwnode(dev, fwnode))
-		return 1;
+		return true;
 
+	node = dev_fwnode(dev);
 	return node && node->secondary == fwnode;
 }
 
+static int gpio_chip_match_by_fwnode(struct gpio_chip *gc, const void *fwnode)
+{
+	return gpio_device_matches_fwnode(&gc->gpiodev->dev, fwnode);
+}
+
 /**
  * gpio_device_find_by_fwnode() - wrapper around gpio_device_find() finding
  *                                the GPIO device by its fwnode
@@ -4880,7 +4916,7 @@ static struct gpio_desc *gpiod_find_by_fwnode(struct fwnode_handle *fwnode,
 		desc = acpi_find_gpio(fwnode, con_id, idx, flags, lookupflags);
 	} else if (is_software_node(fwnode)) {
 		dev_dbg(consumer, "using swnode '%pfw' for '%s' GPIO lookup\n", fwnode, name);
-		desc = swnode_find_gpio(fwnode, con_id, idx, lookupflags);
+		desc = swnode_find_gpio(consumer, fwnode, con_id, idx, lookupflags);
 	}
 
 	return desc;
diff --git a/drivers/gpio/gpiolib.h b/drivers/gpio/gpiolib.h
index d5eb47e5c5..be3b285bda 100644
--- a/drivers/gpio/gpiolib.h
+++ b/drivers/gpio/gpiolib.h
@@ -282,6 +282,9 @@ int gpiochip_add_hog(struct gpio_chip *gc, struct fwnode_handle *fwnode);
 int gpiochip_get_ngpios(struct gpio_chip *gc, struct device *dev);
 struct gpio_desc *gpiochip_get_desc(struct gpio_chip *gc, unsigned int hwnum);
 const char *gpiod_get_label(struct gpio_desc *desc);
+struct gpio_device *gpio_device_find_by_dev(struct device *dev);
+bool gpio_device_matches_fwnode(struct device *dev,
+				const struct fwnode_handle *fwnode);
 
 /* With descriptor prefix */
 
-- 
2.56.1

