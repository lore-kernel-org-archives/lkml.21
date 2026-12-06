Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796574095;
	b=lF/ICWoJnYB0Z/QOyr43xg3itPEsJ64srXl6mgzNhsI5sT8jQszFpx8lIUs0r3k3ArQ9
	 haWGkQTtRQA5ULD9hTeGq2DnOVtM/1OsVJXqy1NkTi6odFIsEy5Fttr72mmAmp74oH5cf
	 663WDVKaPJgfRB6ECsZOGgBmGE60qSv2c7ZKzGmJ7FpblJQIUG2f8KzfnKh2Zh3u0Pwmd
	 657nYhkfIxUKr14Y6BGWls/f4OXoLuG2rIXUfKZA9YNt3UCU8Tfl1vCm+cK25EfeWLG5L
	 bHT2Mb6ilNcYr4WzvdGHD3WBp0UrquKtRnLUUid5Jrpq4sbRIQHJ/FIU4gZvBhlMbcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796574095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s+O8lveHH6kRhLB8JBa+GsBVAeEGTbunF400IompEw8=;
	b=5ILNVF9dlTo9bPWiSadAQSR3qy5+6u+yhmoAk6yfkTYwCUeJd+XZP0T4LaU1oG+YdF5J
	 EVaakWptU7569SHAdYm8Ob9BPvBcO1c+yNbaeVT31UdGVHYbKBE2YobaRl8y/hL3cXCPd
	 M7xr7JgZMhS1SJSPjhFNWSp+b8iIiQ4wznV3QyYyJGwVL3BpbmSpwYBILgFTtteghMSRK
	 LGvwUSic0csSS18DayOAW80VScAHIqZ3N9oqh/TmRuqBWCfAm9OnWdIlPLxyQIVnQn1/0
	 rfgKCcFuuG6vjd/SJz7oESMIMZb4n0RgLo5N9dYng1Jcb9BuPD3bX/M/o1mQjv2MjIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UDvrw4as;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B5B606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4B5B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UDvrw4as
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5df1f13so3043968c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796574094; x=1797178894; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s+O8lveHH6kRhLB8JBa+GsBVAeEGTbunF400IompEw8=;
        b=UDvrw4aseVaToiW+58jrYGP/n6h9BrP90t9pZ1XXwbPcepXuu+j0ydBQCTqLhnXk7a
         9ccqa4gUTHO3mSrf/JngUrbYL6CZzFf3LhzYX0r2rjBATkBDNq9FDqPD5RF5do+++DZg
         gl9jpeAuR0jdULCDyFhzB+4hkyrZn8oAov6jSncO1TTL4GaVYQP4lzE/IEv8ajRe4iMw
         XFnzqm81qiEgW4TJuBWyxGG3Sf5rgUGAxRVK0wPb05b7nBBxEBlBiCgI9iphylV8PQWF
         /EJ+SmVVcfcGoxZhaOPQVQzNCrg49wz97nYxmnAel0rCiy6Cjm4sMFFwhunq0QF6uQD1
         b8fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796574094; x=1797178894;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s+O8lveHH6kRhLB8JBa+GsBVAeEGTbunF400IompEw8=;
        b=VmhP/mRnsapvTDxJx2gVxrylx4fX6pe3Bt/2qH3jniQgp6aBMEahESzUNMwRk77TTd
         uFK+4ypsfCQzuhRteg/daGxTKDRURoYqbSLz/JgpR8q5mtTcAiDgZwWa39jXdPi9/V8B
         oJQYZiiN0z9Q2kueiJotZ38SnieJSwhaWLXTuIyZpdXk07P77UdWP7R+1DkqiMvP2uXp
         Ucxht0fygzG/D0RgY2k1mVdpTXo/Y8TNb2/LPC2yV/9ck+BnOd+O/vLlcuKefYBqL7wa
         TCGB904+a76sgOUmhkfYJAZ6rrYTd0qYp3pUDU+IZditqvlLSBj17iRNtEEUyv8B+hkJ
         atjA==
X-Forwarded-Encrypted: i=1; AL+hErF79w5GoDUIZLK7sqYsK+RLVb5TGvPvWhfrVNN4K9icMKXr64UtCG3fCCkJUlKdVQVxZJW0yIECGCP2my8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8d7KXf0ikLOniSuujUTW/HEzX6P3oa8hDAy/dfZa9iiKppVtre
	mKAg47VjR2BKUBiREEJO9fQFpTzts8lySaiBhtlQ8c4G90m/4RWIrh5n
X-Gm-Gg: AZFdTZczVAK18V/JODvsCalAFDwkQ9HaUpwM1Hb4TxPMHQ5775QkqJ0Ar93NIWci8Hm
	aXZfo/tgJ/1X2n/ey769Kf0s0vxWwI5H1zSO+Qs2IGPvsTmfZCgCaproPUpfR4R3UwR+QkcEqNr
	xFHw2E/o6YsrU2fNJA6RhYiZlJHNojQqPKCFybB5vp/BJcJy3A5SbJH+Oin+VY2C4T29rVgoufw
	ckCzXmVAW8TICSo+Dy4qjRRenJHajDlY6yenA2hZMwX9iWIg8UStHaRyvhjziXQkWxnVOfgQtx6
	XKuctu+d9oIVAtLLQ+q+uwsMqsqHj0hYTkjSnNgQtnOATUSzWzOwj0Aed95r+oKcz9fQsQ45+6H
	ZjVyEX5fyG//4vLcPNTHxTmGHslge9mw37rjHwD5qzwuh79zF91A6jfZZdCP3699B2YjA8QF2pv
	irLP5jV/yY3hob4tI0bmMeADg9VI8DTw8UtCb1fA0lPWAa9D1SVPRtaGaD9OqHDTGROWZ1cAVT7
	RGDtWbbaLoL9r8fq3APfZ0sVEKNqR5qJhdu/76rumlq7V2FUlOORxyeLe7hYA2Aad6a60IRyMSb
	tDNlrxuMbL7L2H/OQ7sB2aKMQF+KDgKe86p83w==
X-Received: by 2002:a05:701a:cc95:20b0:1b5:bcda:2c7e with SMTP id a92af1059eb24-1b5d7114b2dmr7473922c88.16.1796574093531;
        Sun, 06 Dec 2026 08:21:33 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d646217esm24288716c88.11.2026.12.06.08.21.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:21:33 -0800 (PST)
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
Subject: [PATCH v3 2/2] drm/nouveau: add KUnit tests for gt215_pll_calc()
Date: Sun,  6 Dec 2026 13:21:10 -0300
Message-ID: <20261206162110.136454-3-muniquefeitoz4@gmail.com>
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

Export gt215_pll_calc() for KUnit testing and add unit tests covering
integer mode, fractional mode (including fN verification on both sides
of refclk / 2), and post-divider P clamping.

Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/gpu/drm/nouveau/Kconfig               |   7 +-
 .../drm/nouveau/nvkm/subdev/clk/pllgt215.c    |   2 +
 drivers/gpu/drm/nouveau/tests/Makefile        |   1 +
 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c | 124 ++++++++++++++++++
 4 files changed, 131 insertions(+), 3 deletions(-)
 create mode 100644 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c

diff --git a/drivers/gpu/drm/nouveau/Kconfig b/drivers/gpu/drm/nouveau/Kconfig
index 7bf606213a633b..3d723b1bcb9a6e 100644
--- a/drivers/gpu/drm/nouveau/Kconfig
+++ b/drivers/gpu/drm/nouveau/Kconfig
@@ -127,6 +127,7 @@ config DRM_NOUVEAU_KUNIT_TEST
 	default KUNIT_ALL_TESTS
 	help
 	  This builds KUnit unit tests for the Nouveau DRM driver, covering
-	  dispnv50 head mode and view calculations without requiring physical
-	  NVIDIA GPU hardware. This option is not useful for distributions
-	  or general kernels, only for kernel developers working on Nouveau.
+	  dispnv50 head mode/view calculations and nvkm PLL calculations
+	  without requiring physical NVIDIA GPU hardware. This option is not
+	  useful for distributions or general kernels, only for kernel
+	  developers working on Nouveau.
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/clk/pllgt215.c b/drivers/gpu/drm/nouveau/nvkm/subdev/clk/pllgt215.c
index c6fccd600db4d0..b236d50d627ffc 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/clk/pllgt215.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/clk/pllgt215.c
@@ -23,6 +23,7 @@
  */
 #include "pll.h"
 
+#include <kunit/visibility.h>
 #include <subdev/bios.h>
 #include <subdev/bios/pll.h>
 
@@ -85,3 +86,4 @@ gt215_pll_calc(struct nvkm_subdev *subdev, struct nvbios_pll *info,
 
 	return info->refclk * *pN / *pM / *P;
 }
+EXPORT_SYMBOL_IF_KUNIT(gt215_pll_calc);
diff --git a/drivers/gpu/drm/nouveau/tests/Makefile b/drivers/gpu/drm/nouveau/tests/Makefile
index a22e8e3a0df12f..9041a9222a2616 100644
--- a/drivers/gpu/drm/nouveau/tests/Makefile
+++ b/drivers/gpu/drm/nouveau/tests/Makefile
@@ -6,3 +6,4 @@ ccflags-y += -I $(src)/../nvkm
 ccflags-y += -I $(src)/..
 
 obj-$(CONFIG_DRM_NOUVEAU_KUNIT_TEST) += nv50_head_test.o
+obj-$(CONFIG_DRM_NOUVEAU_KUNIT_TEST) += nvkm_pll_test.o
diff --git a/drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c b/drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c
new file mode 100644
index 00000000000000..50cbad33e1142d
--- /dev/null
+++ b/drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c
@@ -0,0 +1,124 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <kunit/test.h>
+
+#include <core/subdev.h>
+#include <subdev/bios.h>
+#include <subdev/bios/pll.h>
+#include <subdev/clk/pll.h>
+
+MODULE_IMPORT_NS("EXPORTED_FOR_KUNIT_TESTING");
+
+static struct nvbios_pll make_gf108_vpll(void)
+{
+	return (struct nvbios_pll) {
+		.refclk = 27000,
+		.min_p = 1,
+		.max_p = 16,
+		.vco1 = {
+			.min_freq = 400000,
+			.max_freq = 1000000,
+			.min_inputfreq = 1000,
+			.max_inputfreq = 27000,
+			.min_m = 1,
+			.max_m = 14,
+			.min_n = 8,
+			.max_n = 255,
+		},
+	};
+}
+
+static void nvkm_pll_test_gt215_integer(struct kunit *test)
+{
+	struct nvkm_subdev subdev = { };
+	struct nvbios_pll info = make_gf108_vpll();
+	int N = 0, M = 0, P = 0;
+	int ret;
+
+	ret = gt215_pll_calc(&subdev, &info, 148500, &N, NULL, &M, &P);
+
+	KUNIT_ASSERT_GT(test, ret, 0);
+	KUNIT_ASSERT_GE(test, P, (int)info.min_p);
+	KUNIT_ASSERT_LE(test, P, (int)info.max_p);
+	KUNIT_ASSERT_GE(test, M, (int)info.vco1.min_m);
+	KUNIT_ASSERT_LE(test, M, (int)info.vco1.max_m);
+	KUNIT_EXPECT_GE(test, N, (int)info.vco1.min_n);
+	KUNIT_EXPECT_LE(test, N, (int)info.vco1.max_n);
+	KUNIT_EXPECT_EQ(test, ret, (int)(info.refclk * N / M / P));
+	/* 148500 kHz from 27000 kHz refclk: exact match with N=66, M=2, P=6 */
+	KUNIT_EXPECT_EQ(test, ret, 148500);
+}
+
+static void check_fractional_freq(struct kunit *test, struct nvbios_pll *info,
+				  u32 freq)
+{
+	struct nvkm_subdev subdev = { };
+	int N = 0, fN = 0, M = 0, P = 0;
+	s64 num, den, actual_khz;
+	int ret;
+
+	ret = gt215_pll_calc(&subdev, info, freq, &N, &fN, &M, &P);
+
+	KUNIT_ASSERT_EQ(test, ret, (int)freq);
+	KUNIT_ASSERT_GE(test, P, (int)info->min_p);
+	KUNIT_ASSERT_LE(test, P, (int)info->max_p);
+	KUNIT_ASSERT_GE(test, M, (int)info->vco1.min_m);
+	KUNIT_ASSERT_LE(test, M, (int)info->vco1.max_m);
+	KUNIT_EXPECT_GE(test, N, (int)info->vco1.min_n);
+	KUNIT_EXPECT_LE(test, N, (int)info->vco1.max_n);
+	KUNIT_EXPECT_GE(test, fN, 0);
+	KUNIT_EXPECT_LE(test, fN, 0xffff);
+
+	/* Reconstruct frequency: refclk * (N + (s16)fN / 8192 + 0.5) / M / P */
+	num = (s64)info->refclk * (((s64)N << 13) + (s16)fN + 4096);
+	den = (s64)M * P << 13;
+	actual_khz = div64_s64(num + (den / 2), den);
+	KUNIT_EXPECT_LE(test, abs(actual_khz - (s64)freq), 1);
+}
+
+static void nvkm_pll_test_gt215_fractional(struct kunit *test)
+{
+	struct nvbios_pll info = make_gf108_vpll();
+
+	/* Exact integer multiple (remainder == 0) */
+	check_fractional_freq(test, &info, 106500);
+	/* Non-zero remainder below refclk / 2 */
+	check_fractional_freq(test, &info, 100000);
+	/* Non-zero remainder at/above refclk / 2 (107500 * 9 * 2 % 27000 = 18000) */
+	check_fractional_freq(test, &info, 107500);
+}
+
+static void nvkm_pll_test_gt215_p_clamping(struct kunit *test)
+{
+	struct nvkm_subdev subdev = { };
+	struct nvbios_pll info = make_gf108_vpll();
+	int N = 0, M = 0, P = 0;
+	int ret;
+
+	/* High frequency forces P down to min_p (1) */
+	ret = gt215_pll_calc(&subdev, &info, 1200000, &N, NULL, &M, &P);
+	KUNIT_ASSERT_GT(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, P, (int)info.min_p);
+
+	/* Low frequency forces P up to max_p (16) */
+	ret = gt215_pll_calc(&subdev, &info, 25175, &N, NULL, &M, &P);
+	KUNIT_ASSERT_GT(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, P, (int)info.max_p);
+}
+
+static struct kunit_case nvkm_pll_test_cases[] = {
+	KUNIT_CASE(nvkm_pll_test_gt215_integer),
+	KUNIT_CASE(nvkm_pll_test_gt215_fractional),
+	KUNIT_CASE(nvkm_pll_test_gt215_p_clamping),
+	{ }
+};
+
+static struct kunit_suite nvkm_pll_test_suite = {
+	.name = "nouveau-nvkm-pll",
+	.test_cases = nvkm_pll_test_cases,
+};
+
+kunit_test_suite(nvkm_pll_test_suite);
+
+MODULE_DESCRIPTION("KUnit tests for Nouveau nvkm PLL helpers");
+MODULE_LICENSE("GPL");
-- 
2.56.1

