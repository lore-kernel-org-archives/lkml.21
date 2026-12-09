Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826233;
	b=N856Tnk08cetkMwHPtffgs0QYhL0cLQ7dG33TWDPXkh6+8FmHdt47IJhYYOPG8BYnWQi
	 vdOYp85jy2crCYwGK+mBmfdYDziQW/CckFXAiNQfDqGLuavZp+NhscD0wY3ZDEFbH7+1V
	 fU74vdyKJf7gI+23lEwksyjj45Y6iWxmalkAqqKv6NNuslqsiWZm+cdbx2+xPTsLKvt+M
	 85+vzjvpacABIbNDcq+pthX7ijLwnqnkBw1IhjAi9J9AQoxUYJWswPOk9Ht3IvSXsFQ5N
	 4V9rn91KwAo7/RJd2tUxw5u33z3A8a1bJgXPILcP+T/OZtmlxRlobtU+xfbImjlYDXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826233;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=SjZY3B4zI+vjVD0PJTDK4IL6677wfjQSgXn2FgZbTdU=;
	b=oWs41erKQHuP804r1SonGsZpp9lCDIlRYhYXJ1oYgG4/TTKwuCIUGVN7hJKSY/t6NKdm
	 q7c0RC8uVjxpzpDmLY/TeBXwuV34xAgzbu2EBinUWe826lBFBH2yUruhb9vd3J/7bK7Bg
	 uR3nn0ugvAjqkWz0l5Zbti3m/lxpvJCQLeuSWExdeTCnIhjUvVKeY61V3/Q6t7TfYMb2U
	 oOlAC1lSVu2dLGyITQ5Usdjak14Sn2cgXKY04EBcntc+dmoP0uKAusePOhnmv7TZLmacR
	 DkxGp/TFHlhdaAaqc4UDIF71P5qVWjX4IciZ3Xj/5NxpAUnrj+lHta8tw5QHSghr0QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b="TP2oxL/k";
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CBA0606A6A3
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CBA0606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=TP2oxL/k
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261209142350euoutp027936ee8ca7acca08dd5837af1dd6b4b0~vm_-PosD02224222242euoutp026
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:23:50 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261209142350euoutp027936ee8ca7acca08dd5837af1dd6b4b0~vm_-PosD02224222242euoutp026
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796826230;
	bh=SjZY3B4zI+vjVD0PJTDK4IL6677wfjQSgXn2FgZbTdU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=TP2oxL/kXT7YmbZf9LYLD7FQs8RJUGEkbBkIsvhKoNAT/bIC/+2bK1fkpMo3OoaSn
	 hEBWJp4z4OBzy2kaZSNbkT1opUw+O8RXePEDHBTomDFVjxefpUUETrHWalrNCcsDMF
	 zrL4uAfUDxVjBokT2hCl92TksV4LVR9kS09W7tzo=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261209142350eucas1p261ab68b7b6634e4326f563182045ae78~vm___3xmr2281922819eucas1p2M;
	Wed,  9 Dec 2026 14:23:50 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261209142349eusmtip2cb38c6e1f3a344820348e38b91436cf3~vm__liwL11071610716eusmtip20;
	Wed,  9 Dec 2026 14:23:49 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Krzysztof Kozlowski
	<krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, Russell King <linux@armlinux.org.uk>
Subject: [PATCH 5/5] bus: arm-cci: Don't instrument the port control code
Date: Wed,  9 Dec 2026 15:23:11 +0100
Message-ID: <20261209142316.2669067-6-m.szyprowski@samsung.com>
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
X-CMS-MailID: 20261209142350eucas1p261ab68b7b6634e4326f563182045ae78
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261209142350eucas1p261ab68b7b6634e4326f563182045ae78
X-EPHeader: CA
X-CMS-RootMailID: 20261209142350eucas1p261ab68b7b6634e4326f563182045ae78
References: <20261209142316.2669067-1-m.szyprowski@samsung.com>
	<CGME20261209142350eucas1p261ab68b7b6634e4326f563182045ae78@eucas1p2.samsung.com>

cci_disable_port_by_cpu() is called by the platform MCPM code right after
the data cache is disabled and the coherency is exited, so it must not
do any memory access, which is not intended there, as the comment above
the code says. The functions are marked as notrace, which keeps only
the function tracer away. The compiler can add other instrumentation:
with CONFIG_KCOV_INSTRUMENT_ALL calls to __sanitizer_cov_trace_pc() are
emitted in the function and in the static inline helpers it uses, with
CONFIG_GCOV_PROFILE_ALL the profile counters are updated there using
exclusive load/stores. Such accesses bypass the caches and the dirty
lines which might still be held there, so they can read stale data, get
lost or even hang on the exclusive access.

Fix this by disabling the instrumentation for the whole arm-cci.o.

Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
 drivers/bus/Makefile | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/bus/Makefile b/drivers/bus/Makefile
index a01f97fef3e8..e8399ad28204 100644
--- a/drivers/bus/Makefile
+++ b/drivers/bus/Makefile
@@ -5,6 +5,15 @@
 
 # Interconnect bus drivers for ARM platforms
 obj-$(CONFIG_ARM_CCI)		+= arm-cci.o
+# The CCI port control code is called with the data cache and coherency
+# disabled, so it must not be instrumented, as that might access memory
+# (including by using exclusive load/stores).
+KCOV_INSTRUMENT_arm-cci.o	:= n
+GCOV_PROFILE_arm-cci.o		:= n
+KASAN_SANITIZE_arm-cci.o	:= n
+KCSAN_SANITIZE_arm-cci.o	:= n
+UBSAN_SANITIZE_arm-cci.o	:= n
+CFLAGS_REMOVE_arm-cci.o		= $(CC_FLAGS_FTRACE)
 obj-$(CONFIG_ARM_INTEGRATOR_LM)	+= arm-integrator-lm.o
 obj-$(CONFIG_HISILICON_LPC)	+= hisi_lpc.o
 obj-$(CONFIG_BRCMSTB_GISB_ARB)	+= brcmstb_gisb.o
-- 
2.43.0

