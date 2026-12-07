Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626061;
	b=J4pvM7wl/YIKOpYXPNb9ZjGfMp9ckNz+3qUsck82/PgleEPKNyek3ou9DNQ41+HAJEFb
	 Qu0datJ7lJj9XP8GjkKo1rUjIQWv9JzjrMTXQjm8qkrCQwfIVLvcNVMK2FBRCVwqSTaY9
	 S1w/Vd2IjVKwsIEPoL2c7y7CZYI4VnO1RQVsSfHoyUf73KATwnyHWnxvL6st3DCcpZG97
	 uxKBg2e9bNEkE9203oR3P3/NpmTl57zzjeYHuxDNVWRjwjlQlmJMgvQguYI9mX+LNny5+
	 C/7dsyPEg5Tsl3GxaGOnhV/QbhTRRHx02LE8kJpr0/1ruBSsxtoietbQfpbuX3cmMJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626061;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pc0rCZ/8eCemSelXlATDrX+lTuesXW/LcalEmyHoY2U=;
	b=zyw5SnaPkAyiEmY2vQBI6l84EwIZLsPjclQwvXgaKGmaEZyDHBZ6UZsX51EGIK6EAzD1
	 AgCYXiKAHZ2lk18jb0XyXfkEUWwsUJevSQ/5IwOuBVbcj1ak1xk+LaFBNZzBqey/IeFik
	 99W9+D7KiNHgL3RJLsXAAGo+JJlxMLVnEzfU9WqCBvfXzKLak0oIPEPjS5p3POi1vAaII
	 K3TNx5EKSfpAR7QxdEPXlazj4DyKEaGgh/O0d0Ot5oXrWQnvoopEOGQ2EIOxpP94AI7r4
	 vuX9qHvEV9mjKoA9/WpROncPu+/vytkYg+PDgK5z0FHqvnJKuUt0PHWhN8wRE3x2fLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fZKUxuxV;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF65C606A690
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 06:47:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF65C606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fZKUxuxV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796626061; x=1828162061;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=pc0rCZ/8eCemSelXlATDrX+lTuesXW/LcalEmyHoY2U=;
  b=fZKUxuxV8L/p/UMLqQjRMJxp429h3fMdtvk+mHBC0ElxzU5a1xd2EpfX
   PJJ9yA8i6UmvfukPUkH90Wcn9UGA0p4l3cPBjQ7v3MNtqSoK+DbU+2q/v
   CPblBni2cGwC9K5E19DkoFNr9He1Lgf4/SDWN5+e3rOq/J7CQuLNLhZcR
   Ek/cne0WqteW8ysgELNrstpaQRu4w5fPBsMWwbQg8tU+5uOUdwSaeo93b
   W3glpf/KTyuFGy/mTEVhtds3CoGYfLT+UROhzh86jIpv9M6I/4tTggfDC
   xTBsfhmZmkaWzMsNDQ6iKpG1tHpt1KANHUd8hA2tmSXC1ddW9w8rBTDLR
   A==;
X-CSE-ConnectionGUID: Ereo9qyDT/KHjoMF0zCI/Q==
X-CSE-MsgGUID: n/uwzLJDSX+P21UpOKgFOQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5415242"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5415242"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 22:47:41 -0800
X-CSE-ConnectionGUID: z+wx0FLWSE2zxMIm/FqLWA==
X-CSE-MsgGUID: 9fRqVqaOR1+qCtxy1uFwJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14641682"
Received: from allen-box.sh.intel.com ([10.239.48.101])
  by orviesa007.jf.intel.com with ESMTP; 06 Dec 2026 22:47:39 -0800
From: Lu Baolu <baolu.lu@linux.intel.com>
To: Joerg Roedel <joro@8bytes.org>
Cc: Elkin Cruz <elkin@google.com>,
	Ahmed Abdelfattah <me@ahmedabdelfattah.dev>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/7] iommu/vt-d: Serialize SVA unbind teardown with intel_mm_release()
Date: Mon,  7 Dec 2026 14:34:15 +0800
Message-ID: <20261207063418.2193300-5-baolu.lu@linux.intel.com>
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

intel_mm_release() can run concurrently with an unbind of the same PASID.
The unbind clears the Present bit, drops iommu->lock and then invalidates
the PASID cache, IOTLB and device TLB:

  iommu_sva_unbind_device()              exit_mmap()
    blocking_domain_set_dev_pasid()        intel_mm_release()
      intel_pasid_tear_down_entry()
        pasid_clear_present()
        spin_unlock(&iommu->lock)
                                             intel_pasid_tear_down_entry()
                                               !present && !FPD -> return
                                           ... free page tables ...
        ... invalidate caches ...

intel_mm_release() then returns before the invalidations complete, and
exit_mmap() can free the page tables while the IOMMU and the device still
hold translations that reference them.

intel_mm_release() walks domain->dev_pasids and tears down each entry
under domain->lock. Do the same in the blocking attach for an SVA domain:
tear down the entry with fault_ignore under domain->lock, so that either
intel_mm_release() completes the invalidations first, or it waits for the
unbind to complete them.

Fixes: 4f0bdab175d6 ("iommu/vt-d: Make the blocked domain support PASID")
Signed-off-by: Lu Baolu <baolu.lu@linux.intel.com>
Reviewed-by: Kevin Tian <kevin.tian@intel.com>
---
 drivers/iommu/intel/iommu.c | 10 ++++++++++
 drivers/iommu/intel/pasid.c |  2 +-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
index 5a2e705a2f2e..02d2c97da86b 100644
--- a/drivers/iommu/intel/iommu.c
+++ b/drivers/iommu/intel/iommu.c
@@ -3699,6 +3699,16 @@ static int blocking_domain_set_dev_pasid(struct iommu_domain *domain,
 {
 	struct device_domain_info *info = dev_iommu_priv_get(dev);
 
+	if (old && old->type == IOMMU_DOMAIN_SVA) {
+		struct dmar_domain *dmar_domain = to_dmar_domain(old);
+		unsigned long flags;
+
+		/* intel_mm_release() must not return before invalidation. */
+		spin_lock_irqsave(&dmar_domain->lock, flags);
+		intel_pasid_tear_down_entry(info->iommu, dev, pasid, true);
+		spin_unlock_irqrestore(&dmar_domain->lock, flags);
+	}
+
 	intel_pasid_tear_down_entry(info->iommu, dev, pasid, false);
 	iopf_for_domain_remove(old, dev);
 	domain_remove_dev_pasid(old, dev, pasid);
diff --git a/drivers/iommu/intel/pasid.c b/drivers/iommu/intel/pasid.c
index 8a55dc2b4ab1..6a546165e846 100644
--- a/drivers/iommu/intel/pasid.c
+++ b/drivers/iommu/intel/pasid.c
@@ -237,7 +237,7 @@ void intel_pasid_tear_down_entry(struct intel_iommu *iommu, struct device *dev,
 	}
 
 	if (!pasid_pte_is_present(pte)) {
-		if (!pasid_pte_is_fault_disabled(pte)) {
+		if (!pasid_pte_is_fault_disabled(pte) || fault_ignore) {
 			spin_unlock(&iommu->lock);
 			return;
 		}
-- 
2.53.0

