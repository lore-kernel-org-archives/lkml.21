Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575346;
	b=ft6d9qige9Ta9hLl3T0eyxKHCqG98hmnhA+H+3Dzm+rifyXJsflB3R+T/GXC8dz++Hhx
	 wepIH7qhi2uHItFjn0YX3MEDLc/+WImeMo64aYfz+lB/5BteTxxx5+BerSkGOGWVYMbOE
	 9hq4DRPkZaMGMYR5oZ15mSTz2ajMKtAyzqv2jWh+Y/Daq5N6YBT5JjkyoKdvUXbX3IV6d
	 X4aAbI0O3+Rwi3kYcSw8D9pdvjRgLZhtxtmPPOmf47V5rN4ExYPKBE0IcyRCK78RFyOsv
	 HSf36HqYUfzoDSkZ0HQ9BajT7EdbD8a7OCoOsz65WlYJ2+9qzLg7lt324935RuB8Z5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tlf20MwAmG5WgLbPSaEtQZZcIqlTXbjBtvdJAHOjnuk=;
	b=XZHIF1DezjzmpJ5JQTQ3o3uJXPwqzursTIf00OYSdKaymmLWbsIF0SJoeAhb5eL9TvHS
	 LOI127o1LgBjaX2/5G7VFnl1YuaepfTWv6oUW9vYjo9tgL9ke3tR4jWFZxR1egxCIjWwB
	 kpokQ0dzY8OAHkv45Fu1QZMBHWAKwVnoosN9wa3KOgQZr9E4mKE0MUw7xlykWaReUUyxl
	 XA3W6V0LSi76QJQOl4Wjq29kfyNTgT5D9jz9K5Fve/hg+6ZTpsz45Ep5ypkpHfYfyUDyF
	 enptHfYgcK09yM+vH6aM67Dy4qhEzNhvlXd7xcB7kkz8jdUomfC/mgQdyleceIJtuYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DlVWmUZl;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86470606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86470606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DlVWmUZl
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so2757527c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575346; x=1797180146; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tlf20MwAmG5WgLbPSaEtQZZcIqlTXbjBtvdJAHOjnuk=;
        b=DlVWmUZl7vYbiRC/UFLSdOP92PUuyB5CAvntFM7D/76tRudaYEhhx6LvZAJVG2ewG5
         c1FHAVL+B7OFbXyf9m6A4jaMaYJ/BLAGODd9VDO3e60ndCa+0jajZg3p0BcC/p+6YIIX
         Dvh/xpaqQGsavt5aufgOE0a7rsI8bMQsyQkt2kh9TBLdY3g5HsFW9lI+62GhC3ZKxEpe
         JmUGXM3uc+bgRItbjAEQ5VcIgho8F7jmOldUCxxixGDyA1aLbt4Tcb4R71fT8FTFgGrW
         mmDzKkYhIaeJ3UGTo/qsdQV9GDR32Wm5HB5Ex43/4yi6kqL/B5FmirQ/5Lst26HYtuj0
         CKXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575346; x=1797180146;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tlf20MwAmG5WgLbPSaEtQZZcIqlTXbjBtvdJAHOjnuk=;
        b=GQ7Qq7XfQnjpvY2q9wqhKkdN7R6EmwxIhpm0JVOfU+5UYZ6NmHu66T/oaVLo/d95V7
         nFaAJhCSBU4FiI34i/OyzNQ/aoNlHPHiqF9Z4oIoeGOEMsSbHDj1aAIX93SIO665i1RG
         FEeBRiLCsy1ft3CA1vnMNtZk6vnBKSmn2KcKJwX+ScqqbCI7jdW0z7rfppa6wTTaYtOI
         JxwpIGZprh5gNxumQ+LhlRrRiUXC5hdBK7NHQlBDPUvOXM6LgZtMbXxunddezHddDLrI
         FjH31CDpVZ7Nsiy6hG6iMHVjE7bSe1Irk6NpMZdy89MAB72XdevXkckfJoU0oNUddnoe
         8e0w==
X-Forwarded-Encrypted: i=1; AL+hErFVfeTGHkVPIWA7J9EwsJ7XcSw8Qc0QlEjJRDAKeD82CYfjTkT+KMV5ARS9oMwr0vMIxuTWxV+V+pUhTvQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/JM5sYn4aCZZ43xDOXSKsbJuc2zQfo0XcSonK50pF/d3FUAtOF
	zh6vxIm+dmDrT07Z8Fc60eZoH75NTx7WkPmKyTsFv+gPBV0STadvq1BS
X-Gm-Gg: AZFdTZdOcBFoQPQIH0ECj0dnR5OY8Muy76pcRmiJa2FcnQUp92VJKTatoiOG3n07b1p
	w1vy8tSWYWQI9H15HMHzbI4mDJdZjMaY/PlUCROtpmTZBtVKopoIRIUtuiSdWDUMdCxR6Wu5tTd
	gdzoHA1b9894/8sDZPcl0ESjX+adTn/V53TNEkj2CbTiOaoSk0NauXIz/C8pim4pXmwjYjoMA95
	SV/TJge/la9nP0FWv1cxq2beSkb96OKwEPwDUKVvJ2Mn3cpkDGmSy4OeRMUbP2wROwuUl1uRI6z
	B7ZAmteki5TelqwasraYiARFSkBzuLz2Wa1rpMw+WFutQi/1yF2wIKYAKvP+/5sk/IILnVfvvj7
	Ecoh5hlIvwAUgNuw4N5MaKLrDJ2hIiFH1IBmHo/QHeJeO34JI4CMGFPYpbyQcwM4O+bQ2y/I7oZ
	xJxic0OwcT/08ToXd7slRShXWWBZ7WoIg6uo9KXopsdxUuKlSVeCcOizU5Qij/eq5oDPL5jdgm2
	SFuHjqlrdceox+yLJomiQ3KI3K/ajLcB63EmcdKa3BB88IGJ4UuSACUuBlZvHL72mEBQB6BY3qm
	p0977kEyNvndiUONFhlpZM0VUHMYBhkhdFiPKzebnnQ1W6eqw9tv8/H9rbKz
X-Received: by 2002:a05:701a:844d:10b0:1b5:c7e9:9510 with SMTP id a92af1059eb24-1b5d70f3952mr7579615c88.22.1796575345359;
        Sun, 06 Dec 2026 08:42:25 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387522491dasm34069654eec.28.2026.12.06.08.42.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:42:25 -0800 (PST)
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
Subject: [PATCH v4 2/2] drm/nouveau: add KUnit tests for gt215_pll_calc()
Date: Sun,  6 Dec 2026 13:42:05 -0300
Message-ID: <20261206164205.172896-3-muniquefeitoz4@gmail.com>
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

Export gt215_pll_calc() for KUnit testing and add unit tests covering
integer mode, fractional mode (including fN verification on both sides
of refclk / 2), and post-divider P clamping.

Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/gpu/drm/nouveau/Kconfig               |   7 +-
 .../drm/nouveau/nvkm/subdev/clk/pllgt215.c    |   2 +
 drivers/gpu/drm/nouveau/tests/Makefile        |   6 +-
 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c | 124 ++++++++++++++++++
 4 files changed, 135 insertions(+), 4 deletions(-)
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
index a22e8e3a0df12f..a6ebf7712791be 100644
--- a/drivers/gpu/drm/nouveau/tests/Makefile
+++ b/drivers/gpu/drm/nouveau/tests/Makefile
@@ -5,4 +5,8 @@ ccflags-y += -I $(src)/../include/nvkm
 ccflags-y += -I $(src)/../nvkm
 ccflags-y += -I $(src)/..
 
-obj-$(CONFIG_DRM_NOUVEAU_KUNIT_TEST) += nv50_head_test.o
+nouveau_nv50_head_kunit-y := nv50_head_test.o
+nouveau_nvkm_pll_kunit-y := nvkm_pll_test.o
+
+obj-$(CONFIG_DRM_NOUVEAU_KUNIT_TEST) += nouveau_nv50_head_kunit.o
+obj-$(CONFIG_DRM_NOUVEAU_KUNIT_TEST) += nouveau_nvkm_pll_kunit.o
diff --git a/drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c b/drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c
new file mode 100644
index 00000000000000..85e17d7f312d62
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
+	.name = "nouveau_nvkm_pll",
+	.test_cases = nvkm_pll_test_cases,
+};
+
+kunit_test_suite(nvkm_pll_test_suite);
+
+MODULE_DESCRIPTION("KUnit tests for Nouveau nvkm PLL helpers");
+MODULE_LICENSE("GPL");
-- 
2.56.1

