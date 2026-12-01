Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107899;
	b=mQ+c+y+b5Tea4SnAWhfn/4GKYldLDnYr3UecD4+qfFDg9P41ugEjScL/PWuDTbYcO4ro
	 AgFDbrfAvuN3AGfIcSLC7jXpB40P+pWoprVyJb5pJJh8ifs9XurPaX7/Pi8CA0lepFHOK
	 V8+RuEEYgVIzFLXRxLwQt9njxohMnqYps3tTQ6EXYvvR6INLdElrmfrWwe4UjskRqlAZX
	 RCShldBj6QTvoxo2ph56HNvd4KkVLoWo+q7uJhvagvN1ftjEnnKDrBIn0KRcrMnYAJRZm
	 ieV9k83WhqbtQbOKeXFTwg21Oa46GHvoS5ByJDE5az3uaoO6xouoyXbamUHXjJgf7HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107899;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ruqjHDuZl3dd2KWchiGGm3t+xJn1rYDH5OT0/ri2Cjs=;
	b=nttUnYabSVY+TswnqQOGQWlXVolb1PvPRj4Q1Gv7FrhfTcySe4bENd2cEq2287Hj9RFf
	 BYPQzfqnFNel7Ut7FblvvL6+OYs4GZhR5s2OMkzlUSzsdYMiadcth9e6UlDKLDz8KuRrJ
	 V5oFVY0/JJV9IA5QJ9HUnKA70NdzZ3DaPAqNNDi6GBYbPwcYZ1FhaiDfgtH7Isdp60lgU
	 v59vNn3GeBi6hc14Z+UfNKALQxL5wyfMKqZQEJLNPdJQ2UX095/FUCvhf5Z/3izle1YwT
	 0tOZLS+LSpA0PIkOD5MNEbtLRsJB3kakN64J7Lxm3+GOMDveU9H/MqjkK53Ed1EvcrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T6RAQbuQ;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E75606A338;
	Tue,  1 Dec 2026 06:51:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2E75606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T6RAQbuQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796107895; x=1827643895;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=ruqjHDuZl3dd2KWchiGGm3t+xJn1rYDH5OT0/ri2Cjs=;
  b=T6RAQbuQwLBU6Sr4tdltl06RYBDB8zRTl1SukNSasE1lIxSa+1VxEuax
   5fb+i2FEZ4Srx55Pq/BUbvtcqwHg74D8GZE+9FHR/BijomJZu24rk74PM
   7fkOkECDBJaJrSfLdoqlohCgiBbS7IdVjCfD4CbdQg+3Gx29RVAr9VZ25
   v7eYJ2tPcQnDXGYG+yjWb918knTYgB3hHKFBtWY5neXZ3Gl/NhH41afMa
   YoiHI/XSfCwGlVr8p8RtAhFEP3ePMr0n1Vidw0v2NEdxDHXgIKs6fFALY
   n92VIPpunQOv5478YScpF9qZW8d0F3XApzs0P9MDyDJaUPlJvJeqZAmhT
   A==;
X-CSE-ConnectionGUID: 7G+srTroTwWUzvkpGTW/xA==
X-CSE-MsgGUID: 7ZqE0SnKTFak1MjbmqYFQQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="5013823"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5013823"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 22:51:31 -0800
X-CSE-ConnectionGUID: KQVtGSGqQ6qtw4DiR4BBJg==
X-CSE-MsgGUID: qEG/SyqcRcWvqb2kK+dYXQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13147930"
Received: from gaojianf-dev.sh.intel.com ([10.112.106.68])
  by orviesa006.jf.intel.com with ESMTP; 30 Nov 2026 22:51:30 -0800
From: JianFeng Gao <jianfeng.gao@intel.com>
To: Tony Luck <tony.luck@intel.com>,
	Borislav Petkov <bp@alien8.de>
Cc: Qiuxu Zhuo <qzhuo@nvidia.com>,
	linux-edac@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jie Wang <jie.wang@intel.com>
Subject: [PATCH v2] EDAC/igen6: Add Intel Wildcat Lake-R SoC support
Date: Tue,  1 Dec 2026 14:46:26 +0800
Message-Id: <20261201064626.3688572-1-jianfeng.gao@intel.com>
X-Mailer: git-send-email 2.34.1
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

From: Jie Wang <jie.wang@intel.com>

Wildcat Lake-R is a refresh of the Wildcat Lake SoC and shares the same
memory subsystem architecture. Add the Wildcat Lake-R compute die ID and
reuse Wildcat Lake's configuration data for EDAC support.

Signed-off-by: Jie Wang <jie.wang@intel.com>
Signed-off-by: JianFeng Gao <jianfeng.gao@intel.com>
---
v1->v2:
- Improve the commit message to explain the relationship between
  Wildcat Lake-R and Wildcat Lake and why the configuration is reused.
- No code changes.

 drivers/edac/igen6_edac.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/edac/igen6_edac.c b/drivers/edac/igen6_edac.c
index 776c5db2f598..b7fb87230afa 100644
--- a/drivers/edac/igen6_edac.c
+++ b/drivers/edac/igen6_edac.c
@@ -356,6 +356,7 @@ static struct work_struct ecclog_work;
 
 /* Wildcat Lake */
 #define DID_WCL_SKU1	0xfd00
+#define DID_WCL_SKU2	0xfd05
 
 /* Nova Lake-H/HX */
 #define DID_NVL_H_SKU1	0xd701
@@ -1003,6 +1004,7 @@ static struct pci_device_id igen6_pci_tbl[] = {
 	{ PCI_VDEVICE(INTEL, DID_ARL_UH_SKU2), .driver_data = (kernel_ulong_t)&mtl_p_cfg },
 	{ PCI_VDEVICE(INTEL, DID_ARL_UH_SKU3), .driver_data = (kernel_ulong_t)&mtl_p_cfg },
 	{ PCI_VDEVICE(INTEL, DID_WCL_SKU1), .driver_data = (kernel_ulong_t)&mtl_p_cfg },
+	{ PCI_VDEVICE(INTEL, DID_WCL_SKU2), .driver_data = (kernel_ulong_t)&mtl_p_cfg },
 	{ PCI_VDEVICE(INTEL, DID_PTL_H_SKU1), .driver_data = (kernel_ulong_t)&ptl_h_cfg },
 	{ PCI_VDEVICE(INTEL, DID_PTL_H_SKU2), .driver_data = (kernel_ulong_t)&ptl_h_cfg },
 	{ PCI_VDEVICE(INTEL, DID_PTL_H_SKU3), .driver_data = (kernel_ulong_t)&ptl_h_cfg },
-- 
2.34.1

