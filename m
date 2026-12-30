Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622759;
	b=GYI/LqlA2tv4EFVfdvM5+0rrEvFd3I+39PZaywwsToyKSY6JkdtyWq6U59oMU+Dt1dWq
	 62wmUCxj4OXNAgT858b4oSnhG9KWbSyhxm7FiXJJ9joqU8n2pNxMT3nlzIL4d/GZSq30F
	 1ZHpsZ2GdDDy2BS0n1r8hHTM/2v6Qrz7FGOJVgDptVU3mi9J/48ip8j08NHn5lNjhZjj+
	 ewLEy2Fu1kbP+ov28tgrR4KTp2NPsbiknbii9oHEcRl0cdvqUWGW54FMbkDReSctDRo4j
	 tpP2EFNb2mgKzGZuFEHxNfyRM1yUPi03rlx0fSXZLMUqoCLDqhfcWV0h8aZkCqs6x4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JE7exmqbkKFV7XEXEtIxBhsgINFlLJhau5SRSpBDR/Y=;
	b=V4fSMEvBMHJz7BEYYt5OASjqxkvdSSe8fbOucTM1dT6yIKNs7RD4ckMnB0EOspc+JpcH
	 emFpmefmfUKDxmgMJssY5sExymJpe8EvziM8AvWNYaBAPNfBdEHLMVb9kpLAN5v1YJ9Ur
	 SW3Jg606R5lR846HN1dskH9k/u6Q5KHkjjczKrV66zJUUWWbiZnAFie20hnfpnDIHY2vg
	 lfDq2Tc8QUlbnxOe0O9TQZCjKsgLKpx3sWXMzEJ2RUbWg9An9kTbiqTl2thOZcjm5P/Qs
	 2CQgcs6FQUgRoZtck/4I6/p2CzFGb4K1bbnhIugnCVXctT8VUJNY+4WVpBZpCEx+lpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yBw9DiHY;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E925B606A68B
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:25:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E925B606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yBw9DiHY
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38ab58f2d41so16599351eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:25:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622758; x=1799227558; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JE7exmqbkKFV7XEXEtIxBhsgINFlLJhau5SRSpBDR/Y=;
        b=yBw9DiHYYgESvcUGx5SVCODueuQxwigi2l76qWcKwqEZZwsx93fzMpyL22ehsIYNi6
         5TOvIggswCC1RXTeR0m80LN+SfTqxwc8WPqAKXsZdivz9V2aKFmxVDd/WQdxFrQDxFTY
         HyvmN/u45TGseJKSz46iTOQsAvyoom9H7+poz+CKLtX0mJ7vtotpziYpft4pPew6MnwQ
         2HexRPjsNC3YTmWtyQo5pu36dycKSUV+oYWEnfXu+57K1Lg+K8y0xEUk+wov7cnYJwzG
         E+EnsUfu1F5+Bya52k4V9vURdP6FzoHZPJmQwazESaQaQhorSFaDgM4dPR639IdelNid
         c8JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622758; x=1799227558;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JE7exmqbkKFV7XEXEtIxBhsgINFlLJhau5SRSpBDR/Y=;
        b=nagZ0f2kvvvVC7VaAugOUnDj2z+FuFltWBFM3NDiBlwFPbWKnRGqYF+fXdjQzn1h8L
         X64gvYG9CA6vYuwyUio8Au+j8qMZ+DL49upHrdWWQTMIdrbQMkMj2agGzUr3YmMdC5Fv
         q85QXAUl4IJ4K+Qa2GY/ozIwypXBNLedlCToVujI7/SpING4I/yCoF6/K3LRmcqnfj7W
         SzHPhec1O5U7tH+tOmRcmq3s5VwKVUJOMiztVMG7pLpX4GPKnFJvEA+QwizVHHvzZrBV
         E6Bpgs2xTHSrI4beeyPmkq6cQ+Qfrw6H8R9kaxV4bTLwRHS7qecgpbLz9J0HRKTY+4hs
         2r3Q==
X-Forwarded-Encrypted: i=1; AL+hErFyA1oYSBDdUop4uCWhAytruzB5VBE1YLv0lxlMDkWGG90wYD857FgKsnN7ikk2MygC5FKDyuR+pfYu7+s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFP+cDBemX4bkDmpUeG/baboHii7qYFhyE32ICQ28xZCJUKOjaH
	o/Jc9cynXEgUvk629xSWqjrSzfMLqbeDfq0kpztw0+g+XprnlBtAePrM
X-Gm-Gg: AZFdTZeJlu2GZfP//WiksLlMjZC6PqTCOgJ/S7P6PXVly+bG4KKh9HGb97GjfaAlQjH
	eAJOaMkCMDY02SGFuWqcmVLrI3OvVSH56tegeXSwlzVQSXyV0O6Zn+TwakN/k7PfyAADHK2ndY7
	EbiNwjXbMCiGQXqBxhxZN6Hql3ngx0CXm8BgtZEwoP/+raLQ5pZZoFz0iBMKgSOtAWy2KlNfHub
	caX9g1NdtnPf5Uhq5oi/t9G8rq21zxxFcGN038CS5RKIevPn3uwT+/lvL6F7e+Ew+EVXPKcXB/G
	UStkcotjFHjFz7bNjhsHjpJalJSYCE6DcW4EV++mdS9zSAQvX7+RtupCfJUDqO8QAX3TdnBksVY
	a1c9bSR9tbuI5dJb9x2b4niIRFCAsjUtkU0KPaNtKYdnMbL51Oqfi2UW+Q8hLJZDV7AGryRmIHI
	K2HS3P5pgk0SJrTVwwxaidA/CUSgDw/T2vz3ym8/4dbn3xVPK0p5cGK0yhvmSi1JXIGI4ZBP5AX
	12sQSywUP68W/VG0zunrlAJVOArUie9GwwkG8jxFGOwu1LANNYrzw8jIvPHsxkC6LFu0snQrTJy
	8CmgQOK1T8/nlvgNWU0LJRy8Nk4yNDVJeI6UpuEy2lqubYmsLkYR3R2lYGg/R3OPvQcM1JlZf+E
	g3kxfgCgorSidvS27Uc8d8tne6nHn2nWAbYnFqPRbuuFsz85Hzo66vYLCaQJS+4SEgSHffYaVt3
	dGGlq5FS2P/oEPf9lA9tk=
X-Received: by 2002:a05:693c:88d7:10b0:38d:387b:3453 with SMTP id 5a478bee46e88-38d387b372bmr13318767eec.30.1798622757891;
        Wed, 30 Dec 2026 01:25:57 -0800 (PST)
Received: from mini.taild15e12.ts.net ([2804:14c:55:497e:a5e1:a65:ffbb:b3fa])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm43234505eec.18.2026.12.30.01.25.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 01:25:57 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Stepan Ionichev <sozdayvek@gmail.com>,
	Yash Suthar <yashsuthar983@gmail.com>
Subject: [PATCH v5 1/3] iio: accel: bmc150: sort header inclusions alphabetically
Date: Wed, 30 Dec 2026 06:20:46 -0300
Message-ID: <20261230092048.59286-2-grondon@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230092048.59286-1-grondon@gmail.com>
References: <20261230092048.59286-1-grondon@gmail.com>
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

Sort the header inclusions alphabetically. This eases maintenance and
prepares the file for adding a new include in a follow-up patch without
introducing an out-of-order entry. No functional change.

Reviewed-by: Andy Shevchenko <andy@kernel.org>
Signed-off-by: Gabriel Rondon <grondon@gmail.com>
---
 drivers/iio/accel/bmc150-accel-core.c | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/drivers/iio/accel/bmc150-accel-core.c b/drivers/iio/accel/bmc150-accel-core.c
index 6ee0ae6..bd8fe1f 100644
--- a/drivers/iio/accel/bmc150-accel-core.c
+++ b/drivers/iio/accel/bmc150-accel-core.c
@@ -4,24 +4,24 @@
  * Copyright (c) 2014, Intel Corporation.
  */
 
-#include <linux/module.h>
-#include <linux/i2c.h>
-#include <linux/interrupt.h>
-#include <linux/delay.h>
-#include <linux/slab.h>
 #include <linux/acpi.h>
-#include <linux/pm.h>
-#include <linux/pm_runtime.h>
-#include <linux/property.h>
-#include <linux/iio/iio.h>
-#include <linux/iio/sysfs.h>
+#include <linux/delay.h>
+#include <linux/i2c.h>
 #include <linux/iio/buffer.h>
 #include <linux/iio/events.h>
+#include <linux/iio/iio.h>
+#include <linux/iio/sysfs.h>
 #include <linux/iio/trigger.h>
 #include <linux/iio/trigger_consumer.h>
 #include <linux/iio/triggered_buffer.h>
+#include <linux/interrupt.h>
+#include <linux/module.h>
+#include <linux/pm.h>
+#include <linux/pm_runtime.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/regulator/consumer.h>
+#include <linux/slab.h>
 
 #include "bmc150-accel.h"
 
-- 
2.56.1

