Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798817201;
	b=F1RrO5cWHbcvFXj8tBpfPlgAyPKv7G06V9YgKfvIxMXbh/lokwhinIq39f2hZqeeAqfB
	 VTHwtruk+sf8ankA28aVXXITkCcReX6xObHM+rtMog1GYQu8lZJbbazx5rG0nlyXaqHAI
	 laQo+/NwIMIiwQfl5CE4Wr+syErwwizG78wUaHMUH/xcLxLG1BP43QtozX3tVOZ6Eddp8
	 RoBN0awmox6GHKHhJGbkrNLeJkxh1kTIwpNG4PZiio3CtQpJyJB3XS6CCwuOjH2lj+Gi9
	 xzDAV4HiDLMKtbi3zqiol21A8FrEEU6YrVUEO9qZyf1R0TidECYPpdo1neU7x+sQhEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798817201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tFDHZAfGropX8nF4AjSiNIknsi3nRYkjtWLeF1fA51M=;
	b=cKl05pk9n4MzeFxbRbRpOfKYBxrEcBFGYomoZWAC+L9/Zd+WWqqTRukvWMUX+AmBb9EE
	 daZJNAHbOa4SW0feQgsvXFmd+Eqa8rTe3Ii1NRHs4/rG356clx0bYNjFZvgA/J3/kdnEk
	 zTsnLARtrg7BIjNq7hHroS3cQv+Tmt7Xb01/rmrXXWA0LhyjOFQC02oyW16FblXTrWSjB
	 POQj4eEOefa9FGqorPejfXFBACt912kT0oLraE2DumGsZDXZgTBrVKgynG0AinXK9kJQY
	 h3/mj0EgwwIxxYXIbna9MKtLTDVID5QrzdG96uT45nhiUGQzvI5xlWaXzieac5B7sGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vTnp19GM;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF0C606A685
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 15:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDF0C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vTnp19GM
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b546061d58so5113874c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 07:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798817200; x=1799422000; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tFDHZAfGropX8nF4AjSiNIknsi3nRYkjtWLeF1fA51M=;
        b=vTnp19GMjWxLOWlK+IJDf1rUREPcYukoL/ZimcQtqI7Khgt8fglrpZk6BWS/NmnVWe
         /Er6flxnIlLT+pGFFM5CECubA9ebUT5ahJCqw3SoYoQjDdr7xCVldo9Qraqv9RC5iVoU
         VZIaXU8HUredKq/XT4jYd6sfUZ2s8uo+KcO/W+hEFzRRacVyMO6B83mGBtA3pvl1AouF
         COSIA858VPJu0QucQ4R0S82ulE3L2ZDyNKoFl/u3r4ERn288Q84ff4gVcvrDgKhXMA3r
         Vpb2Wa9JjbSWFcVoLkuMnzAoeZzAJF5Rtyf2x1yLtcqAbSlNCbotHrPVVHgevUyxTm05
         Rm6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798817200; x=1799422000;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tFDHZAfGropX8nF4AjSiNIknsi3nRYkjtWLeF1fA51M=;
        b=Kqh5dw/UWKpbwiARxpMaE8F13xUvLkmIQQE+luenpMjUZMy1sbTSe9MAp2DRyPPL1f
         1MZb9f6ZZ7teWY6lZNi97Ttz1F9wGNWiJfJa7apkS4Fxbk2fYf5FlIzqzB8k8qP6eqkL
         hd6iKn4rOMhUsso6SJr29HXZq/knqkT8n0+vcpvYxWMhe3uQl3LtAJN0644HgMvtvaOJ
         ySmieREtcGgy8pIr5ccK2wMPuJ0KEDHXUqKNIVJ/9tMp2btr/6nhxcXW3zyQYSq82JTR
         lwyv9sfiCJhI8d2zBtWI2GZHV1hVVxyPzl3rL6cN/70P8owyoyHUWCqyEafZAjPuEhO7
         oBlQ==
X-Forwarded-Encrypted: i=1; AL+hErGSE/qJE7VLyx63qD5J5Y2kLDzdsjLmnVNfi/lIinmuSdf4+/KIkF7h0uYEE4sIK1sjr3E7QNADCynvu5g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXRnK/AB8bj97lajKp68BWB0FTJqR5f+iNtyFdXnIpiZJzhHcY
	mIi7x5jYyXO/nzFO8dvF5rIx9OJKEE59gA+Uvu+ig049rMZdQX2sK9k9
X-Gm-Gg: AZFdTZeM4nhfT8n4ItdE/Vb4AZHCR4Vb+ah8gkTtUDDzDFHV8MyS2/t018vHA51zWjN
	ymMkvxZUxyvG7GrVbkWk2ZhKfKLBqIIy7A+TRYJM4N6w5tcLaDD8pg8WafxSUVPTN0EgdIvhUpH
	kSuwtZ9Jb66HYYsgbTLLyv7/ybcAN1ZE/Q3PYDIsk6CLVQbGDHm99Jq1TOg+hZ2vcd5PSAgn0h3
	d41Gd2eh4G5WYvzrctqD4YolHQCpw8oXg/FPg6wO25KT+dfhghKYYhnjOM/jByTn/ToNNk8OYVc
	K/VMNnnkgYeon+2I/T0so/q2AQzLN3/jJQ1Q+j//h5XTGlrGPXVQyK+QPI97gLuKgvQSmRpecG3
	0n7CCYZvwTF8aTx/jDo7RxcWUiLa3Ki1/e6UYRoderFBO/9FFKTRXy5BB7eM3CAMa+JLcikairx
	BSYSUEjK9i+29dout0JfE7Zbkahf/VfUXMmxPu3mwRcDobfiAgMcU2101R4kQ59bARrWJLpRsQ8
	19YpS831ytocYU2WuQa1MVlTZWM/Z/YNAInOJ3sBltE8pyjp6EyrFZe+wL+bnTLcwHDM82cDgz+
	7Ag/bhuakkFo+I5qElLyRpCDGCCimamSQRcZJ1qw1iYblSzaUL3rz6xYQ4x1Tk5ML6VucQvUDx8
	gDcsHcsWFapj7PQkGcSMuSLGAlD1cyQGpfcLhgA==
X-Received: by 2002:a05:7300:5b83:b0:38a:55e5:5aa2 with SMTP id 5a478bee46e88-38b27893c5amr48285939eec.13.1798817199710;
        Fri, 01 Jan 2027 07:26:39 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm127173639eec.4.2027.01.01.07.26.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:26:39 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Robert Foss <rfoss@kernel.org>,
	Arun Iyengar <aiyengar1990@gmail.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Gyeyoung Baek <gye976@gmail.com>,
	Igor Paunovic <royalnet026@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] accel/rocket: Serialise probe and removal of the cores
Date: Fri,  1 Jan 2027 20:56:25 +0530
Message-ID: <20270101152618.8a3a8356efb90db9@lapis-mainline>
In-Reply-To: <20270101152618.1e69f08d28578c16@lapis-mainline>
References: <20270101152618.1e69f08d28578c16@lapis-mainline>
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

rocket_probe() and rocket_remove() change rdev, num_cores and the core
slots with no lock of their own. The device lock only covers one core,
so two cores can be unbound through sysfs at the same time. Both
removals can then see num_cores reach zero and tear the DRM device down
twice, or one dereferences the rdev that the other set to NULL. A core
that is bound while the last one is removed can likewise pick up an rdev
that is being torn down.

Take a driver-wide mutex around both. The lock and its name follow Arun
Iyengar's "accel/rocket: Serialise core probe and removal", which also
reworks the core slots.

Fixes: ed98261b4168 ("accel/rocket: Add a new driver for Rockchip's NPU")
Reported-by: sashiko-bot <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-292736@kernel.org/
Link: https://lore.kernel.org/all/20261206-rocket-fixes-v4-4-75a6279bce98@gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 drivers/accel/rocket/rocket_drv.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index e62a20edeca7..40d2966f767b 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -9,6 +9,7 @@
 #include <linux/clk.h>
 #include <linux/err.h>
 #include <linux/iommu.h>
+#include <linux/mutex.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
@@ -25,6 +26,8 @@
 static struct platform_device *drm_dev;
 static struct rocket_device *rdev;
 static void *rdev_group;
+/* Serialises core probe and removal */
+static DEFINE_MUTEX(rocket_cores_lock);
 
 static void
 rocket_vm_destroy(struct kref *kref)
@@ -180,6 +183,8 @@ static int rocket_probe(struct platform_device *pdev)
 	if (index < 0)
 		return index;
 
+	guard(mutex)(&rocket_cores_lock);
+
 	if (rdev == NULL) {
 		/* First core probing, initialize DRM device. */
 		rdev_group = devres_open_group(&drm_dev->dev, NULL, GFP_KERNEL);
@@ -226,8 +231,11 @@ static int find_core_for_dev(struct device *dev);
 static void rocket_remove(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
-	int core = find_core_for_dev(dev);
+	int core;
+
+	guard(mutex)(&rocket_cores_lock);
 
+	core = find_core_for_dev(dev);
 	if (core < 0)
 		return;
 
-- 
2.98.0

