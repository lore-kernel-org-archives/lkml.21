Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539976;
	b=cxNpkX/Ucj9fgyvYBMoKDOVxhUgdIXQlGDCbbpSKXFNAkNKQ5lXzGwE4jVSHawfHDWWA
	 jyc0kPOgQQiWKpxnvATDHRRi9o8CA3p7dXaB5tTeQKvij2BSXKoQ2wzFD58UhGnmfqxys
	 l+9m5F94Rccdlxj4ACd0bxesNanU8rjcsb6kIwsNGdzT1aHCPrsnejWIMrELDBcEqCm/c
	 HBiTwWs15Z9mrtWpbBcz4UR67ybdNnVDWQFLhiP+/1USLOSf6pAcnw/NsHWbYUM/2A/GY
	 zNE083Hdnah6BvPydZqmeC9ovrIngdseRwhbt/wF1kN+SJfLZ3gpDEtvy//e3mZR2tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kzD0y5+edJcFs/HHVtgoOmXpOa9548V8VPvkSyLy3H0=;
	b=ZyQXAqaxWNJORK8xrj1i+ZYxx/Op/sVJ2cJjhWH5k3hKzLv+Q4fzlz4dj4oobhROrZpc
	 0zf0ESQOL7Xt3diyOA/H6Lk3QhNtFdnVC9pTaXlh1tAQskUNbOVXvscw302EbTXtvrPT3
	 CazIfWI8zZHNdYyeB0MtbWK6Ukqb2/vbHB1611a4Duecvvo13GeRVFqGlR1EtfyFfGyCy
	 dW2DO+zLPtS/Pz89/NRW5LAZ1O80qMTHtmWgROwSHZfO12EwaBMnOj0WgECBw1O3XFACO
	 WTrY1AsjSo9oHykJejxoA3r5fqZZoqQYWCoCeOiy2uEJ0+NsfTCKMr4qFtgKA5Ov2qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lo45RXNe;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A0C4606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:39:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A0C4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lo45RXNe
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f5675d6bc8so2110375ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:39:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797539975; x=1798144775; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kzD0y5+edJcFs/HHVtgoOmXpOa9548V8VPvkSyLy3H0=;
        b=Lo45RXNeme2opoAm+YczmKpGxl2e344c8Nxik3EUT1hIgmuBER6xxVWMx4kElCzxmQ
         MYSnGNMd1XiacNI9z3IqC/JDJzSlQiQR3jGZY3RlukA9vhiP8SgCwh9/TPXd55QEcUkb
         ej6pM+l7RLjXHgeV+SF9Gt7HvZzPCKOnRMrMN3idY90vFQfOyME4fszNcdffZaazKq7c
         QMKGBit8bMVQxF53p37cFSTzSvz2u9TcSvw0fvk01cGe21aMgBYMKvwoYoWdEAUiRv8g
         4eN63a9ysWmIoT+vhKGPLw/PSrHCcm6/70Vjky2czJSYmXLQRpqF0zc57cuLUv1w8lpo
         cRmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797539975; x=1798144775;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kzD0y5+edJcFs/HHVtgoOmXpOa9548V8VPvkSyLy3H0=;
        b=Nd9Hs0s7WBM9vYmOLThBSpEHoN+5E7klLbHFFfzNCffhtQSMktyeVtjNc49TY8y9pR
         afrMAa+q9Nj+HAXBw60/oX83GXjkMRCmhrUt+OObjWuNJSNkXRgNWpFp8JwE3qxrKCwg
         Kr32aAagzOGqF/6LrPRrNFM94/hYL7yda+XCU0u2emAD2ES80Lj+m3l8RjNVahMoDmQv
         Y2BM3w6/2ZSKRuGACIhXplTuhvbijZJxEromZw6dawcgx3kJuXCigD7MzoICC2NE4nwO
         uXnUU6gGZuFwSjpBnN2bGceMAfKP9CLHlU2WLJQOUG5Ayso6YIUaidrPOK5LIApU4aGU
         TklA==
X-Forwarded-Encrypted: i=1; AL+hErGKcHFCyXwTL/TedAvMlBqAuRIjVlLYuzRkdQOF+gLEC25EbWxseS1BgPlK1FMTQD/10FY75bJoOBtKB0s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJ2C7+vDPsVNqto2YJo1P99rTdyPWiqsgSrFZYjbc9i3K0N/n2
	ccsDPutRsiOLE1g1jTEEXQSvDLA3odZY6ABBDPlFpVBGsLZEYrsk8LMV
X-Gm-Gg: AZFdTZcDM4m7ZPqOKUajnArLWiECZ7KyzwGR/xJ0q5I/SNgwg42dTFWxnE1wSoDktGP
	n1LY8Fiz9y0CDpLdmJWb5mmN+eGGEm4vkaKBMtVj+ZLTKChQkmr5Bg6860nkU87m4sPwHWI3urB
	0mlJ45kw+cMGuuHfnKt73MQpGOWVldi1vtSXO4BygGVbqodRcYXPfdlxPQ8lAoy3SBc7i/CTFfe
	gp4tLxLfQS2CmtOVWZi7dqw/mYAZduwAzB8/Uj7ngxaypqjPD2uoNtu6EZC+Yqjwnw9KqCHEd4q
	2D+w4nDPYHXcZEeh66T6iu0gp8FK6Jjao+PjP4wnJqlB7uAR6zma4vcleS+bRbR0WZcRRrcE7VL
	dGQXy5yPc3h7VnNtXdOFWizgA/rP7JsQFOfnrRZ7y+SPlNU1RyHpCd5VE5kHlP8S2boN2X8SSgJ
	LhNDILGqiaHOdalWq3MrbcIJkuhwgQ4Nq4zU49UB7JrcIVj5yCk43zxdCFT85xRa9/SniKjFGjM
	k+uLzT0OrsAT9/RYHeYTyUwQMIuDcza26X+G1oS5VOj1lo6HoPY/yIxXosdtB7u0Foqqp8u6RFO
	2g2KRP9DnIWsXwn/AICdr8v7MCZdybryPDHs/JyD30Djjg52U5J3z7eGqPSOGtWIJwSrECJwMtU
	V7lBWOnoKqqFm+3T5aTC8KiJ9PAq2
X-Received: by 2002:a17:902:e551:b0:2f1:7129:3222 with SMTP id d9443c01a7336-2f54926f13fmr27261445ad.62.1797539975383;
        Thu, 17 Dec 2026 12:39:35 -0800 (PST)
Received: from localhost.localdomain ([112.158.192.173])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f511ee0c82sm78908905ad.45.2026.12.17.12.39.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:39:34 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: Shuah Khan <skhan@linuxfoundation.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Kieran Bingham <kieran.bingham@ideasonboard.com>,
	Farhad Alemi <farhad.alemi@berkeley.edu>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: vimc: Unregister the v4l2_device before releasing the entities
Date: Fri, 18 Dec 2026 05:39:06 +0900
Message-Id: <20261217203906.3865282-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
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

When vimc_register_devices() fails after one or more entities have been
added, the error path frees the entities with vimc_release_subdevs()
and only then calls v4l2_device_unregister(). The subdev entities embed
their struct v4l2_subdev, which vimc_ent_sd_register() has put on the
v4l2_dev->subdevs list, and vimc_unregister_subdevs() only handles the
entity types that provide an .unregister callback, i.e. the capture
devices. v4l2_device_unregister() therefore walks a list of freed
objects:

  BUG: KASAN: slab-use-after-free in v4l2_device_unregister+0x27f/0x2c0 [videodev]
  Read of size 8 at addr ffff88810d498098 by task finit-nth/386
  Call Trace:
   v4l2_device_unregister+0x27f/0x2c0 [videodev]
   vimc_probe+0x56d/0x10d0 [vimc]
   platform_probe+0xc6/0x210
  Allocated by task 386:
   vimc_sensor_add+0x57/0x5c0 [vimc]
   vimc_probe+0x3d1/0x10d0 [vimc]
  Freed by task 386:
   kfree+0x2b9/0x5d0
   vimc_sensor_release+0x3e/0x50 [vimc]
   vimc_release_subdevs+0x136/0x220 [vimc]
   vimc_probe+0x526/0x10d0 [vimc]

vimc_add_subdevs() has the same problem: on failure it releases the
entities added so far and returns, and its caller then unregisters the
v4l2_device.

Do the cleanup in one place, in the order used by vimc_remove() and
vimc_v4l2_dev_release(): unregister the v4l2_device, which removes the
subdevs from the list, before releasing the entities. vimc_add_subdevs()
now only returns the error and leaves the cleanup to its caller.

Fixes: 403265137f7a ("media: vimc: use-after-free fix - release vimc in the v4l_device release")
Fixes: 7a040cf30343 ("media: vimc: handle error in vimc_add_subdevs")
Reported-by: Farhad Alemi <farhad.alemi@berkeley.edu>
Closes: https://lore.kernel.org/all/CA+0ovCgAXY1onOA8EGSkQwf6veyyRmnqoimzqtFYP4v2gaGAGg@mail.gmail.com/
Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
---
How this was tested:

Fault injection sweep over the module load: finit_module() of vimc with
/proc/thread-self/fail-nth set to 1, 2, 3, ... on a KASAN + kmemleak
kernel (media-committers next, 62dfd7c0e599), unloading the module
again after each round.

Before: 15 use-after-free reports in about 3300 rounds, from 10
different failing allocations (in vimc_sensor_add(), vimc_lens_add(),
and below __v4l2_device_register_subdev_nodes()).

After: the sweep ran to the end, 3272 rounds, 1237 of them with a
failed probe. Each of the 10 allocations that led to a report before
failed again at least 3 times. No KASAN report, no kmemleak report, and
the module loaded and unloaded in the rounds where probe succeeded.

The analysis of the KASAN report is mine. The sweep scripts and the
code change were written with the help of an LLM (Claude); I reviewed
and tested the change.

 drivers/media/test-drivers/vimc/vimc-core.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/media/test-drivers/vimc/vimc-core.c b/drivers/media/test-drivers/vimc/vimc-core.c
index fee0c7a09c4f..585ce7e9a507 100644
--- a/drivers/media/test-drivers/vimc/vimc-core.c
+++ b/drivers/media/test-drivers/vimc/vimc-core.c
@@ -256,8 +256,6 @@ static int vimc_add_subdevs(struct vimc_device *vimc)
 			dev_err(vimc->mdev.dev, "adding entity %s failed (%d)\n",
 				vimc->pipe_cfg->ents[i].name, err);
 			vimc->ent_devs[i] = NULL;
-			vimc_unregister_subdevs(vimc);
-			vimc_release_subdevs(vimc);
 			return err;
 		}
 	}
@@ -296,7 +294,7 @@ static int vimc_register_devices(struct vimc_device *vimc)
 	/* Invoke entity config hooks to initialize and register subdevs */
 	ret = vimc_add_subdevs(vimc);
 	if (ret)
-		goto err_free_ent_devs;
+		goto err_rm_subdevs;
 
 	/* Initialize links */
 	ret = vimc_create_links(vimc);
@@ -326,9 +324,16 @@ static int vimc_register_devices(struct vimc_device *vimc)
 	media_device_unregister(&vimc->mdev);
 err_rm_subdevs:
 	vimc_unregister_subdevs(vimc);
+	/*
+	 * The subdevs are embedded in the entities. Take them off the
+	 * v4l2_dev list before the entities are freed.
+	 */
+	v4l2_device_unregister(&vimc->v4l2_dev);
 	vimc_release_subdevs(vimc);
-err_free_ent_devs:
 	kfree(vimc->ent_devs);
+
+	return ret;
+
 err_v4l2_unregister:
 	v4l2_device_unregister(&vimc->v4l2_dev);
 

base-commit: 62dfd7c0e599b6f02392b117ee77a070796ad765
-- 
2.34.1

