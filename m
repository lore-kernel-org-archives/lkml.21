Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796572951;
	b=KfVhgarbdrErV+sNxpS6Q/fbvscx4836gY+jRX0abp+p0q9IInSQLsC8xmjgQ4CTgDvu
	 x5V+Rse1YZJBfHzcUkH92KQcNQ6qr42MBlV7w688uW2Z7VO4/p/4HuNbO6JYzIzTgnZZ4
	 j9AdBwSMvCozhXCHlVbgNzMgja+U4VP/+UT2aJoJekG9uJNO3Xu9hoz7wFjgRuwqa7Vuc
	 w5CQUCLA5h4LHgBz+vNFViSPbM2xgJham/cj/uiFJnNBGCzbWot/+rJiGeVSsYbcGuGqd
	 wV0A2fMbk/06oD8FWAyJ99QOmgGBCNoyHjpHWNJFH4APVAGY04dX6Y3DPtoWIK0eppA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ayIZbbF0K/yQZg+YSdbHGOXtDPQnkizvBLdyF8N/JIE=;
	b=q6wPB1++MyUg9Dpojt9DOxlKNNmCoWA2y8oIP5cjXLNmBYsm/3Ny3Mr/zeZGNuCX04tR
	 +L1G99JzOO472F4rJVJ9YOOCGzSMWi+AFETqQDN6aFHhlHRc5uHjggHPc54x88Q7gncQ7
	 a6PLjhDVXCmlGy8WwqYgHojrsyMduARpy+/FIsu7KTuZxNxmW883TI26V8s8fbv5UKE5c
	 1MX8SwPL4RTXGqhXo4pgKhGBjSTpuyApZqXm9VNB3vH5PblYSzSUydOic6FZrwwYV73HJ
	 8uL4s50sBAitbhDRjZg0uIDMSX/6rjvNjDIe6la2ua2E5jxNEkAvALvdfh22L398YaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wp2kLkRq;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F660606A334
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F660606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wp2kLkRq
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-385d8a00598so3582961eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:02:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796572950; x=1797177750; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ayIZbbF0K/yQZg+YSdbHGOXtDPQnkizvBLdyF8N/JIE=;
        b=wp2kLkRqJh1ppxc+WYMWLikFvhDceg6UWEkN3UDg5Z2VRSRywBW5Rc897YHoecaE+t
         g+X/wRC1SvHRWRotk/ri8QiS7jDAhqGrlGwMfykwdLGaWPV++IHp+aqI7nYeaP4HvaiB
         6jKNhfMvJWtxvzWNJoa5B5GDJ++yHsvNuFtWb/fGoaBw1rV/LSDj+aqOGeFWeB9vLb3i
         xOIk+RxOXJAcAUZkecevlj2oPYou2KWW9fYctvP7e1J7s8cZq2q05veC5jbeibvTOzlo
         VNEKotNJuDl7wXBA3gedIL8Siyn0PFJ4A0AEMPpfvCU10nkxlX7EtROvPCe3sY913O5A
         aUVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796572950; x=1797177750;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ayIZbbF0K/yQZg+YSdbHGOXtDPQnkizvBLdyF8N/JIE=;
        b=xxF3ixogVCPmOtp3tZsbJO1Xlnu36atCs8hPlYlJqoCh6DcRQ6eSv1pU0l4LyjIz5T
         vDhYtx9Z7vXnTDAMTVf9hGCtbZiE4U6dcDjYg7KcDwTBpCHNR0BUn+9i5xv9FfpFBJwA
         LavZCYVjlIaJNcUVsywnBECN2RPxQecCeYljkzDtCmS9UsZiZr05PAKCopSFkIMwtsFG
         9rcL0LDmax9l554ZsT6CBdkuVDqjj21Y7t6zaeynJdShMq4RwWIxs3Kx4iguH9WnLfbG
         QkR1kZzrO1UazeiVPXQKXgCb2apymsFGGS5x7NcnrXo3v4ptymLSIl2mYn/TOkM8e31d
         7OPg==
X-Forwarded-Encrypted: i=1; AL+hErFBW4l7Kz7NBRpdYL/NP9DKjCHxYiiCIskqAun4/Vycu7dyMiyQ4sewkVOqrxxiTFxYUSkCSxF3ZA9VFUA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEK/A3GXg1oX9epas6M5bCdlz1TUvHH2n3C1SWKVfSfgQD++PUx
	+IDFOFSg39NE58zj88/3CQZ3Acu5SoaiWzUVvp3Ru8iIw7atdPH8jwIT
X-Gm-Gg: AZFdTZcq8e0PqxvDDSxVJ1x6yuW6+z5FbddKXDXNUqmy4npts7wgVUwDdJG4dc5Yunf
	Vmc/cOOpo2uyGxTKA5XxWN6zYa59HY62CSCRrF0U+Wc4OrUyBi5yyd7JYiIveuKPW603e8zPh9K
	yyQEUUX7+lfK4BKDt5rSK+FnM2yqhLhxsNuHUsUWfs+FinB3qZ1pnAP5xA7OV1bmMVzaxYXYW/k
	j/LgehIO2x6T3HIXe+4Hj7BF904JmLG6k9hoVCArWcQ3BTLyI+/g4zCtS2BUntd9CAptfd+1JBl
	lsb2+DMlh+1hJd4rzxud7tEMcr1pfWZ4c6/KNVECgn+cd51DIwpzwy0lg0dpopJgVuhz8T3zYSb
	GOQyZK6Qki9GfJOEkv+N8Du6ofGMjGyBMD9iP1w1qk8HR/KvJhIhSK+7zMRvxSiLt8FLwcMYLuE
	RwN5cs7Mq/0MRRe+TI2MrS1G71m0wU6HngUGOilm3oeX8pIpQO8LvXPO2geEAos9g4bD+GhpAZk
	61czjTcmiZR04SFN219LrOnoiVE2oB+XHXNkrAmR6RPGyFCrt4OyfpKwmmxvqawg0Zd+2ZGKOwT
	pOL5BZoikIWBn5BGwD+cBTwa2Q22tUCYO2Hy5A==
X-Received: by 2002:a05:693c:41d3:20b0:386:aa60:d560 with SMTP id 5a478bee46e88-38752139c2bmr8641529eec.8.1796572950404;
        Sun, 06 Dec 2026 08:02:30 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm33058366eec.8.2026.12.06.08.02.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:02:30 -0800 (PST)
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
Subject: [PATCH v2 2/2] drm/nouveau: add KUnit tests for gt215_pll_calc()
Date: Sun,  6 Dec 2026 13:02:17 -0300
Message-ID: <20261206160217.108624-3-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206160217.108624-1-muniquefeitoz4@gmail.com>
References: <20261206085043.76059-1-muniquefeitoz4@gmail.com>
 <20261206160217.108624-1-muniquefeitoz4@gmail.com>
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
 .../drm/nouveau/nvkm/subdev/clk/pllgt215.c    |   2 +
 drivers/gpu/drm/nouveau/tests/Makefile        |   1 +
 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c | 124 ++++++++++++++++++
 3 files changed, 127 insertions(+)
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
index a22e8e3a0df12f..9041a9222a2616 100644
--- a/drivers/gpu/drm/nouveau/tests/Makefile
+++ b/drivers/gpu/drm/nouveau/tests/Makefile
@@ -6,3 +6,4 @@ ccflags-y += -I $(src)/../nvkm
 ccflags-y += -I $(src)/..
 
 obj-$(CONFIG_DRM_NOUVEAU_KUNIT_TEST) += nv50_head_test.o
+obj-$(CONFIG_DRM_NOUVEAU_KUNIT_TEST) += nvkm_pll_test.o
diff --git a/drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c b/drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c
new file mode 100644
index 00000000000000..0ada49b819be11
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
+	/* Non-zero remainder at/above refclk / 2 */
+	check_fractional_freq(test, &info, 107000);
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

