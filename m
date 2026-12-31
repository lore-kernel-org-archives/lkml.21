Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.68.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798680024;
	b=E3gnYSRSSZh2l5cYhFdVk8C74hlxV/lWvZue/kGYOfGKCQesGhcTNGitFu4X04zbb88J
	 Cpko2BK0jdufvPLSOcPEPCYetSgMySxjDJdirmSADEQN23nxCvxK6NeG5KfIKNuiONSCf
	 4VmHoCU0bb3UhHqHlOaaqmXZC5XFzb2amF3ARurDslTGMoQCxAVpu7BFt1772Lu0xnD+b
	 tFhUXs8DT0xSKRDdTPrcvcTClD264I/e39i3eGrRz4k2Q4LwrTRJDyfWh8yhMKSrez6xb
	 VSVrsk3Q5T0BppPPI2j13Rz1thQDWWAGboQKcIURGddoWk3O2xcp+WZIFI+vLefGdmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798680024;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=xlhyjyANXhJQZRS1j5w8JZkz8mdH43YNTHSl1OI1mDQ=;
	b=br+rlXoaPD1XQar/aKyR7TItO/rPF+QMKHbJc4Ux5c9ZjvqvVo9+3MFUcI7JQZgHWPxg
	 kq+tUB0CiHhOyd6EAZwNfhA6t/ex4cKJHx/zQ+12K4qpjKT6o+33jKi7UyUenHwClHxiY
	 vq+q2O91zheyvQddQpLIki+ryCcDur/9uWFhKh4IFgpMho95xDK0hEh+rtSs99TteFzs9
	 2LMTLqyTbMVfuKyKu2/gNdl/RACvKaCHCh+8YrewN/xu5t05c9tI2RjOJUAenVaBh1bMv
	 QhMw0GLcNb9WB1WR4L39JzJEsc0HAJhXxJ+5Sp0QEyAjgLfF8IVnxKeFYz9B821fPow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=WDoDfEuS;
	arc=none smtp.remote-ip=44.246.68.102
Received: from pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.68.102])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD6A8606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:20:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD6A8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=WDoDfEuS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798680023; x=1830216023;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=xlhyjyANXhJQZRS1j5w8JZkz8mdH43YNTHSl1OI1mDQ=;
  b=WDoDfEuSHBQuRCBUn/yz45xfvbW06wMcqufkpWjZsc05PQn+XLWfnQ1B
   nHzTYRvwMMO7ezw110NRxNn0WMtB3zcfoIQfegEVFZ51ZqkUiE1HDlUlN
   K0O6W0A2f01byEPQJpLB6pls6zkmbEVX5NRpCFACWnqiskDACimelbWnx
   WBFSnbCk6L3ziTULUB39OjBdOFIMQbWITeeBWdF0DrFvdX6Eu1ynrW65v
   YveVTZGrVxl4ALMFl8upQxoaWzTC2ddC0es+7mmCgqcE8lNOhmJQ7hz1Y
   GWU8FWZu1bFxBuIWVWpxJLUG8nQvsQQRoMvqQuo7P12GflRi91/4j0Ymt
   g==;
X-CSE-ConnectionGUID: IMd6XEkwTTevr9hR8CuFAw==
X-CSE-MsgGUID: WC14LEr1TiqQCxkpxBPYJw==
X-IronPort-AV: E=Sophos;i="6.29,136,1794873600"; 
   d="scan'208";a="38393704"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 01:20:23 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:14150]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.45.217:2525] with esmtp (Farcaster)
 id ebdbf550-ed37-4034-99af-7e13d86a4be4; Thu, 31 Dec 2026 01:20:23 +0000 (UTC)
X-Farcaster-Flow-ID: ebdbf550-ed37-4034-99af-7e13d86a4be4
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 31 Dec 2026 01:20:22 +0000
Received: from dev-dsk-siakmun-60002.pdx1.corp.amazon.com (10.191.224.191) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Thu, 31 Dec 2026 01:20:22 +0000
From: Zhuowen Chen <siakmun@amazon.com>
To: Marc Zyngier <maz@kernel.org>, Thomas Gleixner <tglx@kernel.org>
CC: Lorenzo Pieralisi <lpieralisi@kernel.org>, Radu Rendec <radu@rendec.net>,
	Narayana Murty N <nnmlinux@linux.ibm.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<nh-open-source@amazon.com>
Subject: [PATCH] irqchip/gic-v3-its: Release LPIs with unused PCI device MSI domains
Date: Thu, 31 Dec 2026 01:20:15 +0000
Message-ID: <20261231012016.76912-1-siakmun@amazon.com>
X-Mailer: git-send-email 2.47.3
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
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

The ITS driver allocates the LPIs for the complete MSI/MSI-X table of a PCI
device when the per-device MSI domain is created and releases them when the
domain is torn down. PCI/MSI normally retains the domain after the vectors
are disabled, so a device which stays bound to its driver holds on to its
LPIs even when it is unused.

When many VFs are bound to vfio-pci and assigned to guests one after the
other, this exhausts the LPI space and further VFs can't get interrupts.

Require the removal of unused MSI device domains for the GICv3 ITS, so that
the LPIs are released when MSI/MSI-X is disabled. That was also the case
before the ITS driver was converted to the .msi_teardown() callback.

GICv5 allocates LPIs per interrupt and is not affected.

Fixes: 713335b6ee29 ("irqchip/gic-v3-its: Implement .msi_teardown() callback")
Signed-off-by: Zhuowen Chen <siakmun@amazon.com>
---

Notes:
    Tested in QEMU (virt, GICv3 ITS) with 40 functions bound to vfio-pci, each
    with 2048 MSI-X vectors. Using them one after the other fails from the 29th
    on without this patch, because the LPI space is exhausted. With it all 40
    work, also with lockdep and KASAN enabled. Also tested on real hardware on
    top of v6.18, with the prerequisites backported.
    
    Based on Linus' tree, which has commit 8366eb6b68f4 ("PCI/MSI: Allow opt-in
    removal of unused device MSI domains"). It is not in tip irq/drivers yet.
    
    An LLM was used for the analysis, the patch, the changelog and the tests.

 drivers/irqchip/irq-gic-its-msi-parent.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/irqchip/irq-gic-its-msi-parent.c b/drivers/irqchip/irq-gic-its-msi-parent.c
index b2b9d2068bb14..255452bc10cd5 100644
--- a/drivers/irqchip/irq-gic-its-msi-parent.c
+++ b/drivers/irqchip/irq-gic-its-msi-parent.c
@@ -321,7 +321,7 @@ static bool its_v5_init_dev_msi_info(struct device *dev, struct irq_domain *doma
 
 const struct msi_parent_ops gic_v3_its_msi_parent_ops = {
 	.supported_flags	= ITS_MSI_FLAGS_SUPPORTED,
-	.required_flags		= ITS_MSI_FLAGS_REQUIRED,
+	.required_flags		= ITS_MSI_FLAGS_REQUIRED | MSI_FLAG_REMOVE_UNUSED_DOMAIN,
 	.chip_flags		= MSI_CHIP_FLAG_SET_EOI,
 	.bus_select_token	= DOMAIN_BUS_NEXUS,
 	.bus_select_mask	= MATCH_PCI_MSI | MATCH_PLATFORM_MSI,

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.47.3

