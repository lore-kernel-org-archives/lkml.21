Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798789195;
	b=SP+9GFIFLo7O3gZiP+0Kep4FIc1v+KHR7DwJZQVX0v6X0YrVJ+wyn0MkvtRXUfYdL8/L
	 DojyK2oEXoW69jWe749yK6Y14buDaa6F89vyFewRySv5/eTDlSSXLHcxvSucF8aqf13w4
	 +fwdDM8y72tc4vHx5jgD+a9MGjXKY7MqNONdo5u4FcWz1WZgjpJPRVVNlSowwuxBE8FUU
	 5jc9FaIRVCOsHEVpQsqEt2nARRJEIPJHtupE8cf1rJjA4F2sFXwbaKBEyG/8TyUn1a08P
	 DW3AptsHKKSk1o2rLI39Z4KzxYq4RO3iZq+xLQ2SPUqnCqYaTtTFdncWO7pEp+qPGHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798789195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XQo3zz1HP5lw0uuVKcu+eZRjivRM5SIzTBgzkOk7P2Y=;
	b=ojW7fvzQXxKCXWYYe/GHVgeEPmITBD9Ix3iutpBf6xr/9gBQOYpPRwuLkDpDBCQR96LS
	 U9twIT7fgqMCyRTpeQTccnyrvYrHyTWTeF0oYzU4RoFVNHc/pIPGAlmi3StPFXI4LaCV+
	 hJvLj+ACIiDz9sbNwEjmEh0K8jkWocfM2mvNStwOYGdoBklduArkcY60hij8gXS6w2C5Z
	 IYH7pZttI4GJKZCRBxtRekMbmoubwBDN6cqOY5QGDzHE5duotKodASLdwrVpuXpbfwXZt
	 amnuukSRES1wEhF8I3dhuM37hH35e5bheIDQLED+Y5GNEZTGop2IaFabQU9nUsnrEDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="h4/r3L4P";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB68A606A684
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 07:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB68A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h4/r3L4P
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38adaf3b69aso9453098eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 23:39:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798789194; x=1799393994; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XQo3zz1HP5lw0uuVKcu+eZRjivRM5SIzTBgzkOk7P2Y=;
        b=h4/r3L4PSYksS83J4IuIwUF6Y/h1KcswU7AUKAY8r2OWAB9+2/mTt23K5tRbVTlTrC
         vDfo2mXWjm2xHpTXPiDf46mKnrhcMW+x8/l+c2q1OyNj/GbhyybIWVhyD/wn/EvYoXYw
         7ONgthz/d0wSy3sBjHxmVQNi+QktQ5QAwZDk9Yg8wZbNwbB+4mdCcaW32pDY840IOegs
         XIcklWs8ARsxckBvyGALiwb22QWA6XsujmPt3hyPKrc6qPRAqa8bD+uyk9SNzY2C97am
         3mIFj4j2XzTcvLry9KDi4GtGoiwq6lAK3FFUEcAvnarmAz4Z7o878XhKeQEPZAzsvXI8
         5L6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798789194; x=1799393994;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XQo3zz1HP5lw0uuVKcu+eZRjivRM5SIzTBgzkOk7P2Y=;
        b=QLaVFTFAmsxd2/HwCzKF+U6SxfhnuNOcSEGYYYz9pnIIsmg8mMK/loEb7eF1GQkEWY
         k31P8ux7cXEiyM9abz6pkfGii3U9HVE+vbjtV8uvCWtpLfqeKKrhnDuh5JEAcRgmxBy2
         qoFPx4hAQEP875fRH5AAqSybOYCRHdG0oCCdxNW6jpxk2Z98BauNqiAnDFct7ueu5dtW
         wYWZ2McXzdWNDQQ9NOd0X5dOAyw4kLtZwNqXA+sutfyl1eE93bN5Jb3xJaOZiIL2zUtI
         gWnMhUa9un5JrrUyS3wa46b3QYgFZayArl/ecBad9z9b17kpHAEpUvsqtgIcyxnWx6Fp
         wl+Q==
X-Forwarded-Encrypted: i=1; AL+hErEMHYLNQOtTzkhgDoWNIY3wVPNjMcLiGhhFLswcGMFUTiGkD4FGLO5fpqymCPfr+2gBpDIq6W528IB6ZiM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfFWuZOzxauSMiTkNiaHmAst20pbpO8hDJEvSVGsvFefiu0lc1
	g4PElpk3P+asCzSSxBJveTnAXq8/5OAGMolGwXby0ZkaDQWAxZSlKzbO
X-Gm-Gg: AZFdTZdXDigQjDsOy8/dMpf124Utxz7ythxzDHGEGgRxZwc4ytycmZuVYdn1GWKGpBb
	UNfp3s/jIF8olJUCWsx0+oNy8JvVbXvKbG8IB6UmYQNTvWAq6Zwh09ZTkTNrx6Ka5YNSDIrXOjA
	h0F89/Is2H32ZlghekU54YGJbeBoqEAJZGWkhjt0AtsxR49y+eMZsHNk8rJB7ndYRcGLiaE4JMP
	YIEHemFeME4yTsJNG3h21i1RstMZ9tABADHtrPIWHB2jZbXYBgfLTLQKSnfkgqkSDyvMxWXkwsZ
	/ROYD7RswrruIOxjZ8bvRIYJyMzjFnWYcn1h836EnOGyLqneyM74PagbnyCwcF9mQmIQRz2xEDm
	VBA5iHkKs1Po5OshxUmTFUjnXVtooRvBFytIdqTLIWm0T9glXxQvHkpO2yi5XU9FQFDPtxc7xAP
	7cDBTfFw578rZrKoGvCk8NSS1sfVle3pOZy1HJ8fUnA/ce5oZ4gSjc4xYAUflVpwIVSRJe6OuY3
	AX6U3OBtPf1Q38zOmoelc5eiDwx7HJ81n9/++QipVUSMUoXZvkmytBgX3N5yeN8knpJiRIb7ADb
	vlEi9qroUyE9OXbzkJUFeMP57tbecgcGyV4=
X-Received: by 2002:a05:7300:fe0b:b0:38a:5399:166e with SMTP id 5a478bee46e88-38b1830dd23mr42517586eec.24.1798789194003;
        Thu, 31 Dec 2026 23:39:54 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm59967420eec.18.2026.12.31.23.39.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:39:53 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v5 1/2] iio: trigger: serialize pollfunc attach and detach with pool_lock
Date: Fri,  1 Jan 2027 15:39:42 +0800
Message-ID: <20270101073943.3638705-2-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101073943.3638705-1-0xbeac@gmail.com>
References: <20270101073943.3638705-1-0xbeac@gmail.com>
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
annotate iio_trigger_get_irq(), iio_trigger_put_irq(), and
__iio_trigger_attach_poll_func() with __must_hold(&trig->pool_lock)
instead of taking trig->pool_lock inside the IRQ pool helpers.

Fixes: d96d1337e339 ("staging:iio: Add infrastructure for irq_chip based triggers")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v5:
- Replace lockdep_assert_held(&trig->pool_lock) with
  __must_hold(&trig->pool_lock) on iio_trigger_get_irq(),
  iio_trigger_put_irq(), and __iio_trigger_attach_poll_func(), and drop
  the now-unused <linux/lockdep.h> include (Jonathan).
- Drop the Suggested-by tag per Jonathan's review.

Changes in v4:
- New patch to close the pollfunc attach/detach race at the IIO trigger
  core level, removing the need for the -EBUSY check in iio-trig-loop.

v4: https://lore.kernel.org/r/20261230062749.1388607-1-0xbeac@gmail.com

Gemini was used to assist with code path verification, QEMU KASAN
testing, and drafting this patch; the final code and changelog were
reviewed and edited by me.

 drivers/iio/industrialio-trigger.c | 36 ++++++++++++++++++++----------
 1 file changed, 24 insertions(+), 12 deletions(-)

diff --git a/drivers/iio/industrialio-trigger.c b/drivers/iio/industrialio-trigger.c
index edd00eeaddae..07cb22965d25 100644
--- a/drivers/iio/industrialio-trigger.c
+++ b/drivers/iio/industrialio-trigger.c
@@ -11,6 +11,7 @@
 #include <linux/device.h>
 #include <linux/interrupt.h>
 #include <linux/list.h>
+#include <linux/mutex.h>
 #include <linux/slab.h>
 
 #include <linux/iio/iio.h>
@@ -249,23 +250,22 @@ EXPORT_SYMBOL(iio_trigger_notify_done);
 
 /* Trigger Consumer related functions */
 static int iio_trigger_get_irq(struct iio_trigger *trig)
+	__must_hold(&trig->pool_lock)
 {
 	int ret;
 
-	scoped_guard(mutex, &trig->pool_lock) {
-		ret = bitmap_find_free_region(trig->pool,
-					      CONFIG_IIO_CONSUMERS_PER_TRIGGER,
-					      ilog2(1));
-		if (ret < 0)
-			return ret;
-	}
+	ret = bitmap_find_free_region(trig->pool,
+				      CONFIG_IIO_CONSUMERS_PER_TRIGGER,
+				      ilog2(1));
+	if (ret < 0)
+		return ret;
 
 	return ret + trig->subirq_base;
 }
 
 static void iio_trigger_put_irq(struct iio_trigger *trig, int irq)
+	__must_hold(&trig->pool_lock)
 {
-	guard(mutex)(&trig->pool_lock);
 	clear_bit(irq - trig->subirq_base, trig->pool);
 }
 
@@ -276,8 +276,9 @@ static void iio_trigger_put_irq(struct iio_trigger *trig, int irq)
  * the relevant function is in there may be the best option.
  */
 /* Worth protecting against double additions? */
-int iio_trigger_attach_poll_func(struct iio_trigger *trig,
-				 struct iio_poll_func *pf)
+static int __iio_trigger_attach_poll_func(struct iio_trigger *trig,
+					  struct iio_poll_func *pf)
+	__must_hold(&trig->pool_lock)
 {
 	struct iio_dev_opaque *iio_dev_opaque = to_iio_dev_opaque(pf->indio_dev);
 	bool notinuse =
@@ -329,14 +330,25 @@ out_put_module:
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
