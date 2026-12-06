Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796544202;
	b=OqQNgzcOhzcKTyRa+o8Jie1VfoE3+XeUt25H44ilVSJFWdEHkPiY9T7zfH53RNplJgbt
	 yHCdsRCeb9migNLQiFT/ti4mJ0XHdsF5YhTPAmkJwxZKG5w02OhL1PHAVb4YGAO2wnN2S
	 bjQaqfHsElugb8wYk5BNV7DSVMiA0B2DEi9FgcICLuaHLk1dIsUGlV2AXEl8Ssm32Hkxy
	 qKI1pFKwj7cQY8WN5mNQRymyUfcLF+XIMl/T+f33QC5H1ED4rK8V4nZRS1sLgJJBET8cK
	 vWcQG9A6/hrwc7aKzkFzqoseLcyh5PNOKRsGdv4EiFa1rlyqazhDqnExO0KE39GiaFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796544202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZhJSsPUnju4fdH1lDmwLFWeHxhD+2uURmCMZnidfn0g=;
	b=GmiV5RelmqvJujA2/+O5/ZqsvUE2dZPDe7DZXKAiU5t6vCMgXJg9mjkXqaqvx0jwbA0n
	 +NK4I7QhvzXE5S73CX1tNNMN+sPBTJ5U8ZMqGaM0YikdUevf8629GrQwSj0cuw4IA8Xhh
	 ZzOVMzEsjVc0Bgmqcu6zsjkj9Q4rLBPKsSiUh9LBEusWLoM3mgXUA1KLBdxtq57/E7/aV
	 lk9PAH9KXzkjUae3H/UJkmP3KMqCFLhv5dZz65DMdbEBCOmS4GEjgtYUj64eO/mQyNfD1
	 f02l/A7bZBe3KWdVzIwakaX8jooEY0QhfK2z32MZwwxch3chAHOtb2v1mkao0cV0auA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SqLcx5HA;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21DE1606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 08:03:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21DE1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SqLcx5HA
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f041f88577so13905445ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 00:03:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796544201; x=1797149001; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZhJSsPUnju4fdH1lDmwLFWeHxhD+2uURmCMZnidfn0g=;
        b=SqLcx5HAsmsCl/Wuqqrzqyz9fwcQo7SANbMm6FZh5lEV8G26VeSprf3++z9RFW6IES
         zOBiKIahX9DFZHkmTLDmAPb8VsdxPNI9xWmE3/mzRGQKi9twKhB7lRy0SQ5ZuYGVbqTJ
         FmDJukjKmeY1O8hoKKQCd8ZPDBxX5UP1qB5UfwpxKgS2nisc0IVyCNfiJsXTMFH+C9e/
         R4ucWlJIjoINO1mr+kE7x5TLBSmXJDtPJ0ejZd00Q24Rdw7NWrxJMVOK0WCTxDwpvf4g
         jZWkvj3bTrs/05gH62PHfW0GBH0n3taTo6zVSPCmdnjzYBq/c7rnqcTekcG8BmtgR9cp
         EO2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796544201; x=1797149001;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZhJSsPUnju4fdH1lDmwLFWeHxhD+2uURmCMZnidfn0g=;
        b=OSuP4GP6Lzs7sD0dx2lVLkW9imfoKRqEiK6McW5riZx8A4afsLJyUAiXpM8JidlZXc
         6JTIRjZI1cwWYlPiu8j0+dLqoUnctdx9qC1pacZudQkOPFXsZhpg8HSSlbe43QO029lI
         CpSehTKVjy42ePmLjCK4dOpv+8wVTZ7eJXr8I8R7bayAhJHureo8GDEwXk1qgel7YRwr
         rxuc5DcU6uYSPRlLbh7mHUAYh697iYlmtg/QfyB1kPjuUjuKgu17G1B8Py4m08XkwNyF
         L79kn1cNYExA9HID6EOswZ/kbLmFjvSd6H5fcmjwdM93AsJ3QypO5Sqfe5babrzKS873
         w/zQ==
X-Forwarded-Encrypted: i=1; AL+hErG10yNcfCQPaFzW+vimUZSfeYxk1gKTKsJJ67g+HmILLZiUfIQibQqT0gmh1ZCFYVTjjVNI3hfIml7ay80=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0FPs0N3sL/WLvKqWlYW34dDru++YzSmRw/P6o/lQm0UkEBHyj
	jILDLo3ZB1ybqXdZAX4NVzVfqPZBeTCfhvl6YRVXyWhQCufULlwddpF3
X-Gm-Gg: AZFdTZfKxmzNUBz8F+2ENJvoVejayH/huY2WjhjkLJFRQbiWGKl6zAGldqz17rJ9imL
	1GKGx4azzu3OrkSelas2EGSj1HMOJYi2Q0hYqu+evJCaU9VYvOxSKa3T6/zjSGnzm/3YZEwW/LA
	O8PkYJmYChUifrQTfnMjQbQmrEjuX+zV5hFSLUb47748HO9oaIfqTnrZhsdh4TEo/MXMnLF1yDv
	yN/hkrX5mqwXRE2gs//51sL4l7IV9OH8WbrQVLVsE6SHKQgcsK2z5jvmjq5ypu/BdIN+wcpF45R
	4t8pOTGKT9Pro64dBkvIm5lhfMG4f+QrZpmPrQ5xfRHqoiTJuMYOQb3B4+HL3dmlHKUOEwjHdOz
	+Artywf96ouOzRDRlpIDjp+ShRcrK7CVGYghv20umj5E8VrE8E6DwPBkkn+ytdn3m6lBSHn/TGx
	ESAQ50sV8MrliA6DLnxOhSYq65vp54BYq1JErWMIJuEB02gjbqsYdyOLjj8MeBy73LDXn0+tV15
	AYm+7Z+zQbPLQqnyY+huG2nxFTNHoLqgrtYRXY0P4tUFSyfQQKDkfVoACRn7gYzeqwYtu6xzVB9
	2Il/fQ8adLM7CzliUE2/cy9lwkVKGO8bVYYVM+HGCdBDSmrjhC8Meg166tw3J6a3Zj1KDgoeDoP
	xp1lOAEFA3bPt+GUFd6vfJ4zWhqHWOmuuj5Q7BCaL
X-Received: by 2002:a17:90a:d607:b0:3b4:1220:36fa with SMTP id 98e67ed59e1d1-3b5e0567aa6mr6882337a91.5.1796544201448;
        Sun, 06 Dec 2026 00:03:21 -0800 (PST)
Received: from hostname.tail4fb79.ts.net ([2401:7400:c804:b668:a144:150d:733a:5ba2])
        by smtp.googlemail.com with ESMTPSA id d2e1a72fcca58-8e0c77eab9esm723684b3a.11.2026.12.06.00.03.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:03:20 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: dri-devel@lists.freedesktop.org
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 4/4] drm/ms91xx: Add Kconfig and Makefile integration
Date: Sun,  6 Dec 2026 16:02:26 +0800
Message-ID: <20261206080229.102629-5-hjf3108@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261206080229.102629-1-hjf3108@gmail.com>
References: <20261206080229.102629-1-hjf3108@gmail.com>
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

Expose the MS91xx USB display driver in the DRM build and register its maintainer.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 MAINTAINERS                     |  7 +++++++
 drivers/gpu/drm/Kconfig         |  1 +
 drivers/gpu/drm/Makefile        |  1 +
 drivers/gpu/drm/ms91xx/Kconfig  | 13 +++++++++++++
 drivers/gpu/drm/ms91xx/Makefile |  9 +++++++++
 5 files changed, 31 insertions(+)
 create mode 100644 drivers/gpu/drm/ms91xx/Kconfig
 create mode 100644 drivers/gpu/drm/ms91xx/Makefile

diff --git a/MAINTAINERS b/MAINTAINERS
index a3fa154e2718..8ee5e7dd4f2c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -16076,6 +16076,13 @@ F:	drivers/net/wireless/virtual/mac80211_hwsim*.[ch]
 F:	include/net/mac80211.h
 F:	net/mac80211/
 
+MACROSILICON MS91XX DRM DRIVER
+M:	Ho Jie Feng <hjf3108@gmail.com>
+L:	dri-devel@lists.freedesktop.org
+S:	Maintained
+T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
+F:	drivers/gpu/drm/ms91xx/
+
 MAILBOX API
 M:	Jassi Brar <jassisinghbrar@gmail.com>
 L:	linux-kernel@vger.kernel.org
diff --git a/drivers/gpu/drm/Kconfig b/drivers/gpu/drm/Kconfig
index 61111d50b1c6..93d73c7b90ce 100644
--- a/drivers/gpu/drm/Kconfig
+++ b/drivers/gpu/drm/Kconfig
@@ -330,6 +330,7 @@ source "drivers/gpu/drm/mcde/Kconfig"
 source "drivers/gpu/drm/mediatek/Kconfig"
 source "drivers/gpu/drm/meson/Kconfig"
 source "drivers/gpu/drm/mgag200/Kconfig"
+source "drivers/gpu/drm/ms91xx/Kconfig"
 source "drivers/gpu/drm/msm/Kconfig"
 source "drivers/gpu/drm/mxsfb/Kconfig"
 source "drivers/gpu/drm/nouveau/Kconfig"
diff --git a/drivers/gpu/drm/Makefile b/drivers/gpu/drm/Makefile
index 2c6bc093a923..cf83e3104d06 100644
--- a/drivers/gpu/drm/Makefile
+++ b/drivers/gpu/drm/Makefile
@@ -180,6 +180,7 @@ obj-$(CONFIG_DRM_I915)	+= i915/
 obj-$(CONFIG_DRM_XE)	+= xe/
 obj-$(CONFIG_DRM_KMB_DISPLAY)  += kmb/
 obj-$(CONFIG_DRM_MGAG200) += mgag200/
+obj-$(CONFIG_DRM_MS91XX) += ms91xx/
 obj-$(CONFIG_DRM_V3D)  += v3d/
 obj-$(CONFIG_DRM_VC4)  += vc4/
 obj-$(CONFIG_DRM_VMWGFX)+= vmwgfx/
diff --git a/drivers/gpu/drm/ms91xx/Kconfig b/drivers/gpu/drm/ms91xx/Kconfig
new file mode 100644
index 000000000000..526aaa2ee550
--- /dev/null
+++ b/drivers/gpu/drm/ms91xx/Kconfig
@@ -0,0 +1,13 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+config DRM_MS91XX
+	tristate "MacroSilicon MS912x/MS913x USB display adapters"
+	depends on DRM && USB && MMU
+	select DRM_CLIENT_SELECTION
+	select DRM_GEM_SHMEM_HELPER
+	select DRM_KMS_HELPER
+	help
+	  This is a KMS driver for MacroSilicon MS912x/MS913x USB display
+	  adapters with VGA or HDMI outputs.
+
+	  If M is selected the module will be called ms91xx.
diff --git a/drivers/gpu/drm/ms91xx/Makefile b/drivers/gpu/drm/ms91xx/Makefile
new file mode 100644
index 000000000000..98dac2602c13
--- /dev/null
+++ b/drivers/gpu/drm/ms91xx/Makefile
@@ -0,0 +1,9 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+ms91xx-y := \
+	ms91xx_registers.o \
+	ms91xx_connector.o \
+	ms91xx_transfer.o \
+	ms91xx_drv.o
+
+obj-$(CONFIG_DRM_MS91XX) := ms91xx.o
-- 
2.55.0

