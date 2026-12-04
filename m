Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401357;
	b=fiCajgAoba/jeQtsPTDC1bNJ3QtG6+4T1KhzLUNUtMfHO4toivVJU9fwNvFx+w3f1uEh
	 tZy0UME11BzDWij6nIyfupM/VTrOZWOGLsQUsEpyQcMzT/2l5sime1xFVNkVVyhU3r+CT
	 Tsww0M3JBviT6Rmz5/be0ALe8xucxkeO6GTw4oM5iBOCvmQqEbR9PYlcq3rcNiziMUbBK
	 g1AlcT5XVlqWl/pGvDJEi14IK2afb1oe4hxsVu8atUz2hdrjOHIl3PSJwtZm6xONM6QL7
	 t0eE0fN9QSl4WqBJOK8OIrMCEbVQUxW8+BN83IiRFr5S4PXAiIXL5b+SvajOc5r+8Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kj+W82NANvfKgUyKf6IsWAM4Mpg0yQ4fSrxz7u58oqs=;
	b=aYDMmK6PC1+TOKX7helyPOfpKKlWXgFPPKXjy9gliN1mTFFekPfn83I9k48gB9d7J5yI
	 TMCRwDaRxmZr9V1ppcxPFL1dwGkjqvDOCEY+2/bdxXKWFeBCqsL7oca3SYVqiLOeZb6uz
	 DbS2mJQ0XEvCPLkjdGJ7d0p0aa0n+OC+MI2vrJH++J1fY+vN8zJdIeIClnl4+12CwUwcO
	 Vd8bvY89V+2tL+2aOhDePaGKtfAW2X2w+fZk9zb5ZfiZjnm6N1EI34HdkwFTldfCPjqCA
	 250JZu5VTIgRZ5nA7RYKpAxWPylxHNV6Gh0TQfxlNVN0sGgfbpxhnwaN1VncFq6SkBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z7XPEis2;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13D8C606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13D8C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z7XPEis2
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3874cf7625cso1370551eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796401356; x=1797006156; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kj+W82NANvfKgUyKf6IsWAM4Mpg0yQ4fSrxz7u58oqs=;
        b=Z7XPEis2cAhOhWQmJ9FLj/V+CcM+puhkDGx5Jidbi7+hJH5VJKa3fldMeVU2wKHbto
         9r4dD8FL0pIul5F61OOthmDnzzAnzCbNg1Y0Ygi47JQ9wi8ZtapMWzfcH9eSqm4UiKEe
         hMtPOsuPOXw5VeVV4VZicPaZLNS92WITFd5d4doX/n+u5U/AMXU/1BNkTmlSaF/cG5rC
         hdvw5kggn9JbxmoB7eLPIOm5irwh6pYC8DqWE0JlKHimSYCjxTZUubwONOh3rZj4fOVD
         ie6b49/UEJo+Ko28fVT5XxntixqB9b53E6AUGhdWcbofUPSWGydmJdHhsiaONeDajK8h
         o9KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401356; x=1797006156;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kj+W82NANvfKgUyKf6IsWAM4Mpg0yQ4fSrxz7u58oqs=;
        b=0Fc+YDU1n4eKowunlyjF04pRMpxcIbrADj6OtzYw2C4Oa/rsGLSDMkI4lpVeo6Py+u
         eZYhZk7gmzaveBmbaoazxKIBZjqgzIYf3p5YgBX4A9I+vtz9yhJj/5OySsaEPsC+oeXZ
         rWSkJ+62I9PbKZ8hnTHLOJVEKJt7xVs4D3p8kimVGIRLVdGL+3KWQFoQrMa2GmhvttIN
         ZPlg03wYhaMvrKmGIkgcvBGK7Veom8319Bl0fQTfPFCd3rbz1H3akzcwMt+4SnEL65Sh
         KJOK/PHuVVle+8rToS73O4wIhW/AGc5cvXsgvwl7/pRO8+3G7KD9loMnFCcPf0bDqES5
         XMlA==
X-Forwarded-Encrypted: i=1; AL+hErFTlbiNzEkCjePBptPnZHmVoz0qua9mPMhDKTvEP3pdgLyZT+QMWuLWLWnNObwJlHp9DzKKb9CVXyTN8Hc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYzzHWUUdx/zOaMLHeXhn0iWfJBM5XUs3q0F6Lf6XNs5paahDN
	SfJcSx55GAwgO1/gKwcKnCcyDygXj2T1DtYE2zbBnh11nLd2qUvWlGnVoxnD/K7Qf1K0lg==
X-Gm-Gg: AZFdTZfP70cjqh5fpU4LwLSnxcU0DlsUBiWG1+y9zKKQ2BMpMSGqkQZexGm4q3GZcAC
	iDdKkpo6kp7bco1UvQuczI0JIJGgsBrXgdh33aj+cuO3eL0g/7+t/ec3mVAkNg+cyDPEduXZkEW
	jRA4mXIkLUuS5X3VqMlkBmNexsDCGeczIKLumeTTbAuQgDyYnLpTg6AsRQijuDwvf4T3cVgyTHQ
	g5ECDu6pYp2lWifa1U/+6RiTKk5EIdGZrPTO1dVBQNl1pAuTtzwI1xpNh2GWMtkFi05P0hgJNKK
	DYz5pcYuSFXrPxzWGjLV8H96VxMrckntmLNpnft7g0+SzhDBYwkGxUXZetbaTrpcu4Y2qVa0yZT
	+1rnTvoOsH2FHUapYCMUxjDVWoKQ0Pe/I+1kXAG7sRXseddyEwMGMTdduSKiWZc9K1YZ4sUdN1o
	1t3TqvPzLb8y+OW+1BxsAesg+4+tvdYO5gzn5UVa6ZMaOztykMk0Yr2zrRO8Ut8qlqrLZ2q52zS
	yOhYY0G0c3BF2/iGbOPNDS6fu/ggJgs5gAmh10B/Nn7OCPjBvvNDBYy2r05Z8PXYRh8BoUGFVJo
	aPTcxlNrDpYFbjnix50nXsHwnm69rSqXsZgu73FsbIvkgrp+UeAZO6KJyjq/z4GfXwVYn0UQO01
	57Rt97NyOLEntJ0b8k6ChmhzuCwuyNe6P0saVZKc3up1eIQlzT1z3pjt5DOfY36XhRwiHdcQZ7n
	kKcoPpTrw8icOF9T6/90lR/4swaoArM5dyYPNsMSmqyQ==
X-Received: by 2002:a05:7300:d406:b0:386:b006:c8 with SMTP id 5a478bee46e88-387521ca799mr2281480eec.35.1796401355951;
        Fri, 04 Dec 2026 08:22:35 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm11834807eec.11.2026.12.04.08.22.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:22:35 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Gwendal Grignou <gwendal@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH v4 1/6] iio: proximity: sx_common: fix raw reads while the trigger is in use
Date: Fri,  4 Dec 2026 21:52:14 +0530
Message-ID: <20261204162221.923093-2-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204162221.923093-1-kapoorarnav43@gmail.com>
References: <20261204162221.923093-1-kapoorarnav43@gmail.com>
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

sx_common_read_proximity() only reinitialises the completion after
waiting on it, so a complete() that arrives when no read is waiting is
consumed by the next read, which then returns old data without waiting
for a conversion that includes the channel it just enabled. This
happens in two ways:

- The device trigger has no validate_device(), so another IIO device
  can use it. While it does, set_trigger_state() keeps the CONVDONE
  interrupt enabled and the IRQ thread calls complete() for every
  conversion.
- A read interrupted by a signal reinitialises the completion and
  returns, but a CONVDONE interrupt already raised can still complete
  it once the mutex is dropped.

Also, when it is done, the read disables the CONVDONE interrupt
unconditionally, which stops the trigger for the other device.

Reinitialise the completion before enabling the interrupt, and leave
the interrupt enabled when the trigger is, as set_trigger_state()
already does for pending raw reads.

The interrupted-wait case was reported by the Sashiko AI reviewer on an
unrelated sx9324 patch.

Fixes: 72ad02b15d63 ("iio: Add SEMTECH SX9310/9311 sensor driver")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/sx_common.c | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/drivers/iio/proximity/sx_common.c b/drivers/iio/proximity/sx_common.c
index 4d4937395d9a..66d06435da05 100644
--- a/drivers/iio/proximity/sx_common.c
+++ b/drivers/iio/proximity/sx_common.c
@@ -167,6 +167,15 @@ static int sx_common_put_event_channel(struct sx_common_data *data, int channel)
 				     data->chan_event & ~BIT(channel));
 }
 
+/* The trigger needs the CONVDONE interrupt too, leave it on while in use. */
+static int sx_common_put_convdone_irq(struct sx_common_data *data)
+{
+	if (data->trigger_enabled)
+		return 0;
+
+	return sx_common_disable_irq(data, SX_COMMON_CONVDONE_IRQ);
+}
+
 /**
  * sx_common_read_proximity() - Read raw proximity value.
  * @data:	Internal data
@@ -188,18 +197,22 @@ int sx_common_read_proximity(struct sx_common_data *data,
 	if (ret)
 		goto out;
 
+	/*
+	 * Forget conversions that completed before this read, e.g. while the
+	 * trigger was in use, so that we wait for a fresh one.
+	 */
+	reinit_completion(&data->completion);
+
 	ret = sx_common_enable_irq(data, SX_COMMON_CONVDONE_IRQ);
 	if (ret)
 		goto out_put_channel;
 
 	mutex_unlock(&data->mutex);
 
-	if (data->client->irq) {
+	if (data->client->irq)
 		ret = wait_for_completion_interruptible(&data->completion);
-		reinit_completion(&data->completion);
-	} else {
+	else
 		ret = data->chip_info->ops.wait_for_sample(data);
-	}
 
 	mutex_lock(&data->mutex);
 
@@ -212,7 +225,7 @@ int sx_common_read_proximity(struct sx_common_data *data,
 
 	*val = sign_extend32(be16_to_cpu(rawval), chan->scan_type.realbits - 1);
 
-	ret = sx_common_disable_irq(data, SX_COMMON_CONVDONE_IRQ);
+	ret = sx_common_put_convdone_irq(data);
 	if (ret)
 		goto out_put_channel;
 
@@ -225,7 +238,7 @@ int sx_common_read_proximity(struct sx_common_data *data,
 	return IIO_VAL_INT;
 
 out_disable_irq:
-	sx_common_disable_irq(data, SX_COMMON_CONVDONE_IRQ);
+	sx_common_put_convdone_irq(data);
 out_put_channel:
 	sx_common_put_read_channel(data, chan->channel);
 out:
-- 
2.53.0

