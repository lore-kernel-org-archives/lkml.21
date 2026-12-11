Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020858;
	b=XewikyJ2o1vE3OSktV+GXUYZgVRVP+hep9W86wQsy2m3AzAKVWRvh4/jOJtD0ox3Ram2
	 Jy6cIwfBrI+TU28Atu4O2VwfaXWfr7jQGyZ22jppWGcur6KJnFJBiZLHCAgi3C7c84oGl
	 XoUKUBdxyrH0CbJ1uHmz/gYJedzRqzIaSwMDsB0OGufY+OIxjdpCLp39ZJ/NOgsvALDvo
	 c3qt3O0ZRl82odL3H2sjgESqcIpAWUn587mRqkUxJDYwsepn85kiAlvYFgruIHw3QNFJV
	 /5cR77YSsn4nj4gPv/AzRjMt+FANXqFsuLZlmEfXzjFBSTxbGeeO1fiJYq140li23rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4zc7koIobrYhHZmmSle7OkHz6W5tduP3QoPexuFt8Xw=;
	b=rvrJspthemSzwTnOfLId79qu32sjysl+5mBrrZl1q9d4c3sf9oQYv6UzM76iVZXebAMq
	 iuyaPD3X/4Y5AhiW9hxeR9E8vWt89kFVfC24Q37Qyl4sSe8shDrChUjz3/5ivyDUZ8zmi
	 8fndqFcp6dQoMKW8yKsh6PZtwvUBjPe3s80wSY973LPlL6gAn5/1wS19Bv6wZoKsHOpx1
	 EE1dfLmfyCSeI2ufguK+r7tgLw0U9nELo169am7hbYLWWW+zCXqdqfjb1d8e3P/NGLpa1
	 NwatiFbsRgrfJYKQqhzd+A0eziv0Ub9qj2nWzGbencwBqhFuEEIvJ4aVjHF2h2zGSxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6ZEupzd;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 221A2606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 221A2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6ZEupzd
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1397a4855beso250900c88.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:27:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797020857; x=1797625657; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4zc7koIobrYhHZmmSle7OkHz6W5tduP3QoPexuFt8Xw=;
        b=K6ZEupzdClNGGT6K/7JNFHOEXOj8Et/M9gRvUNODEqh/SPLTKr7Mfeu+Plu8RbmtbS
         Wl/FqQH/s+UzJbJJnRvoSTEr043OfJTTr1F8eZAIxTNsUKjNslEitXWYjoxbmr1NX8yX
         nbyRIUAgIge0UKI9jXPi8qJlT9p7XfN5oJyHF1lHbTCZgcg5udFGWg8xEEG1H9vvhFC6
         xBCLmW3XSPRXit8ygWTcuutb1PDLi23sRCiGDMtgoOIA3HhNOLRJItrYohd8ogCAE/Do
         8ZHp9qyb2M/cy0qzpmO71QYKQAjSatWR1CikQUq5mIMlAb3xvyxiN9BTHtInXQOfAZ78
         FxrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020857; x=1797625657;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4zc7koIobrYhHZmmSle7OkHz6W5tduP3QoPexuFt8Xw=;
        b=zDmd3YZ46KFlYC09AQAhC5PXa9xD2FsETdeuSZNR0KgAjLb0x7yILcor4nq/ZXqcpK
         mer819q4J+0OwipHZrO19pexf1nUF9iQAUHB2pKncQxOcc+RUyQOtff0X2u9Z/l7juC/
         lwOu7P5G1e/rYMdSyz93gY+l8Q5+Qaj0BpVPQlbYRdwS6Xe8C2D8vGji2eZNDjcCSnpJ
         pUvAWVJMQMxm95qX2fPXLSXcO8yRPg5NONCHlGrQeb1lOEJwE+hJDylUv2UcGSbHGc9t
         9gH0gUYw+sERX1yGShLYNehJZVyXZUCA6dHMEk4oBfiAuHhPP3soQEPvxHFzh1RfjIqt
         W4YA==
X-Forwarded-Encrypted: i=1; AL+hErFYgmhZz3qwq2BrKLGW+gkKrNYQ4FgC4VCGYMkmrZoqtR7OKN2JITRoItoGBh3eKB4gyUG+BGExMx8YyP0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFza5b9Rg/ry9xyjeffhST54pKxfMEWWcuZ6CcvOpTNRs9cVDJj
	0rNwKqp2uYz45x+dyXYaiNtsW+ClvuJEz9ha48WbbQfzf0/WLVs/Twe0
X-Gm-Gg: AZFdTZcoUiXX91WWs9SKNNWCOkVAQpq6095AbWYM/IVjPIcxhQuxCb4QpI2PsGecSuT
	1nsSG/HBkLKv7aqN7Ls8gzpoDscxJvQNfOlczP/3MIG5XIEEBJGLV2+urXOtZqgINVp9Iaa7TGJ
	lJzJmoI2uoAr22lR4IcOj81D7Z2XVPaj7Itf3XqJt6QzW/IbTrC3xG/FM3VE+9o3FIVQSu2iB2P
	bceOeT5T5p9PA4MV+ytWHzrNHBZSXnoFxfzhWVfHHytaf29X/Dhtc3n7jHiAM6PHHNRS2q1c+F6
	kMG/q7B1Gt1HnmECBc7BBlVU0t1keipVfmeMdPeldY/ndlUJI9Me4l/r2Bc/HCGTCGei1SrSI53
	g0n4ctjwOFQwRoi9FHojFPi+NxAdGf2c+gEc+ZGra8q8h+/ah/GiWDEPH4Si1qf85n2EetHcMAM
	xA5rk8jrEPwZYCJCOCbI30jBxYRuYtQhVofxfp06xcabFWMEdEWt5omP/KvF+ybaOdzSLwAPm9q
	Zyc3hyUSGTmRCMAX9k1qtEi4wMNwvwOf4f7RB49L8JFwtQ3dEIxXtjXr0eoldYhYw3xTh5GRiMn
	B/NEiLwcWdgcZzhOxjyfq7J2hvbvLQjKPbOsjQrTCupRjZHe5nPhQUNGC5HSAi0O0rzSPusaR9b
	jRdQq+6YP7QNDXKzliD6pmzfQmJ1XUcfSlzRIVlvI6k9GlCbSNvSSJBKmGnVmA8bcWI6YkI+QWM
	JHXS50ol55hg==
X-Received: by 2002:a05:693c:87d6:10b0:36d:5fbc:8c8d with SMTP id 5a478bee46e88-389f480adc5mr136243eec.2.1797020856946;
        Fri, 11 Dec 2026 12:27:36 -0800 (PST)
Received: from localhost.localdomain ([2409:40c4:5c:8fde:4ca4:e194:67b3:5556])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f36e61c4sm864724eec.2.2026.12.11.12.27.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 12:27:36 -0800 (PST)
From: Ayush Kumar <ayushkumar2.0ds@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ayush Kumar <ayushkumar2.0ds@gmail.com>
Subject: [PATCH] iio: light: tsl2583: load the defaults before registering
Date: Sat, 12 Dec 2026 01:57:30 +0530
Message-ID: <20261211202731.72090-1-ayushkumar2.0ds@gmail.com>
X-Mailer: git-send-email 2.55.0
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

tsl2583_probe() enables runtime PM and registers the IIO device before
it loads the default settings. Registering the device resumes its
parent, the I2C client, so the chip is first powered on with the
zeroed settings: tsl2583_chip_init_and_power_on() writes an ALS timing
of 0xff (a 2.7 ms integration) where the default of 100 ms is 0xdb.
Userspace can also read and write the settings in that window.

Load the defaults before enabling runtime PM and registering the
device.

Found by comparing the driver's bus traffic at probe with the settings
it reports.

Tested on Linux 6.8 with the driver bound to a simulated chip, with and
without the fix; not tested on hardware.

The patch was written with the help of an AI coding assistant (Claude),
which also found the bug with a test harness that runs the driver's
own source against simulated chips.

Fixes: 371894f5d1a0 ("iio: tsl2583: add runtime power management support")
Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
---
 drivers/iio/light/tsl2583.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/light/tsl2583.c b/drivers/iio/light/tsl2583.c
index 2d041b753..564d75ff2 100644
--- a/drivers/iio/light/tsl2583.c
+++ b/drivers/iio/light/tsl2583.c
@@ -841,6 +841,9 @@ static int tsl2583_probe(struct i2c_client *clientp)
 	indio_dev->modes = INDIO_DIRECT_MODE;
 	indio_dev->name = chip->client->name;
 
+	/* Load up the V2 defaults (these are hard coded defaults for now) */
+	tsl2583_defaults(chip);
+
 	pm_runtime_enable(&clientp->dev);
 	pm_runtime_set_autosuspend_delay(&clientp->dev,
 					 TSL2583_POWER_OFF_DELAY_MS);
@@ -853,9 +856,6 @@ static int tsl2583_probe(struct i2c_client *clientp)
 		return ret;
 	}
 
-	/* Load up the V2 defaults (these are hard coded defaults for now) */
-	tsl2583_defaults(chip);
-
 	dev_info(&clientp->dev, "Light sensor found.\n");
 
 	return 0;
-- 
2.55.0

