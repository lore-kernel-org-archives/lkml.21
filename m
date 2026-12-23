Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991654;
	b=G1drd1W5SYXvFnK+ziBu8+aIeO6VE7nagi+z6hpS1Q3PrGmlPun2NNQL8Jg4s2Sb1OBb
	 iSwIQDsYtJpG3u6CCad3wadZRhWblsztUqxnT7vc7KnJKEXNAU8p0zB33q5y3FAxdvaUG
	 fF3pZeB5FFP58t386AdhC6L+a8ar1RqwfzmDu052kdbFvOAX5yLKDfFOnyAbRue1mP7qF
	 U9XaDncsrxQMjQYBBqKvb+O9jo3YqT7IBbgjTxR40aACLqWUfRgR+0B3+aPpqEsxgcAyU
	 BCMDEwh5ni8/Gf4QlcYTWnvnneoLtc8xLug6jA5xG+Z7PgRtCc3zQs3R0UDRBH9ViNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991654;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=l5F8n8SiMZRdkhrFxoipfWmiyXTQF3bka9wn3bPDbp0=;
	b=tI3zvKGUVjznPrUb4wrF9rnuoMGD3Hpa4qXegTih/9sk0dBBSBUBc/54pYx2lHsmu1E5
	 7NDkAd4U/Ca7gByCHvUAmaL5EEha3NzfbUso9dVv23qm14mTxqk1tLrIfCpXocCRHAY+n
	 OSm2dZSggXAFas+XdXta0ObhmjivcfRMwynqHld7DElgu5veX10dMWYbXxWm7CiU0zEOp
	 RnE1RZmSMPSwKa9HBpOf6+bog8sRqeIOIbcDmczX/bvsnnsUT4VIOwjzvZaFayevo0uCJ
	 hgEFp68wavz4LrMSg5VtRvthRUWe/DwUslqCs5DmqbLcqFSk84ol475/DeBcY5Bcqvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HK3LxCKr;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20B6C606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 02:07:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20B6C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HK3LxCKr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797991654; x=1829527654;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=l5F8n8SiMZRdkhrFxoipfWmiyXTQF3bka9wn3bPDbp0=;
  b=HK3LxCKrqbSsL0TEQycJznfL1VrxDqjK2bDGTVmEDr24NMh+6ON+nFTA
   2VWVHB25IDAniu97jbA8EaA0PiN0WNwJLPmn7HUMhCP9RFcpvu+5yQCuM
   caDY40RsWLUXSzCogoRy02eZvh7wnY7mIONWWhHRMYAznUbS2iV/sl0ng
   dGQTVY8ikAu2XLNP59TvQ2WpCwLVgs6yaAURHi+3PpNAxGDmErtmeUKhD
   YZ50UP/ScNHRl5rwZYNfKaWCzOzRLsmGamHwIq1ZOlTvHLEz6U3cdLfWo
   MmN8G5KmJXD0o+g6RKevbKIpPhiZg5vEM/QFubat/b4Nydwt2gxgkBzx7
   A==;
X-CSE-ConnectionGUID: 1onWFqQmR86fuSRHOlmtcA==
X-CSE-MsgGUID: WyKwH+ItQpaP/YMk0KHDFA==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7022512"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7022512"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 18:07:34 -0800
X-CSE-ConnectionGUID: 17QWIxtNR3q9VTvFBV7EQQ==
X-CSE-MsgGUID: 3rri3VtaSe+38zHwe0/Vkg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19890580"
Received: from emr-371.sh.intel.com ([10.112.106.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 18:07:31 -0800
From: Baoli Zhang <baoli.zhang@linux.intel.com>
To: intel-xe@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	matthew.brost@intel.com,
	thomas.hellstrom@linux.intel.com,
	rodrigo.vivi@intel.com,
	airlied@gmail.com,
	simona@ffwll.ch,
	arvind.yadav@intel.com,
	himal.prasad.ghimiray@intel.com,
	Baoli Zhang <baoli.zhang@linux.intel.com>
Subject: [PATCH v2 0/2] drm/xe: Fix binding a DONTNEED VMA whose BO has no pages
Date: Wed, 23 Dec 2026 10:07:22 +0800
Message-ID: <20261223020724.3967107-1-baoli.zhang@linux.intel.com>
X-Mailer: git-send-email 2.43.0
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

When part of a DONTNEED VMA is unbound after the shrinker moved its BO
to system memory, the remaining prev and next VMAs are bound without
validating the BO, and that BO has no sg table.

Patch 1 fixes the resulting NULL sg table dereference in
xe_pt_stage_bind(), with the helper Matt suggested: a BO in XE_PL_SYSTEM
is bound like a purged one. Patch 2 fixes a page fault loop on
fault-mode VMs that shows up once patch 1 is in: the remnants were
marked valid even though they have no pages.

The IGT is "tests/intel/xe_madvise: Add tests for partial unbind of a
DONTNEED VMA", reviewed by Matt:
https://lore.kernel.org/all/20261218063317.109394-1-baoli.zhang@linux.intel.com/

Tested on NVL-H (8086:d742) with drm-xe-next 98209c0af1b6, KASAN and
swap enabled:

                                   drm-xe-next  + patch 1   + patch 1-2
  partial-unbind-dontneed-rebind          pass                     pass
  ...-rebind-scratch                      pass                     pass
  ...-shrunk                              oops                     pass
  ...-shrunk-mixed                        oops                     pass
  ...-shrunk-scratch                      oops                     pass
  fault-mode VM, unbind the middle        oops   exec stalls       pass
  of the VMA, then WILLNEED and a
  GPU write to both remnants

- oops: the WARNING at xe_res_cursor.h:219 in xe_pt_stage_bind(),
  followed by a KASAN null-ptr-deref.
- exec stalls: the GPU keeps faulting on the remnants, about 290k VMA
  page faults in 5 seconds.
- With both patches, the five IGT subtests passed 20 rounds in a row,
  all of xe_madvise passed (13 pass, 3 skip; the atomic-* tests need
  VRAM), and there was nothing in dmesg.
- The fault-mode case is a standalone test program, not in IGT.
- Not tested: a scratch fault-mode VM. NVL can't create one; only LNL,
  BMG and PTL set needs_scratch.
- Both patches build with allmodconfig and W=1, each on its own.

Changes in v2:
- Patch 1: instead of clearing the PTEs of any VMA that isn't WILLNEED,
  bind a BO in XE_PL_SYSTEM like a purged one, through a new
  xe_bo_is_no_dma() helper (Matt). It is also used in
  xelp_pte_encode_vma(), so a scratch VM gets scratch PTEs rather than
  PRESENT PTEs to address 0.
- Patch 2 is new. v1 cleared the PTEs of the remnants but left them
  marked valid, so on a fault-mode VM they were never faulted in (found
  by Sashiko).
- Rebased on drm-xe-next.

v1: https://lore.kernel.org/all/20261217013224.2207406-1-baoli.zhang@linux.intel.com/

Baoli Zhang (2):
  drm/xe: Fix NULL sg table dereference when binding a DONTNEED VMA
  drm/xe: Leave a remap remnant without pages invalidated on a
    fault-mode VM

 drivers/gpu/drm/xe/xe_bo.h | 17 +++++++++++++++++
 drivers/gpu/drm/xe/xe_pt.c | 39 ++++++++++++++++++++++++++------------
 drivers/gpu/drm/xe/xe_vm.c |  5 +++--
 3 files changed, 47 insertions(+), 14 deletions(-)


base-commit: 98209c0af1b6728dbf0f9092b0c970016ad9faaf
-- 
2.43.0

