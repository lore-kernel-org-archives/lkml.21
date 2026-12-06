Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796574085;
	b=yx9JNwjXqFLoGyoK6pJGzsxMkDbddpMo3vm5jKD6usDby58UDoGFsYXUFRjoP9QGM3XT
	 OstzOTIP7xZXRViK3uNz05mtTtSxfvde43fajUptP2Tr2mKiJo4g/f41Y5i8xyB5bwtCZ
	 Ezqqm5XQo/QNqksjKMjtN6QHKftNKUgVhujMOO8ehDdEpQbHkdrEa1ElC7O9lqCzZjgLl
	 YgwrBHbub0O/DRPGn6KxRw0ApkwD1xG0oaC/y8j+Yf42E1Rk0XZtK2K0JiXg8gAdW8BvG
	 WjToYv+XjSfuw0jSkU8i6YHmfSpuaD2QygNiK8dhjNfaw6jr71o5NYT4gyx0zc6npMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796574085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C2JnTbWK05oah6P6aY2N3UQpBbkaNNx36u/Wr7Ddw2Q=;
	b=NoLWVNCwi2FLa26/IWrNDWcIxRtg1SGjgLOJbY97Q1b044vVX/dbvlHipazCuijbc87P
	 QrU++F7VPtceX5b8axzEF0kjgqMQudXQjiRebjOaR8ScWFmh0qVDZCY+JAeY1DzOuycZB
	 ZgMzBYnb10iu2UUXWkEMh3gey0lomumue/Uv4jDiA2TdkiyczEIsawK6VqEp/EwXSZsI+
	 2soJSHd7/oIOltArF4RHeL43/NqyXrPRXOmLGWMMYYgdyY9Ufnr5+MUG8nEq2oJaxMd87
	 JXKAH5jBwywMbG0EtKsVX9TyPioZ5YyRx80XbIF7o803DxF+BD0Yj3EpoTFnX3yRAXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ViiVWe0t;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA6F0606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA6F0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ViiVWe0t
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1a2761c69fbso5916436c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:21:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796574084; x=1797178884; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C2JnTbWK05oah6P6aY2N3UQpBbkaNNx36u/Wr7Ddw2Q=;
        b=ViiVWe0tMFHFiVaGhG+S5+Cd48txqW+TvkYAZnwnIYj7y+wF31MBMeJcbf17qdEGZ6
         oIUfXwMeTwuMYUCioqQrxkd0jbMfIgEBU0ncqiwC/BLkFnSR2gWQIiRD6QwifpECUXC7
         IC8gNsfjeOlbmYpABIrHX0fWJBJu0aOQyPYva1BEvvY0k0NuFtegrupvxlSJSiHyNvE9
         aCprF6IZg3sNi4j1mVL96F9hEIiaWZTSWBqREwYheVzSLN/pfTuadGY63uQlnYN7SZey
         BFoTTYggOIp7sdqbuxOOqGlXM5F26bd++On7eyn0kcYhNqihOqK6/+Hv+m/pf0VgTdsF
         wH6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796574084; x=1797178884;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C2JnTbWK05oah6P6aY2N3UQpBbkaNNx36u/Wr7Ddw2Q=;
        b=aFiOxOnhEdUVSZgHFP8y+2ULj7WErU0g2n9KMLaCb/2lE8Tpyy/9fkQ4SOnc6QVCym
         itIxS6pS643A2xB3BMvyEpOFoxKgIcdz4dPxyf7G1opnkE8h7SH35VLC7jZ3Dv4Z58tF
         lWZteo5UVu/xDYbFP+uyXPghRt42EpeiNRy4ogTXKqWaS7LZfO8b8rsDzqjxXC0ZLzvH
         xRsybC3IQwSBAlRwHqiD5PAfa7cdzDuxieVSMA+dl0mcjsa10cmg8vryh0sy53NPV3Ge
         I9nXr0qXLw0uym7nlvsiSY6PZ6XGc36789n2ThEeXawPCY5bplFawq4MnVjUcIaQ7C+H
         Rw9A==
X-Forwarded-Encrypted: i=1; AL+hErEVp1Vxxj++NbkJZGc3uaARFf4EjemUCFCqehawcLjlBhj/PNnscj3/GV8YKvtPqvYR3UypIHqmw6ErnC4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ncw7TKdeQ+WYkHDbWaaKbZWEcivUJuh4aHxulJFnVeNoNNcpB
	GGXTz35gG+/JKCRo4hCW7Tbqzgew5O2DjgnMCZnBGOVijQfpM4i0dlaO
X-Gm-Gg: AZFdTZfa3LyRJ6BcljSOUZntN/n7aJZN/I5oLmK5CMwN4G/Z/7go+fmiUcmo6XxVsk3
	0qmU3o1XTw0RIccFJvHkyGZshdRpm8y01Yxqs+KQ5w8DCp9cbm/DnDar6jI2T2GL5U8CxVgfW7I
	vK5jiEzLEG5YvfnEZFrgPO/Xxl1XuQbZiRrZ3YHPVhmeYhJFVjQB4lAq6/DpZSCQxmiDWNX2B1m
	VB4WMXyKYTbZWRbTRvrZY9lz5lva4yF324PwY7Ku+nmen81etrPR+TDauwayDR+Xe+RURo8RWA5
	vvDfDoUXk25CVuJMOaNJ6ms5jnBpCwXGpOR6E3TsSnQ/hj9k19VvMI8Zw/oSOYq1jA0mUw81LSa
	txIxGK7nowaaS8HZr5K3K1K1TFVJfddHemzFTY20gxm8GELPwmysdk6gu6+VCqBVdA0hTUFfGdr
	mgVX/YNiFzno6Mi9p4DBVTPN7PsdwM4KocA731581n9SCYfFkswGgt6RNKyxaiNWgnS/EqsiUBR
	Sxw+E2D/GPKs082XsBQryEKOU9gPgR1DsUpXjNsMlwkoMd8jGwA8gMZnZY2yLnBpoJInGfZAEsE
	qvsPZ4/kXxyINAFYJjXUk1h3HgT0GORWQ87xdyaFY9NY7JHrBGqPpcjlfg4=
X-Received: by 2002:a05:701b:2095:10b0:1b2:6855:998a with SMTP id a92af1059eb24-1b5d710d668mr8609878c88.34.1796574083756;
        Sun, 06 Dec 2026 08:21:23 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d646217esm24288716c88.11.2026.12.06.08.21.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:21:23 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	nouveau@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	kunit-dev@googlegroups.com,
	linux-kernel@vger.kernel.org,
	Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH v3 1/2] drm/nouveau: add KUnit tests for dispnv50 head helpers
Date: Sun,  6 Dec 2026 13:21:09 -0300
Message-ID: <20261206162110.136454-2-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206162110.136454-1-muniquefeitoz4@gmail.com>
References: <20261206160217.108624-1-muniquefeitoz4@gmail.com>
 <20261206162110.136454-1-muniquefeitoz4@gmail.com>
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

Add CONFIG_DRM_NOUVEAU_KUNIT_TEST and initial KUnit test suite for
dispnv50 head mode and view calculations (nv50_head_atomic_check_mode()
and nv50_head_atomic_check_view()).

Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/gpu/drm/nouveau/Kbuild                |   1 +
 drivers/gpu/drm/nouveau/Kconfig               |  10 +
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   7 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |  10 +
 drivers/gpu/drm/nouveau/tests/Makefile        |   8 +
 .../gpu/drm/nouveau/tests/nv50_head_test.c    | 260 ++++++++++++++++++
 6 files changed, 294 insertions(+), 2 deletions(-)
 create mode 100644 drivers/gpu/drm/nouveau/tests/Makefile
 create mode 100644 drivers/gpu/drm/nouveau/tests/nv50_head_test.c

diff --git a/drivers/gpu/drm/nouveau/Kbuild b/drivers/gpu/drm/nouveau/Kbuild
index 385d24530d1e60..cee8616bdad649 100644
--- a/drivers/gpu/drm/nouveau/Kbuild
+++ b/drivers/gpu/drm/nouveau/Kbuild
@@ -72,3 +72,4 @@ nouveau-y += nvc0_fence.o
 nouveau-y += gv100_fence.o
 
 obj-$(CONFIG_DRM_NOUVEAU) += nouveau.o
+obj-$(CONFIG_DRM_NOUVEAU_KUNIT_TEST) += tests/
diff --git a/drivers/gpu/drm/nouveau/Kconfig b/drivers/gpu/drm/nouveau/Kconfig
index 3b5757aed9c842..7bf606213a633b 100644
--- a/drivers/gpu/drm/nouveau/Kconfig
+++ b/drivers/gpu/drm/nouveau/Kconfig
@@ -120,3 +120,13 @@ config DRM_NOUVEAU_SIL164
 	help
 	  Support for sil164 and similar single-link (or dual-link
 	  when used in pairs) TMDS transmitters.
+
+config DRM_NOUVEAU_KUNIT_TEST
+	tristate "KUnit tests for Nouveau" if !KUNIT_ALL_TESTS
+	depends on DRM_NOUVEAU && KUNIT
+	default KUNIT_ALL_TESTS
+	help
+	  This builds KUnit unit tests for the Nouveau DRM driver, covering
+	  dispnv50 head mode and view calculations without requiring physical
+	  NVIDIA GPU hardware. This option is not useful for distributions
+	  or general kernels, only for kernel developers working on Nouveau.
diff --git a/drivers/gpu/drm/nouveau/dispnv50/head.c b/drivers/gpu/drm/nouveau/dispnv50/head.c
index 6a3a93de0cbfe7..a297a59953a9bd 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/head.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/head.c
@@ -33,6 +33,7 @@
 #include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_edid.h>
+#include <kunit/visibility.h>
 #include <drm/drm_vblank.h>
 #include "nouveau_connector.h"
 
@@ -123,7 +124,7 @@ nv50_head_atomic_check_dither(struct nv50_head_atom *armh,
 	asyh->set.dither = true;
 }
 
-static void
+VISIBLE_IF_KUNIT void
 nv50_head_atomic_check_view(struct nv50_head_atom *armh,
 			    struct nv50_head_atom *asyh,
 			    struct nouveau_conn_atom *asyc)
@@ -220,6 +221,7 @@ nv50_head_atomic_check_view(struct nv50_head_atom *armh,
 
 	asyh->set.view = true;
 }
+EXPORT_SYMBOL_IF_KUNIT(nv50_head_atomic_check_view);
 
 static int
 nv50_head_atomic_check_lut(struct nv50_head *head,
@@ -279,7 +281,7 @@ nv50_head_atomic_check_lut(struct nv50_head *head,
 	return 0;
 }
 
-static void
+VISIBLE_IF_KUNIT void
 nv50_head_atomic_check_mode(struct nv50_head *head, struct nv50_head_atom *asyh)
 {
 	struct drm_display_mode *mode = &asyh->state.adjusted_mode;
@@ -328,6 +330,7 @@ nv50_head_atomic_check_mode(struct nv50_head *head, struct nv50_head_atom *asyh)
 	asyh->set.or = head->func->or != NULL;
 	asyh->set.mode = true;
 }
+EXPORT_SYMBOL_IF_KUNIT(nv50_head_atomic_check_mode);
 
 static int
 nv50_head_atomic_check(struct drm_crtc *crtc, struct drm_atomic_commit *state)
diff --git a/drivers/gpu/drm/nouveau/dispnv50/head.h b/drivers/gpu/drm/nouveau/dispnv50/head.h
index 8bd2fcb1eff5eb..dbfc8aa9f87dc4 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/head.h
+++ b/drivers/gpu/drm/nouveau/dispnv50/head.h
@@ -27,6 +27,16 @@ void nv50_head_flush_set_wndw(struct nv50_head *head, struct nv50_head_atom *asy
 void nv50_head_flush_clr(struct nv50_head *head,
 			 struct nv50_head_atom *asyh, bool flush);
 
+#if IS_ENABLED(CONFIG_KUNIT)
+struct nouveau_conn_atom;
+
+void nv50_head_atomic_check_view(struct nv50_head_atom *armh,
+				 struct nv50_head_atom *asyh,
+				 struct nouveau_conn_atom *asyc);
+void nv50_head_atomic_check_mode(struct nv50_head *head,
+				 struct nv50_head_atom *asyh);
+#endif
+
 struct nv50_head_func {
 	int (*view)(struct nv50_head *, struct nv50_head_atom *);
 	int (*mode)(struct nv50_head *, struct nv50_head_atom *);
diff --git a/drivers/gpu/drm/nouveau/tests/Makefile b/drivers/gpu/drm/nouveau/tests/Makefile
new file mode 100644
index 00000000000000..a22e8e3a0df12f
--- /dev/null
+++ b/drivers/gpu/drm/nouveau/tests/Makefile
@@ -0,0 +1,8 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+ccflags-y += -I $(src)/../include
+ccflags-y += -I $(src)/../include/nvkm
+ccflags-y += -I $(src)/../nvkm
+ccflags-y += -I $(src)/..
+
+obj-$(CONFIG_DRM_NOUVEAU_KUNIT_TEST) += nv50_head_test.o
diff --git a/drivers/gpu/drm/nouveau/tests/nv50_head_test.c b/drivers/gpu/drm/nouveau/tests/nv50_head_test.c
new file mode 100644
index 00000000000000..a54a2cebfed3a6
--- /dev/null
+++ b/drivers/gpu/drm/nouveau/tests/nv50_head_test.c
@@ -0,0 +1,260 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <kunit/test.h>
+
+#include <drm/drm_connector.h>
+#include <drm/drm_modes.h>
+
+#include "../dispnv50/head.h"
+#include "../nouveau_connector.h"
+
+MODULE_IMPORT_NS("EXPORTED_FOR_KUNIT_TESTING");
+
+static const struct nv50_head_func test_head_func_with_or = {
+	.or = (void *)0x1,
+};
+
+static struct drm_display_mode make_1080p_mode(void)
+{
+	return (struct drm_display_mode) {
+		.clock = 148500,
+		.hdisplay = 1920,
+		.hsync_start = 2008,
+		.hsync_end = 2052,
+		.htotal = 2200,
+		.vdisplay = 1080,
+		.vsync_start = 1084,
+		.vsync_end = 1089,
+		.vtotal = 1125,
+		.flags = DRM_MODE_FLAG_PHSYNC | DRM_MODE_FLAG_PVSYNC,
+	};
+}
+
+static void nv50_head_test_mode_progressive(struct kunit *test)
+{
+	struct nv50_head *head;
+	struct nv50_head_atom *asyh;
+
+	head = kunit_kzalloc(test, sizeof(*head), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, head);
+	asyh = kunit_kzalloc(test, sizeof(*asyh), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, asyh);
+
+	head->func = &test_head_func_with_or;
+	asyh->state.adjusted_mode = make_1080p_mode();
+
+	nv50_head_atomic_check_mode(head, asyh);
+
+	KUNIT_EXPECT_EQ(test, asyh->mode.h.active, 2200);
+	KUNIT_EXPECT_EQ(test, asyh->mode.h.synce, 2052 - 2008 - 1);
+	KUNIT_EXPECT_EQ(test, asyh->mode.h.blanke, 2200 - 2008 - 1);
+	KUNIT_EXPECT_EQ(test, asyh->mode.h.blanks, (2200 - 2008 - 1) + 1920);
+
+	KUNIT_EXPECT_EQ(test, asyh->mode.v.active, 1125);
+	KUNIT_EXPECT_EQ(test, asyh->mode.v.synce, 1089 - 1084 - 1);
+	KUNIT_EXPECT_EQ(test, asyh->mode.v.blanke, 1125 - 1084 - 1);
+	KUNIT_EXPECT_EQ(test, asyh->mode.v.blanks, (1125 - 1084 - 1) + 1080);
+	KUNIT_EXPECT_EQ(test, asyh->mode.v.blank2e, 0);
+	KUNIT_EXPECT_EQ(test, asyh->mode.v.blank2s, 1);
+
+	KUNIT_EXPECT_FALSE(test, asyh->mode.interlace);
+	KUNIT_EXPECT_EQ(test, asyh->mode.clock, 148500);
+	KUNIT_EXPECT_FALSE(test, asyh->or.nhsync);
+	KUNIT_EXPECT_FALSE(test, asyh->or.nvsync);
+	KUNIT_EXPECT_TRUE(test, asyh->set.or);
+	KUNIT_EXPECT_TRUE(test, asyh->set.mode);
+}
+
+static void nv50_head_test_mode_interlaced_neg_sync(struct kunit *test)
+{
+	struct nv50_head *head;
+	struct nv50_head_atom *asyh;
+	struct drm_display_mode mode = make_1080p_mode();
+
+	head = kunit_kzalloc(test, sizeof(*head), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, head);
+	asyh = kunit_kzalloc(test, sizeof(*asyh), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, asyh);
+
+	head->func = &test_head_func_with_or;
+	mode.flags = DRM_MODE_FLAG_INTERLACE |
+		     DRM_MODE_FLAG_NHSYNC |
+		     DRM_MODE_FLAG_NVSYNC;
+	asyh->state.adjusted_mode = mode;
+
+	nv50_head_atomic_check_mode(head, asyh);
+
+	KUNIT_EXPECT_TRUE(test, asyh->mode.interlace);
+	/* CRTC_INTERLACE_HALVE_V halves vertical timings before doubling */
+	KUNIT_EXPECT_EQ(test, asyh->mode.v.blank2e,
+			(1125 / 2) + ((1125 / 2) - (1084 / 2) - 1));
+	KUNIT_EXPECT_EQ(test, asyh->mode.v.blank2s,
+			asyh->mode.v.blank2e + (1080 / 2));
+	KUNIT_EXPECT_EQ(test, asyh->mode.v.active, ((1125 / 2) * 2) + 1);
+	KUNIT_EXPECT_TRUE(test, asyh->or.nhsync);
+	KUNIT_EXPECT_TRUE(test, asyh->or.nvsync);
+}
+
+static void alloc_view_fixtures(struct kunit *test,
+				struct drm_connector **conn,
+				struct nv50_head_atom **armh,
+				struct nv50_head_atom **asyh,
+				struct nouveau_conn_atom **asyc)
+{
+	*conn = kunit_kzalloc(test, sizeof(**conn), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, *conn);
+	*armh = kunit_kzalloc(test, sizeof(**armh), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, *armh);
+	*asyh = kunit_kzalloc(test, sizeof(**asyh), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, *asyh);
+	*asyc = kunit_kzalloc(test, sizeof(**asyc), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, *asyc);
+	(*asyc)->state.connector = *conn;
+}
+
+static void nv50_head_test_view_scale_none(struct kunit *test)
+{
+	struct drm_connector *conn;
+	struct nv50_head_atom *armh, *asyh;
+	struct nouveau_conn_atom *asyc;
+
+	alloc_view_fixtures(test, &conn, &armh, &asyh, &asyc);
+	asyc->scaler.mode = DRM_MODE_SCALE_NONE;
+	asyc->scaler.full = false;
+
+	asyh->state.mode = (struct drm_display_mode) {
+		.hdisplay = 1280,
+		.vdisplay = 720,
+		.vtotal = 750,
+	};
+	asyh->state.adjusted_mode = make_1080p_mode();
+
+	nv50_head_atomic_check_view(armh, asyh, asyc);
+
+	KUNIT_EXPECT_EQ(test, asyh->view.iW, 1280);
+	KUNIT_EXPECT_EQ(test, asyh->view.iH, 720);
+	KUNIT_EXPECT_EQ(test, asyh->view.oW, 1280);
+	KUNIT_EXPECT_EQ(test, asyh->view.oH, 720);
+	KUNIT_EXPECT_TRUE(test, asyh->set.view);
+}
+
+static void nv50_head_test_view_scale_center(struct kunit *test)
+{
+	struct drm_connector *conn;
+	struct nv50_head_atom *armh, *asyh;
+	struct nouveau_conn_atom *asyc;
+
+	alloc_view_fixtures(test, &conn, &armh, &asyh, &asyc);
+	asyc->scaler.mode = DRM_MODE_SCALE_CENTER;
+
+	/* Smaller input than output: centered 1:1 */
+	asyh->state.mode = (struct drm_display_mode) {
+		.hdisplay = 800,
+		.vdisplay = 600,
+		.vtotal = 628,
+	};
+	asyh->state.adjusted_mode = make_1080p_mode();
+
+	nv50_head_atomic_check_view(armh, asyh, asyc);
+
+	KUNIT_EXPECT_EQ(test, asyh->view.iW, 800);
+	KUNIT_EXPECT_EQ(test, asyh->view.iH, 600);
+	KUNIT_EXPECT_EQ(test, asyh->view.oW, 800);
+	KUNIT_EXPECT_EQ(test, asyh->view.oH, 600);
+
+	/* Larger input than output: clamped to output dimensions */
+	asyh->state.mode = (struct drm_display_mode) {
+		.hdisplay = 2560,
+		.vdisplay = 1440,
+		.vtotal = 1481,
+	};
+
+	nv50_head_atomic_check_view(armh, asyh, asyc);
+
+	KUNIT_EXPECT_EQ(test, asyh->view.oW, 1920);
+	KUNIT_EXPECT_EQ(test, asyh->view.oH, 1080);
+}
+
+static void nv50_head_test_view_scale_aspect(struct kunit *test)
+{
+	struct drm_connector *conn;
+	struct nv50_head_atom *armh, *asyh;
+	struct nouveau_conn_atom *asyc;
+
+	alloc_view_fixtures(test, &conn, &armh, &asyh, &asyc);
+	asyc->scaler.mode = DRM_MODE_SCALE_ASPECT;
+
+	/* 4:3 input on 16:9 output -> letterbox left/right (1440x1080) */
+	asyh->state.mode = (struct drm_display_mode) {
+		.hdisplay = 800,
+		.vdisplay = 600,
+		.vtotal = 628,
+	};
+	asyh->state.adjusted_mode = make_1080p_mode();
+
+	nv50_head_atomic_check_view(armh, asyh, asyc);
+
+	KUNIT_EXPECT_EQ(test, asyh->view.oW, 1440);
+	KUNIT_EXPECT_EQ(test, asyh->view.oH, 1080);
+
+	/* 16:9 input on 4:3 output -> letterbox top/bottom (1024x576) */
+	asyh->state.mode = make_1080p_mode();
+	asyh->state.adjusted_mode = (struct drm_display_mode) {
+		.hdisplay = 1024,
+		.vdisplay = 768,
+		.vtotal = 806,
+	};
+
+	nv50_head_atomic_check_view(armh, asyh, asyc);
+
+	KUNIT_EXPECT_EQ(test, asyh->view.oW, 1024);
+	KUNIT_EXPECT_EQ(test, asyh->view.oH, 576);
+}
+
+static void nv50_head_test_view_underscan_and_3d(struct kunit *test)
+{
+	struct drm_connector *conn;
+	struct nv50_head_atom *armh, *asyh;
+	struct nouveau_conn_atom *asyc;
+
+	alloc_view_fixtures(test, &conn, &armh, &asyh, &asyc);
+	asyc->scaler.mode = DRM_MODE_SCALE_FULLSCREEN;
+	asyc->scaler.underscan.mode = UNDERSCAN_ON;
+	asyc->scaler.underscan.hborder = 40;
+	asyc->scaler.underscan.vborder = 20;
+
+	asyh->state.mode = (struct drm_display_mode) {
+		.hdisplay = 1920,
+		.vdisplay = 1080,
+		.vtotal = 1125,
+		.flags = DRM_MODE_FLAG_3D_FRAME_PACKING,
+	};
+	asyh->state.adjusted_mode = make_1080p_mode();
+
+	nv50_head_atomic_check_view(armh, asyh, asyc);
+
+	KUNIT_EXPECT_EQ(test, asyh->view.iW, 1920);
+	KUNIT_EXPECT_EQ(test, asyh->view.iH, 1080 + 1125);
+	KUNIT_EXPECT_EQ(test, asyh->view.oW, 1920 - 80);
+	KUNIT_EXPECT_EQ(test, asyh->view.oH, 1080 - 40);
+}
+
+static struct kunit_case nv50_head_test_cases[] = {
+	KUNIT_CASE(nv50_head_test_mode_progressive),
+	KUNIT_CASE(nv50_head_test_mode_interlaced_neg_sync),
+	KUNIT_CASE(nv50_head_test_view_scale_none),
+	KUNIT_CASE(nv50_head_test_view_scale_center),
+	KUNIT_CASE(nv50_head_test_view_scale_aspect),
+	KUNIT_CASE(nv50_head_test_view_underscan_and_3d),
+	{ }
+};
+
+static struct kunit_suite nv50_head_test_suite = {
+	.name = "nouveau-nv50-head",
+	.test_cases = nv50_head_test_cases,
+};
+
+kunit_test_suite(nv50_head_test_suite);
+
+MODULE_DESCRIPTION("KUnit tests for Nouveau dispnv50 head helpers");
+MODULE_LICENSE("GPL");
-- 
2.56.1

