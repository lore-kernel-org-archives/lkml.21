Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826232;
	b=5biyUaRqGsZLG41DmO0tGmmm22msSNlXY/NKGEpPdyTBv9uExqq1dP7kDY7rndif1DJV
	 JX94STy85YGWTw45Tio0K4utuy5/5Mt9B7cJi+ACN5v4ELDWsvM7zvdExrjz+9I56jrbr
	 jHMCyL+mxNkQg1zvDdrK8NbArf6hVoleigmLCATfseSkgfSR1wNCury5LZlaNHa6MRchP
	 IkfEs86MaDjukE4hmryJ2I2vQEfnv5OPXAQbQP8jeAYPH9O6Zson2eiPpcJfoIjzAiYh5
	 ZsOI91k1v7OAYNrl34LbYdZMZL/lxUfB3GA4EsYGaP/O27x3FihmxV2cmTN567oEbkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826232;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=I/IdBidiz9L8FzYpaYPPy+urEvs7VueZln+tIhNyFks=;
	b=eJpJq9b9pxv834HyadyqwZ8sI2RPGZ7NjYp0lPcyjniSGIXuUNN0fY37n/3M8g7O9WHJ
	 cHfhtrbRgen29/V3jeqknHiAgJ52tRpIm81Seis1QqaOqVT9uUGt2VdBsXKF94gkun/XR
	 qJ52L3+BQL1Vx3j+r27ClMnZMtP4OTASmDf2TCIWnHAYYEewN5jGzB684+mbM0sfZJfqT
	 jB1TdgaR1O60S4T1jfoefQlhZul44CV/BajVy571yA/SkJa1zOCOcF2AzWMvaazOyQo+O
	 b7c5FcGubMWCoaMxTx03YmYDfT9V4MWUHNJdlZU0xpSdVycgDjpxl4sRI0gnab9lArQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=M0hx1b5J;
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CD47606A339
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CD47606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=M0hx1b5J
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261209142350euoutp01b5a0d665452b3a3a0f36ff1b89ca98b2~vm__ttWHa0039400394euoutp01o
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:23:50 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261209142350euoutp01b5a0d665452b3a3a0f36ff1b89ca98b2~vm__ttWHa0039400394euoutp01o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796826230;
	bh=I/IdBidiz9L8FzYpaYPPy+urEvs7VueZln+tIhNyFks=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=M0hx1b5JJuo99HKMShnhzC+hWiEMrQ9GKPlec4Lp8+EXmHLo8xJ/pHjPEx3C7lGt5
	 y2BdNxvCcl0746BAc/GeG956vWDyWwy+/Xz6USMaCU3J2ki/5t4Vax29JxfZKXabW6
	 eXmehWvxfHSRXjumFasY8PuSw8+lZxWNh23D3IRc=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261209142349eucas1p15d1fc4f0b4b215fe0fc2384046fdf254~vm__B6FVn1687216872eucas1p1Y;
	Wed,  9 Dec 2026 14:23:49 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261209142348eusmtip200ae1e1aed2b08a21bd03988a1d99fde~vm_9pPgVg0728307283eusmtip2Y;
	Wed,  9 Dec 2026 14:23:48 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Krzysztof Kozlowski
	<krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, Russell King <linux@armlinux.org.uk>
Subject: [PATCH 3/5] ARM: exynos: Don't instrument the MCPM cache disable
 code
Date: Wed,  9 Dec 2026 15:23:09 +0100
Message-ID: <20261209142316.2669067-4-m.szyprowski@samsung.com>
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
X-CMS-MailID: 20261209142349eucas1p15d1fc4f0b4b215fe0fc2384046fdf254
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261209142349eucas1p15d1fc4f0b4b215fe0fc2384046fdf254
X-EPHeader: CA
X-CMS-RootMailID: 20261209142349eucas1p15d1fc4f0b4b215fe0fc2384046fdf254
References: <20261209142316.2669067-1-m.szyprowski@samsung.com>
	<CGME20261209142349eucas1p15d1fc4f0b4b215fe0fc2384046fdf254@eucas1p1.samsung.com>

exynos_cpu_cache_disable() and exynos_cluster_cache_disable() are called
by the MCPM code to disable the data cache and exit the coherency, so
they, like the rest of the code running after them, must not do any
memory access, which is not intended there. The compiler instrumentation
is free to add such accesses: with CONFIG_KCOV_INSTRUMENT_ALL calls to
__sanitizer_cov_trace_pc() are emitted after the cache is disabled, with
CONFIG_GCOV_PROFILE_ALL the profile counters are updated there using
exclusive load/stores and with CONFIG_FUNCTION_TRACER calls to mcount
are added. Such accesses bypass the caches and the dirty lines which
might still be held there, so they can read stale data, get lost or even
hang on the exclusive access.

Fix this by disabling the instrumentation for the whole mcpm-exynos.o.

Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
 arch/arm/mach-exynos/Makefile | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm/mach-exynos/Makefile b/arch/arm/mach-exynos/Makefile
index 4d5cbb1d62a6..b9b9f6eabcef 100644
--- a/arch/arm/mach-exynos/Makefile
+++ b/arch/arm/mach-exynos/Makefile
@@ -33,3 +33,13 @@ CFLAGS_REMOVE_platsmp.o		= $(CC_FLAGS_FTRACE)
 
 obj-$(CONFIG_EXYNOS_MCPM)	+= mcpm-exynos.o
 CFLAGS_mcpm-exynos.o		+= -march=armv7-a
+
+# exynos_cpu_cache_disable() and exynos_cluster_cache_disable() run with the
+# data cache and coherency disabled, so they must not be instrumented, as that
+# might access memory (including by using exclusive load/stores).
+KCOV_INSTRUMENT_mcpm-exynos.o	:= n
+GCOV_PROFILE_mcpm-exynos.o	:= n
+KASAN_SANITIZE_mcpm-exynos.o	:= n
+KCSAN_SANITIZE_mcpm-exynos.o	:= n
+UBSAN_SANITIZE_mcpm-exynos.o	:= n
+CFLAGS_REMOVE_mcpm-exynos.o	= $(CC_FLAGS_FTRACE)
-- 
2.43.0

