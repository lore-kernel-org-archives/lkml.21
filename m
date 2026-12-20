Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761729;
	b=ENPmPbbtSMxcbKlrdXCGI5wZywz5uCagjrLiIMOpS9OQuU5+DW+uYaOQeM9ZtgCUdwir
	 kWV/EyIXeyFvpOQzxzqIiTUExh1/6RjrCtH33WVLf/TZkUAUNfKOfCqI90l4Iop3iYoFB
	 Ykw6e0PwU/Wk/MvuawyUIHvxZwCXfIZXa+dAEKh4SI3WCVqwHoRAbKDtffcoUio6wWIDF
	 cCZgVmTjm5K5ku4C+DaHsi1GL6bZHiwb/8gyiUmnrK4bhVVNkxpVs1JU6XopF5vj54FgM
	 5FgRE8IeBdq7XbJXFtTbrDgdRg9347cyiMUpkqnPJOWFdRqtpOQwVr6WuFqWb5+e1AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nPqV1lTTKhLZwKQsLFbcrAXxfSRC3hfFxIBO4TH9Pms=;
	b=ke5vh5+fL44/o2xe/w5eONDYYlHPNX3ZxCAEgO9yHFg2WRmu3sb2/opbZaJZ/VK/gJhs
	 aU/+igoX1TRafZtrISDETrlGA+QeiaOYu8Aru96pxSLMlw1PRoABzZsxms51xqeQaGl1N
	 vwd34r1+HoLM3OkUmiazRFCPQz1ACv8+JulVhtn+z1FRlJt8GhmVmb3L57rhZ7JBMC5QX
	 jJojvqrUcONmleQ/LlRe+zhyerOP3rN9qo+PNioZgMOkg4t7mnbeNJKg1eoxf3AI7jRk9
	 Tf6I5ElxOHpGnmq55EB+9KtR4ZeORTJKkwnojmiAZhS+omH0+2jUsi0qkXSdp2GAu0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fogZCNka;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B77B606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B77B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fogZCNka
Received: by mail-pj2-f3.google.com with SMTP id d9443c01a7336-2f0f18feff0so13659095ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 02:15:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797761728; x=1798366528; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nPqV1lTTKhLZwKQsLFbcrAXxfSRC3hfFxIBO4TH9Pms=;
        b=fogZCNka7dB+BSQaNI3S0Ws4Z+HY9GD5Hoyh+qjtZhc/aj0i6zHl1OkVEOdWi8SJYg
         9S8XJoKhmkKAI6f1dUqjxIQx4NDHPPEsneMlTUlb9Rk/LAwlsn88KDBBxrJab7efuheL
         OgQ3y4/JDWto6R7uob8TnPlrqjPKgfJTaPwae/uxjwDjW9aexmipPyz2CvvP3Yul8Mvh
         A6d//qhlnbX5YNsmfS321M0ppa2GiJb7sgd/HjkWUWPNN96ye9HOratwPkzVR6G0vgjU
         9eghPSHfMCRCLOCvTFC2Fwk9ZAlvoRyJXq5ppZ4EWmmDoIiCFCQCV7zp3ybbQv/rHBR4
         wQxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797761728; x=1798366528;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nPqV1lTTKhLZwKQsLFbcrAXxfSRC3hfFxIBO4TH9Pms=;
        b=nY9vMBFklTUIlR2O+MKjr/AaJS0kVBIQIcMLAOTghGsI1bYZpZsgZw9N0QFnJyKwEz
         nYrTVxWMk4/9gcGrYYhfbD/2A3FQ5bUJY1T7kUapGKABPQ0Dyw0K0y8ZCWCJPYDW4cKL
         BnpFsq7HVHoXuTi1I5XfcUBcaHVkNun2Whc2x9NlVcxQJNoEMl4s+NvgpWCplzFhOHa9
         JPT5w7uJRHg2RyBrcL0XKoFq3wOpFOD4xV6AvciORNWs28h4dDxrk388K5Qg/dmz6Ve2
         G7GuZ9F4TgZYVor62NxPt7AP8RsAA9J32kYCirDzcqgC17wDT93fl0e/bG41nC1ZWWP3
         0Mrw==
X-Forwarded-Encrypted: i=1; AL+hErHDqM7CyrUCPhg0y07mPx7aX3DdeybTXNOSlAlV4dfAgHVod3Oxh7SMNLGNcLjxWJOmUHhvewRi/ib13l0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHB4AjlrWXBgK6tFkONiaAd6yDTjBWas+HiwbUVxZJbnu51635u
	INQQkdZ1XgKAooLu8wxvLHdVwwZs7zvGuAPSu82kCE4M/PqOQ3+lJ+V2
X-Gm-Gg: AZFdTZfvFixEr2gVkvlm9Je68rLXAHdtycjGgzgpI9ssOMhgMYWysrI6KsLtE9ILgm2
	INr8DFFiS8zkfMtNJtLdsxgiRLFOgpWR1/zCuAY1q1D92oGCGL2P4OJJ4oMUCaYeAR6+J90MClF
	baqCu+0H5lUb+EjyB6cxzUMQyvGFxX1ODQ44CigABGt3B9Mk2CSGOXQZGF9oCp8Ii/Tki2FXKON
	IB9MeT2j+Ng9cH2F8hp+OhwiB28UVn6u0K0oGuJQsgh+l/jG/QYKPni5Y6qEn11hLP/5ULYzI6z
	QEeHYetJiJnJ3jwczrDPDjc1kq4juOntCRezztUvHH4sIZzIWa8LLNwA2/jjloC0qRy9/9wOv06
	E7eGqirccrwo6Ka0BosVNej4t9SkxzCxfr7eYjWyJWtP4Lwr6fB2m1cwxDsX6Ojr0tMR2KypZHs
	r5nTSKYKhJH3mwcKDx/T8YiiuGb3RXKarPEOkcYNmHe9L7eFhVPwIOEGp8ZvktTkuymrB+2oRqW
	kUqysV6XeXnlerM5gvrt0bysdOFTL+CeghX8b3SgZBsjRbcPWIfgQatS43XbbY+x6c7QWWn3FNX
	L9E/FM64tLDRgBpQWoJIPXQVy794pgf4
X-Received: by 2002:a17:903:950:b0:2f7:16ab:1272 with SMTP id d9443c01a7336-2f716ab138fmr10051585ad.27.1797761727841;
        Sun, 20 Dec 2026 02:15:27 -0800 (PST)
Received: from AERO17 ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm23808435ad.2.2026.12.20.02.15.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:15:27 -0800 (PST)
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
Subject: [PATCH v4 8/9] reset: core: use gpio_device_find_by_reference() for reset-gpios
Date: Sun, 20 Dec 2026 18:14:09 +0800
Message-ID: <20261220101410.70485-9-cyan2254650260@gmail.com>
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
enum gpio_lookup_flags bitmask. When gpio_device_get_bank_id() returns a
non-negative bank ID, encode a 3-cell (bank, offset, flags) software
node reference so reset-gpio resolves the exact bank on multi-bank
controllers sharing one fwnode; otherwise encode the standard 2-cell
reference.

This removes the #gpio-cells == 2 check for devicetree providers and the
manual flag check in reset core. Software-node GPIO references support
2-cell and 3-cell forms.

Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/reset/core.c | 75 +++++++++++++++++---------------------------
 1 file changed, 28 insertions(+), 47 deletions(-)

diff --git a/drivers/reset/core.c b/drivers/reset/core.c
index 38e189d04d..fab1fc854f 100644
--- a/drivers/reset/core.c
+++ b/drivers/reset/core.c
@@ -14,8 +14,6 @@
 #include <linux/export.h>
 #include <linux/fwnode.h>
 #include <linux/gpio/driver.h>
-#include <linux/gpio/machine.h>
-#include <linux/gpio/property.h>
 #include <linux/idr.h>
 #include <linux/kernel.h>
 #include <linux/kref.h>
@@ -1006,26 +1004,19 @@ static bool fwnode_reference_args_equal(const struct fwnode_reference_args *left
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
+	struct software_node_ref_args gpio_ref;
 	struct reset_gpio_lookup *rgpio_dev;
+	unsigned long lflags;
 	struct device *parent;
-	int ret, prop = 0;
-
-	/*
-	 * Currently only #gpio-cells=2 is supported with the meaning of:
-	 * args[0]: GPIO number
-	 * args[1]: GPIO flags
-	 * TODO: Handle other cases.
-	 */
-	if (args->nargs != 2)
-		return -ENOENT;
+	unsigned int offset;
+	int ret, bank_id, prop = 0;
 
 	/*
 	 * Registering reset-gpio device might cause immediate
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
 
@@ -1065,14 +1042,22 @@ static int __reset_add_reset_gpio_device(struct fwnode_handle *fwnode,
 			 * and stop here.
 			 */
 			reset_gpio_add_devlink(fwnode, rgpio_dev);
+			args->fwnode = no_free_ptr(provider);
 			return 0;
 		}
 	}
 
-	lflags = GPIO_PERSISTENT | (flags & GPIO_ACTIVE_LOW);
 	parent = gpio_device_to_device(gdev);
+	bank_id = gpio_device_get_bank_id(gdev);
+	if (bank_id >= 0)
+		gpio_ref = SOFTWARE_NODE_REFERENCE(parent->fwnode, bank_id,
+						   offset, lflags);
+	else
+		gpio_ref = SOFTWARE_NODE_REFERENCE(parent->fwnode, offset,
+						   lflags);
+
 	properties[prop++] = PROPERTY_ENTRY_STRING("compatible", "reset-gpio");
-	properties[prop++] = PROPERTY_ENTRY_GPIO("reset-gpios", parent->fwnode, offset, lflags);
+	properties[prop++] = PROPERTY_ENTRY_REF("reset-gpios", &gpio_ref);
 
 	/* Not freed on success, because it is persisent subsystem data. */
 	rgpio_dev = kzalloc_obj(*rgpio_dev);
@@ -1099,6 +1084,7 @@ static int __reset_add_reset_gpio_device(struct fwnode_handle *fwnode,
 
 	reset_gpio_add_devlink(fwnode, rgpio_dev);
 	list_add(&rgpio_dev->list, &reset_gpio_lookup_list);
+	args->fwnode = no_free_ptr(provider);
 
 	return 0;
 
@@ -1171,18 +1157,13 @@ __fwnode_reset_control_get(struct fwnode_handle *fwnode, const char *id, int ind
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

