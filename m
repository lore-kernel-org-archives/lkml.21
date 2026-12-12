Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797101817;
	b=jnsDZSpTQAc9C9M6EI1RPfsNagNOSjPmzREESe0cPjD8neo4meKhSYcGXomgHWds92P7
	 KI6+h3Nkei7V3+giAAChksTHcnwrDc7ijV2MZOKL0tigdcNcWsPyvnAEW/iMeMxHH3LGA
	 QFTzVDHNSFkce84yjbU3h7IHB6TAbhUKo8XePQFSaBNZVlO6eLI6Wje+oKw6QlTHsSvpv
	 4w4owETxmsuSK1cC5JXFx3fkmwGTFUTOcELlmnyQT7CmrjCPPu5mJbt2GA3+ylJoHc0Dx
	 USuljjwx7OEWE4KyPqc5lfNfEdhwlIRMBRwgZxykqYYZCrZR99i219Y68jxbRsAlknw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797101817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7w1r3pESGTxN+D3RpQfQrRiaq1jnEeJ4IAj1TMzC23Y=;
	b=WGTaGcFEk+j5YrJl1TL0E9s+EfEsIN+q3C/XaznqA2h9zIHX+XmXCEhdMTPGpBtTSDar
	 FRI9gFu1uglIfEB6qp5FFyNwetuIBzbozNKUMRuilFEapmk0GIslo6sSZ3SKXwtU8CGii
	 B+qp/UpdFwkBLjmFQFoB+O/eXJyUvPY8OqlYldFUlpISPYhokzOC3h+s83+Pgq6lgwJea
	 7fDJXKedNLt4doKLMk+30PTAwpUE33zBVH7Pt1DAxH/olPdEaY5BhcnYVB/X1pn2yQ76x
	 t8jXFBilqkLabXQAwfNLa2GFnaO0LQV+NUnNdDqNj8Wplxv7+Z4dtGeuRVdPJ7Bu8Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mTIT6Hea;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A37606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 18:56:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82A37606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mTIT6Hea
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c39cf38c31so1301831e87.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:56:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797101816; x=1797706616; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7w1r3pESGTxN+D3RpQfQrRiaq1jnEeJ4IAj1TMzC23Y=;
        b=mTIT6Hea6FHrkF9g1RL+nQGvwbFTIHrnpo6d/o1odk12jnKDEPvPt/r3nkwyfLKQLi
         bYYArJVlj5KvVMaKFdy24Gxy6Q+2fb/Luy9iGohYOm0NVxOjwvsPs8+00qekpKKa6Vds
         69C8CQmH6vaXOHXXrKlQmWGmx3o96ObOO1EpeCDA1SO7V4NnykBDcFnScjTqnbna64D7
         XB7J397i8bcQoG/iEwcvhXTXcQrch0xCA4nUSCLwbrULpAshZuWJLe24dqhWAOkm1wd7
         2Yz4WswzY4uP2DdN5OXXdoyVEvBvWxyTA3zV9BzKXIocAGFPMlJsVbi54hF9g7qplaUG
         90hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797101816; x=1797706616;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7w1r3pESGTxN+D3RpQfQrRiaq1jnEeJ4IAj1TMzC23Y=;
        b=AufBQ9MxisPzg2Sn9yA30/OH77g0MvAdaNmzJXuITGvRaLDnToFnt4rU5ZodYIGsQn
         SmMclpMVpcyr9Vr1C+GzdYUYH4aWulT7PhKruYDAO6F2qs9Lz94FlM1uv5F5sqnXl42G
         VmfI2xGxdEHmEINtqJqPKoSfHnuY5rBOglT76y8czf/MI7M2GGoetpjlWGiIZT9sFLAA
         bnG7zTzqFM3xS91fVWtcZkE4FTWb9cZ4u9NcHp9E+KM5HWNamXCYZe+/c7+6R9nnYhNO
         6lxC3fa0/MiEI20JrSj2/x2BdBLa+0c99HUU0kts6Kse2lthJ6XlxlsNFz+zevXn5aMI
         /pBw==
X-Forwarded-Encrypted: i=1; AL+hErE2d+lBuCd6073jA2jredk33j/3YUo80FM0IGDDUvkCeTU2hzwa/7d0Fu1J6LjJ5zCYfJq0VA2UpvgCI6I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVGc2yHXQUc0aS/XyPyEaP+QPf3BrVVAmAg5QSjHf6H1suNw0b
	aYk0OJ+jORPFsGQCY2YMHyL78od19oclUWcbhf79SqY9kDF3QWvxk+PNELJk7nWVx9YQ5Q==
X-Gm-Gg: AZFdTZdxasnbGPbMvUgM6PfSv4F19UNpUGe4aTjMBRCDd15pXAbc7l4HtYLJjAbLu1J
	YfAZJKNl79MIN6MIJib1pBKxKe3Kk1o76XQTmlH9DT04kK0Wyu47Vc8I8fHZdCrf0K4WkTPE6Wv
	HRXvoGbO1eUy9mPXjWJcrk2rbN+rr+5Ug/R3tkqCONR277lMFK1RcI5b/eyWFzrPnuoEbgSto85
	AgMTUZvusbG1j8rgd/blQKZWH9OC7KrRLwcPBzDdGopHtAK+rzk54pS/yo4STxvEnS4ph0nkb1m
	/EGZM1VmNLkbdx+ipwFc8X+qdoL5fZs+jEbnE/IbAC5TD7JZaIcNU4VPLbPXGVw55/drjFEEEqB
	stWOxUIiGDNTI/r08T9ClucKE8jPnwhyy45xjTIyxWetGTQtc507Y0cf3y+Z47fPSvNpbNWTCk1
	W8ioNx+UwbnHm8Y+M7D1anf5XdvWM0eX+7AY6IYddVf9za0GVU2WSgYkBGl2u0Z/RlDDdpM93lC
	5QuF/BO0Z9pUsgWiGQlxt+pTBK2jNJnJidQ8381ngxoaWviILc50ti0CXI6bFe48VuuPP6Gk4SO
	cUoBk7v78YH1BFIjCQo/feGuJXY=
X-Received: by 2002:a05:6512:3e1c:b0:5c3:a37d:8d8a with SMTP id 2adb3069b0e04-5c5160fbbe0mr493512e87.60.1797101815370;
        Sat, 12 Dec 2026 10:56:55 -0800 (PST)
Received: from omarchy ([85.143.146.216])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51b012e79sm235718e87.84.2026.12.12.10.56.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:56:54 -0800 (PST)
From: Fedor Rodichev <fedorrodicev@gmail.com>
To: Daniel Dadap <ddadap@nvidia.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Fedor Rodichev <fedorrodicev@gmail.com>
Subject: [PATCH] platform/x86: nvidia-wmi-ec-backlight: Restore brightness on resume
Date: Sat, 12 Dec 2026 21:56:35 +0300
Message-ID: <20261212185635.909590-1-fedorrodicev@gmail.com>
X-Mailer: git-send-email 2.56.1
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

On systems using nvidia-wmi-ec-backlight, the Embedded Controller can
reset the panel backlight level across hibernation (S4) or suspend.
For example, on an ASUS TUF Gaming F17 FX707VV (BIOS FX707VV.332),
resuming from hibernation leaves the EC backlight reset to 35 while
the backlight device still reports the pre-hibernation cached brightness
(e.g. 90) in sysfs.

Store the backlight_device pointer in driver data and implement a PM
resume callback via DEFINE_SIMPLE_DEV_PM_OPS() that calls
backlight_update_status() to re-apply the cached brightness level to
the EC on resume/restore.

Tested on an ASUS TUF Gaming F17 FX707VV across hibernation (S4): the
EC backlight is restored from 35 back to the pre-hibernation level (90)
automatically on resume.

The issue was diagnosed and this patch was drafted with the help of an
AI coding assistant (Gemini); I reviewed and tested the result on
hardware.

Signed-off-by: Fedor Rodichev <fedorrodicev@gmail.com>
---
 .../platform/x86/nvidia-wmi-ec-backlight.c    | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/x86/nvidia-wmi-ec-backlight.c b/drivers/platform/x86/nvidia-wmi-ec-backlight.c
index 674839657..66b5a23fa 100644
--- a/drivers/platform/x86/nvidia-wmi-ec-backlight.c
+++ b/drivers/platform/x86/nvidia-wmi-ec-backlight.c
@@ -8,6 +8,7 @@
 #include <linux/limits.h>
 #include <linux/module.h>
 #include <linux/platform_data/x86/nvidia-wmi-ec-backlight.h>
+#include <linux/pm.h>
 #include <linux/types.h>
 #include <linux/wmi.h>
 #include <acpi/video.h>
@@ -136,9 +137,24 @@ static int nvidia_wmi_ec_backlight_probe(struct wmi_device *wdev, const void *ct
 					      &wdev->dev, wdev,
 					      &nvidia_wmi_ec_backlight_ops,
 					      &props);
-	return PTR_ERR_OR_ZERO(bdev);
+	if (IS_ERR(bdev))
+		return PTR_ERR(bdev);
+
+	dev_set_drvdata(&wdev->dev, bdev);
+
+	return 0;
 }
 
+static int nvidia_wmi_ec_backlight_resume(struct device *dev)
+{
+	struct backlight_device *bdev = dev_get_drvdata(dev);
+
+	return backlight_update_status(bdev);
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(nvidia_wmi_ec_backlight_pm_ops,
+				NULL, nvidia_wmi_ec_backlight_resume);
+
 static const struct wmi_device_id nvidia_wmi_ec_backlight_id_table[] = {
 	{ .guid_string = WMI_BRIGHTNESS_GUID },
 	{ }
@@ -148,6 +164,7 @@ MODULE_DEVICE_TABLE(wmi, nvidia_wmi_ec_backlight_id_table);
 static struct wmi_driver nvidia_wmi_ec_backlight_driver = {
 	.driver = {
 		.name = "nvidia-wmi-ec-backlight",
+		.pm = pm_sleep_ptr(&nvidia_wmi_ec_backlight_pm_ops),
 	},
 	.probe = nvidia_wmi_ec_backlight_probe,
 	.id_table = nvidia_wmi_ec_backlight_id_table,
-- 
2.56.1

