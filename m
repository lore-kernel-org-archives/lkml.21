Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109762;
	b=1QAhN6Z/ksAUChV008eIDKNzVkvcO1nmSF/5YzytAZm4Oq5JEFi8p7GHqtFpa2yXImiV
	 EOskj6i62CiV/31mcsi6sUNf9CtlVyErExWf1VWzApmrS6uCJbxWPtjznRJtHPOtHNFYr
	 ii946uSGKOVbYHSSCqmxSzMhPPnuvYxxa9z4b4pnBYgiIKllQgzv1E5CZvWW60WZtm8uB
	 cxBHkBfXESnUgYFD06ah5UoQFXRC7nX3y3DsHLv041sqoQ5w9r2lp8i9PcRbDYOC15uvg
	 lgfNIVRMV1N0hFICVtYMwoAyY4TwLSBLgPKCKkI4YhHIzjE8lmgknMAmcvrcW1woxXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109762;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bR9X4gqlokFghEFZ1ytTkI+8+pcwItcmkYIZq+lTm/4=;
	b=hgjK2qIWO0UCITERdmY7GD+P3WtTHeLNy2K7EZPPi5ySPzcTU3BfxIaRvM7s9Z11o0pN
	 JXZEFU/dVSY3ExRIMYIbJ2trnJfMVr2TX6lzsFsrCgSAjlB9kq8MkXz1PcKJdNl1gp7Ml
	 lCCPQ2K4UtTDai61X9MGyI5W7BfpKUSx2hPYFm2QHvP+IoZ0qvVfv24P6JjFZUiwdZ5aX
	 DkgyglOIJgqfoSB5puG38iMCZqv5zWL5WfC0FBdnRvrzGcPWRHtr+05b85qf+XooRE9F0
	 Z94sq4m3Kyi4q40Q2qmjrWfsbs0lbW9+jOCPlglL8USi5tp7bbDW3zqioK8bjTkSOSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i1OeFrjh;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCCE4606A33F;
	Tue,  1 Dec 2026 07:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCCE4606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i1OeFrjh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796109757; x=1827645757;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=bR9X4gqlokFghEFZ1ytTkI+8+pcwItcmkYIZq+lTm/4=;
  b=i1OeFrjhj5h0JAmFMvQxkxVmkMsEpnWAON+kQQUh9wl4IMZaNQPbwOYC
   5tlsBRKDAkpU4P5qZyr4TVmEqwE0/DdWeYoWyCL40ckwAH9Hxd3In7BRt
   mJBfJ26N8eoKwxWIbVkX26itzAUG8q6ZY5g8jfC5MTMqUpJ8mWTumLpaO
   hRTr28NrxTeejq1Q5ukIe+lJtB14lIgBGG8BMC9iMH884jFVUqfmg6oHo
   takexKhlaQ2AXVtCMOLwMXPjIYtmgeQXdlaSvq4nXKX7gNCpyC/t80aAJ
   1/xRjfk3mUVEAY8XMTlieeGfBWv21uwbv0heTfC3c5LZrQHAtPmBBmIsL
   A==;
X-CSE-ConnectionGUID: nS+rahI5Rluiz5oqkRlafg==
X-CSE-MsgGUID: w1UgWWYOSYS4YRaYwHiODQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4825795"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4825795"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 23:22:36 -0800
X-CSE-ConnectionGUID: JCRENfrATf6EeI3x+IluNQ==
X-CSE-MsgGUID: 7uTyjQmWS7Gz+Yg5Cr3mZQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13459541"
Received: from gaojianf-dev.sh.intel.com ([10.112.106.68])
  by fmviesa008.fm.intel.com with ESMTP; 30 Nov 2026 23:22:34 -0800
From: JianFeng Gao <jianfeng.gao@intel.com>
To: Tony Luck <tony.luck@intel.com>,
	Borislav Petkov <bp@alien8.de>
Cc: Qiuxu Zhuo <qzhuo@nvidia.com>,
	linux-edac@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jie Wang <jie.wang@intel.com>
Subject: [PATCH v3] EDAC/igen6: Add Intel Wildcat Lake-R SoC support
Date: Tue,  1 Dec 2026 15:17:30 +0800
Message-Id: <20261201071730.3689683-1-jianfeng.gao@intel.com>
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

Add one Intel Wildcat Lake-R SoC compute die ID for EDAC support.

Signed-off-by: Jie Wang <jie.wang@intel.com>
Signed-off-by: JianFeng Gao <jianfeng.gao@intel.com>
---
v2->v3:
- Restore the v1 commit message.
- Drop the Tested-by tag.
- No code changes.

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

