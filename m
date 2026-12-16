Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408523;
	b=j8Un9YSBOPcqaM4ChH0jbvzJJmwyZbpodn+Mu7++VM7Xtc8r7QZnp03FJMytgiO41hXU
	 cNMbEK2JbAWMlojJMOy0ZS/+7fcnm0WLpPMAwQ3zEBz8YEBvjSreU0sVD0Cax/lOpcSB1
	 TSSX73NB0Faw+6+flSEsRlmtAEfydo32d/6cfHjjgoWmw+1kXUE1u/zzBCQc3not52P0z
	 PIbPBLAWAM12GE0z9VpdbQOsAx0zyCP1ahpPRh5wfUhazN2TuxyPfZDZJct3voiJUdFdu
	 ZQInPA7fMSKq5iRkcGVZ8wI1ltWk8SfD6ZkFT/ph6KxMtVW4WezhDfQgYiy27AJ6uMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408523;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EQt3WkCuzRg9rV9lSlm1jXfLNbVoZs55a/NtPa8qmfI=;
	b=AFXcCtGOFNB5STaCj6JrpCghNH8UHxpXTuwB1ksyobwpAbyDSbH4kJswM0j7olMqs3UN
	 sJGgo8TdL8hgzluFHGbataAIMEbziH3UMcc4ED8ZetSPMOeAUn/49eVgC23ej8wr90B3M
	 xFQYe5hgyhPNKtoBZAc0CmJ7SSH86BGzBywNDJxFRgDb0UgYTwoISgoAdQXtZGvmDs1XA
	 i2x8J7XLsD6i0PGA8JNQDPhYty5C6664AGWHtzerh7D8tZEo9J04qBKmx+pIPmabCu05S
	 d4vnLt1RG06qBdUIt0u0vt5uJHdbKqF6Voxt0bmfKywjJtUaWb62OHtIExnbhV3316g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JkBevVRf;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F27606A331
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:08:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8F27606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JkBevVRf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797408523; x=1828944523;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=EQt3WkCuzRg9rV9lSlm1jXfLNbVoZs55a/NtPa8qmfI=;
  b=JkBevVRfffEEe/LVWxQJOINGzg9PtE5WlFlMAQLbOH7TYLijraBKQJpo
   TcX1e5sBzZcNptn5hk02JmWnqckJ4VHzwl0m+MpFZY/1crb1IoZtpj7Zw
   RuJU3JvRBDV7XonXaqFmzgW1pCaICOdSkQT/wRh0dktjbJFFeXC3AtNhI
   ug8Acsf8T64m8avFe5EUDsIFtitKC+W36uk4Ojx3FTR1Sz9unMS7pFS8e
   8USvsvRNcR8jUphcFDDEpBnwMCOtIPxpnV2/lUyyFUzTGWu0fsXoBErNh
   JjpOd/6xB9r5h4yKYCETmhJr+c1x1ciSFGBNjE28Y6BUfdAU2EHzef30f
   g==;
X-CSE-ConnectionGUID: 1/zEGRxOTduzm6MFSbPB1w==
X-CSE-MsgGUID: rmj1Ah/AS+q2pSTrf44OWA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6440733"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6440733"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 00:08:40 -0800
X-CSE-ConnectionGUID: NcNV6tiaRvWKMTVyHWZnWw==
X-CSE-MsgGUID: kZgy7c9MS/alOx6C8VZlng==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17178652"
Received: from allen-box.sh.intel.com ([10.239.48.101])
  by orviesa003.jf.intel.com with ESMTP; 16 Dec 2026 00:08:38 -0800
From: Lu Baolu <baolu.lu@linux.intel.com>
To: Joerg Roedel <joro@8bytes.org>
Cc: Peter Nouza <pe3cek@gmail.com>,
	Tobias Laas <tobias.laas@posteo.de>,
	Laurence Oberman <loberman@redhat.com>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] iommu/vt-d: Don't unassign cache tags for real DMA subdevices
Date: Wed, 16 Dec 2026 15:55:23 +0800
Message-ID: <20261216075524.2117895-4-baolu.lu@linux.intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216075524.2117895-1-baolu.lu@linux.intel.com>
References: <20261216075524.2117895-1-baolu.lu@linux.intel.com>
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

From: Laurence Oberman <loberman@redhat.com>

Devices behind Intel VMD are real DMA subdevices: their DMA carries the
requester ID of the VMD endpoint, so they share the VMD endpoint's
context entry and domain ID. dmar_domain_attach_device() returns early
for them, before context and PASID setup. Since commit 041be2717b19
("iommu/vt-d: Fix missed device TLB cache tag") moved
cache_tag_assign_domain() after ATS enabling, the assignment also sits
after that early return, so a subdevice never holds a cache tag
reference of its own.

device_block_translation() however calls cache_tag_unassign_domain()
for every device, subdevices included. IOTLB cache tags are matched on
domain ID, IOMMU and PASID only, not on the device. When a VMD subdevice
is detached, for example on hot-remove where the blocking release domain
is attached, the unassign matches the IOTLB tag taken by the VMD endpoint
and drops its only reference. The tag is freed, and from then on
cache_tag_flush_range() finds no tag for the domain: no IOTLB or
paging-structure cache invalidation is issued for any unmap in the
domain shared by every device behind the VMD. Re-adding the device does
not restore the tag, since attach again returns before assigning one.

The devices behind the VMD then DMA through stale translations. Reads
silently return wrong data, and DMA writes land in pages that have been
unmapped and reused, corrupting host memory. When a stale
paging-structure entry is hit instead, the result is a remapping fault
and a failed controller probe:

  DMAR: [DMA Read NO_PASID] Request device [20:05.5] fault addr 0xee7a6000
        [fault reason 0x06] PTE Read access is not set
  nvme nvme1: I/O tag 28 (001c) QID 0 timeout, disable controller
  nvme nvme1: Identify Controller failed (-4)

iommu.strict=1 does not help, as there is no tag left to flush.
iommu=pt avoids the problem.

Reproduced on an HP Z6 G4 (Xeon Gold 6154, VT-d legacy mode) with four
NVMe drives behind VMD 0000:20:05.5, using a software remove and rescan
of one drive. After a single cycle, reads from all four drives returned
wrong data, including the three that were never removed. With the
intel_iommu tracepoints enabled, the remove shows:

  cache_tag_unassign: dmar1/dmar1 type iotlb did 2 pasid 0 ref 1

with no cache_tag_assign at rescan, and cache_tag_flush_range events for
did 2 drop from 20005 before the unassign to 0 after it.

Skip the unassign for real DMA subdevices, mirroring the attach path.
With this change the same test passes repeated remove/rescan cycles on
all four drives, no cache_tag_unassign is traced, and flushes for the
shared domain continue (44136 over three cycles).

An LLM was used to assist with troubleshooting and patch validation.

Fixes: 041be2717b19 ("iommu/vt-d: Fix missed device TLB cache tag")
Cc: stable@vger.kernel.org # v6.10+
Signed-off-by: Laurence Oberman <loberman@redhat.com>
Signed-off-by: Lu Baolu <baolu.lu@linux.intel.com>
---
 drivers/iommu/intel/iommu.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
index 86525d0f2052..e4bfa1a4ad36 100644
--- a/drivers/iommu/intel/iommu.c
+++ b/drivers/iommu/intel/iommu.c
@@ -2892,7 +2892,12 @@ void device_block_translation(struct device *dev)
 	if (!info->domain_attached)
 		return;
 
-	if (info->domain)
+	/*
+	 * Real DMA subdevices take no cache tag of their own on attach (see
+	 * dmar_domain_attach_device()). Unassigning one here would drop the
+	 * real DMA device's IOTLB tag, which the subdevices share.
+	 */
+	if (info->domain && !dev_is_real_dma_subdevice(dev))
 		cache_tag_unassign_domain(info->domain, dev, IOMMU_NO_PASID);
 
 	if (!dev_is_real_dma_subdevice(dev)) {
-- 
2.53.0

