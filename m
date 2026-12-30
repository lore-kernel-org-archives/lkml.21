Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645402;
	b=ODXqS6BjUrYuVFkOH8K+bG2EAfnai3umyn7cBGGBEBRM0fgLH7CvTPouRhLFMxn3pGfz
	 0gx6HmtyzzzKRH5y452axfP6ANqVxMlbunkoqDgErigV+A/9v1aGy5qPy8Oei6wyGd17q
	 3TO4ajFG4pCud78+eHClJWMHxKxCuEtcPSjX90ypjUNBfu+1/IRn7T4wljhHC/PV3ONUO
	 A4ZUNbxfJmPPl4ICdlIfSOpzcgqzqQhQIH+k4S0tt+4vtH3mBt+k4Z0ka0JPqGdyzgsIs
	 GH4Pz2OoFf4v5gIpprU9nSjaMSHDhmiOnzcZECy0fLGPwFTwJx+x6t/59fjmEfLeV3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xVpLXGa0ghasOGYA0+5Gq33umRP7EuxrKh/juBT0qTE=;
	b=1HECgYkY384I/gagWY1nwa9A85mLAI04NcC82JDse8vhooVxW3K8You2NGBZ3osuKZiG
	 KO4Tjol/kl1/ef4J5MOcWiNtZJjZg+ODpIOEUFYTxa5TekjnS0MrW+sOFeWzaicE0SGRo
	 a7POZH6ml6fngDcl2IU/aYIwLt6ZEOLgzx2ZhTP6rfjT0LSgO06Px3j7xJijLUE3XjFtC
	 MLjau6iPIeacd9tt5VsNwOB8UH5zw+n26jy2Hwd/SKfO6h8wqJ6tBYkNKjh5epVdXYPPu
	 Y5eEcy4RiZfkd9IAt75mZz0kuPPi78wp6thehdrndh96Gkc+5yv0+6Y0jAfDLiHudwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GLt7fcjE;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E71606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 15:43:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1E71606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GLt7fcjE
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bb70e0be6fso4654799a91.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:43:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798645401; x=1799250201; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xVpLXGa0ghasOGYA0+5Gq33umRP7EuxrKh/juBT0qTE=;
        b=GLt7fcjE1+XxFxpQjfp8ixv8NeEWrEvaLoBP2XkA5b3n0JnjYViygoGIf8qrDUXd3T
         xNhucYhOdkfC4rY9DzTzN2T6rfvx2PJnjFcCgh+0PvgfFNEsyju4WMrLVIX0YrBOBbIx
         gr9lh0I82dq4pI8PK56+Z8CDQum3N6QEstS2c41q6Wz0VrkXcFpYGM/7xbAqvHby1BF3
         mTItuupn8DABSmd43vYiuSvlhaa1XKE5tt3+tNtWZhSlrnlbiu6u26ZkfnQHiivYDGSW
         htlancI05HIjJgobpCUvgnhffDr5fyNo+vW/LoZq3LeDiDOjXQMnkqrO+lkcvOf/B17Y
         v9mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798645401; x=1799250201;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xVpLXGa0ghasOGYA0+5Gq33umRP7EuxrKh/juBT0qTE=;
        b=ui35ltExdqNx0SiIh1nJbw0vFqOjZq3l6SD+VWmHXfY8HStmkAgizOKBySnKHNjGoY
         jso1+IK6uvfs4k6M4PqXUTS3tA3bPNLvLX4KUdJZCsYCVw8D1dcMEv2/2BR0Ox3FbcZg
         sOf30ahjMrg2UWGLhUzL8adNrtf/eUzQbxYEm9pR4xA0pr4p+h6llyzdD6VgELPOmF8H
         d9zFBjOAA9M6htGHrPtoLuhnVo0cUVxYUAD5AzTb/jDXc1IF6EEUTk2GiBQ4PMp4gFUJ
         AtKRSrMhCaxDFu+IZdGm6yM2cJW+EkLI4s96ujhx+CHn07niS2TJXRij5YWk8dfje+sZ
         hV5A==
X-Forwarded-Encrypted: i=1; AL+hErHPHQCiO9B+bwIjTv8CqxK6Ho3/rXwqRcDYuG6M187cPR1uJalHJ2GzfgQ6uaoRaIm6dfX/6SOlGQDuKsk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG13vGmu0Sl8N46/pXbq7IxL5qvzdRWN1U7ecY74BQ6FKD9xpnN
	YM2U3G65x39/CRgBUnumNxMiR0A9mi9WTISBX6g65wcnPXDefeaFNHsZBznS6cvp
X-Gm-Gg: AZFdTZd7mb0B21+9DcqDPpdhHz980KEmPvd8vmBIxC76OnMWCgDwEOmfkUfu8Agtc+o
	etJFL/q0XttZ9FK7KmAtWB9of34Jq0Smnc86wo7pxXTfwwrIievpk+RDeZ3DrEhYmgjaxkAx31w
	CiNB0XsZyJ3Okse2XcyhAmJXYag7VXW5HTz50dgmJ52hA4DVlke6evkszabBdGF6L9MmunBkyYw
	yH0hIE84GGhqJ/b8+JeSG5JUoD6WjR/0i6xq7mVs2ZKvE4ySb3xyRpN0kon//j7Zmt0nz6QgSYY
	i07Xp2LGHw04jj7baV2fe2aMuwhdorhAMdjLWP+9+CImoCAoKW4tiIiYLXAjZxnmYmHCrfx4vqG
	WlPCn5Fuch3bhtuYggJuY/MYm6GyI96/gTuJccNh3bsxSLg5B5wJ9gENMzubtBuLiwW+stfgbpW
	jYm/LuEgGfdzuv4aC3+Ftm+5EE6UirzDT6A4/LIg9mOnxCOcydYPoPJHerVGOvf6xz0uYB0+eIH
	tPWplook7HWh1nyLUvr+cSAe3bYtX3B8wccRrBuX++bbI6M2BnmKbZMhK0yJA5VmLRnrp2pozDi
	/7kTLzCBdIuSsNh58xYQEhlTXZrz6niNQcuuQbdnIlCljgYqdqfz4i2rn15yZWQCaZ+33Wb8vnp
	wR0h9mheMhGpHzQjNyO02EZ1iHJgqPmxd5a9Z9Q==
X-Received: by 2002:a17:90b:4ad0:b0:3b7:e593:a377 with SMTP id 98e67ed59e1d1-3bbbb6b5d2cmr21508733a91.28.1798645401040;
        Wed, 30 Dec 2026 07:43:21 -0800 (PST)
Received: from localhost ([2401:4900:1c70:74bf:43cd:5a20:384d:3b08])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc08e62bd5sm35366255a91.9.2026.12.30.07.43.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:43:20 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Punnay Sharma <punnaysharma805@gmail.com>
Subject: [PATCH 2/2] platform/x86: lenovo-wmi-gamezone: Serialize thermal mode updates
Date: Wed, 30 Dec 2026 21:12:57 +0530
Message-ID: <20261230-lwmi-gz-selected-mode-v1-2-e51df87e7bf9@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230-lwmi-gz-selected-mode-v1-0-e51df87e7bf9@gmail.com>
References: <20261230-lwmi-gz-selected-mode-v1-0-e51df87e7bf9@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

The driver first reads or sets the thermal mode in the firmware and then
saves it in current_mode. If an event comes in between, the old mode can
overwrite the new one, and then a power limit write is refused or accepted
by mistake.

Hold a mutex over both steps. Keep the spinlock for current_mode, so
lenovo-wmi-other doesn't have to wait for the firmware.

Fixes: 22024ac5366f ("platform/x86: Add Lenovo Gamezone WMI Driver")
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---
I only hit this in QEMU with an added 10 ms delay. My laptop runs these
WMI calls one at a time, so it's probably very hard to hit there. The
Legion Pro 5 16IRX9 [1] doesn't do that, so maybe it can happen there when
Fn+Q comes within a few ms of a profile write.

Fn+Q while the driver is still loading gets lost, same as before.

[1] https://github.com/hhd-dev/hwinfo/tree/master/devices/Legion_Pro_5_16IRX9

 drivers/platform/x86/lenovo/wmi-gamezone.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/lenovo/wmi-gamezone.c b/drivers/platform/x86/lenovo/wmi-gamezone.c
index 644410ce279a..843faf017090 100644
--- a/drivers/platform/x86/lenovo/wmi-gamezone.c
+++ b/drivers/platform/x86/lenovo/wmi-gamezone.c
@@ -13,6 +13,7 @@
 #include <linux/export.h>
 #include <linux/list.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/notifier.h>
 #include <linux/platform_profile.h>
 #include <linux/spinlock.h>
@@ -34,6 +35,7 @@ struct lwmi_gz_priv {
 	struct notifier_block event_nb;
 	struct notifier_block mode_nb;
 	spinlock_t gz_mode_lock; /* current_mode lock */
+	struct mutex gz_wmi_lock; /* Keeps a mode call and its current_mode update together */
 	struct wmi_device *wdev;
 	int extreme_supported;
 	struct device *ppdev;
@@ -160,6 +162,8 @@ static int lwmi_gz_profile_get(struct device *dev,
 	enum thermal_mode mode;
 	int ret;
 
+	guard(mutex)(&priv->gz_wmi_lock);
+
 	ret = lwmi_gz_thermal_mode_get(priv->wdev, &mode);
 	if (ret)
 		return ret;
@@ -230,6 +234,8 @@ static int lwmi_gz_profile_set(struct device *dev,
 
 	args.arg0 = mode;
 
+	guard(mutex)(&priv->gz_wmi_lock);
+
 	ret = lwmi_dev_evaluate_int(priv->wdev, 0x0,
 				    LWMI_GZ_METHOD_ID_SMARTFAN_SET,
 				    (u8 *)&args, sizeof(args), NULL);
@@ -370,12 +376,17 @@ static int lwmi_gz_probe(struct wmi_device *wdev, const void *context)
 	dev_set_drvdata(&wdev->dev, priv);
 	spin_lock_init(&priv->gz_mode_lock);
 
+	ret = devm_mutex_init(&wdev->dev, &priv->gz_wmi_lock);
+	if (ret)
+		return ret;
+
 	priv->ppdev = devm_platform_profile_register(&wdev->dev, "lenovo-wmi-gamezone",
 						     priv, &lwmi_gz_platform_profile_ops);
 	if (IS_ERR(priv->ppdev))
 		return -ENODEV;
 
-	ret = lwmi_gz_thermal_mode_get(wdev, &priv->current_mode);
+	scoped_guard(mutex, &priv->gz_wmi_lock)
+		ret = lwmi_gz_thermal_mode_get(wdev, &priv->current_mode);
 	if (ret)
 		return ret;
 

-- 
2.98.0
