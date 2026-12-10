Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909748;
	b=RVMpn74CX9HkqQ4GvDg6tkc9XjOPCDMuBAauVrM84Hdbfs9iuevTMCFsNXZQ29J7zVDL
	 3JeGWVLQjbiLpwCegR9fsnp7n15kbcSuUHs3OFXAlCl05lodBmUwgXEarEoZbIqTWNyvr
	 JE/I6VV+7FIRTLSd/Zq1cebSA8ZLglCiZ8K7e5dOt9Xing1P6pztRiuh4LyVdAEl4dM19
	 DqbjjXzhuyP+eKYFxVT33+gPX+JhPWtQnCReg/sEDXmDJOsWLHMOHGBc09mwgE+S/F7EH
	 qCmtJthGJ7lGKfwnUxVl8VYbTnItwCSmuZKc2a+O2MPpuQgh4SkmebxvQ4tyeTZfamA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909748;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iK7j1sNo4bIA/8Je3t1q6e1uSe+ugDi2WZ9sBxFZEdY=;
	b=gHVlv9C4kcmlg0n2fe/xeisfAaulhxuBXTNmiT+8XpZu/NuevD1Z9YaUWqkG2iv4mzCM
	 QnHkCxq1PWdcKrDNNqvfYmMAyiAfEkSMI+umJMfJowACgaN9W9wWo8niKc9fWxxMQHWzL
	 XqnyXss4at9bYQ0JSXA4O5tODCIv1PkTJZlZr6Clqqsk3M0zmZCRROCGOGbGrcduwXyx8
	 FGt37mVVmzn4MXfji7tzd2T/SuLsjLTVTSjSgeUNxaaiRKmGggrKyPuxgpgUk+GgChJua
	 xtHLJEjeBjFsndpY54EXtuhHe1HOqojhD3J1uybfSo0nkzbCmUOyk+cFhyl5zYl3xBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q1qz3VJk;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0284E606A335
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0284E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q1qz3VJk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796909748; x=1828445748;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=iK7j1sNo4bIA/8Je3t1q6e1uSe+ugDi2WZ9sBxFZEdY=;
  b=Q1qz3VJkITt66JEOkAQ3dSHwEPakRgny2pwBuwOoYVVV7RUgguJ09aHT
   nPzboMGt60wn/SjauzTssP6aQppZfp5irJd1ijTstOi8vurCENg5VBY/m
   zJIBg3l/j5As2dTEP8JtOrYws2YucwNbzpy/CQGBbHrkQwkC+7o/AMTac
   ZM+vrMEgKjPb7hkB23oIT4grh6zTMO39HOyFeSMHJuHwzQrnLhib+P2Cx
   0pLD8WlA0DLK/hSLMts9Gv+meTbSWLLHU6sMLQUi7Z5LAVII6u6axRWZ5
   SfF2THcwrvFRjaL39KdI7Ow2DJxMZU8JmSdF6c1Wwj/Vw2gldFKVANEMe
   w==;
X-CSE-ConnectionGUID: yIeF3plcQF6b2gSp/i/qiw==
X-CSE-MsgGUID: PXEpD6zPQxyG23k66J4C3Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5891077"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5891077"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:35:48 -0800
X-CSE-ConnectionGUID: c6YXqzrCQsipPFE+nGKuQA==
X-CSE-MsgGUID: PAmkOKzXRc2g2RcWmFrH0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15699142"
Received: from chenyu-dev.sh.intel.com ([10.239.62.184])
  by fmviesa007.fm.intel.com with ESMTP; 10 Dec 2026 05:35:45 -0800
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
Subject: [PATCH v11 01/13] x86/topology: Export topo_lookup_cpuid() for resctrl use
Date: Thu, 10 Dec 2026 21:24:41 +0800
Message-Id: <9e8c3d307a4f3e57d4884a8a51c0176a18f46e07.1796906740.git.yu.c.chen@intel.com>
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

Enhanced RDT (ERDT) enumerates its monitoring and control resources through ACPI
tables that identify each CPU by its x2APIC ID. To associate this
firmware-provided data with the kernel's per-CPU structures, ERDT must translate
those x2APIC IDs into logical CPU numbers.

topo_lookup_cpuid() already performs this translation, but it is static to
topology.c and therefore not reachable from resctrl.

Export topo_lookup_cpuid() and add its declaration to asm/apic.h that already
exposes the inverse mapping via cpuid_to_apicid[], so that ERDT can resolve
x2APIC IDs from ACPI tables to logical CPU numbers.

No functional change intended.

Tested-by: Hongyu Ning <hongyu.ning@linux.intel.com>
Reviewed-by: Reinette Chatre <reinette.chatre@intel.com>
Signed-off-by: Chen Yu <yu.c.chen@intel.com>
---
Changes since v10:
- No change.

 arch/x86/include/asm/apic.h    | 1 +
 arch/x86/kernel/cpu/topology.c | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/x86/include/asm/apic.h b/arch/x86/include/asm/apic.h
index 9cd493d467d4..bb84651b14bd 100644
--- a/arch/x86/include/asm/apic.h
+++ b/arch/x86/include/asm/apic.h
@@ -54,6 +54,7 @@ static inline void x86_32_probe_apic(void) { }
 #endif
 
 extern u32 cpuid_to_apicid[];
+int topo_lookup_cpuid(u32 apic_id);
 
 #define CPU_ACPIID_INVALID	U32_MAX
 
diff --git a/arch/x86/kernel/cpu/topology.c b/arch/x86/kernel/cpu/topology.c
index 4913b64ec592..bcee70fb9277 100644
--- a/arch/x86/kernel/cpu/topology.c
+++ b/arch/x86/kernel/cpu/topology.c
@@ -92,7 +92,7 @@ static inline u32 topo_apicid(u32 apicid, enum x86_topology_domains dom)
 	return apicid & (UINT_MAX << x86_topo_system.dom_shifts[dom - 1]);
 }
 
-static int topo_lookup_cpuid(u32 apic_id)
+int topo_lookup_cpuid(u32 apic_id)
 {
 	int i;
 
-- 
2.25.1

