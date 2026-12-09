Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826231;
	b=wPM7OdXjLyKzXeZMClykPiyc2h/CR7Pdqxws0mMEwVJ2YiRCoW/rASo8fPyZ1H59i5QG
	 GIAVE8TqIN+s8C/knjQ2tCxE/wl/KgENNlrlJE4IT9faSgBFY78CKDKK24GNaryGmdQfr
	 0TfOdrag8jDe8ZK5sHI3/GO1UqqXtE07qHS2zrXpYW+agUp92hdWlI15k4E6m/iy1dbw1
	 uq50dcSIMiLCblGuar/u+kaQNO7VM6J8rO34U+2PW66gO/cVvJ/GWe9E6UH+J45/gIKxz
	 tzJRPYXPV1Q4Jrss5RJRbXhhHH/uEmOIpQNvlkL5KMsn33Sif1HLH7fUxoZLoXW2LAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826231;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=X3xKWaxFIzaetqAjLo/G2Dw7NIR6a7SfPBxmXAe3VSs=;
	b=jOCotsHl6gvy5WT8etA+PRAI5splWXd/3cA5za5pkzjU0tso4ifUH0Kn22uJZ770eUw+
	 m6JtbFQ6Ga+Yty3eaCsli3IizwCcLdYPY7r2LN20JxKG/Pr912ddYrBeA9Q8PLjCtpjaT
	 mrlXdTQbDUdDzo9/HQC4NBM3FuAh/Ja0K0/DdC7brqtLbfSVVFDBovIfy9uYC5136WKzq
	 EU85esya7JjF3fX8yVcS09VuqK0C8sYvuJboRCZzi0Fnf1FKgAsMbDAkzrz6DK2KakZUH
	 EJNK0krC+GRUc4N94jjtpGDOacoa8TqWKSZA3tCTGPcl2tiPzn5aleKGY5g7QnK6t3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=pNU0huwp;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30F26606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30F26606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=pNU0huwp
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261209142348euoutp02e1d11d5bab0bb8784507b3c2496e4eda~vm_9W2xbq2191821918euoutp02G
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:23:48 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261209142348euoutp02e1d11d5bab0bb8784507b3c2496e4eda~vm_9W2xbq2191821918euoutp02G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796826228;
	bh=X3xKWaxFIzaetqAjLo/G2Dw7NIR6a7SfPBxmXAe3VSs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=pNU0huwpVe8ZS2uVEzEKpRyHJQYhZHj5VVBvOaHaTZR4TAfuHtkHyH/EAVh/Oh59w
	 XHLTgfamCMwZndoukJaTbd9VRDrbokYkR9ENh/qTRZC5kRXLpmGWtnoMee/BBEBP+O
	 ykDGPEG1p93hePTdP62FQVUONtnRDNCw2FjhnCB8=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261209142348eucas1p11182f6042516e0ba5ecc1184728d8360~vm_9FARxL1609216092eucas1p1i;
	Wed,  9 Dec 2026 14:23:48 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261209142347eusmtip207b6768dd382616a4ac6aea4999f56ad~vm_8rlorQ1203512035eusmtip2R;
	Wed,  9 Dec 2026 14:23:47 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Krzysztof Kozlowski
	<krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, Russell King <linux@armlinux.org.uk>
Subject: [PATCH 1/5] ARM: exynos: Don't instrument the AFTR power down code
Date: Wed,  9 Dec 2026 15:23:07 +0100
Message-ID: <20261209142316.2669067-2-m.szyprowski@samsung.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209142316.2669067-1-m.szyprowski@samsung.com>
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
X-CMS-MailID: 20261209142348eucas1p11182f6042516e0ba5ecc1184728d8360
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261209142348eucas1p11182f6042516e0ba5ecc1184728d8360
X-EPHeader: CA
X-CMS-RootMailID: 20261209142348eucas1p11182f6042516e0ba5ecc1184728d8360
References: <20261209142316.2669067-1-m.szyprowski@samsung.com>
	<CGME20261209142348eucas1p11182f6042516e0ba5ecc1184728d8360@eucas1p1.samsung.com>

exynos_wfi_finisher() runs with the data cache disabled and the SMP
coherency switched off, so it must not do any memory access between
v7_exit_coherency_flush() and WFI. It is marked with __cpuidle, but that
relies on __no_sanitize_coverage, which expands to nothing with GCC older
than 12, so such compilers still emit a call to __sanitizer_cov_trace_pc()
in the function with CONFIG_KCOV_INSTRUMENT_ALL. The call accesses memory
bypassing the caches, so it can read stale data, get lost or even hang.
The same applies to the other instrumentation options, which can't be
fully disabled on a per-function basis because of the static inline
helpers the function uses.

Fix this by disabling the instrumentation for the whole pm.o.

Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
 arch/arm/mach-exynos/Makefile | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm/mach-exynos/Makefile b/arch/arm/mach-exynos/Makefile
index 53fa363c8e44..f54dfc1f8a36 100644
--- a/arch/arm/mach-exynos/Makefile
+++ b/arch/arm/mach-exynos/Makefile
@@ -8,6 +8,16 @@ obj-$(CONFIG_ARCH_EXYNOS)	+= exynos.o exynos-smc.o firmware.o
 obj-$(CONFIG_EXYNOS_CPU_SUSPEND) += pm.o sleep.o
 obj-$(CONFIG_PM_SLEEP)		+= suspend.o
 
+# exynos_wfi_finisher() in pm.c runs with the data cache and coherency
+# disabled, so it must not be instrumented, as that might access memory
+# (including by using exclusive load/stores).
+KCOV_INSTRUMENT_pm.o		:= n
+GCOV_PROFILE_pm.o		:= n
+KASAN_SANITIZE_pm.o		:= n
+KCSAN_SANITIZE_pm.o		:= n
+UBSAN_SANITIZE_pm.o		:= n
+CFLAGS_REMOVE_pm.o		= $(CC_FLAGS_FTRACE)
+
 obj-$(CONFIG_SMP)		+= platsmp.o headsmp.o
 
 obj-$(CONFIG_EXYNOS_MCPM)	+= mcpm-exynos.o
-- 
2.43.0

