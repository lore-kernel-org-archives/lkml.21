Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797792861;
	b=PeerZQ+bwhiJHViJNh5iyUZQ2rDxxq1/o2DIrgmiR//92G7PxWo/xNVU2oronCL1fm62
	 A+hPig9bH1VbcjuNFR0csF2RMuxttS3Pkgd7EvkEa+f6Eg0Om7/mnnAZZV2Py/jbM9DvB
	 InQFg79Rb4Z4hnwj2i/tn7H+e1h75YgaiULmiH8+wzkG7bVl1Re23Am2g+SqqE7AmuDms
	 oSKuRJYdTMqDZeHXnt3Z/BsDY8rFaHZ2yBUFMZOUI5SaZRS0kCQzZdNVzbVZMRWLRMlRn
	 46bbFLcmWeqWPu9vPhtsxFmoCMX/LghEjpb5li5/NLj1NgKK1c7fud5JTDo2jBNGO6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797792861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LJOerwha9s3NH7GCeEcXAMv2bXRuATarrGuRv+ey+mk=;
	b=cLEgB1NxzY4wtpARiiXn7SNbjnmjKoF609c3qpto2rezhWvuBgEzfP8utML2mKjORR5b
	 vfOZ5sFEHZCbYP1OvHo5/c+X3VsTsHkWuST0hCr27gJP/hUGiPyNnVafy+I6sWxCaYjgx
	 0aKYvsW1UApJYpLjnua1amLGFcdV7gHDP5JpKbjjQY8HCAfYGFgZcfdXaLoKJit9SsiU2
	 +bUniAMEcrupCP9/bjmGFxe3I5BsJ245cwY32ktnJPdaDFDvUuK2W4OpqHgRGt5WJNZxs
	 UjgNzTuaMJfpkrUTplFh0CFCJI9+x9gaEuVijsHawO2ywK9yMiC1JuC9q7Cg/80bjGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gRIvG7vi;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59524606A337
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 18:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59524606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gRIvG7vi
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-865be8e64d5so2153856a34.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797792859; x=1798397659; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LJOerwha9s3NH7GCeEcXAMv2bXRuATarrGuRv+ey+mk=;
        b=gRIvG7vijUe+hsJ3imKi3F+OcdhEEPlbvK9mjMfKGR2ENgVXPHu61ALGb1bgC95jDb
         9TNYYrqdWCLCq5bjsrdkHuUEKqdbLWcZM6pWhKEZPhNPJHLK9SgoIbjyhfLYM4PZluSM
         u2X7NpAzE9Zc9cunuZzNxTbTuvRAzG+MrhZsNHW/5iQb/0JnPd5QqXX0gD/o9m8JiUJ5
         uvQq6/6K5lqVJkwLdvHvdGWwJ8DewUVMgE3BKQW9uJw9/iJz1q/K1eD+Wf5tmvwnelks
         rUuj9qiXNDdXKgE+W0JeFMtgeqaWctZiiFb3jmmhB3i6I1MOy8cQZ6c5FEtE0WICtChR
         SeKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797792859; x=1798397659;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LJOerwha9s3NH7GCeEcXAMv2bXRuATarrGuRv+ey+mk=;
        b=Vbh0+z14chHQw8V0CXSIrP00uNXL6676/NZ5WXkAokayf7JfaadtOyrq6/HgJUKyy7
         ZisyeHpQLNjFM9JUszYmxmtJp7RC6/Vk8JkHCyCoXywd2SHEY2RLwgotbvah4W+b4ZNM
         UprZ8pHrUi4aHI7l4LSPrecPmmhzxbQLjI+PgbyBCws+26Cy+kHhUpFmHn2VSI9eFql4
         hwRBmgeTQbQIUawQwij9V/4zcU8an6HnFjLfdx6IgDc/Px9JfihqkYMN3zzwBY0GpHNc
         vLyEc0SJPpF+Yk4TArwBQhLkJpD6XmMbGXVtIDIVvxfdGYH0+L0ShaImuMTrpmg4OQ0m
         QSYg==
X-Forwarded-Encrypted: i=1; AL+hErGIFoFboxtfKEm7/67BhGLTdtZpwg4VJKy9QJbQjGIRUkmnrNJiCkyAahHS+xYygX58tS/+bg9ZMeyPKd8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJ/nNzVYLq75h6ov7CNAhQzGcStzBjLynEmCjzM/u2nGt5blrY
	CBqmeJ6eshuJZ+uESoEQT7yP1r2C77dyhdw35lyS3SN2T4hx0paEpBAV
X-Gm-Gg: AZFdTZejhEAwbKJBiw6w7c4CoMyx2RiSWIPEAqQ6Zt4R4Wn+bUT6OOma/iyVo8pmmn2
	4fmlAdzQCVbg2+6Af/vb7+SDnHMrvU0APEkRsUJhPIdXiuoyu63FoGNjq6HWWDU/MEx6mQq/Do2
	z24KNsxkZ8gzlbZEp8BnRmuO67qRdNX1dNPdfmNpcInVryKaQfFPaSpTHEvIOFfq7cPtodJcXNv
	TZL2zv+e0ISLemzlJHd5soyn4QTVxc8xJNpRQL4M7cbvfIkXsRdMNdO6JIslF9s/QmT7a+OYDvr
	HU8Rt9l1PVVJAfB/1CXRu0aC90YaAPY+Qgma9UhC/QVcxobe6kq0pmPGP7pRACY4a59fb+iINbj
	AiP2sb9mrmT/Og362wQ6OGXRcaCiz6C3fOmfyf62OVxVGplW33ROJeuQ4MoIFSjY0yrXHBC9idn
	GOwSP3NwmgoCkNnfHZZ6ZjRjxbdK5PdoMwoOrzxhZLmWEgN3Qpy7U5Y3vYXLRt4aFkLPzhAZCUx
	YjdzcdTWmki5uvmdsyt1n2s1oEP7GSW4si0MTfWLxVHsHiP9ukUXgEUxRivkakSccVjYXuLF1UM
	eWLb/51bVOWRiMNmR6wE6MQxEAG1oa0XKla2bm1+lLVNhyrisRebkKH67OZaufEPQ0+fww9cd9e
	bZ64J76Az550pVkmlTI1QF3TE3o8LgrOn4pu2a8U=
X-Received: by 2002:a05:6830:268f:b0:866:6873:cb46 with SMTP id 46e09a7af769-8666873cd23mr838186a34.13.1797792859218;
        Sun, 20 Dec 2026 10:54:19 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665d8b26ccsm2281475a34.7.2026.12.20.10.54.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:54:18 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Johannes Thumshirn <jth@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Michael Moese <mmoese@suse.de>
Cc: linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] watchdog: menz069_wdt: release mem region if registration fails
Date: Sun, 20 Dec 2026 18:54:15 +0000
Message-ID: <20261220185415.3912469-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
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

men_z069_probe() requests the IP core's register region with
mcb_request_mem(), which is not device-managed, and releases it on the
devm_ioremap() failure path and in remove(). The result of
watchdog_register_device() is returned directly, though. If the
registration fails, for example because no watchdog id is free or the
character device cannot be added, the region stays requested and every
later probe of the device fails in mcb_request_mem() with -EBUSY.

Release the region when watchdog_register_device() fails.

This was found with an experimental script that looks for probe
functions that return the result of their last registration call
directly although an earlier failure path in the same function releases
a resource. We wrote it for a research project that turns review
feedback on earlier kernel patches into search rules. The hit was then
checked by an AI code review agent, and I confirmed it by reading the
code.

I have no MEN hardware. I tested in a QEMU guest on
v7.4-rc7-58-gdb76e4b3b62c with a test module that registers an MCB bus
without hardware behind it and adds a 16z069 device, so that the
unmodified men_z069_probe() runs through the bus core, with the N-th
allocation made to fail (fail-nth), for N = 1..74. Without this patch,
watchdog_register_device() failed in 43 runs; after each of them the
region was still requested (/proc/iomem: "200000000-200000fff :
z069-wdt") and probing the same device again without a fault returned
-EBUSY. With this patch it failed in 41 runs, the region was released
each time, and none of the following probes returned -EBUSY. Not tested
on real hardware.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: 81ceed41d0c2 ("watchdog: add driver for the MEN 16z069 IP-Core")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/watchdog/menz69_wdt.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

The test module used for the reproduction above is not part of this
patch; I can send it if that is useful.

diff --git a/drivers/watchdog/menz69_wdt.c b/drivers/watchdog/menz69_wdt.c
index 61434604f902..523d864812ad 100644
--- a/drivers/watchdog/menz69_wdt.c
+++ b/drivers/watchdog/menz69_wdt.c
@@ -104,6 +104,7 @@ static int men_z069_probe(struct mcb_device *dev,
 {
 	struct men_z069_drv *drv;
 	struct resource *mem;
+	int ret;
 
 	drv = devm_kzalloc_obj(&dev->dev, struct men_z069_drv);
 	if (!drv)
@@ -130,7 +131,13 @@ static int men_z069_probe(struct mcb_device *dev,
 	drv->wdt.parent = &dev->dev;
 	mcb_set_drvdata(dev, drv);
 
-	return watchdog_register_device(&drv->wdt);
+	ret = watchdog_register_device(&drv->wdt);
+	if (ret) {
+		mcb_release_mem(mem);
+		return ret;
+	}
+
+	return 0;
 
 release_mem:
 	mcb_release_mem(mem);

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

