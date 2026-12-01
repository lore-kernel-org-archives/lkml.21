Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796103898;
	b=TNA7odskT1yoDWmh6nPqinLL2CBLHcWNahKWDScNUnwrrEAQmIfrvMMC/cXiy62IRvIM
	 H92vmp0PWe5MDgxTzSXLd4A9hFR8cp1XNAuRq1vv7tql/zAqyZGvjfsqblSjbrlNm9xpk
	 +Wy7A6OlOdKEEJ+IFodCIG+8ztNpYSJtwf2n9VvwY+46xFj7fhig/6DML33XlkK1xXQ+F
	 /9TKQF6xbiSlVBmyNEpPB6Unbvz4gDt1yawU9FCv7R58vRAtYVA4pIhcp0QPM3I4FDzK5
	 aqVQXwPKR6MqxMo7dIisrVrr6pZNogVjCybdx3CRtbVDLGYFgdM06Wy8uxfJzva3e0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103898;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=F+Ch/NE35RAgGc826+blLHARY10fSCK85IWvlL51yzA=;
	b=J9O2im1ZEO+wTBCmcmbaJ/t24kld/AYSHRHVLtw/2kjxwUyxWsGVgr13pq2F4/jtQbfu
	 cHvnZtNtv/OqZ3cF+5JA81GS+tqm/WUGvkm8VTyeFjudLy3fZ2Ps8fEcRxqzDjOPwEAhJ
	 lur9AiKvuq9p8VIO7xG5YikHncmmBp/Pw50XurWEW+70pHONKyHhZjVh1QWN7Hu7lu10y
	 23M4UrX0OYilumqfnrlyZMn5rAxPTXYAbOdCCT+0t42xrBrK6KApMmd3+9PARH/HYUVih
	 ucnme+O1t9fbuR/A0mP2+ZRmZAVkstzAAHOZvj07oJ7rP1hYHu+DbCqdeGVKvuTlnog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h16vEWMO;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30342606A31A;
	Tue,  1 Dec 2026 05:44:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30342606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h16vEWMO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796103899; x=1827639899;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=F+Ch/NE35RAgGc826+blLHARY10fSCK85IWvlL51yzA=;
  b=h16vEWMOQLX3S6/E9UyO2q+QG1k6BoxlHbuiVklmVK6cXd474Ql2XtWH
   jJfz+NJrkx1/2x3cntn/qQg8oVu6dmVCLCksasm4FZ9hlerb4S3CO2PSO
   AvwE8RVmb8FBsbz3KAVmOLVBRIqvNzGS92DyvyLDXejxmXDq2sKrrSS8s
   X2pBSlL9FB4S9+guAJcYXzc/DZ3ZXv7d1g6jzlOArWd272GIlbZoJ/GEi
   g8oO07wOzQo/QV6rU7+KdZlJoWzKxrUlkRRrxG+01SAsCKK5AacChxo3d
   DR0ioV0tD1lChPBxPfqh95G5sJ3iLWkHzAzXRHUpPTLJsaeT02Pjo6RNY
   g==;
X-CSE-ConnectionGUID: 1Y/DcDRaTRuZbE821yfalQ==
X-CSE-MsgGUID: 9GKJYJNRRYCLPwpym5Oc6g==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4925690"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4925690"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 21:44:58 -0800
X-CSE-ConnectionGUID: 7cfsWIrXRjyc979q26PJbw==
X-CSE-MsgGUID: GnPsAlvxSHS1UW9qkLYvSw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13273127"
Received: from gaojianf-dev.sh.intel.com ([10.112.106.68])
  by fmviesa005.fm.intel.com with ESMTP; 30 Nov 2026 21:44:56 -0800
From: JianFeng Gao <jianfeng.gao@intel.com>
To: Tony Luck <tony.luck@intel.com>,
	Borislav Petkov <bp@alien8.de>
Cc: Qiuxu Zhuo <qzhuo@nvidia.com>,
	linux-edac@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jie Wang <jie.wang@intel.com>
Subject: [PATCH] EDAC/igen6: Add Intel Wildcat Lake-R SoC support
Date: Tue,  1 Dec 2026 13:39:52 +0800
Message-Id: <20261201053952.3686899-1-jianfeng.gao@intel.com>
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

Tested-by: JianFeng Gao <jianfeng.gao@intel.com>
Signed-off-by: Jie Wang <jie.wang@intel.com>
Signed-off-by: JianFeng Gao <jianfeng.gao@intel.com>
---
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

