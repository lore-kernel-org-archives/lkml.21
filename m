Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940874;
	b=LRq6D1c0uxNUBSR73fdVoUnILocOooZOXeviExGyl0ODD9UxI2BweUS18bVcGAnCq7lo
	 uDoJXxfnuw/g9n1H5QtjTaE6tTGbFKoXPtndaxo2IS1wSxyWX3mIKNs37RMoWsmsCB28a
	 XLJSEk2zgDSZyw3itrRA9fnl7cmv75iF8oYOsJVlDCiFEIIxPMK8frBuQj19cE/Mr9LU4
	 BIoQ+PLL0RQFJotAXLxAAc8l1siC7k0FhjhT26cvUKaxYX0mBxE923xhTHSLNGtFnpoOL
	 4BtLeiFgk2Mb9D4KgIFogtWuOQMBHHu8WInAAWk63yUpiDtN/SjAeefCA5tNMdUaXMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940874;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=ShAkqLEKmdZtQoiGtnaL4OB3wgg81DEqq2J+AqhOUfg=;
	b=Ce7mqqsS1vf8RqK/EEt3B1iByPfWl2f4y2yrjwsZ/WhlDbXRtyeTUKYEZZ/ka/AoaW5S
	 /q/wjos520j9RmKSPxK3Fauhgbjlu0rUO4M3tGbPK4ExQHajwd/pWlWkp/IFDY1To4Pbe
	 wkZoG6fsNfi6/MqoZUn/2rQLqEngcQOspczid3leP9zqgKHonJ+dNTNQkbCh3/3/YnxM0
	 3lqey8cFKcOyaEiyzshOMHl3A9n2XJBnnJ+wZHuTJqoXAe+tiaMCY3Y5+danhuLrcMemS
	 kKRYBLfd8D3C8iaPxUl82El9xoS4LyDUQzKmw0bVBXGXSsVp9Jfl65JMqPKgpMMQ35Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9C9F9606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:01:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C9F9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.2.5.213])
	by gateway (Coremail) with SMTP id _____8BxLNKFZiprtjcrAA--.51824S3;
	Tue, 22 Dec 2026 20:01:09 +0800 (CST)
Received: from localhost.localdomain (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJCxe86DZiprjVFAAA--.59352S2;
	Tue, 22 Dec 2026 20:01:07 +0800 (CST)
From: Bibo Mao <maobibo@loongson.cn>
To: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	iommu@lists.linux.dev,
	loongarch@lists.linux.dev
Subject: [PATCH 0/5] iommu/loongarch: Add LoongArch IOMMU support
Date: Tue, 22 Dec 2026 20:00:52 +0800
Message-Id: <20261222120057.2134283-1-maobibo@loongson.cn>
X-Mailer: git-send-email 2.39.3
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
X-CM-TRANSID:qMiowJCxe86DZiprjVFAAA--.59352S2
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7
	ZEXasCq-sGcSsGvfJ3UbIjqfuFe4nvWSU5nxnvy29KBjDU0xBIdaVrnUUvcSsGvfC2Kfnx
	nUUI43ZEXa7xR_UUUUUUUUU==

This series add IOMMU support on LoonArch platform, currently IOMMU
hardware only supports 16 devices and 16 domain IDs per-IOMMU device,
IOMMU is mainly used for VFIO device pass-through to VMs with
IOMMU_DOMAIN_UNMANAGED type.

The first three patches add the IOMMU driver itself, first the core driver
and identity domain, then paging domain support, and finally the page
table mapping operations. The remaining two patches add Kconfig, and
MAINTAINERS for LoongArch IOMMU driver.

Bibo Mao (5):
  iommu/loongarch: Add IOMMU driver core
  iommu/loongarch: Add paging domain support
  iommu/loongarch: Add page table mapping support
  iommu/loongarch: Add LOONGARCH_IOMMU option in Kconfig
  MAINTAINERS: Add loongArch IOMMU driver entry

 MAINTAINERS                      |    7 +
 drivers/iommu/Kconfig            |    1 +
 drivers/iommu/Makefile           |    1 +
 drivers/iommu/loongarch/Kconfig  |   13 +
 drivers/iommu/loongarch/Makefile |    2 +
 drivers/iommu/loongarch/iommu.c  | 1169 ++++++++++++++++++++++++++++++
 drivers/iommu/loongarch/iommu.h  |  170 +++++
 7 files changed, 1363 insertions(+)
 create mode 100644 drivers/iommu/loongarch/Kconfig
 create mode 100644 drivers/iommu/loongarch/Makefile
 create mode 100644 drivers/iommu/loongarch/iommu.c
 create mode 100644 drivers/iommu/loongarch/iommu.h


base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.39.3

