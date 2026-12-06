Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575344;
	b=n07i6IuM68khjjdzsJKv108mXDXDXfAOskG7enyPs+GIVwBRr1V4G77h1SC5bzEPtXgS
	 VaiWAEQOCWFJuNKqr/gz8RWTrxoKwR7mfrUyvcD7JU91W1tg0/j4X33MSOqSci/Xkhs1e
	 B3BJYrDy5EhExj+zhPCQSBiT2wLg/jcqIEuC5JSpbVhm5tqtRik9PnqkxYq79ogCGr2t6
	 RpfjXE59nsSiuuKQrGtImcwoAf12RZqs3H1Ia/MIbhMQ/3EityYJcPb88+SJeGmfXKlwx
	 c8lJC6TFruy8FkprkD59aPG9cZiai9394AQgro9xpSz8FzGaLozcD6xicChdaVTP2Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g+Yp1Dat0ivvr9gIZ6m4KRSwxq5F71qOHCY+9gEK4o8=;
	b=D1Dp71T1+tvyn4u+EAXOfAIkcgI7P4BVw7MWbZfsG6P+vghbkQWy9DuBSXHM2pZPKf+P
	 ugJulz5Tb0Nf2vx5ircOD6Kn8htTjYJ2xWPN0poPUz9g9owHSGNyeGJlwfkff4RO6cZ0i
	 BCHpEdOkJUYSiaiRYVS+PRjSXnA1AXZM3Wa7A55o8jpsCN6QaW/1p2+DnieDmuQ3Ho5+x
	 cje6whZeZpDSJtETbEceZvERn2VL17BYEXIFoULF4VPzsidB6HfbJqcnUvztZSx/1jv24
	 bNwtR4qaanY6xJY1N3NFJns2U3Culekey2BhDdE5BF/wBFh2ISYzAn6eeAJYl6cPxuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X8e8MbzP;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2B9E606A333
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:42:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2B9E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X8e8MbzP
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386ab9ab619so4148944eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:42:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575343; x=1797180143; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g+Yp1Dat0ivvr9gIZ6m4KRSwxq5F71qOHCY+9gEK4o8=;
        b=X8e8MbzP4sXA/N2WtSBkgnq9ENeWmx2RsDBpJkpveCH1q60abdyJnoCf1MCSIyD3QM
         Egj5jI3Aah+CCFTKnxxwqWd2gTb3HGvTksDC6F6n0Xy8UBAw7fBfXQRlgxNFKvvef0A5
         sU+aPMc4zVS8EZP5HWL5/eiwuzllytUrZRfXtlPMk+g6HP2doRsnQTsWEejG5vfi/Ix/
         MOUpvdDOghJ+KqlH7F5vsfBBNzSWbUVu1PftzjXG8ZAFep7MfuTFDtvKNlxaFwfTgfV4
         q8WR7THYLHzpxK9sAYEDExeoijAU1O+RVO2d0CZzuB4+bFgq3C7poPc+n0Kx5UDgt2G5
         Sreg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575343; x=1797180143;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g+Yp1Dat0ivvr9gIZ6m4KRSwxq5F71qOHCY+9gEK4o8=;
        b=ssNY5V3YK5B4FMnY4PjlsAAvumokLKdXch7vGnQ0sPZJHgkiBZmUwbqibBH6A1eA41
         F0bVnzYliUEbVOtVOwnqDI3XiqOwFoOKyMKZKlBtayE2zC3C64T4Pv115c92Qk04HR/h
         qnX1ADtR5SSOnPuJa2zDpBf3o4JiSfJuKCED8CQXbt+RM04LBq5o9KKxy2obuGZosjcq
         mOTMjF5bKUtbpHu8Sh/AWsfSUprrC1FyQuVM1Na0l4j7YKOq2uHQgI4JPmXoIPbuxlMw
         1HKbm1D9SXZBE8jbaDAVxXrlHSiuntvHVxbCcuFkXdAw0eD5S00c7GKjBJ2ggAOo6T33
         OjcQ==
X-Forwarded-Encrypted: i=1; AL+hErGkD2KFFnJTmeiqcX7JDqfJXOzyLEqot6+rlNRJv1/bPSA3pUFas4H0olnERUd887GVniEfb7bQC6VsZI0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/yVxcNVZh3GlI1hp8hfnwUaNflnG2lUrI/l6Ad/G46igWCo1Nx
	Sh//GGPAruRN3t3s4YzkMan9Hu5hUMHYRRXa9O/BSmpxclb1Knq3cUQx
X-Gm-Gg: AZFdTZeJADIY/XFyaLIj6IO79ENs3aCdZLAP4OutAyVVr+rUWNcOzuNcUy7FrJX0S4Q
	Xyj0imGbzn0/gMiNvdQXdC+ICHnMwM0Rugc4qDiRJ5V2o9rSZok1zXh3Peyj8XEBsgsnREWYQX1
	uBuMPVOXZOo64kfpEa1E9+xOM8D/JHGsPvHV/82PbTtmTcejGfDnD9l+tsxBaX5We01hACKwlL5
	7IvoWL2QKvPhX7USawvh+HPGGZBvCFcgLa/F4aNgrC0MM6R7FNaHeH8pmplX9GatYEx7BpHqnmK
	UOlzze8m6nscbKxVrzDPZKEaTzqH48jyEk34s2SHX65DBm2aEjryKn/jHIc6+TbwqWJGvGQHpVI
	LUC00cV8oKPAcap1QpucVM6wdKUbbbKInBBbvhw+hBkYxYx9lS17WJ/pYyckqdnh01NI5RhAF9W
	gAAv25hyAYQ+7Py17b53x75n/AaZlP8vT5hLMTtRrMTLTPp20V2idoG/pS7OsFPdrosiSBReDbx
	vM+1oPpjHDkzXB1Dfb/m/gZ7CvIyeZV2Xdv9PdamgQnQZnBRBOzbZFXZhCh2MCQX7i6ANAmaexu
	SjlQSrgK9VCEjTzhoJ5MN0YOXM3HWRg2Lk+B6A==
X-Received: by 2002:a05:7301:da85:b0:387:3248:15d4 with SMTP id 5a478bee46e88-38751fc3beamr8796907eec.4.1796575342404;
        Sun, 06 Dec 2026 08:42:22 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387522491dasm34069654eec.28.2026.12.06.08.42.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:42:22 -0800 (PST)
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
Subject: [PATCH v4 1/2] drm/nouveau: add KUnit tests for dispnv50 head helpers
Date: Sun,  6 Dec 2026 13:42:04 -0300
Message-ID: <20261206164205.172896-2-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206164205.172896-1-muniquefeitoz4@gmail.com>
References: <20261206162110.136454-1-muniquefeitoz4@gmail.com>
 <20261206164205.172896-1-muniquefeitoz4@gmail.com>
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
index 00000000000000..2b952d20cd565c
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
+	.name = "nouveau_nv50_head",
+	.test_cases = nv50_head_test_cases,
+};
+
+kunit_test_suite(nv50_head_test_suite);
+
+MODULE_DESCRIPTION("KUnit tests for Nouveau dispnv50 head helpers");
+MODULE_LICENSE("GPL");
-- 
2.56.1

