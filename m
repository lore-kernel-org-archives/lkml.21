Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627645;
	b=zH5Vb8pk24SljAz1eRKCRKMXx6xh+h+UlXBcVTz7xMGTc2nVsMfLqQMXAu43GJxJ01qS
	 yogoC8iexcdvVYOVQy+4l1UC3Xw+6FPCttwYiViY5tT0NU6+u193tcfQTYAQ8cEdDj0/u
	 L5RlJoztJGPumKyZsvnGSYicqQrO3ZeKWiljvlc8TXhplX+oqjHW3bDiqicvGbx5FKej/
	 mx8Gv1IlIqxaH8Sb6JnAaVSJovcr3Y576HpNspJUQiGUtcb0kL1Vp1IHErIiZLAlIArxy
	 Ommnna0EByT4K0NmiXyX57OC0noi97fsB+0T4RwEPoyB3W4RuF7f+kYnULGLmEvR3Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gVAKW0cR0GEupSySgZJakAA5RwLT/LbvbYhw/msMPPE=;
	b=b9wsHwVGsufgyD0izZjwobhjiitAaYx6hO+r7NMj4n+FJvKH54JWZp+uro2H6nYgeDYn
	 otsM+kHCMJpddvOsenz9/yMuEI8C5JdUEg33SB8bYJd6L0uiyRQrWAdnpRo2xBGsqtqWc
	 7Y135C9kUcPakFnXWtJwzaYyQhNqoXxoEBmD9444re2pBR9qqluyUQRwoOaCcs/WFFLkd
	 INYRaUCDwgRAOzLUHbVTfMd/O0A5S3VcXCMdhjuN3zlDdRKNpke6YqyBPrsa1O3fSnV3P
	 qglljjDiJan6uGJak2O9y08bP7AzvGfVgjL/vVWwwqKq/EtIiaOwc6nBTtTnvFfjbTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r3tauKQn;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19093606A688
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:47:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19093606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r3tauKQn
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38acbc73b74so6837467eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 02:47:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627644; x=1799232444; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gVAKW0cR0GEupSySgZJakAA5RwLT/LbvbYhw/msMPPE=;
        b=r3tauKQn7uYO+u+hwLNGh15TA1GKbirybzU9RCQnzDplnMGarbmetBxkNOFRdKev9O
         cAdjV6RYdngO6xg5o7NNDC0neVtw1uVPOzhl4rgzjiQM66xxggqVAt6zVMsoUgGuqjnr
         IH51w2//6bYDi91tGOFcsLclp1SBzVhMgApsEGQWdUh/3xEFGNYaxGaZwwEplJTesart
         qLcC8kR6Xbrrfw0zpnCvrgT9Rvxo7FtHRzYPL8jdz0wdip/+Zc6jI6XkWpZv8Wx4FumD
         svkDLunp7BeqTcLppsX4vRkC+sOC4XAhbvQsIzj4wn9D5qCnFNReyyH4S3hCwbWJI/Fl
         T5RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627644; x=1799232444;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gVAKW0cR0GEupSySgZJakAA5RwLT/LbvbYhw/msMPPE=;
        b=ex0C7mfMCaDRamIZwqSUt/PJLLkRbceYoT4rRN8dgANwuVfmSP94MD07UEXk2KkFs+
         cMA/nVCeERIPEISQp+KyULMsuE8wSnwN+CQwnY9CXWj5mk6vyM71js+FoS9z5uGX776J
         79pRU2dKdZKXK/+yeYqpeNEQU/LtBSFxBmdQ3TNrtRQa+p6M9DIspEab8e6ThioO4qhe
         HyknFUqzF6UQnSeQo65nl/SuTxcMpnqqvGpxKBo++Rf0Mi4XChUrbGpLKlNjhGhIPAl1
         jsMOy3YAg/AciSE9WMpxtUWnQaG7RaihFvw3pF92kGSWKBjFpVznw758mp8Zi74OI/uQ
         gFyw==
X-Forwarded-Encrypted: i=1; AL+hErGtSREttleO/XDuyPCaS0q6dkq11o6WeaCUiDXccPgx0syCgTsqTJ2OGGoFv0jJ/B3CE6bxWwV9PNcBXl8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMaRRmcPg+IYR/8dN+xYpJ00SZPZv8ewI3yIWKxE8Xb1YJTozU
	ay/KlAOYjroUj/aCCcGtLnnX9FLbYEhcLkvYf9wkjSAp/Pq+eQfjO0Iq8/X8+1COrPE=
X-Gm-Gg: AZFdTZeGGWPezrVHvlPxoNaqQvAyZREpb4NgEimSCu9vZ5HEvSzDGnCJ1crpVqyYxbP
	8mOY6GO+PImteL8x2Eg2Knk5v6iZ4sZFvs5pfD6+HaHY4ygQlkuSM3BgVTtiU//tqFDMxxEY4U6
	KK28wiEsLegpRG9ebgt7xQNJLj8R8MRKE33z4B+90ONvsQ8jfiz1ctv0lFoM7Cndp8ozvT42Tax
	CJWGZ640JSIEWsbJuMAuLMJMYoWNysaCtUndLXoJkVJv1WDjpUHqYr+TzsQTA60FWZRVDgr8NUN
	WX+2uoQK4auL9SdIX2QuIkwvj+gtbed0qL5ZC61vLrU7fOC/GykryonU84bZWRti2i1+vn0EMfm
	OIlKWpZmRqgcKmDw8O3KVQt5Zld654C2ab5iW4JV+s8OYuctfmjBCQdmpOWXQgqHVYYM2cSNiKN
	dRMM4ygEehNKjcQN2B3tiOTuC482q6AXNSS3fFI9LAYoZPPQqzIlcEgFhs6igmhe/iKeLEzGcPu
	KVFS2H5Bt9xDAUR2QKxBCI4pBBsQHx6laWK4LVq3kEu8eKUsXSjzh4KOfey9QvyRpfGDQ6E4Sgj
	0jMOsVKCcv70Wv9QFFHfLPH7CKwFiCmubYCLss9Q/FMEvo9pQW20LwiVjM/8I2jvb/rXY8o6Zy2
	TLgZVubZis1b2wq0t
X-Received: by 2002:a05:7300:4305:b0:38a:a118:b2bb with SMTP id 5a478bee46e88-38b278ad987mr39953984eec.5.1798627644042;
        Wed, 30 Dec 2026 02:47:24 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm56353949eec.7.2026.12.30.02.47.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:47:23 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Igor Paunovic <royalnet026@gmail.com>,
	Arun Iyengar <aiyengar1990@gmail.com>,
	Gyeyoung Baek <gye976@gmail.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] accel/rocket: Tear the device down after the devres of the last core
Date: Wed, 30 Dec 2026 16:17:17 +0530
Message-ID: <20261230104711.12a127184be9-utsavbalar1231@gmail.com>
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

The resets, the clocks and the interrupt handler of a core are devres of
the core's own device and point into rdev->cores. When the last core is
removed, or the first one fails to probe, that array is freed before the
driver core releases them:

  BUG: KASAN: slab-use-after-free in devm_reset_control_bulk_release+0xbc/0xf0
   devm_reset_control_bulk_release
   release_nodes
   devres_release_all
   device_unbind_cleanup
   really_probe

Without KASAN a failed probe ended in a NULL pointer dereference below
reset_control_put_internal().

Move the teardown into a devres action of the core's device. It is added
before everything rocket_core_init() asks for, so it runs last.

On an RK3576 with KASAN, loading and unloading the module three times and
unbinding its two cores by hand three times gave 14 of these reports. With
this change there is none.

Fixes: 349a91af66d6 ("accel/rocket: release the shared device's devres on teardown")
Cc: stable@vger.kernel.org
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
Tested on an RK3576, v7.4 plus Jiaxing Hu's RK3576 series. The bug
does not depend on that series.

Gyeyoung Baek's component RFC would also get rid of it. This is the small
fix for v7.4.

 drivers/accel/rocket/rocket_drv.c | 35 ++++++++++++++++++-------------
 1 file changed, 20 insertions(+), 15 deletions(-)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index e62a20edeca7..96c96912c977 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -172,6 +172,21 @@ static int rocket_core_hw_index(struct device *dev)
 	return -ENODEV;
 }
 
+/*
+ * Runs after the devres of a core is gone: its resets, clocks and interrupt
+ * handler point to rdev->cores.
+ */
+static void rocket_release_device(void *data)
+{
+	if (rdev->num_cores > 0)
+		return;
+
+	/* Last core removed, deinitialize DRM device. */
+	rocket_device_fini(rdev);
+	rdev = NULL;
+	devres_release_group(&drm_dev->dev, rdev_group);
+}
+
 static int rocket_probe(struct platform_device *pdev)
 {
 	int index = rocket_core_hw_index(&pdev->dev);
@@ -197,6 +212,10 @@ static int rocket_probe(struct platform_device *pdev)
 		devres_close_group(&drm_dev->dev, rdev_group);
 	}
 
+	ret = devm_add_action_or_reset(&pdev->dev, rocket_release_device, NULL);
+	if (ret)
+		return ret;
+
 	unsigned int core = rdev->num_cores;
 
 	dev_set_drvdata(&pdev->dev, rdev);
@@ -208,16 +227,9 @@ static int rocket_probe(struct platform_device *pdev)
 	rdev->num_cores++;
 
 	ret = rocket_core_init(&rdev->cores[core]);
-	if (ret) {
+	if (ret)
 		rdev->num_cores--;
 
-		if (rdev->num_cores == 0) {
-			rocket_device_fini(rdev);
-			rdev = NULL;
-			devres_release_group(&drm_dev->dev, rdev_group);
-		}
-	}
-
 	return ret;
 }
 
@@ -233,13 +245,6 @@ static void rocket_remove(struct platform_device *pdev)
 
 	rocket_core_fini(&rdev->cores[core]);
 	rdev->num_cores--;
-
-	if (rdev->num_cores == 0) {
-		/* Last core removed, deinitialize DRM device. */
-		rocket_device_fini(rdev);
-		rdev = NULL;
-		devres_release_group(&drm_dev->dev, rdev_group);
-	}
 }
 
 static const struct of_device_id dt_match[] = {
-- 
2.98.0

