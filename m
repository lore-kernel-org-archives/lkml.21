Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798612081;
	b=EjKqgnnR0p5a7x8uIG8Qrp4DgyDqTsxga8xVmLqlcNVWNRLwPkGZybY7JjKjW7pNtZCE
	 JHczISR8ju4Q1+OCWCcOQuGn+anbTxmJuIC0UnO4ei1OeuKkFalRVI3n2BiVl2snFzZvE
	 n929Q9z/i3QxCCygUJByzp4jHDAsBfKkzxbdbqOTTUzOwqlLlqrAdiTAHBUjMWB0swzkl
	 PxaI5w4DbjP4xCymOvpNVadPWbbMsDcRq+iPX1UGuOJosuDbMUqsojki+q3rhCzLBug0L
	 gYLsigvku47RN6aPc6WlIjlub2pgChhG7COkPZ4vuyFpvqpyru0DaRMPxrWIJBlIKHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798612081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QfUxNRXO3MAvYJhGZ/Oryv2BXLsBrLodIMJrFGzbtSM=;
	b=EVvc1/GnKGs0E5Ez8PVbd///mGK6hh6wDM2RbZKgl7VDzpP6gwT665DfWlBRf7FJGv49
	 /YSpZSn+NXlIG+ZT94wSJnTpCzy57Mt/dKrSLkWuwu1/srf//f0ac9qQqNn7PH5ZH+cX5
	 nMS7gb80cwJEiOCbVHvStjyB/uOtf3lIVyh2Rk5dNNiKTLvSJ5GAvsmiVVGnpzRck4GKT
	 tA+0GKeO/b8cjSSqFxQ/3zO5K5OVuGC+xJc/LN8F7BPgw44ypvnm0sZiW8DIiVcIWJSxq
	 9LIORMxLRRF3GBFAx2BFc+72C3EcW/bUfN1Snsqh02YkgukCqcVSkryH8mKwNclkBZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kzepU4Hh;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51BD8606A684
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:28:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51BD8606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kzepU4Hh
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso2970261a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 22:28:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798612081; x=1799216881; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QfUxNRXO3MAvYJhGZ/Oryv2BXLsBrLodIMJrFGzbtSM=;
        b=kzepU4HhYf2ioD9yQvze3NuNYNlQFK+o0crt/M71Ki6cpYDIcjbYVFdcOrFIFdXQIF
         i7uN0YPLQGmi/Z0vtogwDLQpg3vGEC7uAx9CpTO5S9GtSWWrbPflJ6av/iENQfThhuO7
         exmhC598Z2hxseF9+uAW/LOX6hckc2VjEndo8+EPr60nSucQIklFzFDOhkO8TqipWLww
         CPK8ChtKrkXXAxdNW6WgdquK9V8BvKXVWkS+gcoM080BIfkflZzhDL815fhsZaOQY6sU
         qXCyFcTYEpiwFk1Nbdi32thV0POWg6H8DoFsMy71Dk0k9jGDEOsCtycy9XXg1SXDdD4D
         NY1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798612081; x=1799216881;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QfUxNRXO3MAvYJhGZ/Oryv2BXLsBrLodIMJrFGzbtSM=;
        b=cbrCx2+Akgbgr3+sds9b4HUpqXTFGuCb5GuiQlLQIBWs3EVTeK1zq75B0D/AfAW2im
         3LTKFJAzpD19bZgPkF4ZPauHbBbBGgr2RxBS6E2cEoFi/bc6nYCmiH3Y6UYKseRCD4N5
         IUWlOYv1T9C1kU8Ec0GvjLvUnlJWLnfCsPR11cgjczeBVkCtkBw7rB3WDgVZi0Mzh73k
         y9mltMh4z9KOVXLvkwVDEYlUZx+eHBMmlnkMqPSKHBJtZSwwYUPtzdubuaKWSXrdKNvV
         uzj6KUi9r5AeslbRWatoIfzcyDui+TdbJuz6wXKKZlGcSOgr2y8qOpla8EGUUzzuI6E8
         DoJg==
X-Forwarded-Encrypted: i=1; AL+hErGBghLHETZ7t6AfbbXeucifFh963gX0m1GAp9Gi56xjx4jzDqlh1fJv7PABqJdXYae7vgz13dRT40YfyGg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/w9VFrG60cjrDqRcc0mHB0KoYFS95E7rMShEBdGK/ik7A4g/G
	M74Os51iCaLeCnM39QCA8uzcMgwiJy0l04vGUpOZfZGyvf/MCYk/ubRhfEKDYw==
X-Gm-Gg: AZFdTZcmCfITaoIqpR4Vp4h/AQsZo7j0L9p8jGsQObrIUckm25K9LoEjAIuElRMofMd
	k47udyVNqJxWhkAhspbb+8iGe+fS7cKyffpjbsMD4noYJLoSXGFW+lJ7MfGMuaqQn0anxhd4gGs
	7TPlv+Sw8L/yGrLepmRLRSklJ6YfMD0fVIteXPI/HmDEfi8VJGaPyeF7SMKDh5s46KQre2BW2wv
	ZfMfrOxYUQaNjRszpaYPjgNMDMW48e5LRL297wNGKmzBkeNboeQyHELqC77dvj+dgJ/AoQzuxgR
	atogtJz27Lez6MwuOa5uvTH/iaokzf5s7z8sxmciP27VIq24Z/3SA63bOzo9SKCjGrI+Cy6KmSy
	v1jL7XDp2NImYCeDgjPVNtqrlz5U2wDgHGObwUEM/2DUGlY1t0m96YBJuX0jXGj1BPRG8OuAKwA
	OP6ihBWXWOsYXNk/3XXQL2lDfmbdGP7A11ruXp0mGCe0ocOYxUIbRPBYspqUkPhnkn0XVg+05DB
	wCMBaTrhxG+agCZesujkBmAbXM5ooaLByyPxi7GH8CaC1wa/83FFj55oSntKSHUCDHgL9z/jru1
	/SiUdoMkN4GaRaq42F/rCnGZw59ealCKxew=
X-Received: by 2002:a17:90b:2f07:b0:3bc:95d5:61a4 with SMTP id 98e67ed59e1d1-3bc95d56551mr5912244a91.48.1798612080536;
        Tue, 29 Dec 2026 22:28:00 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm49909511a91.5.2026.12.29.22.27.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:28:00 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 1/2] iio: trigger: serialize pollfunc attach and detach with pool_lock
Date: Wed, 30 Dec 2026 14:27:48 +0800
Message-ID: <20261230062749.1388607-2-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230062749.1388607-1-0xbeac@gmail.com>
References: <20261230062749.1388607-1-0xbeac@gmail.com>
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

iio_trigger_attach_poll_func() and iio_trigger_detach_poll_func() only
take trig->pool_lock inside iio_trigger_get_irq() and
iio_trigger_put_irq(). Checking whether the trigger pool is empty or has
a single remaining user, calling trig->ops->set_trigger_state(), and
updating trig->attached_own_device are all performed outside
trig->pool_lock.

Callers serialize per consumer device via iio_dev_opaque->mlock rather
than per trigger. When two consumer devices share a trigger and attach
or detach concurrently:

- Two attaches can both see bitmap_empty(trig->pool, ...) == true and
  call set_trigger_state(trig, true) twice (for example, leaking a
  running kthread in iio-trig-loop).
- Two detaches from the last two consumers can both see
  bitmap_weight(trig->pool, ...) == 2 and skip set_trigger_state(trig,
  false), leaving the trigger active with no consumers attached.
- Concurrent attach and detach can run set_trigger_state() transitions
  out of order with respect to trig->pool updates.

Hold trig->pool_lock across iio_trigger_attach_poll_func() and
iio_trigger_detach_poll_func(), moving the goto-based attach path into
__iio_trigger_attach_poll_func() to avoid mixing guard() with goto, and
replace the inner pool_lock guards in iio_trigger_get_irq() and
iio_trigger_put_irq() with lockdep_assert_held().

Suggested-by: Jonathan Cameron <jic23@kernel.org>
Fixes: d96d1337e339 ("staging:iio: Add infrastructure for irq_chip based triggers")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v4:
- New patch to close the pollfunc attach/detach race at the IIO trigger
  core level, removing the need for the -EBUSY check in iio-trig-loop.

Gemini was used to assist with code path verification, QEMU KASAN
testing, and drafting this patch; the final code and changelog were
reviewed and edited by me.

 drivers/iio/industrialio-trigger.c | 45 ++++++++++++++++++++----------
 1 file changed, 31 insertions(+), 14 deletions(-)

diff --git a/drivers/iio/industrialio-trigger.c b/drivers/iio/industrialio-trigger.c
index edd00eeaddae..e89014a4e478 100644
--- a/drivers/iio/industrialio-trigger.c
+++ b/drivers/iio/industrialio-trigger.c
@@ -11,6 +11,8 @@
 #include <linux/device.h>
 #include <linux/interrupt.h>
 #include <linux/list.h>
+#include <linux/lockdep.h>
+#include <linux/mutex.h>
 #include <linux/slab.h>
 
 #include <linux/iio/iio.h>
@@ -252,20 +254,21 @@ static int iio_trigger_get_irq(struct iio_trigger *trig)
 {
 	int ret;
 
-	scoped_guard(mutex, &trig->pool_lock) {
-		ret = bitmap_find_free_region(trig->pool,
-					      CONFIG_IIO_CONSUMERS_PER_TRIGGER,
-					      ilog2(1));
-		if (ret < 0)
-			return ret;
-	}
+	lockdep_assert_held(&trig->pool_lock);
+
+	ret = bitmap_find_free_region(trig->pool,
+				      CONFIG_IIO_CONSUMERS_PER_TRIGGER,
+				      ilog2(1));
+	if (ret < 0)
+		return ret;
 
 	return ret + trig->subirq_base;
 }
 
 static void iio_trigger_put_irq(struct iio_trigger *trig, int irq)
 {
-	guard(mutex)(&trig->pool_lock);
+	lockdep_assert_held(&trig->pool_lock);
+
 	clear_bit(irq - trig->subirq_base, trig->pool);
 }
 
@@ -276,14 +279,17 @@ static void iio_trigger_put_irq(struct iio_trigger *trig, int irq)
  * the relevant function is in there may be the best option.
  */
 /* Worth protecting against double additions? */
-int iio_trigger_attach_poll_func(struct iio_trigger *trig,
-				 struct iio_poll_func *pf)
+static int __iio_trigger_attach_poll_func(struct iio_trigger *trig,
+					  struct iio_poll_func *pf)
 {
 	struct iio_dev_opaque *iio_dev_opaque = to_iio_dev_opaque(pf->indio_dev);
-	bool notinuse =
-		bitmap_empty(trig->pool, CONFIG_IIO_CONSUMERS_PER_TRIGGER);
+	bool notinuse;
 	int ret = 0;
 
+	lockdep_assert_held(&trig->pool_lock);
+
+	notinuse = bitmap_empty(trig->pool, CONFIG_IIO_CONSUMERS_PER_TRIGGER);
+
 	/* Prevent the module from being removed whilst attached to a trigger */
 	__module_get(iio_dev_opaque->driver_module);
 
@@ -329,14 +335,25 @@ out_put_module:
 	return ret;
 }
 
+int iio_trigger_attach_poll_func(struct iio_trigger *trig,
+				 struct iio_poll_func *pf)
+{
+	guard(mutex)(&trig->pool_lock);
+
+	return __iio_trigger_attach_poll_func(trig, pf);
+}
+
 int iio_trigger_detach_poll_func(struct iio_trigger *trig,
 				 struct iio_poll_func *pf)
 {
 	struct iio_dev_opaque *iio_dev_opaque = to_iio_dev_opaque(pf->indio_dev);
-	bool no_other_users =
-		bitmap_weight(trig->pool, CONFIG_IIO_CONSUMERS_PER_TRIGGER) == 1;
+	bool no_other_users;
 	int ret = 0;
 
+	guard(mutex)(&trig->pool_lock);
+
+	no_other_users =
+		bitmap_weight(trig->pool, CONFIG_IIO_CONSUMERS_PER_TRIGGER) == 1;
 	if (trig->ops && trig->ops->set_trigger_state && no_other_users) {
 		ret = trig->ops->set_trigger_state(trig, false);
 		if (ret)
-- 
2.53.0
