Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391143;
	b=XiYQ/UTUQ81v91QdOjib8hYX0P0NSwA2MD9JI8XQ0bJElBzCjb+KlZ8SJ1AHHrb53UkV
	 YyymJXT+7xNfCA+dySF0KVC0xC7Q9eHqp6u+v+ctfzR6S6cmC/fauyah6jVDOmVTfijq+
	 oWZByOIndHitY8dsn25BOekeYpiGJGsbT4YeA71CdGgKwHhU28sZ/AHROdlKBWD4xKBaN
	 l8yrMrin/anc49q9zdgRM1+uvRr8+1eNDYt35rwv/zf5T/G83D6RULj7NZWp2zBAU8zbM
	 XeRiq6sH6QV3XMweC5tXpEYUgprOUK8ysg2YksxV0Z25HNinUpRGQzIAFbt+1IDeuBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391143;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PaZ7iCs9yMSI4mfJw9kv2GqnRLiLow6rf1ja0UPcWgE=;
	b=ivS4JyCcIu8BPBZMwwkyvb4MaPGmTL5GEgbaoWrMwNufWJjYWNmepq+wYqNS8a0Ix7JK
	 wEMxsPekq1p4YFxkad8MGEutvznhwa7RzejPDOVB0Eg5KRHQ/NtL3/6TAKBkGkF9uvekh
	 oCchBz2guxTrSxROfKNqSisfq6V+QMkGBUvxQbxjP5OEbh0nxj6Z8znG7mKTgY+mIX+zE
	 6FRRV3dv+v3k3UG/fBIJMzMUeL5oVF2KQ2Mlh/XjtuZTIAKSCKW8EQA6xblh+ou1esL8q
	 1h+v7sIT1xED0/M3Ex+h+m9/yoTH/9vXGPBpdEWxdMqXMbVLX2griTRoMUm0+P+rllw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CJZkHuNJ;
	arc=none smtp.remote-ip=91.218.175.243
Received: from mta0.migadu.com (out-243.mta0.migadu.com [91.218.175.243])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D07B1606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 13:32:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D07B1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CJZkHuNJ
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=qA5tP/l+sLxX7okpM7Sr1Tel7sg17e9Z1Q2SUy8tVV4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796391139; v=1; x=1796995939;
 b=CJZkHuNJ/AkEup5vuJZawxD33TLOGHMBbGE9mo4DBHrmyr0D8b0POrpWdYTnOLoTjD+TgD9h
 m+sicCp6lL80AeKSY+Qt09ajWT0Gwixdj0XPre4T8VUmdSZ4FMmuai0yAgdGVJ+G1M6vetucLBL
 7sM7DI5ShFrX8csgZBLEpz9I=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id dc4c3b1ee66dca85;
	Fri, 04 Dec 2026 13:32:18 +0000
X-Mizu-Trace-ID: dc4c3b1ee66dca85
X-Migadu-Flow: FLOW_OUT
From: Andrew Jones <andrew.jones@linux.dev>
To: linux-riscv@lists.infradead.org,
	iommu@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	tomasz.jeznach@linux.dev,
	jgg@ziepe.ca,
	jgg@nvidia.com,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	anup@brainfault.org,
	tglx@kernel.org,
	kevin.tian@intel.com,
	fangyu.yu@linux.alibaba.com,
	nutty.liu@hotmail.com
Subject: [PATCH v8 6/6] iommu/dma: Enable IOMMU_DMA for 64-bit RISC-V
Date: Fri,  4 Dec 2026 14:31:06 +0100
Message-ID: <20261204133106.664239-7-andrew.jones@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204133106.664239-1-andrew.jones@linux.dev>
References: <20261204133106.664239-1-andrew.jones@linux.dev>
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

From: Tomasz Jeznach <tomasz.jeznach@linux.dev>

Enable IOMMU_DMA for 64-bit RISC-V now that the RISC-V
IOMMU driver supports MSI remapping.

32-bit is left out because the RISC-V IOMMU driver depends on 64BIT.

Signed-off-by: Tomasz Jeznach <tjeznach@rivosinc.com>
Signed-off-by: Andrew Jones <andrew.jones@oss.qualcomm.com>
Signed-off-by: Andrew Jones <andrew.jones@linux.dev>
Tested-by: Fangyu Yu <fangyu.yu@linux.alibaba.com>
Reviewed-by: Nutty Liu <nutty.liu@hotmail.com>
Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>
---
 drivers/iommu/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iommu/Kconfig b/drivers/iommu/Kconfig
index 85a8d7fdfa30..96b282ed38f9 100644
--- a/drivers/iommu/Kconfig
+++ b/drivers/iommu/Kconfig
@@ -151,7 +151,7 @@ config OF_IOMMU
 
 # IOMMU-agnostic DMA-mapping layer
 config IOMMU_DMA
-	def_bool ARM64 || X86 || S390
+	def_bool ARM64 || X86 || S390 || (RISCV && 64BIT)
 	select DMA_OPS_HELPERS
 	select IOMMU_API
 	select IOMMU_IOVA
-- 
2.56.1

