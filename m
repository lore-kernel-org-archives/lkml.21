Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626063;
	b=ymHoEK9QcJrTfa4WXLadDL5L4lrXyXsaRYpoELP9Zbj/O0CuY0aKPGfhflBDb0DoEyWI
	 e8UUQBiR0JtNh3dGXiTLRybpWS0ysE5D0NdpLcJ8fQOEBM4H2rEfAB7MtJUPBDXnhcNlI
	 UYSEhTeFxI9sjUxTLyt1+TVWAY9g/Tw+22rf6ZKU/72e1joLFLY+ok9By1tDTFUrTh1So
	 x12C1+mMbyyy74dTRhVqOWQaUNqV3+eAAhDkMaCfOk8l4G1yfCuYXAYTc/+uIMVvpcltx
	 lm7GtFayLih3wWrxn4DHWIVtr4Pw9KOiYk8WJ5FA9RrNSg3fph6zGO4xIyOqtySipHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626063;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BEWhK4W+9SLmzBDCkPXwyPqzwVyGOvdRt1yZwVRwgPc=;
	b=Y4T1othi9tKCAT/K1S/4vuaNOnE0MLRUfhiW08ir45VVKSfG3se40nYzKMQwinCGzsvq
	 PgzIq9RAz3mkRFEOqkYtF4qdRzZH7sM3fpNLUZEYZG+q0XdZqdzToEDMao3DCXY8gTCX3
	 vkryPeijTUXuTjPrs37cskba4rLgoSR6WRH3c4F7143iQ9T5Rohs30Z0krEgbvKVaCAXk
	 GY9Zdr/H46w9pJP1wS5BDPzo5V3N8EO7F3fSy+1Gk6J7yZB5/6qwnXrYVNf56M5j7+PvE
	 srkLFVUq7pEU5FWtI/4EJ5oJRz7nfqAZfJay26Kw49txaTigqGp9l4MwP6RZjtpT4zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hMoyNDeJ;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88127606A33A
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 06:47:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88127606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hMoyNDeJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796626062; x=1828162062;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=BEWhK4W+9SLmzBDCkPXwyPqzwVyGOvdRt1yZwVRwgPc=;
  b=hMoyNDeJA4KfZq+tRIJ9IRrR/Z4f62jFZvx3ubjdNPTdiZIoDbtnD3zA
   lDYyiElXpDxwQGpdR//s/TgB/UwC0AHDU6UjmsiEzBMocEgQpXl9GhISk
   cDg6+EpnJKNoEJ0BqDrfkRTax1FW/xKz0B8QXsX16I4QZfwmX9lCxOUou
   gDq1DWkcziJXn+e8N7gKk/05vEpei+Y8XLnynFUM2NYbK7bZ6Juzcr2GV
   m8/HzQxjA4/B7plS+mYIhO1e8up66zXSMt585PeO4xS7ONkACxd/SzDS5
   ky1qh+sVNnJeVSuyYH12O6uy8tJlWWLFxKX2kO/5hciR2gMfRtt+FOZnR
   Q==;
X-CSE-ConnectionGUID: 0yk0ogbnSDSifQ5TTh/uIw==
X-CSE-MsgGUID: WOgVBRHWQEiiiynQO8Suqg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5415258"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5415258"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 22:47:42 -0800
X-CSE-ConnectionGUID: cV9dgZFsS4iirp2Aq7Z9SA==
X-CSE-MsgGUID: jmiQcV2cQYWCrSNpshkSKQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14641694"
Received: from allen-box.sh.intel.com ([10.239.48.101])
  by orviesa007.jf.intel.com with ESMTP; 06 Dec 2026 22:47:41 -0800
From: Lu Baolu <baolu.lu@linux.intel.com>
To: Joerg Roedel <joro@8bytes.org>
Cc: Elkin Cruz <elkin@google.com>,
	Ahmed Abdelfattah <me@ahmedabdelfattah.dev>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 5/7] iommu/vt-d: Avoid relying on pci_ats_supported() for rbtree removal
Date: Mon,  7 Dec 2026 14:34:16 +0800
Message-ID: <20261207063418.2193300-6-baolu.lu@linux.intel.com>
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

Commit 89436f4f5412 ("iommu/vt-d: Fix WARN_ON in iommu probe path") made
the device rbtree insertion in intel_iommu_probe_device() conditional on
pci_ats_supported(). To match, intel_iommu_release_device() only removes
the device from the rbtree if pci_ats_supported() is still true.

That relies on pci_ats_supported() returning the same result at release
as it did at probe. If it changes in between, the rbtree can retain an
entry after its device_domain_info has been freed, resulting in a
use-after-free during a later lookup.

Checking RB_EMPTY_NODE() to track rbtree membership is common in the
iommu subsystem. Since device_rbtree_remove() safely handles an empty
node, call it unconditionally in the release path. This makes removal
depend on the device's actual rbtree membership.

Fixes: 89436f4f5412 ("iommu/vt-d: Fix WARN_ON in iommu probe path")
Signed-off-by: Lu Baolu <baolu.lu@linux.intel.com>
Reviewed-by: Pranjal Shrivastava <praan@google.com>
---
 drivers/iommu/intel/iommu.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
index 02d2c97da86b..2a6f932f7f98 100644
--- a/drivers/iommu/intel/iommu.c
+++ b/drivers/iommu/intel/iommu.c
@@ -3393,6 +3393,7 @@ static struct iommu_device *intel_iommu_probe_device(struct device *dev)
 
 	info->dev = dev;
 	info->iommu = iommu;
+	/* An empty node marks the device as not in the rbtree. */
 	RB_CLEAR_NODE(&info->node);
 	if (dev_is_pci(dev)) {
 		if (ecap_dev_iotlb_support(iommu->ecap) &&
@@ -3508,8 +3509,7 @@ static void intel_iommu_release_device(struct device *dev)
 	}
 
 	mutex_lock(&iommu->iopf_lock);
-	if (dev_is_pci(dev) && pci_ats_supported(to_pci_dev(dev)))
-		device_rbtree_remove(info);
+	device_rbtree_remove(info);
 	mutex_unlock(&iommu->iopf_lock);
 
 	if (sm_supported(iommu) && !dev_is_real_dma_subdevice(dev) &&
-- 
2.53.0

