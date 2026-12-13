Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797188244;
	b=xWhSp4xNxJqBSjN89hvv0jbJC6X6T2pJXSl140A+eMxz5k0qgXX+O1A/MwwcAoRTkBH5
	 L7Eb982B7F5Khx18ZBj13w33dg+xAhKX+HCTWnELPATDDDF34ze86ps+IyLOAwZvg7XYR
	 3mrlGIUbLcbGhmlKqJro5pNgzuIEqeIi6rzRr5RuM60+584xg0YZf+1wsMjYMp4w37NuV
	 EB23bbauvszEpNYfAJEAZI41BTkbZmXnXULDC+0tHe0dEnfOubxYup8hODr3bAwCejtFU
	 +3jaIg7myGQOzi9LN8jKFjrDd4D103sC1MGd8iljYLXkQR4ngn01SNj/yymknxBsEJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gm6TOrzqCyvOXa0PgdRCSkJ4XZWymA2FMmjGvBepa7A=;
	b=QkMkL0puCTxzmB+eLbZdzDE69ns/cO+N8E2hGZBLT9Z63PW0WzuRgMPnUnwfhH+RY5CV
	 dyEZFsNYPav/dnYtVF+Kc7HwWWT2vEXgTrshkGKcyjsKou2cO+NJkVtdwoAq6xP6YiumF
	 +Um7rJQNOb2NKWd9Hn/IQucotyqiSZu/rX/SnsuIggFo0VtxN4j08u+ue+UgzVl4H45JO
	 fzGjPgoGE1KoJEaG/1FawFsEsIghVMXMIGoWxw1R+KjzClZU5aAeGRRM0qsBBHka1t9w8
	 r1z6msKAXsgbEb+2w8BuIgSAD1DhOAw9qFh3q5qCpGIjpKKZfLj/77o5ti53R6duabw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Pf/NOjcH";
	arc=none smtp.remote-ip=74.125.231.193
Received: from mail-oi2-f1.google.com (mail-oi2-f1.google.com [74.125.231.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 101A0606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:57:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 101A0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pf/NOjcH
Received: by mail-oi2-f1.google.com with SMTP id 5614622812f47-539d2baa897so1046572b6e.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:57:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797188243; x=1797793043; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gm6TOrzqCyvOXa0PgdRCSkJ4XZWymA2FMmjGvBepa7A=;
        b=Pf/NOjcHDzd+z9T5GjreZ5qx0MH/59ZGfRELipdXhobi5D81PEJowX/nU8x0End9/C
         BZJep4o44+pU4kZnnWIZY5KLpOog0fiBCiV+/k1UgEavFqOIkXZIc7yNvjTGH0fr/0sA
         cKyhsNNPg/bJwiWXcnB7wY1GOxO/WYn3Jjw4Ar4b6ecQkX8ZcIJeoAarb6TTOQ18JIZi
         vIfJil5CPDO/0q2mb862uIjSsx4LBoq+1eHhoMZqGgzGOKw1+9RYnXNoiaAD6tcwoNJY
         nhDjoU9jj/GeBXP0ArXPLfBJLkV7wQlliIZVcGElM+WNF2OJlkepq+A2zGBCRJ4TMol3
         64VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797188243; x=1797793043;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gm6TOrzqCyvOXa0PgdRCSkJ4XZWymA2FMmjGvBepa7A=;
        b=mwZGdoY510Msbl4ufccFWTyZTt6M/XNDEGnHaEgt3JyW5E32VyEktGiZ0KKRp5w0ci
         fg0OnpeKVqQYh7n4YKbTmeY8NThWOWkpPDdzlnOyqcudiyBLaZMMhbhAyZvaAqjTV3xf
         8mEQQkQ9XwBjjDGLKKjt4AWjRfriVYO6ryn/gNyb674FHChkAhYcRRU1mwuUqk3XEOtS
         /BbXCFFfYCUEJ4EWYEu+jwdvzcbfN8uWu0V319DQtLEpBniRXiz4u+kjMRtzhmVh6P9E
         fNlTiGZ+5afCM0Q+C/w2yYgm+fmP1zjVkABwc218PHblPVpDawY4YSfMVL3GeBi71SEr
         wIsA==
X-Forwarded-Encrypted: i=1; AL+hErElf3brFvpxEn27AcmW3JpOX/f7SYBzwla1/11l6nT7tcKk9jVxhAm/omZCBPJOPYQJ1bjXnXMMhisG8VM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ePuHnR0XlRaIaiJi4xcPV96bZFU6tRzZNajunnNtXDKAs+i6L
	N6m5/rgdEAYwVbJZEmOZVO1xsC4x8tpkjRxwY7rBLUO/KoaUhIXCx+qd
X-Gm-Gg: AZFdTZc6Ggq0tfd/4PMndc5+r/HAgVEn1butqXQe5sSnsX2xee2v+aKjFVRoN61NXrd
	T4o5/CBwPILnjvGXSgxqGvSLOlhC+gRYF9AY4M8Qm04nU/o1wfkl4VNvNluFa9KqfRVfspG2kF5
	JRreNeglYSbxwuI+Z3zugld5e17u1GlVbS78xfPijk0NsdbAWOhO3O/r0upkgqPznvLYx+WnlWL
	H3PsunLzZprKCGbdqhBmrsiomip20w/+ki1TQxM7HtLOTk5RUE9YjLfg85wukb+xswxrWQGYNU0
	VhTL85k1MRoTabX/LovkQRYtfNIMql5cuV7XU7e1WSR2api1LVaP16UHFPJ/y4wH4MlgYqY+GEu
	Pc57qSVmsfZl4KtP082TBzyUOffY1vAiMuJdUP4oNwncqufzEs0OP7JVP5V4flFIQHknjQ+Nq6E
	DA494m/EWnHChC6Y2DsWQhMFrBWz+r92n3ukpPGmMJiUaISb2lBzZky1wp6CUh/Z2kbUXYz0j/p
	ZlchCUvunkwhEM1CmB4VNs/G6pCLvsq7G0FKydOn2ttaHb+O+8BW4h6wBUMUceV/eofAn9qZPLe
	C1hpRODWeLdopjfjtxEJ16x08dQC/K5xCfD4I5N5DF6545Se
X-Received: by 2002:a05:6808:4498:b0:4d6:9283:1df2 with SMTP id 5614622812f47-57fe9bfc270mr6074688b6e.61.1797188242932;
        Sun, 13 Dec 2026 10:57:22 -0800 (PST)
Received: from AERO17 ([2604:a00:101:c:216:3eff:fe2e:ad51])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe7236f8fsm4356287b6e.17.2026.12.13.10.57.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 10:57:22 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 5/6] reset: core: use gpio_device_find_by_reference() for reset-gpios
Date: Mon, 14 Dec 2026 02:56:55 +0800
Message-ID: <20261213185656.204894-6-cyan2254650260@gmail.com>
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

__fwnode_reset_control_get() parses the "reset-gpios" property via
fwnode_property_get_reference_args() and __reset_add_reset_gpio_device()
passes args->args[0] directly as the hardware GPIO offset and checks
args->args[1] <= GPIO_ACTIVE_LOW.

This fails on GPIO controllers with a custom of_xlate() callback such as
tegra186-gpio, where devicetree pin specifiers are encoded as port/pin
coordinates rather than raw hardware offsets. It also rejects
devicetree bindings whose #gpio-cells is not 2 and cannot translate OF
flags such as open-drain or transitory.

Use gpio_device_find_by_reference() in __reset_add_reset_gpio_device()
to parse "reset-gpios", resolve the target gpio_device, and translate
the firmware arguments into a chip-relative hardware offset and Linux
enum gpio_lookup_flags bitmask. This removes the #gpio-cells == 2 check
for devicetree providers and the manual flag check in reset core.
Software-node GPIO references remain 2-cell.

Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/reset/core.c | 61 ++++++++++++--------------------------------
 1 file changed, 17 insertions(+), 44 deletions(-)

diff --git a/drivers/reset/core.c b/drivers/reset/core.c
index 38e189d04d..b39ed8b9cd 100644
--- a/drivers/reset/core.c
+++ b/drivers/reset/core.c
@@ -14,7 +14,6 @@
 #include <linux/export.h>
 #include <linux/fwnode.h>
 #include <linux/gpio/driver.h>
-#include <linux/gpio/machine.h>
 #include <linux/gpio/property.h>
 #include <linux/idr.h>
 #include <linux/kernel.h>
@@ -1006,27 +1005,19 @@ static bool fwnode_reference_args_equal(const struct fwnode_reference_args *left
 }
 
 /*
- * @np: OF-node associated with the consumer
- * @args: Reference to the GPIO provider with all the args like GPIO number
+ * @fwnode: Firmware node associated with the consumer
+ * @args: Output for the parsed GPIO provider reference arguments
  */
 static int __reset_add_reset_gpio_device(struct fwnode_handle *fwnode,
-					 const struct fwnode_reference_args *args)
+					 struct fwnode_reference_args *args)
 {
 	struct property_entry properties[3] = { };
-	unsigned int offset, flags, lflags;
 	struct reset_gpio_lookup *rgpio_dev;
+	unsigned long lflags;
 	struct device *parent;
+	unsigned int offset;
 	int ret, prop = 0;
 
-	/*
-	 * Currently only #gpio-cells=2 is supported with the meaning of:
-	 * args[0]: GPIO number
-	 * args[1]: GPIO flags
-	 * TODO: Handle other cases.
-	 */
-	if (args->nargs != 2)
-		return -ENOENT;
-
 	/*
 	 * Registering reset-gpio device might cause immediate
 	 * bind, resulting in its probe() registering new reset controller thus
@@ -1034,27 +1025,13 @@ static int __reset_add_reset_gpio_device(struct fwnode_handle *fwnode,
 	 */
 	lockdep_assert_not_held(&reset_list_mutex);
 
-	offset = args->args[0];
-	flags = args->args[1];
-
-	/*
-	 * Later we map GPIO flags between OF and Linux, however not all
-	 * constants from include/dt-bindings/gpio/gpio.h and
-	 * include/linux/gpio/machine.h match each other.
-	 *
-	 * FIXME: Find a better way of translating OF flags to GPIO lookup
-	 * flags.
-	 */
-	if (flags > GPIO_ACTIVE_LOW) {
-		pr_err("reset-gpio code does not support GPIO flags %u for GPIO %u\n",
-		       flags, offset);
-		return -EINVAL;
-	}
-
 	struct gpio_device *gdev __free(gpio_device_put) =
-			gpio_device_find_by_fwnode(args->fwnode);
-	if (!gdev)
-		return -EPROBE_DEFER;
+		gpio_device_find_by_reference(fwnode, "reset-gpios", args,
+					      &offset, &lflags);
+	if (IS_ERR(gdev))
+		return PTR_ERR(gdev);
+
+	struct fwnode_handle *provider __free(fwnode_handle) = args->fwnode;
 
 	guard(mutex)(&reset_gpio_lookup_mutex);
 
@@ -1065,11 +1042,11 @@ static int __reset_add_reset_gpio_device(struct fwnode_handle *fwnode,
 			 * and stop here.
 			 */
 			reset_gpio_add_devlink(fwnode, rgpio_dev);
+			args->fwnode = no_free_ptr(provider);
 			return 0;
 		}
 	}
 
-	lflags = GPIO_PERSISTENT | (flags & GPIO_ACTIVE_LOW);
 	parent = gpio_device_to_device(gdev);
 	properties[prop++] = PROPERTY_ENTRY_STRING("compatible", "reset-gpio");
 	properties[prop++] = PROPERTY_ENTRY_GPIO("reset-gpios", parent->fwnode, offset, lflags);
@@ -1099,6 +1076,7 @@ static int __reset_add_reset_gpio_device(struct fwnode_handle *fwnode,
 
 	reset_gpio_add_devlink(fwnode, rgpio_dev);
 	list_add(&rgpio_dev->list, &reset_gpio_lookup_list);
+	args->fwnode = no_free_ptr(provider);
 
 	return 0;
 
@@ -1171,18 +1149,13 @@ __fwnode_reset_control_get(struct fwnode_handle *fwnode, const char *id, int ind
 		 * There can be only one reset-gpio for regular devices, so
 		 * don't bother with the "reset-gpios" phandle index.
 		 */
-		ret = fwnode_property_get_reference_args(fwnode, "reset-gpios",
-							 "#gpio-cells", 0, 0, &args);
+		ret = __reset_add_reset_gpio_device(fwnode, &args);
+		if (ret == -ENOENT && optional)
+			return NULL;
 		if (ret)
-			return optional ? NULL : ERR_PTR(ret);
+			return ERR_PTR(ret);
 
 		gpio_fallback = true;
-
-		ret = __reset_add_reset_gpio_device(fwnode, &args);
-		if (ret) {
-			fwnode_handle_put(args.fwnode);
-			return ERR_PTR(ret);
-		}
 	}
 
 	guard(mutex)(&reset_list_mutex);
-- 
2.56.1

