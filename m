Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070403;
	b=eF5zv7/1mOHj4Sv8pacNNFxm7XSB+WZwGwh+/tjEIlZykNYNOmAaGI/cUpgVimUxi5w1
	 jwW5BQDezE2/a6iUmZu1ByRa66qJ2oXu/xPI4Q5myDAHNSlFeXsEgWPB8S6r+WvoNr02H
	 qntAQ7De06/IE04678cDFDvUjYA4mmdDPnBfW/aNLziqUlRpTJoNFGGsKKkmnbiXtTQLM
	 BvhlKZkJ5eRmUMN+Kz8dVu5Uzii3/vKeROr1d5bUt/Ex+nrJC9ZviXFrjLLdVVyrdpO8J
	 ZArLS3SFTuLH1P0eiX9atPeioftvUVA78Jh/PqCmIxFtcv6/xnZbCHlLsQVncE52AJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7+TiowqYDktpSTdnSVdnO9JaoXc1iHrjUMfUMwS2oJE=;
	b=wPclsyvjTuejQkNZ4ce1efkbxWFF2h0oDCXYUj52IcinpcEgL0TL/CVW6Ht/A4aofiNf
	 dMEYfXdZxsrJFrso8qXWZuDLdadiaB5QkSU0VrO8UwmJTTFtzVP4wvdhinGp8PQ0/Y84U
	 kl2pCLxtrwnCZ+exGEinZbsYet6ifmokP1r+M5JBZBmgnRl/GJ/9+7mGFW6C8kT9aD5cw
	 6WWJRwaElqWX9VyDJaa9HBxd/pDpNHlQ4jK9zLpvJictzaasWxKUPI2QwmdunCVvp2Alk
	 o3nBCzI7kogWMAC3C16M6B2ADWl0wgaEJartgHsHAxt/xmYgRhfRUkDbZscHZA5HSog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q7wJk8e2;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07990606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:13:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07990606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q7wJk8e2
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-15ea896ddc8so2398058c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:13:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070402; x=1797675202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7+TiowqYDktpSTdnSVdnO9JaoXc1iHrjUMfUMwS2oJE=;
        b=q7wJk8e2xHW8Gnv+Hhft8KwICcs2wQxY83kPZMmyS+D8l+u742YqMvRDCIkC4EreTa
         WacwU4f6BpvMKehBNrsTzB9WDmULE7f5kBo8k4ZdbuItWlZ3MKJtVqgyzRAzBqQQo8Sx
         8d0AxgalC/Y59u06Z6Jyo1BziCMA44P78Mo+kz0Co3iJzVi/3Tgu9L3kjqN++r9fish4
         U6AqsO7n0YYHkB2cwrxGVrKKRjWg7OuAqoq0GmrR2OLHOmGYDyeQZUTEGrtrR6Zi/+Iu
         lpvOLqN9SeUJIPN4HBKHHoRzwwX7dM6FYmoHwjFj4/H/4kEQKUj+lHDzyQ8Fozu+/Buz
         C2nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070402; x=1797675202;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7+TiowqYDktpSTdnSVdnO9JaoXc1iHrjUMfUMwS2oJE=;
        b=UUfJaZCjdoFy5rblZrR/CycTQu+ynwhRTp2GPm9Au0+xJdL1eO/GuvB9wmMS+OOYwM
         4f/AssT6NJJr1BHv094/ytvdnoUpjOLkhXizi5bnSOngsDsCzEVuOeqBwnZaleIr/cQx
         J3eADvwDw3Dm2Lja5faL3dj5uBlXE02ZRgfaFXysB410laOSPz8lghfJtYNctIbTzmI1
         ntM5edNgsq4jyxrBPBRsP97TLky7KIp3FA1SIbHwLxmydHIjDQEu1WiZanLqfsFK9qBh
         oYfclng6q9Rk1ffHU11L+UBok2qem/lNSBwKBF5R1VvSbcH/O2BZ0zBaixrUP3ZfaDDU
         Dm/g==
X-Forwarded-Encrypted: i=1; AL+hErHtTQuGz5/TsUEOfyoz8tM7Es7KWSje/q2h0f9Y4wqZc14nhl8JSsfYu/SVX2va+RSyEKuBlNXoMUrUWhI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8TyfbYB3Qmb9KmRB822qXlwrXw3JnKrT/G9dGLKYy04+YEgHo/
	BOQ8yHbUw8vJftI1nV0BUhLRqG4AsjuWWJZHDz8RIgHhZvysXprDYdzZ
X-Gm-Gg: AZFdTZcBVlx6zttorYY6hzLHtI7PIn4PaPn1dEjnJQ5zEJAo9DI9H8Q6OsZkYjjoF4I
	QLsrt2vvKUX9unyCfzEFLMOEI7NiFL+at7gpZBimiXMzQTETFXsRR/yy6z2MN8LjNV51i41OUyF
	7OOlh2jYxma6jpjWID0ET6ETt6MIbOyYkxMK5F8cVmKFkFjA3Pv3aFGYiih8MfFSTo+AZYAmoMR
	kJ7ORJjfu1i7diUylXLGXEHGi4SO/sFuk0u2ZljmHDrG7Dou7sfCFhFiG/SmdvldxE2l2sVUuOZ
	EvWwz/5/7IhCxhUNSmRHxNLvdcCeVIah72S9h7X37fQU8Hq8uvmS+jYgwhJKRfm/KulzSlV72hT
	Iaz96KqhAiyLgNDglCkTcCbngc2983GGozMzU9+uRHlVVoKZgJly74JtTLGIaYd6miP3CJGA8rJ
	BlDWULLZkUPwFD50G50jFlnj7a1beaRAPDcQo/JZ/rdVqZFb+zVz+xsL6v08bNPfaU5ddJG4pYq
	eXSf+ufpQnAvCC8YofcmmR64ip7zDSd3sfRlXED/ZkjLO/mNSANTv9DVXWOB5bYkA4hqLEFhPW8
	Av8oJT1Lp0+VGaJGZlP4a7ACPiCPF769N+o6BEs6hdsI
X-Received: by 2002:a05:701a:cc53:20b0:1b6:2426:d846 with SMTP id a92af1059eb24-1b62529ec1cmr289900c88.17.1797070401934;
        Sat, 12 Dec 2026 02:13:21 -0800 (PST)
Received: from evo.www.tendawifi.com ([103.98.7.208])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622146e01sm4803795c88.9.2026.12.12.02.13.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:13:21 -0800 (PST)
From: Archit More <architmore303@gmail.com>
To: Anitha Chrisanthus <anitha.chrisanthus@intel.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Archit More <architmore303@gmail.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/kmb: Use simple modeset suspend/resume
Date: Sat, 12 Dec 2026 15:41:43 +0530
Message-Id: <20261212101144.23499-1-architmore303@gmail.com>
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

Replace open-coded output polling and drm_atomic_helper_suspend()/
drm_atomic_helper_resume() handling in kmb_pm_suspend() and
kmb_pm_resume() with drm_mode_config_helper_suspend() and
drm_mode_config_helper_resume().

Drop the state field from struct kmb_drm_private as unused.

Signed-off-by: Archit More <architmore303@gmail.com>
---
Compile-tested only on x86_64 (W=1, CONFIG_DRM_KMB_DISPLAY=m,
CONFIG_PM_SLEEP=y); no hardware available.

 drivers/gpu/drm/kmb/kmb_drv.c | 21 +++------------------
 drivers/gpu/drm/kmb/kmb_drv.h |  1 -
 2 files changed, 3 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/drm/kmb/kmb_drv.c b/drivers/gpu/drm/kmb/kmb_drv.c
index fc8ab5124bd6..05707511197d 100644
--- a/drivers/gpu/drm/kmb/kmb_drv.c
+++ b/drivers/gpu/drm/kmb/kmb_drv.c
@@ -19,6 +19,7 @@
 #include <drm/drm_fbdev_dma.h>
 #include <drm/drm_gem_dma_helper.h>
 #include <drm/drm_gem_framebuffer_helper.h>
+#include <drm/drm_modeset_helper.h>
 #include <drm/drm_module.h>
 #include <drm/drm_print.h>
 #include <drm/drm_probe_helper.h>
@@ -590,31 +591,15 @@ MODULE_DEVICE_TABLE(of, kmb_of_match);
 static int __maybe_unused kmb_pm_suspend(struct device *dev)
 {
 	struct drm_device *drm = dev_get_drvdata(dev);
-	struct kmb_drm_private *kmb = to_kmb(drm);
-
-	drm_kms_helper_poll_disable(drm);
-
-	kmb->state = drm_atomic_helper_suspend(drm);
-	if (IS_ERR(kmb->state)) {
-		drm_kms_helper_poll_enable(drm);
-		return PTR_ERR(kmb->state);
-	}
 
-	return 0;
+	return drm_mode_config_helper_suspend(drm);
 }
 
 static int __maybe_unused kmb_pm_resume(struct device *dev)
 {
 	struct drm_device *drm = dev_get_drvdata(dev);
-	struct kmb_drm_private *kmb = drm ? to_kmb(drm) : NULL;
-
-	if (!kmb)
-		return 0;
 
-	drm_atomic_helper_resume(drm, kmb->state);
-	drm_kms_helper_poll_enable(drm);
-
-	return 0;
+	return drm_mode_config_helper_resume(drm);
 }
 
 static SIMPLE_DEV_PM_OPS(kmb_pm_ops, kmb_pm_suspend, kmb_pm_resume);
diff --git a/drivers/gpu/drm/kmb/kmb_drv.h b/drivers/gpu/drm/kmb/kmb_drv.h
index 52ec4c236982..1ef38e3734bc 100644
--- a/drivers/gpu/drm/kmb/kmb_drv.h
+++ b/drivers/gpu/drm/kmb/kmb_drv.h
@@ -52,7 +52,6 @@ struct kmb_drm_private {
 	struct kmb_clock		kmb_clk;
 	struct drm_crtc			crtc;
 	struct kmb_plane		*plane;
-	struct drm_atomic_commit		*state;
 	spinlock_t			irq_lock;
 	int				irq_lcd;
 	int				sys_clk_mhz;
-- 
2.34.1

