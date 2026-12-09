Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826231;
	b=wdY5c1v61BxdIrSMN7y+WO7NV5mrxxFCE+9S9oRAwiojtYxxebtWSIX2Y9Yck6lPU0PU
	 3NZKDvGvQehEzRS7N6c2hFeAnwNBKYjZ5ZIzAK+KGP3bmhfmOjKY6cpyJLYFhy3NyhBJ1
	 Ym7/M8JvL+/u+C7MH2W0nfZSRKyEZTPFIl2j1l6/Z8YnSTrXvgPZiWe3KQhBg0mgGpL2M
	 /341FEgznQdllXO0DDF08I3KXZAdGpYFJWaEeWWNbEHZ7PKhIJsjbb0c8P2A2VpILwUMC
	 6wJLXJ1cgsW1GlRqovB0PhVRelcpHgC+RBnXxpyR9RhPRg3uN9kWoHz4Z6tYPphESww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826231;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=v0K38ZznNYSLQdigKMa4s/cgQI2s5r5+NZlF/aTX2Ro=;
	b=n0OBJ2nfj2Oa3xurCVtR+g+hxoHIRsuO6BAb6KAIpoMGHk3Ml/Q20qviVUwGiA2jEPYb
	 tnkODnFl1NrsH4CCfkySvyl4WNsHtb1lz8QJ2s1f9NQ/NqMl9Jyo44z+4P7zSxH6IL3oV
	 tHNkjdgwxPfoNa7em0Bh6ZyPWl9B9nbtR1GwSx4AaiwWkLodgXhQtNsdO2duP2Tq7Clbs
	 S+yF3qJeXc5UP+MVz8wdBaFvd4mIHBiV+YiIJo9sdmS1VEqv2GWA/3gYVyUy0IIjqxcgE
	 1gzr6gi4r82XVgZOZX9H9BzlIVEeqN2K1QzWnxkklp1DdULaBhXheWrEDz4vZ5yll8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=FjlY85AH;
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E0AE606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E0AE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=FjlY85AH
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261209142348euoutp0138842e4d42c36a7542695d4e620b3a10~vm_8337FM0039400394euoutp01m
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:23:48 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261209142348euoutp0138842e4d42c36a7542695d4e620b3a10~vm_8337FM0039400394euoutp01m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796826228;
	bh=v0K38ZznNYSLQdigKMa4s/cgQI2s5r5+NZlF/aTX2Ro=;
	h=From:To:Cc:Subject:Date:References:From;
	b=FjlY85AHLueLxRQPT3Cp4FZrhaWBRsNgK4g6tNnnN/xNVtehisBHHfEKaMo7csACd
	 L6pwCg68Pt0pYUpT1FQP0VdZpVoXX72am0QRRofSEV3Co9YwsNlB+Ex01L7TXjD4pH
	 Gb6XFsu+gPOUpd7wl7O+mp0N6+DTuvotSLY2dIuM=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261209142347eucas1p125881a158ff485d0ae2de081d5a58bd5~vm_8mNEiR1687116871eucas1p1Y;
	Wed,  9 Dec 2026 14:23:47 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261209142347eusmtip270550b121d2a72e2bc27d989741e3000~vm_8MuzPr1081610816eusmtip2f;
	Wed,  9 Dec 2026 14:23:47 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Krzysztof Kozlowski
	<krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, Russell King <linux@armlinux.org.uk>
Subject: [PATCH 0/5] ARM: Exynos: Don't instrument the power down code
Date: Wed,  9 Dec 2026 15:23:06 +0100
Message-ID: <20261209142316.2669067-1-m.szyprowski@samsung.com>
X-Mailer: git-send-email 2.43.0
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
X-CMS-MailID: 20261209142347eucas1p125881a158ff485d0ae2de081d5a58bd5
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261209142347eucas1p125881a158ff485d0ae2de081d5a58bd5
X-EPHeader: CA
X-CMS-RootMailID: 20261209142347eucas1p125881a158ff485d0ae2de081d5a58bd5
References: <CGME20261209142347eucas1p125881a158ff485d0ae2de081d5a58bd5@eucas1p1.samsung.com>

Hi All,

Code that powers down a CPU with the data cache disabled and the SMP
coherency switched off (the Exynos coupled AFTR, CPU hotplug and MCPM
power down paths) must not do any memory access that is not intended
there. The compiler instrumentation is free to add some: calls to
__sanitizer_cov_trace_pc() with KCOV, profile counters updated with
exclusive load/stores with GCOV and calls to mcount with the function
tracer. Such accesses bypass the caches, so they can read stale data, get
lost or even hang on the exclusive access.

Instrumenting only individual functions is not enough, as the code uses
static inline helpers (MMIO accessors, cache maintenance), which get
instrumented too, and the __cpuidle annotation doesn't disable KCOV with
GCC older than 12. So these patches disable the instrumentation for the
whole objects, like it is already done for the function tracer in
mcpm_entry.o:

Patch #1 fixes exynos_wfi_finisher() (pm.o), used by the coupled AFTR
mode. It is based on the "Fix long-standing issues in legacy
exynos-cpuidle driver" series.

Patch #2 fixes exynos_cpu_die() (platsmp.o), used for CPU hotplug.

Patch #3 fixes the Exynos MCPM cache disable callbacks (mcpm-exynos.o).

Patch #4 fixes the common MCPM power down code (mcpm_entry.o).

Patch #5 fixes the CCI port control code (arm-cci.o), which is called by
the Exynos MCPM callback after the cache is disabled.

Note: these patches have been developed with the help of an LLM-based
coding assistant under author's supervision. They have been tested only
by building with KCOV_INSTRUMENT_ALL, GCOV_PROFILE_ALL and the function
tracer enabled using GCC 13 and clang and checking the disassembly of
the affected functions for instrumentation after the data cache is
disabled.


Best regards
Marek Szyprowski, PhD
Samsung R&D Institute Poland


Patch summary:

Marek Szyprowski (5):
  ARM: exynos: Don't instrument the AFTR power down code
  ARM: exynos: Don't instrument the CPU hotplug code
  ARM: exynos: Don't instrument the MCPM cache disable code
  ARM: mcpm: Don't instrument the power down code
  bus: arm-cci: Don't instrument the port control code

 arch/arm/common/Makefile      |  8 ++++++++
 arch/arm/mach-exynos/Makefile | 31 +++++++++++++++++++++++++++++++
 drivers/bus/Makefile          |  9 +++++++++
 3 files changed, 48 insertions(+)

-- 
2.43.0

