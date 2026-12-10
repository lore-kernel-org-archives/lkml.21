Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925150;
	b=z1wozy0aCdIGme+DZ5Gmv/42wwJbjHCvVKc08m/cjLeUgz+kiVpLlhvIXZBFIn9zmQCy
	 caR5sE14ZZp9bu0q3ylfeXA02O1Ej5qMzZ6T2dLLxRbX9ZBp1BOv1HP64F4M97zkXidjX
	 eQPzlTbp6QEZCAzvEQJld92mEKd8kkqYuD2TtlloYf7TTJcCMQ/jmkQBsTpDw5KpeFzbe
	 tBMmAq1UP88arCDaI1LvCdRx1UFL9ScHx61wNwaDskZTBJaqvwSc0q7dESfursXV2rG25
	 m5GPf+trCiZPOqzAiAtIpnE7rbmCkyXNgR9EI+oc+7DMg+DB1lyO0ftEJqCdMLhsKEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=E7ZIOe+8rxVHD44M+SEMCcVaNI3ozmmagFilLpl+Td0=;
	b=VJzLY6cfNddgRyBcjayM5HUqbNfFqgBZNQ12Vi/ggcRyCTedxb5dwGsBpo98EJ6CYbgF
	 mKxzKEZolZ5WBjfxrFY1f91Fth2+u4iI7aKz9qdCn9lZBlqyxU3vSn/+3n+jO7lThC5dm
	 oyHe3Z6WN2rjBXBcOKtq1k4jVLv+uZItwhdydN/fKocHD8VwzR6k+kESOw16kyBlt9hpq
	 fv4s4D8AXBe6mMsCHdgMVX8jRZ7MzKqX75YeBUtNXhmrbsLhfyC0z+OtwefEjzANFLtDc
	 bUHnaPBS7+aH4qRTrJcG0XXv38XWEHPXzZxOX7j5cCjzjLrgIZszjtVXbIiBY8uEiwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RZp5p5N6;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1948606A6B3
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:52:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1948606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RZp5p5N6
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bc070a980bso486135e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:52:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925148; x=1797529948; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E7ZIOe+8rxVHD44M+SEMCcVaNI3ozmmagFilLpl+Td0=;
        b=RZp5p5N649Dt2JzYlhzImIZi/yl7AA2F5OS646EPLVVw1DWvaw5QVr2L3fwB/JL7YT
         hXxTYyzwr8O1QCvFI6cPpvMBjWDL8FHzVXwLJAHjE0kB3hz243JLxJAfEk4GZFGEtqzH
         LPh5fPl/TR7PB0SeJIYZgIgP1oReDAyW+2mwwGPyaIZ2OjrxxpbsiCuyiMHbv6od8h3F
         aXTB1P5HVl6gniQ4OXjaVRNV+HvrvGNPV1icCMrxdVyROzNMPzegJ9ZHVyhliCG3gf+1
         cAJdEUyhzb05kIniT4DI1+aSsCYTLHmLZHPfKr0+rRG8V3R7Y/Qw6Yy03FmAZ3ujYI56
         hwFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925148; x=1797529948;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E7ZIOe+8rxVHD44M+SEMCcVaNI3ozmmagFilLpl+Td0=;
        b=ILwbe8JUZYZZT6Ogrqk94glcbhNITMUtZe+TgriRSLi2yjvFiQkUuDyzvLLJDq0HpQ
         7RgIEQyzpdg6ykq982PkBI1VvOU+ppgE9aj+kN9FU2f9VkgKKB4gsJP9CWBltd3DQl72
         0wPxaUoU9irLlUyep2u9+S0lvhVI3GYiW6KqHDCiQzmO3e9i8GoOkyGJCaEWzOofD4t3
         +hjNafFJLlFbVsiRx9wSa6CKaZGFqRtpTM1R+2CTxnfv5WqfS+noCwdQLt1nfvZk5G3k
         SQ5XYJq5MlUX4Ktwe3/HarjIFHSJmXDHYgAEYxlYTV74rYRbrHn0Q4fSxFNE3fDR9JdK
         W2pA==
X-Forwarded-Encrypted: i=1; AL+hErF92aA62WllgWULBxxtht9vaNBeq7GQbxYf9cU0MR1l5PHadXTnZj2kWrjbVBvTorGWN+eqqGKJk+GltCs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+nnMWO2nrcvz5NL3TYW25DA8lMDeSMOaheBBCSrPV18DuFLkvB
	a5n1xQkAxhYsH4XQBLqiLr9/u+6fuwuz9OtI9EaxC/wm49tuNzGt5DtINxMb/rHMhehrWqUWS9G
	rvdXUgVAI48ldMy9sEuw1gA==
X-Received: from wmtf12.prod.google.com ([2002:a05:600c:8b4c:b0:4bc:1a56:a102])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600d:15:b0:4bc:245f:67ac with SMTP id 5b1f17b1804b1-4bc27a3df80mr1452485e9.30.1796925148095;
 Thu, 10 Dec 2026 09:52:28 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:05 +0000
In-Reply-To: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210175209.224169-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210175209.224169-6-vdonnefort@google.com>
Subject: [PATCH v4 5/9] dma-mapping: Introduce lendable-dma-pool
From: Vincent Donnefort <vdonnefort@google.com>
To: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, 
	akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, 
	sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, 
	thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, 
	linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
	iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

On arm64, when memory is lent to secure world (e.g. via Arm FF-A), fatal
CPU speculative reads can still occur while it retains a cacheable
direct mapping. Introduce the "lendable-dma-pool" reserved-memory CMA
pool to force PTE-level mappings with MEMBLOCK_PTEMAP in a specific
region instead of having to split the entire direct map to PTE-level.

Devices may use the pool via "memory-region" or "linux,cma-default":

  reserved-memory {
      #address-cells = <0x2>;
      #size-cells = <0x2>;
      ranges;

      linux,cma {
          compatible = "lendable-dma-pool";
          reusable;
          linux,cma-default;
          size = <0x0 0x4000000>;
      };
  };

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 kernel/dma/Kconfig    |  4 +++
 kernel/dma/Makefile   |  1 +
 kernel/dma/lendable.c | 78 +++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 83 insertions(+)
 create mode 100644 kernel/dma/lendable.c

diff --git a/kernel/dma/Kconfig b/kernel/dma/Kconfig
index 3830a63ae032..4139d9755571 100644
--- a/kernel/dma/Kconfig
+++ b/kernel/dma/Kconfig
@@ -192,6 +192,10 @@ config DMA_CMA
 
 if  DMA_CMA
 
+config DMA_LENDABLE
+	def_bool y
+	depends on OF_RESERVED_MEM
+
 config DMA_NUMA_CMA
 	bool "Enable separate DMA Contiguous Memory Area for NUMA Node"
 	depends on NUMA
diff --git a/kernel/dma/Makefile b/kernel/dma/Makefile
index 6977033444a3..6b257d82bd9b 100644
--- a/kernel/dma/Makefile
+++ b/kernel/dma/Makefile
@@ -4,6 +4,7 @@ obj-$(CONFIG_HAS_DMA)			+= mapping.o direct.o
 obj-$(CONFIG_DMA_OPS_HELPERS)		+= ops_helpers.o
 obj-$(CONFIG_ARCH_HAS_DMA_OPS)		+= dummy.o
 obj-$(CONFIG_DMA_CMA)			+= contiguous.o
+obj-$(CONFIG_DMA_LENDABLE)		+= lendable.o
 obj-$(CONFIG_DMA_DECLARE_COHERENT)	+= coherent.o
 obj-$(CONFIG_DMA_API_DEBUG)		+= debug.o
 obj-$(CONFIG_SWIOTLB)			+= swiotlb.o
diff --git a/kernel/dma/lendable.c b/kernel/dma/lendable.c
new file mode 100644
index 000000000000..2e93a0b673c1
--- /dev/null
+++ b/kernel/dma/lendable.c
@@ -0,0 +1,78 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Lendable DMA Contiguous Memory Pool
+ *
+ * Reserved-memory CMA pool compatible with "lendable-dma-pool" backed by
+ * MEMBLOCK_PTEMAP so its pages can be unmapped from the kernel direct map.
+ *
+ * Copyright (C) 2026 Google LLC
+ * Author: Vincent Donnefort <vdonnefort@google.com>
+ */
+
+#include <linux/cma.h>
+#include <linux/init.h>
+#include <linux/memblock.h>
+#include <linux/mm.h>
+#include <linux/of_reserved_mem.h>
+
+#include "contiguous.h"
+
+/*
+ * rmem_cma_ops returns -ENODEV on invalid DT properties so "shared-dma-pool"
+ * can fall back to rmem_dma_ops. "lendable-dma-pool" has no fallback, and
+ * of_reserved_mem treats -ENODEV as non-fatal (leaving the region reserved),
+ * so translate it to -EINVAL.
+ */
+static int __init rmem_lendable_err(int ret)
+{
+	return ret == -ENODEV ? -EINVAL : ret;
+}
+
+static int __init rmem_lendable_validate(unsigned long node, phys_addr_t *align)
+{
+	return rmem_lendable_err(rmem_cma_ops.node_validate(node, align));
+}
+
+static int __init rmem_lendable_fixup(unsigned long node, phys_addr_t base, phys_addr_t size)
+{
+	int ret;
+
+	if (!IS_ALIGNED(base | size, CMA_MIN_ALIGNMENT_BYTES))
+		return -EINVAL;
+
+	ret = rmem_lendable_err(rmem_cma_ops.node_fixup(node, base, size));
+	if (ret)
+		return ret;
+
+	return memblock_mark_ptemap(base, size);
+}
+
+static int __init rmem_lendable_setup(unsigned long node, struct reserved_mem *rmem)
+{
+	int ret = rmem_lendable_err(rmem_cma_ops.node_init(node, rmem));
+
+	if (ret)
+		memblock_clear_ptemap(rmem->base, rmem->size);
+
+	return ret;
+}
+
+static int rmem_lendable_device_init(struct reserved_mem *rmem, struct device *dev)
+{
+	return rmem_cma_ops.device_init(rmem, dev);
+}
+
+static void rmem_lendable_device_release(struct reserved_mem *rmem, struct device *dev)
+{
+	rmem_cma_ops.device_release(rmem, dev);
+}
+
+static const struct reserved_mem_ops rmem_lendable_ops = {
+	.node_validate	= rmem_lendable_validate,
+	.node_fixup	= rmem_lendable_fixup,
+	.node_init	= rmem_lendable_setup,
+	.device_init	= rmem_lendable_device_init,
+	.device_release	= rmem_lendable_device_release,
+};
+
+RESERVEDMEM_OF_DECLARE(cma_lendable, "lendable-dma-pool", &rmem_lendable_ops);
-- 
2.56.1.987.g2ec0ab4260-goog

