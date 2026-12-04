Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401703;
	b=L+dIcEYk8lj+htWylLUYEgeEpbtLwOavsuO9MBYMLu9v8tkZ0gvIrG5h42lt50/QPGJ+
	 99R8+T7JE1zoxDGuEgMAhoESud+fTWb4+LbNXT4NluX/jhRI56kc4BJGphD8UWquqbsyt
	 +toq4EiSuYTGxQDx/JH9q+p5ny3QpvDyy+X9Uv91zdX0MeohXJFXZFZqsed7t126dBjuk
	 Sj50GcF8joMsZNza98m7O1jXNonWWVMrVFVx9ARkoNibYKwefMHMM1xS/Peg5a4WIyL40
	 cXS8Xb4YwXxUvkou7mj5Qk7rbp/IEdNz4mMU4TyWnQQqLmTeJ4FMVPUVzj6yilyfoiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=syXuhxe/WsOgAqWbYQYyKz84wpjW7Z/q1OuXHCSbVS8=;
	b=oA+kxNavvkhyA5TqKERihaNt5XyC8THTxAmdLabNGfD/oz7E+iyr6FCytwtfPDf1jXfd
	 Gn2ashbOTi/xQj1WAdhXya/tjo+6/0yeOJBahwbZurIWVAVMVoVmVWSJ1C2H5R4IaQmmH
	 sDFWXN9u4Y5Xkut/0NqHCGBF0Xc2YjC9otFl2kuuhr0pMr+6GkBxh8+dx2+RDRU39SX4p
	 oX/kqY3VqBluT64In5+tXVMs98At1z1I23Tnp30UI0d1636HlvaHiw7y0wZUpGX8pT+YV
	 Wnh9jOAHSGBBt4IHL7VA3AUzECCA954b5sfHOBnBwHlZlDdA6V1kYM5p4NlhXU2olDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=whfz3zQH;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8549B606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:28:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8549B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=whfz3zQH
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-385c497bf94so2510264eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:28:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796401703; x=1797006503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=syXuhxe/WsOgAqWbYQYyKz84wpjW7Z/q1OuXHCSbVS8=;
        b=whfz3zQHsxJqw5TdXYTzGp4OeE8flW70LVnqFO/iHkfNibooFtM5T9Acw3Bh1f6eXq
         niQgyFKnMSpCZjFktEqWweUDjIc9Y74yOXNZJv3jSN/7fw6wzOvKF+1UqhR2wEJv0/Df
         5NGk1o19XKXzYDPrgzmfeq2c6WiUT+w8sU9uDacX2kYBJGXkQX6CQbG07ZDYDK1vf703
         vygVAjpEJo1lGnkmw/7qoPWW6CvGyhlwQx5wYTVoiyb20J/+tEDZjIB7emeUlL4+390q
         p+R/ghNRE4YHHamIcSgvMy6upQ8oaoA4veZAYx6th6BodATCrvuGK3bYTPCjYhicbil5
         IMaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401703; x=1797006503;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=syXuhxe/WsOgAqWbYQYyKz84wpjW7Z/q1OuXHCSbVS8=;
        b=BG4fMmP5BU7bjkBEubk68lXJea/X74cENfFc0TO2+DiNURmKF0X7kCQ/zjKqBXULpA
         QZKu9Quu16sOrjMABRe0SnmMXHYYZUVVfAFveK7Qc8I3v6iMtOLuDDyXJONdgNyAT5Td
         tSTSAace3SqcGx2e1XUBUko2rjhOi5SJPvnX4iHeRSwUEA9r92ZkJQNAWLhBq7d0vy2g
         +uNhsHwQsfnIoK4vDBb0YpJzGA/ihVcUFQfHLHn2XOg6hwOHAWwhsYVpwZAr0+ThnoGA
         DxOIsaMQWuE6AET/png0CpIRvsJOq29MKTuvqrsBvqi7vnIQ3R0Was3JN0UkusKK4wvD
         477Q==
X-Forwarded-Encrypted: i=1; AL+hErH0i4pWWyiZ+lX1StoOGvkdvfnRPsMqCSFB+LOwcnr0UzwkOB+Lh4y18osvJnXltH2L3r989O4PFmAMJCM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEI1cmvYi4sb175DghsMiPfDrAubagzsE45FhraRfe7d0LbJ1GP
	YwyQJFY/ehnu+PyN5vQdHQknOlxzUaKMrhZYPPrIVYKN1MgpVr2kAKvu
X-Gm-Gg: AZFdTZcvxkRLsiGWm3Gou1Kkh+X0/CxZicx9Kw4CQGOrLjT7cYH2On3AcXFp7z4CAf3
	hI9SWgpgEmlREoFtUoF1qbx3xHGwXGh9Wvc3QOcvVR6ZQI+KY2j0kq/kqD8YBu6iggcxRyOQN51
	0FE29iVFc2GBrnD6TvUTXPFuIZy0lY/i5mZV4KYwqBVBTZKYe/j7lvrEBd85QoS3vKQMFwVje4p
	iD8445c4Juboq0r6y3Ad+4NI4ilb8FSCAfy2nLXr65jGAHvySVGc0qDe1KLDpfIFP0sjlnNIprC
	t/b2iUR+Jc5uydPB8RvxurwaNvjyfu9FQT7joBkJNHdPn9M81B/MjvKdZxz3YUpfwB9uLrk6ZvG
	Ka1411+0Hqhbqn6CPn1q4GePsnzPTGy0rV4RS/s2s2pNkkOOsMR0NJCiiistmHqdWAbLiWl3P+x
	zCUZbr4WbGzPTZ0XvPlDv8MD89URQlxUijBQHH7S8XBNCcjYIzT3c4mbS4T9Y2AEI+9H6YkdYaO
	BwDwY9BVmhrL6BCw9HYonlcepQgRTFFxbi1iXTtLS3p6F0D9C4YU23oejR8EAI1CgF5wuq9WiTA
	hFXvKY83fqrul4DnNmX96qSqqrMr7sJCvau8ZxU1mKDrES1g6N/tFBLsQ6IZrYciptFmGoayvMb
	naICcnIxbMnPaGGloGba+my0qlMNPVFfLyjjCa3YV2TBma4/3Lrz+N3BApb1ODw1DWZ+0pQpi8j
	GCDn881ZilmNH3RHilTNpQbXkM6IwWYrTFPSZuhNKpOzp2Urb4Kth4s+jLAaQXD/0=
X-Received: by 2002:a05:7301:7109:b0:387:5351:9efb with SMTP id 5a478bee46e88-38753519f56mr2181314eec.32.1796401702540;
        Fri, 04 Dec 2026 08:28:22 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm9815193eec.8.2026.12.04.08.28.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:28:22 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Yasin Lee <yasin.lee.x@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH v3 1/6] iio: proximity: hx9023s: fix division by zero in set_samp_freq
Date: Fri,  4 Dec 2026 21:57:58 +0530
Message-ID: <20261204162808.923774-2-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204162808.923774-1-kapoorarnav43@gmail.com>
References: <20261204162808.923774-1-kapoorarnav43@gmail.com>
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

hx9023s_set_samp_freq() passes val * MEGA + val2 to div_u64(), whose
divisor is a u32, so the sum is truncated to 32 bits. MEGA is an
unsigned long, so on 64-bit the product itself does not overflow, but
the truncation does, and on 32-bit the product already wraps. Either
way, any value for which val * MEGA + val2 is a multiple of 2^32 gives a
zero divisor, e.g.

  echo 67108864 > sampling_frequency

(67108864 * 10^6 = 15625 * 2^32) triggers a divide error, on both 32-bit
and 64-bit architectures. Negative values wrap the same way (-67108864
also gives 0), which the check added by commit a318cfc08537 ("iio:
proximity: hx9023s: Protect against division by zero in set_samp_freq")
does not catch, as it only rejects val == 0 && val2 == 0.

Reject negative values, and reject frequencies of 1 kHz and above: they
give a period of at most 1 ms, below the smallest entry (2 ms) of
hx9023s_samp_freq_table[], so they never matched anyway. With them gone
the divisor stays below 10^9 and fits in 32 bits, so a plain division is
enough. Spell the constants by their meaning: val2 is in micro-units, so
the frequency is counted in uHz and the period is
MSEC_PER_SEC * MICRO / (val * MICRO + val2).

Fixes: 60df548277b7 ("iio: proximity: Add driver support for TYHX's HX9023S capacitive proximity sensor")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/hx9023s.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/proximity/hx9023s.c b/drivers/iio/proximity/hx9023s.c
index 2a6da557f22e..47b5d2675401 100644
--- a/drivers/iio/proximity/hx9023s.c
+++ b/drivers/iio/proximity/hx9023s.c
@@ -25,6 +25,7 @@
 #include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/regulator/consumer.h>
+#include <linux/time.h>
 #include <linux/types.h>
 #include <linux/units.h>
 
@@ -718,10 +719,22 @@ static int hx9023s_set_samp_freq(struct hx9023s_data *data, int val, int val2)
 	struct device *dev = regmap_get_device(data->regmap);
 	unsigned int i, period_ms;
 
-	if (!val && !val2)
+	if (val < 0 || val2 < 0 || (val == 0 && val2 == 0))
 		return -EINVAL;
 
-	period_ms = div_u64(NANO, (val * MEGA + val2));
+	/*
+	 * 1 kHz or more gives a period below the smallest table entry (2 ms),
+	 * so it never matches. Rejecting it also keeps the divisor below 10^9,
+	 * so it fits in 32 bits.
+	 */
+	if (val >= 1 * HZ_PER_KHZ)
+		return -EINVAL;
+
+	/*
+	 * The frequency is val + val2 / 10^6 Hz, so work in uHz to keep val2:
+	 * period_ms = MSEC_PER_SEC / f = MSEC_PER_SEC * MICRO / f_uHz.
+	 */
+	period_ms = MSEC_PER_SEC * MICRO / (val * MICRO + val2);
 
 	for (i = 0; i < ARRAY_SIZE(hx9023s_samp_freq_table); i++) {
 		if (period_ms == hx9023s_samp_freq_table[i])
-- 
2.53.0

