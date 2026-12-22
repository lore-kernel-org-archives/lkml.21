Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940878;
	b=jceENzLHVh/NTWplXrz47ygzR0G+dwvXZtadozsA+PEE8ozsrkyqLlfyf/rg5M5tZTzN
	 Pnaz3v3qWzTP5hD1okTkCRCSvKXRM7dUNffI74g8rfb+mhHFWCdJFpjArkp/jedQsd5qx
	 ayZG5cF0DRAYn3p5gp4ONZKPqeM0yJ1tnH4JgmcBq4wextrt74GxJOW7rIb9Ih1KMzaEl
	 hU53niZzJ124qZew+ylgAazavlmErXXXH0G7rE/cayxwudCSXpUoUJImCtC3wWfuQUCIi
	 Dea/5hrr/rBFmPvM/8D0mjb9MWr7h70TCEPWlG8UAbCGECGGd0QzqRIg+9utFt4xlKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940878;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=4HBSbinLuhyd56R74RqIyUko1RNZRrKqHcOWzcxzZf0=;
	b=JVHqgaAoB/GiEVJX890DCehNd0DtwVCaWXjBSc3ptsDOn74j3JcRVZrTflSE7l60gKhx
	 N9/vWLVyLd6jsYj9oOTsDABJFR3RNNDOXUNPgn/LMuLRv6OLe6/An2gGbz5tibR9i1tbJ
	 15MC6/cvwjTVuSTAn+YP1H7RzdQr4ggGk15sgkMMstnVEQqQkEuj3DG/KHBUIbLHcHxMn
	 2f5QjrGv8Ba+SAxsLmL4420LPv+zSU9Vu3Uu/GxJAvDR0sny5uF+0zfSsrzwLHk2XR/D7
	 MzorgoPhKkspJth3NZNNaGi8B/D1f6HY85u1tiUcs8cGr71eStsOpqcdXSiFdUZBm5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 811C2606A338
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 811C2606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.2.5.213])
	by gateway (Coremail) with SMTP id _____8Cx+9GLZiprzTcrAA--.11941S3;
	Tue, 22 Dec 2026 20:01:15 +0800 (CST)
Received: from localhost.localdomain (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJBx6c2JZiprk1FAAA--.59190S2;
	Tue, 22 Dec 2026 20:01:14 +0800 (CST)
From: Bibo Mao <maobibo@loongson.cn>
To: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	iommu@lists.linux.dev,
	loongarch@lists.linux.dev
Subject: [PATCH 4/5] iommu/loongarch: Add LOONGARCH_IOMMU option in Kconfig
Date: Tue, 22 Dec 2026 20:00:56 +0800
Message-Id: <20261222120057.2134283-5-maobibo@loongson.cn>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20261222120057.2134283-1-maobibo@loongson.cn>
References: <20261222120057.2134283-1-maobibo@loongson.cn>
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
X-CM-TRANSID:qMiowJBx6c2JZiprk1FAAA--.59190S2
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7
	ZEXasCq-sGcSsGvfJ3UbIjqfuFe4nvWSU5nxnvy29KBjDU0xBIdaVrnUUvcSsGvfC2Kfnx
	nUUI43ZEXa7xR_UUUUUUUUU==

Add LOONGARCH_IOMMU option in Kconfig and Makefile.

Signed-off-by: Bibo Mao <maobibo@loongson.cn>
---
 drivers/iommu/Kconfig            |  1 +
 drivers/iommu/Makefile           |  1 +
 drivers/iommu/loongarch/Kconfig  | 13 +++++++++++++
 drivers/iommu/loongarch/Makefile |  2 ++
 4 files changed, 17 insertions(+)
 create mode 100644 drivers/iommu/loongarch/Kconfig
 create mode 100644 drivers/iommu/loongarch/Makefile

diff --git a/drivers/iommu/Kconfig b/drivers/iommu/Kconfig
index 85a8d7fdfa30..426005410340 100644
--- a/drivers/iommu/Kconfig
+++ b/drivers/iommu/Kconfig
@@ -197,6 +197,7 @@ source "drivers/iommu/arm/Kconfig"
 source "drivers/iommu/intel/Kconfig"
 source "drivers/iommu/hyperv/Kconfig"
 source "drivers/iommu/iommufd/Kconfig"
+source "drivers/iommu/loongarch/Kconfig"
 source "drivers/iommu/riscv/Kconfig"
 
 config IRQ_REMAP
diff --git a/drivers/iommu/Makefile b/drivers/iommu/Makefile
index 29a26d2a3af1..e444e05735a2 100644
--- a/drivers/iommu/Makefile
+++ b/drivers/iommu/Makefile
@@ -2,6 +2,7 @@
 obj-y += arm/ iommufd/
 obj-$(CONFIG_AMD_IOMMU) += amd/
 obj-$(CONFIG_INTEL_IOMMU) += intel/
+obj-$(CONFIG_LOONGARCH_IOMMU) += loongarch/
 obj-$(CONFIG_RISCV_IOMMU) += riscv/
 obj-$(CONFIG_GENERIC_PT) += generic_pt/fmt/
 obj-$(CONFIG_HYPERV) += hyperv/
diff --git a/drivers/iommu/loongarch/Kconfig b/drivers/iommu/loongarch/Kconfig
new file mode 100644
index 000000000000..065889339851
--- /dev/null
+++ b/drivers/iommu/loongarch/Kconfig
@@ -0,0 +1,13 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+config LOONGARCH_IOMMU
+	bool "LOONGARCH IOMMU Support"
+	depends on LOONGARCH && 64BIT
+	select IOMMU_API
+	help
+	  Support for implementations of the LOONGARCH IOMMU architecture that
+	  complements the LOONGARCH MMU capabilities, providing similar address
+	  translation and protection functions for accesses from I/O devices.
+
+	  Say Y here if the machine includes an IOMMU device implementing
+	  the LOONGARCH IOMMU architecture.
diff --git a/drivers/iommu/loongarch/Makefile b/drivers/iommu/loongarch/Makefile
new file mode 100644
index 000000000000..ee63912447f9
--- /dev/null
+++ b/drivers/iommu/loongarch/Makefile
@@ -0,0 +1,2 @@
+# SPDX-License-Identifier: GPL-2.0-only
+obj-$(CONFIG_LOONGARCH_IOMMU) += iommu.o
-- 
2.39.3

