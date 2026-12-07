Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626058;
	b=M+W0PYEtHDUdkH3oxZg/l7Gb0iSPF6QkBtzPtlzfQstJPyseF5pdKKJE6O6aqseLCAlP
	 JEYVd+dAKGRi3lWaiiIRUNSVl9EqKTSiKNKKOLxxG1p0efq9U25osgJ1Jyr29tD+O2aC7
	 NI0YJ/0Tg34HEAYufoQcutneVdF2oeUok9mSjy8lxBh0OjVJ3X/w8VVAdoFmqxW4fB7g/
	 Jh2pV0jtWe/3NxE44hIxB+0/67NcYxGJfxOqQYpWc1umzs/q8AzpakEjspfJ7EcIpdB+H
	 vFfojVS6AsRtL6+bZ3CF7rUoAy2kQE4Oh0D7BEeb7UqUIlp/MsTJB/iOgjWqCAKROuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626058;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EW+FY+4Lo5iLxYLBjZpIi4AqCUQdAe+/51yitd1lDhg=;
	b=shoNPeQudhMQMqzMgrJqrWFJBSNOWeV1yajNBe6OLFwLbSNMJ8calBivLnBZR5ovwkTA
	 7e4v1xLCdnT5rb420Kil4djmBvotODUZtGlHceQgCL0zl81pi5cRq9+YgqLyFIYtukbEo
	 ZRXLtD/xSIvOoBJBDMhgtAccoMIB+bo4ZM6Xw5PabbIpMT2k2Lintvfx1LkNLT4v1vVWM
	 WHP83BQpeXIM3m9gdo2/8DT/06aS+pnLiBcMgX+mKQsRwIHMSf8FRk2S9PJCeHTy9r0gF
	 XQ0ZUWBIbtTlT1FjseyvZU1bXZFG8dfratJDTG3ZU9Xv1xuIXWvRSg3RC4ZHVfLPHJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XhfTY+J2;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D44606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 06:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8D44606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XhfTY+J2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796626058; x=1828162058;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=EW+FY+4Lo5iLxYLBjZpIi4AqCUQdAe+/51yitd1lDhg=;
  b=XhfTY+J2q+v3vxK4Y7sWCkGJFXYeA/nJXBAaArh3RY2fSR8nBrfEykCH
   jafRJo7/xvh3BJK3DLpEGMukEEbJ9I439347dFBzlBI+J1mcawb68gWYi
   L2NHeK3qxMRpRpxH+wGIWG36Xyq9eJkpUoACRJuguYNyDivIKZ/gBFvAZ
   QQQqc4kEgVycA/IA8DX5p8VD1kazBLTVsFJTGgvEGvbovzRovky1wjfBX
   alznfp7a52FlLb2YKqXenx/SXt0CnArUkmDc5IUrXTGQF5t/n08v0S3Zb
   umpcQroS/04SeHb+kWb5h3vPusMXjBzkoPluOtmqh5dw5olvfk9TCPtzS
   g==;
X-CSE-ConnectionGUID: cTG4GD7SQ/yeVm3S24cmQA==
X-CSE-MsgGUID: 4mdrwB6ATnekUsATKKqsOQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5415210"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5415210"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 22:47:37 -0800
X-CSE-ConnectionGUID: iFvvX9a+Q+uHDaloVZIapg==
X-CSE-MsgGUID: IhQOiPYvQkqBKpGkJdz/mw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14641639"
Received: from allen-box.sh.intel.com ([10.239.48.101])
  by orviesa007.jf.intel.com with ESMTP; 06 Dec 2026 22:47:36 -0800
From: Lu Baolu <baolu.lu@linux.intel.com>
To: Joerg Roedel <joro@8bytes.org>
Cc: Elkin Cruz <elkin@google.com>,
	Ahmed Abdelfattah <me@ahmedabdelfattah.dev>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/7] iommu/vt-d: Set up scalable mode context entries for DMA aliases
Date: Mon,  7 Dec 2026 14:34:13 +0800
Message-ID: <20261207063418.2193300-3-baolu.lu@linux.intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207063418.2193300-1-baolu.lu@linux.intel.com>
References: <20261207063418.2193300-1-baolu.lu@linux.intel.com>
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

From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>

In scalable mode, devices behind a PCIe-to-PCI bridge can't do DMA at
all. Their requests carry the bridge's alias requester ID, and the
context entry for that ID is never written, so every request faults:

  DMAR: [DMA Read NO_PASID] Request device [0000:02:00.0]
    fault addr 0xfffff000 [fault reason 0x02]
    Present bit in context entry is clear

pci_pasid_table_setup() and pci_pasid_table_teardown() only act when
they are called for the device itself. pci_for_each_dma_alias() reports
an alias that comes from an upstream bridge with the bridge as @pdev,
so these aliases are skipped. An identity domain doesn't help either,
as the device still needs the context entry.

Legacy mode is fine, because domain_context_mapping_cb() and
domain_context_clear_one_cb() have no such check, and the same check
was already removed from the pass-through path in commit 64f792981e35
("iommu/vt-d: Remove device comparison in context_setup_pass_through_cb").

Drop it from both callbacks, so the alias context entry points to the
device's PASID table and is cleared again when the device is released.

Fixes: 301f1a80487f ("iommu/vt-d: Setup scalable mode context entry in probe path")
Fixes: 81e921fd3216 ("iommu/vt-d: Fix NULL domain on device release")
Cc: stable@vger.kernel.org
Signed-off-by: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
Signed-off-by: Lu Baolu <baolu.lu@linux.intel.com>
---
 drivers/iommu/intel/pasid.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/iommu/intel/pasid.c b/drivers/iommu/intel/pasid.c
index e4f24d3f19a6..e72b6e972cfb 100644
--- a/drivers/iommu/intel/pasid.c
+++ b/drivers/iommu/intel/pasid.c
@@ -760,8 +760,7 @@ static int pci_pasid_table_teardown(struct pci_dev *pdev, u16 alias, void *data)
 {
 	struct device *dev = data;
 
-	if (dev == &pdev->dev)
-		device_pasid_table_teardown(dev, PCI_BUS_NUM(alias), alias & 0xff);
+	device_pasid_table_teardown(dev, PCI_BUS_NUM(alias), alias & 0xff);
 
 	return 0;
 }
@@ -897,9 +896,6 @@ static int pci_pasid_table_setup(struct pci_dev *pdev, u16 alias, void *data)
 {
 	struct device *dev = data;
 
-	if (dev != &pdev->dev)
-		return 0;
-
 	return device_pasid_table_setup(dev, PCI_BUS_NUM(alias), alias & 0xff);
 }
 
-- 
2.53.0

