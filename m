Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909761;
	b=FB+H34ArxeEsjFx4Z5NAGiD0lS/ygo88rHgbRkefNw2WnIuC3C522ORZWEkqHJ8+plVa
	 J+t702Gn30mHIpxVjHHvBZTa6yXoSO0KywiXAOby7oTqK8pWxkuSV5Fi0wTP2ciZw3L5z
	 rfJCdeCTFkIE2L4QaJ/mvsYAA9pFd0HOzqU8H1DOKlxpDgZ/gx+LLj7hh9BuUJ3OViUWH
	 N8LFN1Z5AO82T31g9yNxLDYKkYx+fogiTmxqwawdEAAb9A6KfprjnDl2ZUTpkhOfdXWFc
	 BGsJHucs8shKh4je/hrQ9fVJqukAQyjPqixQ/y/WUCSx5FIk+jCCGJolO7tOPmKwasQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909761;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ztq7pCd2DxkLimGGHK2foHkwXBpDUja4oSkCCeCAMQk=;
	b=0CR/6uLj7UVBVXiqEe+5NKyrFx8VvaL6wyY2Dt8bguJcr3A3Nt139UVXAYeouSIxrVk/
	 N8P5FPcgwuorntGRQGPLpZBq9sk1e6LOxHAeY7LZgZYt0iymCUWzpP4EBlD9ElTLu9+hs
	 1ueBpVrk97zb2UujHbqKofRUUWyGOQZWHH8utmbmIBwXxp60KTHbP5gsuFScjbYzMHcSr
	 Z8i2UIAskBTtaz+8ReqD1yMcYOjffj/ncZ3beBNzMI4Qzuc999eJgp3yApoRHIIS0FUOy
	 eoiE76zcjnNw/Kr+Pcf4fw94NX6V9J5YQYVabxXii4feyBxqiOI1UASpIDV+QSMoNPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YIc0XNG6;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E1E606A338
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88E1E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YIc0XNG6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796909761; x=1828445761;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Ztq7pCd2DxkLimGGHK2foHkwXBpDUja4oSkCCeCAMQk=;
  b=YIc0XNG6tv2ICunAZZTg0+hKrgwH+gPWDdGI/pQ4fq9+Ehgg77VqF2Iu
   2ywp+ICwv33+TzBDMDw4TF+1ggaRDZ/ifpf3AQCP/zvLDJSmvTaMH7e43
   gPG4vXX6/QPSDYqzuWQDo/NA2ZcywFU0D9/sY+v1Vst1Dx224HLQhmC+A
   /j3fqFu+OVJp812oQaDL6uHMCgVk1iMEw+ydgwMysUPrpIunI4zlyJVxZ
   sbwaWRkUIyBC0qRdmt9+vNneqKgBu7UOrzrxQ+GbN9Q75D9IFQ976VswX
   kTswUwDTvotoUgEIk6GgD71943KkxWOD8Qsp5RC1tJpZp8ePqAH4zfImF
   g==;
X-CSE-ConnectionGUID: 1rQBPE+KSMGEj9554obmlQ==
X-CSE-MsgGUID: XJrdG7LrSvSRM3EmM9PBYw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5891115"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5891115"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:36:00 -0800
X-CSE-ConnectionGUID: 7bUQhwJHQmWOsGZoFfqe4g==
X-CSE-MsgGUID: Bx+CJ+dQRHm53IYyhGn4yg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15699234"
Received: from chenyu-dev.sh.intel.com ([10.239.62.184])
  by fmviesa007.fm.intel.com with ESMTP; 10 Dec 2026 05:35:58 -0800
From: Chen Yu <yu.c.chen@intel.com>
To: tony.luck@intel.com,
	reinette.chatre@intel.com
Cc: tglx@kernel.org,
	bp@alien8.de,
	mingo@redhat.com,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	fenghuay@nvidia.com,
	babu.moger@amd.com,
	hongyu.ning@intel.com,
	chen.yu@linux.dev,
	x86@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v11 05/13] x86/resctrl: Require 64-bit x86 for resctrl support
Date: Thu, 10 Dec 2026 21:24:45 +0800
Message-Id: <5481ceb9ef8bb3db69c4d54df647b5b2adce66bd.1796906740.git.yu.c.chen@intel.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1796906740.git.yu.c.chen@intel.com>
References: <cover.1796906740.git.yu.c.chen@intel.com>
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

From: Tony Luck <tony.luck@intel.com>

Intel Application Energy Telemetry (AET) provides event counts in 64-bit
registers in MMIO space. For accurate results these should be read with a single
64-bit load operation from the CPU.

In preparation for the removal of the separate CONFIG_X86_CPU_RESCTRL_INTEL_AET
configuration option, move the X86_64 dependency to X86_CPU_RESCTRL.

This is in line with Dave Hansen's proposal[1] for an addition to Linux
documentation that details reduced 32-bit x86 support.

Signed-off-by: Tony Luck <tony.luck@intel.com>
Reviewed-by: Reinette Chatre <reinette.chatre@intel.com>
Link: https://lore.kernel.org/all/c6ab0c24-8931-4f0d-9be6-23498ab4c38b@intel.com/ # [1]
Signed-off-by: Chen Yu <yu.c.chen@intel.com>
---
Changes since v10:
- Move this patch from patch 3 to patch 5. No code change.

 arch/x86/Kconfig | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/x86/Kconfig b/arch/x86/Kconfig
index 3159852fd6b3..246c8759f9c2 100644
--- a/arch/x86/Kconfig
+++ b/arch/x86/Kconfig
@@ -515,7 +515,7 @@ config X86_MPPARSE
 
 config X86_CPU_RESCTRL
 	bool "x86 CPU resource control support"
-	depends on X86 && (CPU_SUP_INTEL || CPU_SUP_AMD)
+	depends on X86_64 && (CPU_SUP_INTEL || CPU_SUP_AMD)
 	depends on MISC_FILESYSTEMS
 	select ARCH_HAS_CPU_RESCTRL
 	select RESCTRL_FS
@@ -538,7 +538,7 @@ config X86_CPU_RESCTRL
 
 config X86_CPU_RESCTRL_INTEL_AET
 	bool "Intel Application Energy Telemetry"
-	depends on X86_64 && X86_CPU_RESCTRL && CPU_SUP_INTEL && INTEL_PMT_TELEMETRY=y && INTEL_TPMI=y
+	depends on X86_CPU_RESCTRL && CPU_SUP_INTEL && INTEL_PMT_TELEMETRY=y && INTEL_TPMI=y
 	help
 	  Enable per-RMID telemetry events in resctrl.
 
-- 
2.25.1

