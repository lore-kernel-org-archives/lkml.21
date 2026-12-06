Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796547062;
	b=20JL2Oo6gbbajWSKtDcuqCOQnWg2hzbhw3J2/lprW9NfrYfEh/doKbc6M5iqkMqFwROZ
	 jr+NEALZNar0qy5BAPfSFD6U5M2AFxBVa5GyZZ2IRUSzj3enjVKGgnK7kluMoN4aUjzYH
	 fkSothk98AVimADPJ1HRxETQqHREHPbucwh+XrR/5Xa5qUmGuLIfvsznkOGgzmcSkpNqZ
	 3Nr5ykEnQNc0nOLEw+SnsuGbSZi+ryV6PC2otqKcmG4LC134JDZqa6yXo/c2pn9kl7tbl
	 IsCzT2OuHSvL+ltfdv/Ae18S/31B8KRQz1AGS5oj5bY/0OZmWlNXSBGRjvQU+rhchow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796547062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=esaepCumoB9ApicWO//R0waopYTDgQb4t7zGOw3j7bI=;
	b=GyYPJOwn0rSaHPCcn/5LB7ntdOdMV946/8sAz+9gz5cJTG4gzaH3ejXGHCA5oX7wSyeo
	 PoFU3oYKqtNGxsDOzCn7VM/nbnsywG1DJ0TnkK57mw3pZMePkGIElY9CmxZmVTI/SkVNG
	 fZat1CCdpaNxev5OMg7Y9cMcPqHrILq8gBS+0dOoN1DWvAaVOZURXILQ0LsYLSDM0s8wC
	 U5vekD27/I9iHvV+/1fMW5orRch3wNLZtPUKQHyL4n9S3RcPd3oK4ZM6ZhhYmnzBm+lSo
	 rQE27HhjIFp52pFAN/gZEb9pXFRRb599mP02ueekqBawUnnrM7Mv7wBZaOaU2Vip4ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=foTnhFUk;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98DC2606A684
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 08:51:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98DC2606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=foTnhFUk
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-387486ad5abso3871813eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 00:51:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796547061; x=1797151861; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=esaepCumoB9ApicWO//R0waopYTDgQb4t7zGOw3j7bI=;
        b=foTnhFUkKHdU0kczVvOLsIhU+P8lPDdBvbfuCO4BmSTJqZX7Fyp0UY/ycyRoTK7oZw
         oc3wM+XYtvwNPVf0kDdz4tLsal8yQ6yHX+DqMRBchvR9UQOn4U3+tc1NzYb1NcgXijGd
         1t1JVotxN0BxGluPYCkJYDv9p8UZwPUn1XEBmoIdiOmR9XmbccqG2Q7CSGBF8TWQe4pH
         JeJrmtIvuqvM1ppfXiVDFtC1OE1s4loENRqn9+yS3SuiPQGZemBvq4JoQxOUVAD4EcoQ
         i5QjIZSxTibTPNlyjtRM3gjlPvQJcS+RUzJN4vYoIlvYAcJNFDkVvswnuYuqR+4KASav
         GDCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796547061; x=1797151861;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=esaepCumoB9ApicWO//R0waopYTDgQb4t7zGOw3j7bI=;
        b=FqTabbLtazxE3WxRyk7zalQqbsAtu2MR3i83wYZz8fRLyRCcH5OJyRSKr9+Oz2XtDK
         T61OoQkPxcDKRt447f5zqMxF+zkSftOBP64AN5vEHntcM5kIRTvoGl/vKFd5WQPexE1K
         8eTN+Hp9BuG5gKzEKCTbvb9V5KB1HP4Tt/JzAGIyEAJ5Z37qZ/cqlFikV6UudCGXYD0A
         CWWxV9PWxDbbw2oxfanhfHIF0B3/a0LFh/Ru0mw6yEZ8ASVSbL+G6OI3yuZzoCiE3JWR
         mKnoKRWy4yOYBifiuByY3O6eUWh9WbZXPh8Yvd7Q+jqBdX8FZsUqRFkHn+belfJTb5Wa
         ic2Q==
X-Forwarded-Encrypted: i=1; AL+hErEXQIj6apCv3AOKSMqDXl5sK5RFQVkLvY1fVQ0cHptqQ0uQwNc4//FlJgzoD4C7loBywtKYbZqnrqnhuUc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpAVaZBASt++x9KGdmdCYsnHRuNGeMJbqMV/3NSPunorYLeexy
	dHwHf9JyNR4fZ7/HwzHKDQbWJPzulk8ERuhyFeV5VckymuC51g5Y3cwATlxTisRPQc8=
X-Gm-Gg: AZFdTZeglF+ETHnc6kPWss6U0IBfVh4nqUrwKQY8yZr364LXjT4y3M/4/MRWxPWz1p7
	Q4dzox+5e9fdkbVlKshALGXn3nQ95NJp54VwQyLzK5gDl/u3NfkJ8Y+s6cFnxXfjweAflP+yMnL
	1An1hcocKo6HdtCnvtl4u2knaOOyBym+/yGRThEjY7mLtmnM2MAxmjQY7VijL1EF9vCKQDZ8mAq
	ySEI3uqfQNcrX+Ho3Zr8LlAhXKDapEx6bIXhLdxRKr1G/Hdbt5u2rwiAkH1kTWbIk2CCQTDUmNd
	gzBa0erzdDsAGbvOPKjYhkMTvb3nfjXm5MLxAtgR5XA1Nm7Fl+8/4tAR3M+P1ek5sz6/0iOo89E
	JgVhOQOazYhi98HuaDap6WywuZ0IF1UYtOECaPy5uDut9CzWxYKo9c/s5rkTL69b7M4KH2ky0cd
	B607n4ameGBAC3xHVYb9icYWAQLYguajLdq6UPoepFtWaOUHa/uhbejk+zlAaa8dIpJrpLYmrXO
	ZsPWMMP8ZZb2Xt9okGHytE9m6FJzvKjLc83njXQc9zoCwFvYFgJEA9at7w2iaLmmhFjMxK+4+Bu
	ZRvnvbjaOMOvVU3y+v4ZrEtpu7kEYdPORAIfCR54nLvspkDciCJPh3x9dqY=
X-Received: by 2002:a05:7300:fe45:b0:387:58bf:9f7f with SMTP id 5a478bee46e88-38758bfa0f9mr5621644eec.35.1796547060428;
        Sun, 06 Dec 2026 00:51:00 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752211137sm29570328eec.23.2026.12.06.00.50.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:51:00 -0800 (PST)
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
Subject: [PATCH 2/2] drm/nouveau: add KUnit tests for gt215_pll_calc()
Date: Sun,  6 Dec 2026 05:50:43 -0300
Message-ID: <20261206085043.76059-3-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206085043.76059-1-muniquefeitoz4@gmail.com>
References: <20261206085043.76059-1-muniquefeitoz4@gmail.com>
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
integer mode, fractional mode, and post-divider P clamping.

Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 .../drm/nouveau/nvkm/subdev/clk/pllgt215.c    |  2 +
 drivers/gpu/drm/nouveau/tests/Makefile        |  3 +-
 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c | 99 +++++++++++++++++++
 3 files changed, 103 insertions(+), 1 deletion(-)
 create mode 100644 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c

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
index e9e16933295a6a..d050e70fde61ad 100644
--- a/drivers/gpu/drm/nouveau/tests/Makefile
+++ b/drivers/gpu/drm/nouveau/tests/Makefile
@@ -6,6 +6,7 @@ ccflags-y += -I $(src)/../nvkm
 ccflags-y += -I $(src)/..
 
 nouveau-kunit-tests-y := \
-	nv50_head_test.o
+	nv50_head_test.o \
+	nvkm_pll_test.o
 
 obj-$(CONFIG_DRM_NOUVEAU_KUNIT_TEST) += nouveau-kunit-tests.o
diff --git a/drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c b/drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c
new file mode 100644
index 00000000000000..72ea1831deef6f
--- /dev/null
+++ b/drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c
@@ -0,0 +1,99 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <kunit/test.h>
+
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
+	struct nvbios_pll info = make_gf108_vpll();
+	int N = 0, M = 0, P = 0;
+	int ret;
+
+	ret = gt215_pll_calc(NULL, &info, 148500, &N, NULL, &M, &P);
+
+	KUNIT_EXPECT_GT(test, ret, 0);
+	KUNIT_EXPECT_GE(test, P, (int)info.min_p);
+	KUNIT_EXPECT_LE(test, P, (int)info.max_p);
+	KUNIT_EXPECT_GE(test, M, (int)info.vco1.min_m);
+	KUNIT_EXPECT_LE(test, M, (int)info.vco1.max_m);
+	KUNIT_EXPECT_GE(test, N, (int)info.vco1.min_n);
+	KUNIT_EXPECT_LE(test, N, (int)info.vco1.max_n);
+	KUNIT_EXPECT_EQ(test, ret, (int)(info.refclk * N / M / P));
+	/* 148500 kHz from 27000 kHz refclk: exact match with N=66, M=2, P=6 */
+	KUNIT_EXPECT_EQ(test, ret, 148500);
+}
+
+static void nvkm_pll_test_gt215_fractional(struct kunit *test)
+{
+	struct nvbios_pll info = make_gf108_vpll();
+	int N = 0, fN = 0, M = 0, P = 0;
+	int ret;
+
+	ret = gt215_pll_calc(NULL, &info, 106500, &N, &fN, &M, &P);
+
+	KUNIT_EXPECT_EQ(test, ret, 106500);
+	KUNIT_EXPECT_GE(test, P, (int)info.min_p);
+	KUNIT_EXPECT_LE(test, P, (int)info.max_p);
+	KUNIT_EXPECT_GE(test, M, (int)info.vco1.min_m);
+	KUNIT_EXPECT_LE(test, M, (int)info.vco1.max_m);
+	KUNIT_EXPECT_GE(test, N, (int)info.vco1.min_n);
+	KUNIT_EXPECT_LE(test, N, (int)info.vco1.max_n);
+}
+
+static void nvkm_pll_test_gt215_p_clamping(struct kunit *test)
+{
+	struct nvbios_pll info = make_gf108_vpll();
+	int N = 0, M = 0, P = 0;
+	int ret;
+
+	/* High frequency forces P down to min_p (1) */
+	ret = gt215_pll_calc(NULL, &info, 1200000, &N, NULL, &M, &P);
+	KUNIT_EXPECT_GT(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, P, (int)info.min_p);
+
+	/* Low frequency forces P up to max_p (16) */
+	ret = gt215_pll_calc(NULL, &info, 25175, &N, NULL, &M, &P);
+	KUNIT_EXPECT_GT(test, ret, 0);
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

