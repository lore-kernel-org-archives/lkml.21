Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626067;
	b=qRZ8e4p623SKgG/pKzX+cZ5++6Okbdy+GH55YXFXBGM6tOA7mieYlF//5CehzWx/jDaV
	 neDdoMNxez3nt/HFmqBxZSQe2PDuAes38xEU/3p3za8hg5iltutODH6ZxZfMXcmC3E23Z
	 L1BXUoxDxQDmySJlBwtlEHUufuIHtKNbybeg/1q8960nEnE3/ZI9JERXlpYYh+oz3VpmU
	 hXpkfdVSOJzWQeXG6r9JQk28Lq4PDhVmlUjcn4ImqTK+7/7sQufSKrg7ZLJNmS3RhTmXQ
	 Ao0Sj4WZUcy5xqMJETlrUzskdq8OvYoJwYqwwemxWUN9SnnKiGjCgf/rATwQo9PfgdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626067;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hSoc1kdcWiiBf95VawMHweAeeb90aukfddpPDIBVUsU=;
	b=qtV3shSZSZFQmetsm9cS68LH4GNGjOY545jnL/D1xuXaGh5jaMpj0VhToN2WyJSXQO23
	 aAKTlyEV/zwXJZOnLTG14wMsdnWZRMxwJrdZ+p4/1Ykgmw0pzKqmGx5NEt8kHAzdYbc2F
	 OSu7sXlWVVr0Y1wKWeJdTJBN8ZAj9ynVSaa5jhbRgN7/Dp8rT92bLHLGPddLvZYrTuul9
	 1hllwyNz77LGiNjyZZB1lX1HCHlyerautOtKebGERYJAFHj1wL6VQWUZ7U45Wc4raXZWg
	 9wh1EDrA2flg57qLg9jnFMe1H1tp2uBBO08K+jtlUhnuNCz3MhLCWF2E+iDRhLHvfeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lVB82cNd;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77160606A33D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 06:47:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77160606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lVB82cNd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796626067; x=1828162067;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=hSoc1kdcWiiBf95VawMHweAeeb90aukfddpPDIBVUsU=;
  b=lVB82cNdD4jsnMUHzsSMvqNW8cgNs4N66s/Z6ASBW+5sxrLTieRoTghn
   u9xKtRGQmum1M4vhNMK8wfAEPWYuSB7LKQd4L4Yb4TgwAwLhceDzsjP18
   boJAeCAAR1yk9F6TOUibiJSFzqzfK0soXBJ6zkt6CaBeb8GX82l0ImnDN
   bEWG8Lkkv/mpTV2jO+zZfwboFHFGpdLb2Vylu0+AbummUh7aXGk1WIv0X
   xdm2/DWo3qJEIoUDir9mndXoSPb5hToKzFJ3x+gcwPYWDOTE3b7emLQpy
   c0pX52he/aXQed98s6gqtAh/U4upllSqWhIaXybVOJhnU1Eqg5jgdP0QC
   A==;
X-CSE-ConnectionGUID: Vq93nz/NTuKLWNCM1aXfkQ==
X-CSE-MsgGUID: ofA8b8fWQcKie7iNYrCYfA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5415292"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5415292"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 22:47:45 -0800
X-CSE-ConnectionGUID: wam489SeSY2+JTOxTgnZ5Q==
X-CSE-MsgGUID: +cWpAdOGQAyhA88ULIldDg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14641721"
Received: from allen-box.sh.intel.com ([10.239.48.101])
  by orviesa007.jf.intel.com with ESMTP; 06 Dec 2026 22:47:44 -0800
From: Lu Baolu <baolu.lu@linux.intel.com>
To: Joerg Roedel <joro@8bytes.org>
Cc: Elkin Cruz <elkin@google.com>,
	Ahmed Abdelfattah <me@ahmedabdelfattah.dev>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 7/7] iommu/vt-d: Initialize prq_complete before requesting PRQ IRQ
Date: Mon,  7 Dec 2026 14:34:18 +0800
Message-ID: <20261207063418.2193300-8-baolu.lu@linux.intel.com>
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

From: Elkin Cruz <elkin@google.com>

In intel_iommu_enable_prq(), request_threaded_irq() is called before
init_completion(&iommu->prq_complete). The interrupt thread
prq_event_thread() invokes complete(&iommu->prq_complete) upon receiving
events. If an interrupt fires immediately upon registration or after
enabling PRQ in DMAR_PQA_REG, the thread can access an uninitialized
completion structure.

Move init_completion(&iommu->prq_complete) before requesting the IRQ.

Fixes: 66ac4db36f4c ("iommu/vt-d: Add page request draining support")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
Signed-off-by: Lu Baolu <baolu.lu@linux.intel.com>
---
 drivers/iommu/intel/prq.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/intel/prq.c b/drivers/iommu/intel/prq.c
index dddd3b51b657..7bf22ce7978d 100644
--- a/drivers/iommu/intel/prq.c
+++ b/drivers/iommu/intel/prq.c
@@ -318,6 +318,8 @@ int intel_iommu_enable_prq(struct intel_iommu *iommu)
 
 	snprintf(iommu->prq_name, sizeof(iommu->prq_name), "dmar%d-prq", iommu->seq_id);
 
+	init_completion(&iommu->prq_complete);
+
 	ret = request_threaded_irq(irq, NULL, prq_event_thread, IRQF_ONESHOT,
 				   iommu->prq_name, iommu);
 	if (ret) {
@@ -329,8 +331,6 @@ int intel_iommu_enable_prq(struct intel_iommu *iommu)
 	writeq(0ULL, iommu->reg + DMAR_PQT_REG);
 	writeq(virt_to_phys(iommu->prq) | PRQ_ORDER, iommu->reg + DMAR_PQA_REG);
 
-	init_completion(&iommu->prq_complete);
-
 	return 0;
 
 free_iopfq:
-- 
2.53.0

