Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925148;
	b=tvjOQhVHNsodR6B0aM6/ABkJ4F7amWFFI7P75CvbW2mUUFqg3o/yV/tVuqEf+FLtGnB7
	 RxfkUJ6zhAT5JrpvyhRXlw2L3zJJ/nfYM4shJd9ia9N1ZJ0jj1ZyKf7z2Sms3T06iJ7pk
	 W72eFEZLK5dKc5sDTAaYko/kMsJAIX+XLuibq3EN+t89Z22Fub3bptjfg4/Rj+9/2TzVx
	 GjFnN9cpDhLdcSFMoPUWJh7MD9ZrMiURm4HyCXYfc+C6uc3o3z20lEFKpln4dMyFxLsdL
	 RMu5tvK5K9kvDj8j1+eQit43gjsHxbpUDiB6a/suWia6LOepMwynM9McvHPsiIPPK+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=67hZ2DXa3XgPS+jAA+2lidRFIk+N7wdxWSZW7QN3qr0=;
	b=SMBuZp4DJFLw5UmCUSY0zY9TYY190D+4YEet/clf6xQX+S6MZ3fJpjM8T4mGNH8+u+4E
	 q6mURsED+RLJAUirqWGV7eqQvulxBu6h65iBbQfeDsI1PrPXDrdU/z4ztJWdc5iq39g24
	 k+aXA9mjq8sKZ4ER0QJ5wlxYNwgOu/RnD/7XsLhUQS83JKaYNO4U0LPOuLQVfxPG1ZLVr
	 D4VROC9B27rt6IfbvhX3hbtjoi8Tyt05F8ps8+pXL3s4X1FvzMtEMEkE8veGCRIyp4iu4
	 SYIAhjxKelOoq6+7tMR+QlnpRMdz0vPP7UIKN4WwPllWa2QIu/uEU2HA7vfwqv8/zuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jb8bSAfX;
	arc=none smtp.remote-ip=209.85.128.70
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A93F606A695
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A93F606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jb8bSAfX
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bbdd4beae6so7019155e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:52:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796925146; x=1797529946; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=67hZ2DXa3XgPS+jAA+2lidRFIk+N7wdxWSZW7QN3qr0=;
        b=jb8bSAfXCBQ72HNJerlVeIk2HO56ci2H4PKVevuyrMW+2IoxUdJD6w9tNOnnkYjU4D
         XV+y7CsbMfkJL5K23qonB5SZdFrBNE7GF6YyCD0GrFExK9wHpo8Twe85c2FaherlLpzj
         fNePilnsE8hnc0oZnzCROEhvVslEC90KeDZWbq0u6qHqpuksKSmwDObJOcZjLfCBVoYZ
         DwZbnf9VztiwoRmVnKUgyqjGPkPgZSwBhJG4Yjxnf1daY70Dk+DtF0/IlYXXEovm4CY2
         Cmt+m4OlqSYYflZ1iC8tVh3ivFMGeCfV0ZuY3UwdvJxX7uA6AjVF7ejF9DvP9ecFRsBb
         Jtng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925146; x=1797529946;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=67hZ2DXa3XgPS+jAA+2lidRFIk+N7wdxWSZW7QN3qr0=;
        b=VELz31L06GVD2WRwRJDbjqSUnVQC/cXn5QA5av+PyluEUJlDMJOWzBa+DhKJmwBCAD
         9soHX3RLTSg5+X5fdc6tQh+JG9njQGBgJK98miNAqhopkXOB5Q4PJ6rc5sQP6E+NCUEx
         6Ex+aGkqvvxmMHXLpsfxglcf5PfNZftooGd7cqRHMQa7NU7YSkG5XWCOx1Pmlf1AWClL
         SacMHN+vMq72Gp5GSbtwdJaTlVdEC725124H5GsvVMaur64J/L2G5TT5Yt8Ko2ED3naG
         HgqDJEJHwGg+k0tGReNXVP5FqN0u1XDkgvQcjObLjPzvBtW8vDWVJgbE9h1HxdTBv/SZ
         RXDQ==
X-Forwarded-Encrypted: i=1; AL+hErFt4QY/iHaN3LQ3QVu+MhSbDlH0LkXSZZ0qIvk2ysagVQSEP9kCg2rGdiWGwA3aR3r2VfuQ5y6IzksdvqM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9AWQoA3qJ+rnTAVyWtGuxdJDCFxuu7RuzGQaJ3qIOtNRzlUJaK
	t+Nq+2yTBB7vMqmP9LQSmj6dUcFWVH+kBJmWxB05+DgmJpxBI//gJtJDf2gxdTycF57On386ABv
	dPI3uHE5Aypwydn5G/edWeA==
X-Received: from wmtf12.prod.google.com ([2002:a05:600c:8b4c:b0:4bc:1a56:a102])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:6c8f:b0:4bc:1aec:987d with SMTP id 5b1f17b1804b1-4bc27a2e318mr1394465e9.14.1796925146457;
 Thu, 10 Dec 2026 09:52:26 -0800 (PST)
Date: Thu, 10 Dec 2026 17:52:03 +0000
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
Message-ID: <20261210175209.224169-4-vdonnefort@google.com>
Subject: [PATCH v4 3/9] dma-contiguous: Expose rmem_cma_ops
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

Expose rmem_cma_ops via a kernel/dma-private header so the upcoming
lendable-dma-pool reserved-memory handler can wrap the CMA callbacks
instead of duplicating them.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 kernel/dma/contiguous.c |  4 +++-
 kernel/dma/contiguous.h | 10 ++++++++++
 2 files changed, 13 insertions(+), 1 deletion(-)
 create mode 100644 kernel/dma/contiguous.h

diff --git a/kernel/dma/contiguous.c b/kernel/dma/contiguous.c
index 90937dc7c627..22d6e54aea35 100644
--- a/kernel/dma/contiguous.c
+++ b/kernel/dma/contiguous.c
@@ -46,6 +46,8 @@
 #include <linux/cma.h>
 #include <linux/nospec.h>
 
+#include "contiguous.h"
+
 #ifdef CONFIG_CMA_SIZE_MBYTES
 #define CMA_SIZE_MBYTES CONFIG_CMA_SIZE_MBYTES
 #else
@@ -578,7 +580,7 @@ static int __init rmem_cma_setup(unsigned long node, struct reserved_mem *rmem)
 	return 0;
 }
 
-static const struct reserved_mem_ops rmem_cma_ops = {
+const struct reserved_mem_ops rmem_cma_ops = {
 	.node_validate  = rmem_cma_validate,
 	.node_fixup	= rmem_cma_fixup,
 	.node_init	= rmem_cma_setup,
diff --git a/kernel/dma/contiguous.h b/kernel/dma/contiguous.h
new file mode 100644
index 000000000000..9b1fdbfc794f
--- /dev/null
+++ b/kernel/dma/contiguous.h
@@ -0,0 +1,10 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _KERNEL_DMA_CONTIGUOUS_H
+#define _KERNEL_DMA_CONTIGUOUS_H
+
+#ifdef CONFIG_OF_RESERVED_MEM
+struct reserved_mem_ops;
+extern const struct reserved_mem_ops rmem_cma_ops;
+#endif
+
+#endif /* _KERNEL_DMA_CONTIGUOUS_H */
-- 
2.56.1.987.g2ec0ab4260-goog

