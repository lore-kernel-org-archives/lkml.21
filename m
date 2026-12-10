Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.128.198.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896924;
	b=Uw4ZKxNTyU94QR8w8oBBRwIYDWME6Dp0HlPjCelosIg0RzFaREI8r9eVSJqCQqG7GPxO
	 IUcGEqgRQ/Qowo3u5/qpydSsq0iTOYxt8dp5nxe8EgurrtmhP6XyzN5gCncUTgI8JAnTT
	 k0gnp5J/f6AI42pyN65BEf1lNyFG4zSs/+lzS87VihImIX0mCr6u2At5N7DOdET3Trv+c
	 1TigGIoJexYcWx7dwUPrw2x5Hm/1nmeK2NglW/Fge5/zemOkYkkOnf2RSv0GtKsJczeSs
	 lTzgdraBhB3AKBUUDVHigcRzJ47WWKezjaJHID7ZwN5J9WT+zVzKcPJtmJ4xHR8+KOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896924;
	h=DMARC-Filter:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-DKIM-Results:X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL;
	bh=ZpwdshecmjC+N5u4NZiWcKpP467nlgfRm1Maox2EeIg=;
	b=TjKgRob5PMZ2bCd+6snh8CvqNYXJqiV/Dmvi89wUMhQnWTRoczOUki/szl9nG+SmDRlT
	 mzgbFYzKsCeqcEOtVV+72C4RMVjWnZdBPWEOBqAFoy/jlJnKjQXnsBXQwWZjnSSUBrrZH
	 BMIqy4O9317xq0yr1bFmlvLUsaAzhxNpwkcBUq18ofIFjCDE0entGERujp4pPI76sATAu
	 yMNUCpvY5vbCzkgzEk+RbHFK9o1kuws+h3fC2bMAysxf4CePpGMUy8hIg//N5QUhxMn5U
	 SWNTBJZdgrevKZlZ724kovWLQnJszQYCV96/JgY/CiQ5JLaIsmjC7lh4GmuQl/ozqQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andestech.com;
	spf=pass smtp.mailfrom=andestech.com;
	arc=none smtp.remote-ip=220.128.198.184
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7083760A2635;
	Thu, 10 Dec 2026 10:01:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7083760A2635
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andestech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andestech.com
Received: from mail.andestech.com (atcpcs55.andestech.com [10.0.1.155])
	by Atcsqr.andestech.com with ESMTPS id 6BAA0e8k065768
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 18:00:40 +0800 (+08)
	(envelope-from randolph@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs55.andestech.com
 (10.0.1.155) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Thu, 10 Dec
 2026 18:00:40 +0800
Received: from swlinux02.andestech.com (10.0.15.183) by ATCPCS34.andestech.com
 (10.0.1.134) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.39; Thu, 10 Dec
 2026 18:00:40 +0800
From: Randolph Lin <randolph@andestech.com>
To: Conor Dooley <conor@kernel.org>
CC: Jonathan Cameron <jic23@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
        Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
        Geert Uytterhoeven
	<geert+renesas@glider.be>,
        Magnus Damm <magnus.damm@gmail.com>,
        Lad Prabhakar
	<prabhakar.mahadev-lad.rj@bp.renesas.com>,
        Randolph Lin
	<randolph.sklin@gmail.com>,
        <linux-riscv@lists.infradead.org>, <devicetree@vger.kernel.org>,
        <linux-renesas-soc@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        Mina Hui-Min Chou <minachou@andestech.com>,
        Randolph Lin <randolph@andestech.com>
Subject: [PATCH v3 10/16] cache: andes_llcache: register cache ops only when the errata needs them
Date: Thu, 10 Dec 2026 18:00:02 +0800
Message-ID: <20261210100008.3628967-11-randolph@andestech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210100008.3628967-1-randolph@andestech.com>
References: <20261210100008.3628967-1-randolph@andestech.com>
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
Content-Type: text/plain
X-ClientProxiedBy: ATCPCS33.andestech.com (10.0.1.100) To
 ATCPCS34.andestech.com (10.0.1.134)
X-DKIM-Results: atcpcs55.andestech.com; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL:Atcsqr.andestech.com 6BAA0e8k065768

From: Mina Hui-Min Chou <minachou@andestech.com>

The driver registers its CCTL-based cache ops whenever
riscv_cbom_block_size is non-zero. On Andes cores with Zicbom, it holds
the Zicbom block size, so the CCTL ops would override the standard
Zicbom CMO.

The Andes errata sets riscv_cbom_block_size to 1, which is not a real
block size, when the core needs CCTL-based cache maintenance. Name this
value ANDES_CBOM_CCTL_MARKER in a new linux/soc/andes/cache.h, with
andes_set_cctl_cmo_needed() for the errata to set it and
andes_cctl_cmo_needed() for the driver to check it, and only register
the cache ops when andes_cctl_cmo_needed() is true.

Do this check before looking up the LLC node, so the driver does
nothing on platforms that do not need it.

When the errata needs the CCTL ops but the devicetree has no available
LLC node, the driver cannot register them, and non-coherent DMA runs
without cache maintenance. The errata has already called
riscv_noncoherent_supported() by then, so arch_setup_dma_ops() does not
warn about it either. Warn in the driver instead.

Signed-off-by: Mina Hui-Min Chou <minachou@andestech.com>
[randolph@andestech.com: name the marker, warn on a missing LLC node]
Co-developed-by: Randolph Lin <randolph@andestech.com>
Signed-off-by: Randolph Lin <randolph@andestech.com>
---
 arch/riscv/errata/andes/errata.c |  8 ++++++--
 drivers/cache/andes_llcache.c    | 18 +++++++-----------
 include/linux/soc/andes/cache.h  | 27 +++++++++++++++++++++++++++
 3 files changed, 40 insertions(+), 13 deletions(-)
 create mode 100644 include/linux/soc/andes/cache.h

diff --git a/arch/riscv/errata/andes/errata.c b/arch/riscv/errata/andes/errata.c
index dcc9d1ee5ffd..015a07aef413 100644
--- a/arch/riscv/errata/andes/errata.c
+++ b/arch/riscv/errata/andes/errata.c
@@ -9,6 +9,7 @@
 
 #include <linux/memory.h>
 #include <linux/module.h>
+#include <linux/soc/andes/cache.h>
 
 #include <asm/alternative.h>
 #include <asm/cacheflush.h>
@@ -57,8 +58,11 @@ static void errata_probe_iocp(unsigned int stage, unsigned long arch_id, unsigne
 	if (!ax45mp_iocp_sw_workaround())
 		return;
 
-	/* Set this just to make core cbo code happy */
-	riscv_cbom_block_size = 1;
+	/*
+	 * riscv_noncoherent_supported() needs a non-zero riscv_cbom_block_size,
+	 * which andes_set_cctl_cmo_needed() sets.
+	 */
+	andes_set_cctl_cmo_needed();
 	riscv_noncoherent_supported();
 }
 
diff --git a/drivers/cache/andes_llcache.c b/drivers/cache/andes_llcache.c
index 117e2fba474b..0b22a4e833c1 100644
--- a/drivers/cache/andes_llcache.c
+++ b/drivers/cache/andes_llcache.c
@@ -11,6 +11,7 @@
 #include <linux/io-64-nonatomic-lo-hi.h>
 #include <linux/of_address.h>
 #include <linux/of_platform.h>
+#include <linux/soc/andes/cache.h>
 #include <linux/soc/andes/csr.h>
 
 #include <asm/dma-noncoherent.h>
@@ -176,25 +177,20 @@ static int __init andes_cache_init(void)
 	struct resource res;
 	int ret;
 
+	if (!andes_cctl_cmo_needed())
+		return 0;
+
 	struct device_node *np __free(device_node) =
 		of_find_matching_node(NULL, andes_cache_ids);
-	if (!of_device_is_available(np))
+	if (!of_device_is_available(np)) {
+		pr_warn("No Andes LLC node, non-coherent DMA has no cache maintenance\n");
 		return -ENODEV;
+	}
 
 	ret = of_address_to_resource(np, 0, &res);
 	if (ret)
 		return ret;
 
-	/*
-	 * If IOCP is present on the Andes core riscv_cbom_block_size
-	 * will be 0 for sure, so we can definitely rely on it. If
-	 * riscv_cbom_block_size = 0 we don't need to handle CMO using SW any
-	 * more so we just return success here and only if its being set we
-	 * continue further in the probe path.
-	 */
-	if (!riscv_cbom_block_size)
-		return 0;
-
 	andes_priv.llc_base = ioremap(res.start, resource_size(&res));
 	if (!andes_priv.llc_base)
 		return -ENOMEM;
diff --git a/include/linux/soc/andes/cache.h b/include/linux/soc/andes/cache.h
new file mode 100644
index 000000000000..486ddf06e764
--- /dev/null
+++ b/include/linux/soc/andes/cache.h
@@ -0,0 +1,27 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Copyright (C) 2026 Andes Technology Corporation.
+ */
+#ifndef __LINUX_SOC_ANDES_CACHE_H
+#define __LINUX_SOC_ANDES_CACHE_H
+
+#include <linux/cacheflush.h>
+#include <linux/types.h>
+
+/*
+ * riscv_cbom_block_size value that marks a core that needs the CCTL cache
+ * ops of the Andes LLC driver. It is not a real block size.
+ */
+#define ANDES_CBOM_CCTL_MARKER	1
+
+static inline void andes_set_cctl_cmo_needed(void)
+{
+	riscv_cbom_block_size = ANDES_CBOM_CCTL_MARKER;
+}
+
+static inline bool andes_cctl_cmo_needed(void)
+{
+	return riscv_cbom_block_size == ANDES_CBOM_CCTL_MARKER;
+}
+
+#endif /* !__LINUX_SOC_ANDES_CACHE_H */
-- 
2.34.1

