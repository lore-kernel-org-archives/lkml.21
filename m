Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796544674;
	b=vfJfizerBKBlbA5vbJzmWgImZ29QcblHKyA0JjMZYXM3remg3OOUBx5Y+8Ka7op3BLw4
	 tYNj980wRH63i8SWrq47+i3FSOvyqOXeceS44dRbFPf4hhSSnIjNyq4QJfpMlQ90OHVDt
	 GSEmRFGug+woA2N8FDNwTiBzJTYmU1iUR2XLRBWvCgWPjSR7zIFk6ouuZH4WV7CfBPR78
	 HdF32JbYYrDv9+keC1WeU+7ZooU/mU3+8zhog/qp6YrIrGjdiJsWwmzAp5xHTWW4LQNad
	 S2UbbvXAgmbj2r6GAxeq6qveIEVA+XXpuo9BA9F710m0RrUlmHGZOPRnqUmxjQB4GvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796544674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZhJSsPUnju4fdH1lDmwLFWeHxhD+2uURmCMZnidfn0g=;
	b=lJBI+0buhObxSuGuBJFUdvUjm78KVVbsqcv5FVy6JwAyTHZ+jXBuAQrS2aqpSSEa4fOy
	 OxKhQllp20NlUBkemPwWJ9YpVmR1/AXQ3ve6da15nX7IRofsf/Mqt99RDRpyPxqXCXgOB
	 hPUR0I/1bkno4SJBQ/1FhAFe0yCz3Af/iWh0d5NaYKEJtSMPUtYU6RNBxqK6ePdBTwQFG
	 EzDMJdvzUBE7/217CVnYq/vCfnilJuYBFjFhYFzzHl+o8jaV7L2IZH+GmEjhyqm9YvH9y
	 7BQVXX6ndCOLiq+Lur1lXfdC8h1ndTtgy3B4sKjGbKUPXO9+JM7JREHp1HwPOth6JmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DWkmS5cW;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B87606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 08:11:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51B87606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DWkmS5cW
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b9c51097e2so902403b3a.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 00:11:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796544673; x=1797149473; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZhJSsPUnju4fdH1lDmwLFWeHxhD+2uURmCMZnidfn0g=;
        b=DWkmS5cWAjbz8HTdWs/5eSbqXJ8Y/4PnpN5bvgRQ1kdLWxfYSSLSoa615O0JmBl1Ra
         i3/vxLaNx8PQWLKVd9MdUKw+hcr5DxDK1tCFc8X43K8OVUxfJTSt7fCsxPbMu54uPE3j
         BnbJCVlHGsuQkX5Ucmt899TKQyKFjMv97fU+mB94EFGKcdg9VBSujQgr+vInDHr5rdux
         LgmzFEnTCM6VxqE/qqbvhvDzQTc8k73n1oAAcBUHfm8ZFKgG2YD4eMflIli0n3leEQTx
         zHJ+pLlOIg/orUhb57ibrXOlRHNj4a10L8GHlDwL0dBVtEXUM3+kpV4SOuHbWlHZGHds
         UH8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796544673; x=1797149473;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZhJSsPUnju4fdH1lDmwLFWeHxhD+2uURmCMZnidfn0g=;
        b=nGcozwpYha4n/AAcn+MVgqIhsAm3oRt9kAw9p7+TEZa2+PS4hGu27zLSfeD2G+ccmA
         2gPshZ97wVdtQ0g8bCDCtGf7rz2W23cz3zi0L3cugl1C+Q6INLKqHEENxnfb1n6wNutK
         5Aj7XLAADMrrz7kv8krTwYGiHCtnrjrOxkxOU+NukJrPKsQymHoBsn49h4EfNcRfIkcD
         AjaWJw9MRFX3TdZ1883/aN/0MsMrc+B9KviuKk2MxH8oO05RRJ+ttgASAOTDDRDINSQW
         xsWX4AVBrWIiVvCGlcd55Fg8inP0IJuYbtREbEkw/bBlJnb0CYSNVUKi1OtQdBm6XzdM
         Cb8A==
X-Forwarded-Encrypted: i=1; AL+hErEJBPgbP0nJlHClaoXeobyzZpi8XGwguAyHBQUmuxIL7+mx36gdLo+pQXhxzlL986dE2cZtM3mvVYnSOy8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYWonr8eRe4G4fKaa8e0F9ckKd5vnEMHqPlKKCBuhn8nUM2pHV
	OBnBPz80MrZnByBh/22GipQkhuj4ayOL1ty6Zu2tcO6uEGaL+PcgwLUd
X-Gm-Gg: AZFdTZcGa32V+3OH9hbgeaLPOvLRRhOa4XuOs74ixgBO4NIJaY4FT9/fyFZYc1s9UmL
	JOUqmXIO8Ga5GvVQbFIFYxdfn4EDhwTfVqWM0iha6FJPSqvQKGlhyDyT6ifFy/NktV+7ZeceFcx
	HVk4fp3jYrhue8qP6VQyobfd8+6mk8iORluY/2ot9SKhHOk0bZsMdsLdvHxoPQbHHG29+DWwMA4
	U5H0h4ErzkTDfsxzc3AvB/BYvYVGQdnIedampd4eEEXCXVRkfF2JWZJWCtREEQr9ZXHvFiAhcCf
	YctQlBm5nF2HQf3+6ckwMbBcXZDt/qgK5dIErtrrCxO3mHcqCw7rDZQRI2lkpALU7fxkmTN5s+u
	iLBGZxqVXESqNxNgKxUP3CIF5mwUIvCWAXET/ALMZR06yje8kW/qoR0LLqHCACVWJPd1svrH3Tu
	BUhSXrrBmfukvecE3KsGLMFTSfT8B+GzwIQ+fOIGxfCMSMcqsRivFBiIyHrq8Bz7K+Vm3hI9rG+
	HCNbkIyqoQnIuAmnjktF/eT01e37PR8809DPkhY88aKTDofyNRWqNTdASg2qisBys8aT0v5za0o
	+qFfiZiS+1onl4QWRpAG3pFXLqgmVOE6W0wyBFQbK7sYQAgxPGSo1OkXlNAygd6LeLAscZWxYS1
	4+dww1hD/0dc7tRfBWo4t8QQcJ3STlzhR0voRFKW4
X-Received: by 2002:a17:90b:164f:b0:3b0:ac2c:1619 with SMTP id 98e67ed59e1d1-3b5e067af39mr6504443a91.39.1796544673384;
        Sun, 06 Dec 2026 00:11:13 -0800 (PST)
Received: from hostname.tail4fb79.ts.net ([2401:7400:c804:b668:a144:150d:733a:5ba2])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d78d88sm17613202a91.13.2026.12.06.00.11.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:11:12 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: dri-devel@lists.freedesktop.org
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 4/4] drm/ms91xx: Add Kconfig and Makefile integration
Date: Sun,  6 Dec 2026 16:10:14 +0800
Message-ID: <20261206081017.109737-5-hjf3108@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261206081017.109737-1-hjf3108@gmail.com>
References: <20261206081017.109737-1-hjf3108@gmail.com>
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

