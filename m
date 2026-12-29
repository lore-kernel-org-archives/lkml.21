Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524028;
	b=INDFSNT3T2cW/Myr8hYR4Fx8rkVEriBW3xBWqxOlCp//FJiXghs63OHP1WHLU85X0Fmb
	 NMzn0ZztzRp9Sp1zdw0/AMCq9Lj34cSVgfircqSPkmc+KJUR4Tly5dFDnlnrIUIjbnKYH
	 B7I6exQuZnq4q31HcT96XPUIPNupKs5LRnQ5OYD5znQhug2CHxBQCAwKjqKE7SpamHyri
	 rQMq75AchwCzgZX9uUNOXWJUIl4OmOI2gFfWvFdJSObFmtJ0EFgGVAEIzUblpHyAC2hER
	 hCZtViD60fDbS1sNMJPqbnZe/kHJPOHOShadGrSB3PWdEyxShZrgjPw+RjXUdlt9WOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LVZb/u0QGnYHT7FVuY6vwIcEMIyy9rV5M4t/bM5zxPg=;
	b=ZXRtcqrDOGoPa+JF4Hkh4llEIfB/XUmhLV3So09fAEOJcXDAL6wTxNsOk3exR0zKSDdh
	 m8MSPZkdr5jkd2+5Ehe1NPG6QrsRVm1jj28S1M81SZ0A9I01/12d8v2S9WQTVDl++v2s+
	 HsOFCnF1hxA7KY1ATZMZoNJWk//qOj8O87eHfKzo3PcKLkZHZY43N3ZJWKeKqudk9JqRD
	 vs9bMmApH1USh+O4/vb1gILn+V81gL1v1wG8aW/aHnDUxc4sQxtwFX0juO3eJ5mbWb6HZ
	 +fe++v4OxMlXgxPSOrRCrDTACvoQfqyr00rg6JNun6FbEUuueZ7RXjR1gydVS653gqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HPS8REeX;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3114D606A683
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:00:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3114D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HPS8REeX
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-721201be263so2815586eaf.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798524027; x=1799128827; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LVZb/u0QGnYHT7FVuY6vwIcEMIyy9rV5M4t/bM5zxPg=;
        b=HPS8REeXioOuhc5wODPXsZHklRS0t45Z4t5l0r8hCK5VFRFLaAd+G5bElVZBIq8BdP
         skJ406BCI9yxEy4BLD61AinhV9LS4PgFctEf8XWwc7WTX6QmBG3qIEFpihXVTny/2nLw
         yDnfZXaXJ6McR2K4w0raHBlx6xVR3hrQksoeYkCOjf5RYLuiLKiNPDsZMDu94Z5AL7rY
         SZC9H69rztLx0bGiTDMCPe6qA1lWHZlSnkJyLyqgRSZbWXfWtD9fQuzeRwoTMtWotGqt
         nrf1zun2h9PFrL9mA0fksWZO1WKL2zzYdu4yrXm+Pmi2cJMY8cW/O60h1eMgWTxxOsQv
         ANKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798524027; x=1799128827;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LVZb/u0QGnYHT7FVuY6vwIcEMIyy9rV5M4t/bM5zxPg=;
        b=BE3HLc1nJoKbr7LulwUUrEkR7zpm0HT3km4SmCZPD/fH9VDXlEypDGeEqHQBGAErTn
         FlGuyb0quK5o05lzb5qhOXEU81PeY+tQR88g7jTDzwWkus+2AhSmyNJkCmQx4pk1HQLi
         KxKr21q3xmpTzV7H/sez8FzVc8ZMPQPh0+zZYIkcNzIwcQiMWC6MPjFc3Oo2IknOIomk
         3iYKTM3ZHz7nOojWcG+A3wvUbZ/zMWpnwJ0rxgFfO5emdr9gwao/WmAgPnbg1zGow4kw
         mGwyJbJFMK2X1NQ5cAknRUkf/PzvaYziKcUZAVdlH1sn0GZWDWa6LnSv/MXfuXGpJA3V
         Vojw==
X-Forwarded-Encrypted: i=1; AL+hErFk1Z9NK2GAfeltKNWdjphxvx8qYsdiHmLcHpCgnPlE2OlIwHGP3OgRYdalT0L+/8k2qWLemAkCyG7qiIs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFd15OdrzqNpif0PKda9ugUr3EGVb8srPpPPBQZgFpPDuR/Gywe
	M9wahcUBOhTWPXOCJmZy1vEzGi0PqxZUIF/t+AahptBkD4aY1J9xAWtz
X-Gm-Gg: AZFdTZcvyp5pW0Q2PQ1IHKdPX+KfqxwqxFwuCq9roO6kN6RvnmVLOAp3nQOnboBBABm
	D8wupmIcolL8a9zYczSc5Vv3G1uiW1p8t/UsfUG205i7SZ0TF59Sj9ZtK+9BZCgnuNUHE0Ifjcl
	LZTOi1FsfVM0NGmKtGq66X1olhV7As1UJhyvEyXQSdKRN2gebI0DRMHz2r+V/ggepHXwIRIlDLQ
	qEQ1l7fkI1EeZBYuOn5o2KLmRagITzc007Tk5BX14yJhSxd4ANJ2+4SrGydD0DoGU47WVinvJ/Y
	Rr/IgBx5ixROuy3HNaAElKy6t1xrNyHYVxsOuXPGUM1g0AgnmxApWFoW0Thf+V/ZlqBZXoIu3v0
	JAluNzAaUsziYssXib3ARCYh1RwsF5dGGzgRBRbba7yQSI1iP1G8Nki2wMS+MSF6GJ3w4VK3Sxb
	3z9VDYgA/1QAvVskJt/7wKQrFUmSVIwCK64JZ1tizfrrYqgD/+6j5FXvaclVVdZsoWnJyX9up87
	VswZOoB5y8E+JqEDDvb7ExguEAKOgOeoRoj9Wd0DfDbDlimclMnx9jz201G9DbrQ0/O8ix5JlpX
	4oZ+u9hjNT2dINVcDV0npSPnnfu0FN/hYypQ9ELbIKac0K2uOI+J8fedkJBeK9Mb1/rgW9GYAhu
	Hs7jG6+z8M/oOx89O3Ng3M5rPWKA5PRatoLs5JKgt5IY7zZgLwmLYwyxNAaPG0dPpKOb7fWNyw5
	DICCo2DzyZFGUj+onlm9WvrIephQ7j5FC01Q==
X-Received: by 2002:a05:6820:858d:10b0:73a:6a0f:eef with SMTP id 006d021491bc7-73ac76d88cbmr11514024eaf.79.1798524026966;
        Mon, 28 Dec 2026 22:00:26 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e60e175bbsm22719018eaf.2.2026.12.28.22.00.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:00:26 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Lee Jones <lee@kernel.org>,
	=?UTF-8?q?Jonathan=20Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>
Cc: Linus Walleij <linusw@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	linux-arm-kernel@lists.infradead.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 4/4] mfd: rn5t618: Set up the IRQ before the power-off and restart handlers
Date: Tue, 29 Dec 2026 05:56:24 +0000
Message-ID: <20261229060013.3907266-10-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229060013.3907266-6-oss.patchbox@gmail.com>
References: <20261229060013.3907266-6-oss.patchbox@gmail.com>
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

rn5t618_i2c_probe() installs the power-off and restart handlers and then
calls rn5t618_irq_init(). When this fails, as it always does for an
RN5T618 or RN5T567 with an interrupt, the probe returns an error with the
handlers still installed. After the module is unloaded, the next restart
calls into freed memory.

Set up the interrupt first.

Fixes: 0c81604516af ("mfd: rn5t618: Add IRQ support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Tested with an RN5T618 that has an interrupt, and a second probe.
Before, the second probe triggers the "already registered" warning of
the notifier chain and prints "cannot register restart handler, -17".
With the patch it fails cleanly like the first one.

 drivers/mfd/rn5t618.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/mfd/rn5t618.c b/drivers/mfd/rn5t618.c
index d2f368b8c5bb..8785801e793d 100644
--- a/drivers/mfd/rn5t618.c
+++ b/drivers/mfd/rn5t618.c
@@ -213,6 +213,10 @@ static int rn5t618_i2c_probe(struct i2c_client *i2c)
 		return ret;
 	}
 
+	ret = rn5t618_irq_init(priv);
+	if (ret)
+		return ret;
+
 	rn5t618_pm_power_off = i2c;
 	if (of_device_is_system_power_controller(i2c->dev.of_node)) {
 		if (!pm_power_off)
@@ -230,7 +234,7 @@ static int rn5t618_i2c_probe(struct i2c_client *i2c)
 		return ret;
 	}
 
-	return rn5t618_irq_init(priv);
+	return 0;
 }
 
 static void rn5t618_i2c_remove(struct i2c_client *i2c)
-- 
2.56.1

