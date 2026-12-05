Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796453063;
	b=nV/js+E1uH1kvlomYEHQsyUjnDGKMQPSAdNAnCrO2e8U8ixxrTQO1/oeZs9S2+Q/Kwdc
	 GEpgdWPvIrxUvncgMwodAS7gNWLOWLcrHCnKtS5g3a3XxK8bW1Z1SmsqZ9L/hZsIECPsf
	 JerBm4WvBZPxM8wWnNcxLwBsR8/nirN/mbATCZ3NruzbRG6P9hAsVA+7QoDdPuBBTg9IT
	 cVUEv9kxdzbmU6NzHOYQuojq2Ve+AP/j7Qahj7oDAbIpf9Kt3Iee7S4MdE376O7BKeEIS
	 RYTMMo4q3n3SHZx38fB13BpmnxMKgrDf7nN5byWhgEGz/kj7s/2tYEhPwatQFuoxpCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796453063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DgNN7ABhDTwNcOFZoFqtPDRaAES6H78QdSw7h57mMQw=;
	b=RZYWPgjG/bjpzzYQHstm0vEApgpRGznvgq3ZtMxOKkFLwkaZ6XqkiUl5J3QuPJhsMCPy
	 mgrgLuWPhfbahdyjZwKElXhDL4nnj++rmNwdOvrecFRFWZVe85kZU7HV43VxQDDlTfyhS
	 SlVDwCPahk0bC6NqUEJEyU+0U1TkP3L+zpMhv9p5wmkOZFphcgFYvCVpIXqd9AuRzuZSO
	 bnOcObYMeeVa+8WZION0tS2/fZfKeCMj3uCEiw98H5ZM985IWQGuOeYVRXDGy2gPRW/9k
	 CvW3r4tPaGiNUxmekp6ezA95IrscNNhW74atyn0BzCB2cKke6SUsO75phrxbB9GMlQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uyU0pZoa;
	arc=none smtp.remote-ip=209.85.214.196
Received: from mail-pl1-f196.google.com (mail-pl1-f196.google.com [209.85.214.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3864A606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 06:44:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3864A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uyU0pZoa
Received: by mail-pl1-f196.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso12052575ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 22:44:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796453062; x=1797057862; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DgNN7ABhDTwNcOFZoFqtPDRaAES6H78QdSw7h57mMQw=;
        b=uyU0pZoa3i5cqoVVfTMko007bRVWE3mAuwJYPi8n7wbL366Gem1OI9PuevUAoNwnsn
         A5FugFcceGY4BNEMc87lUBFiJHDLNrDtZLVCanrllApcIEYvgW6AM2VDkDIuk1nmjafE
         RyZWmrEnD35jJRXxeqEqcIDRbOyRkp4d1NxkUrJEEO1gCTwQVtyOO1zWcrmD51AIzb4z
         ++dwBSIG6k14By1MVcOGJZLArb3xMvI5X8uShhjbYR8j8xaClqOwocslrRQsvshdmmoW
         D/EFubi15G/IFGlu7L6x9rQwNCMdgXQ1M+Hi2PKuZmOsGNuxJlgXZ8zKK/zCgF32v1mY
         LJfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796453062; x=1797057862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DgNN7ABhDTwNcOFZoFqtPDRaAES6H78QdSw7h57mMQw=;
        b=yGkMrnYQkarfJ9Dx3MEhj9dt4871MUUVNR3grEcf5gNL+m8alPOlgrDS6kkD95GkTX
         stoqQP0exMy9w3xKMRyqkosn4na7A0xpjEPrDzlsRDZnnLw6rNzBS7mIp4GJCJIqEvXI
         BLpQt/pOXIlPxAykvwW9xFxUHEBOOy4IPEP7KvnIdbBaBaUnIAawpy/0v3Zz8lhD6NiC
         HBYzq8SL3aQF66OPfFEWRdgQQqcrA3QCLn0uE22hXFSNrvnA9CHlWFbgFNYJElqhx1oD
         9ILjVL4BTATVEyBuFukSg9eycQiIsVRlkaUSfJtijQs238b8yMobaeJ4TZe9Y9NHdIzD
         ngQQ==
X-Forwarded-Encrypted: i=1; AL+hErEc1AxNpIyJ9NbbBE/NRilPA9BVof8o//DPgG84csdlpIzGQ/0TRpWhJ6uWgPIQQjdIPhFGQHJVYiA2h24=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ku87NJVeefKhvLxhLgf44S5Sk4ampneWY01CZvGKjdX9C5t62
	rvnET1QQMn9o78IWera4l/R+4pTDHTbf6XlNKvk5TiX8uP/IkpDO6jtr
X-Gm-Gg: AZFdTZd0ICw3kke0hSD/5BS3mFccgaxVooMohpIun0cUGO+M6n/CGA+DXLN1Zhqiozq
	gjocyu+vNdV2iG38NhUUoiysf4oi2KYbGGETWSbroVIOeQQmyN4fK9RUzeAXF1RFXhs6gKQGfnO
	esWhe+EB//ZGXpG6rrC6ZE6/dTR5mp3pPDA5BDa8RHfPH7bzCHyi5P5lnV/Df7tjywm5L2vCBwV
	YnKwgoDVggUiHtnO9HPojAR8vxXVE9b0sxAw3fAgoX+UhC64ZeW+gB4VW11xFx/QBOKERlxOtmx
	TS8VqJ0ZnrI8Ym8OIXioJYXwM5XoCW5Y3ksWBL0CuSsUVmIiflKNAV/apIfpQTla16Jni0hhpds
	vOqNsnfXAdwomz0ChNn9jiAuhz2wzyL6jhE4Evfngwa1pdU1Rcsw0DYlA9dGHmzmQe70JeC3MgI
	Xk6pFGF5jilXSHBqa+UjSFF8ATiRRSnnm/blvJkc3wQFyryJhsK9GO8YnMXU50msf2lKoCDTD+d
	AQ5fpfvj3D9wj8N81bxKKbgBdk/mXWbYLNIRd+1EN3nj+/R9tUl6qcCBvLxAeZGLJT0xQIcnCLl
	ZuQonQbm83Q517of/prbC/LgxzysEuwpdPhlwJlSEDR04cgEzts=
X-Received: by 2002:a17:903:4b30:b0:2f0:eea8:bc05 with SMTP id d9443c01a7336-2f1971ba255mr46734705ad.41.1796453062412;
        Fri, 04 Dec 2026 22:44:22 -0800 (PST)
Received: from AERO17.orionisli.com ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78f9d99sm23235125ad.16.2026.12.04.22.44.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:44:22 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 5/5] reset: core: translate GPIO specifier via gpio_device_find_by_fwnode_args()
Date: Sat,  5 Dec 2026 14:43:55 +0800
Message-ID: <20261205064355.137581-6-cyan2254650260@gmail.com>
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

__reset_add_reset_gpio_device() reads the GPIO offset and flags from
args->args[0] and args->args[1], rejecting args->nargs != 2 and
flags > GPIO_ACTIVE_LOW.

This fails on devicetree GPIO controllers with a custom of_xlate()
callback such as tegra186-gpio. It also rejects devicetree controllers
with #gpio-cells != 2 and does not translate other devicetree GPIO
flags such as open-drain or transitory.

Use gpio_device_find_by_fwnode_args() to resolve the gpio_device,
hardware offset, and lookup flags. This removes the #gpio-cells == 2
restriction for devicetree providers and the flag check in
drivers/reset/core.c. Software node references remain 2-cell per
swnode_gpio_get_reference() and return -EINVAL instead of -ENOENT when
nargs != 2.

Fixes: c721f189e89c ("reset: Instantiate reset GPIO controller for shared reset-gpios")
Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/reset/core.c | 37 +++++--------------------------------
 1 file changed, 5 insertions(+), 32 deletions(-)

diff --git a/drivers/reset/core.c b/drivers/reset/core.c
index 1ae7ca1e85..35e0050f7e 100644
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
@@ -1048,20 +1047,12 @@ static int __reset_add_reset_gpio_device(struct fwnode_handle *fwnode,
 					 const struct fwnode_reference_args *args)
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
@@ -1069,27 +1060,10 @@ static int __reset_add_reset_gpio_device(struct fwnode_handle *fwnode,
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
+		gpio_device_find_by_fwnode_args(args, &offset, &lflags);
+	if (IS_ERR(gdev))
+		return PTR_ERR(gdev);
 
 	guard(mutex)(&reset_gpio_lookup_mutex);
 
@@ -1104,7 +1078,6 @@ static int __reset_add_reset_gpio_device(struct fwnode_handle *fwnode,
 		}
 	}
 
-	lflags = GPIO_PERSISTENT | (flags & GPIO_ACTIVE_LOW);
 	parent = gpio_device_to_device(gdev);
 	properties[prop++] = PROPERTY_ENTRY_STRING("compatible", "reset-gpio");
 	properties[prop++] = PROPERTY_ENTRY_GPIO("reset-gpios", parent->fwnode, offset, lflags);
-- 
2.56.1

