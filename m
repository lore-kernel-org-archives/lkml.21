Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037125;
	b=riEgiZWlq2/m4H4xeFkJ3Dx9jYqd5Ab8BM8jvNOI9ckBoCtPU5B+otiDMUi8+8NIXYOA
	 zDVS+dl9vw6Wpdwj5PousY2Lo17HqO9wW0P3BBuqdY35RPPm3o5bDOuRPQpDGEvej25Z/
	 Fs/xffp+aTtufHQK/PnyYhJEk9iAMOS1ntRHMWUptcOgMqTCbfONgcUS2cF1CEZuWJKRO
	 4aP1mrc7ELLeHLjG5Cw+8GeycfBe8SGYD5J2ozky1BfYUetNUb47FLqKJVaFWGqwyLgIs
	 rEuqzJzyUX5sKFnitRJbfERo9iy+WouRst+ZAb74yf6KeSAfRYDcSapK81GEQ0sUTiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037125;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=aAwuaBSivSMBOBoN7vQq5e9LGqBtw2wYGq2xq5ddRfQ=;
	b=MjrPpxTUxF4W0YndzNPwA4+GGdabRHkR26o3Aor7NimjWp8NLWudrGng0ivVc/eQJTej
	 vq8dAqq7N0FVr3fPNc12B4e4r14QhXNEDu6zUwCRfb3Y4Mk+X2yHZEFXgr9NATGfM8+lS
	 0wYxoz3/CzoY/6BRLX7tIPgg2pB9o2ljqmplWS4qMW2lLFm8odwlwCsy/VGhKlxh3xaq+
	 Cu8AQJQIHb+pcXVdP1PaNBYgsQUGuhIc5hgNFDeLqWbKDRiWOuQIWwo35EWpUij1e0S3y
	 bEN63zafDCcq0y9KUhcXoE3RSA2RfbUiSpZD4wOaZNGAsvLfco6ZNlfxTkG2EHlWL9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S0VjfzWs;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA5A606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:58:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAA5A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S0VjfzWs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797037125; x=1828573125;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=aAwuaBSivSMBOBoN7vQq5e9LGqBtw2wYGq2xq5ddRfQ=;
  b=S0VjfzWsPTEb5LzWsOSxa5bvhnzHKp/UkC8lUK8oMQ2rUolx5Nt1xQQ8
   s6KAMsTJsZ5b0BCKAKsEvhPbepp+SAHfOZEQF68c4zP07ExlXXCPB/54K
   mY8iSw551UYFypBKzHWc0kARQCPaT/bkaeYOpnguvKqpbGuaD+EgbBOFv
   kCip15usIGqWdNqTThpeSRGUcPbUU/LpY5ODB/6bYGc3EibisziuTkRxH
   28rMKzngRYoZw9seq1KjRMtKrQfz4JAlxVZVpoId7cXsy30LwJvn06hTu
   RSeNjW0wuFSvGSC3TiTu6axvd7ghNwk/3kdweAuVPjUb63vLJD5pvu0QG
   g==;
X-CSE-ConnectionGUID: sItN4GhMRFCkQa9NEtqUbQ==
X-CSE-MsgGUID: xW5cBuHSTw6/wWtf7su5ag==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5980488"
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="5980488"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 16:58:44 -0800
X-CSE-ConnectionGUID: NR6D1vlVSx6Y2rg7iFxoCg==
X-CSE-MsgGUID: u/mywll9T2iC+CuVtov+zA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="16133184"
Received: from rpedgeco-desk.jf.intel.com ([10.24.81.149])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 16:58:44 -0800
From: Rick Edgecombe <rick.p.edgecombe@intel.com>
To: yan.y.zhao@intel.com,
	ackerleytng@google.com,
	bp@alien8.de,
	chao.gao@intel.com,
	dave.hansen@intel.com,
	hpa@zytor.com,
	kas@kernel.org,
	linux-kernel@vger.kernel.org,
	mingo@redhat.com,
	nik.borisov@suse.com,
	seanjc@google.com,
	tglx@kernel.org,
	vannapurve@google.com,
	x86@kernel.org,
	yilun.xu@intel.com
Cc: rick.p.edgecombe@intel.com
Subject: [PATCH v2] x86/virt/tdx: Add command line param for DPAMT
Date: Fri, 11 Dec 2026 16:58:36 -0800
Message-ID: <20261212005836.1212582-1-rick.p.edgecombe@intel.com>
X-Mailer: git-send-email 2.56.1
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

The Physical Address Metadata Table (PAMT) holds TDX metadata for
physical memory and must be allocated by the kernel during TDX module
initialization. Dynamic PAMT (DPAMT) is a TDX module feature that can
reduce this memory use by allocating part of the PAMT dynamically.

In order to work with DPAMT, the kernel needs to perform upkeep on the
DPAMT for each page that it gives to the TDX module. Late during the
upstreaming of DPAMT, an optimization patch that avoided taking a global
lock for each maintenance operation was dropped. The plan was to follow up
the initial upstreaming with optimization work, however priority for this
work has yet to materialize.

Separately from the wrinkle of the global lock, TDX continues to struggle
with large patchsets to enable new features. Doing DPAMT maintenance for
the new types of memory these features require, further grows the initial
patchsets.

Adding a kernel parameter for DPAMT can help these two separate problems.
Having DPAMT be default off can make the offensive global lock the rare
case, while still giving some big memory conscious users the option to use
DPAMT. Having DPAMT capable of being off means that the upcoming TDX
features can be merged in smaller pieces by ignoring DPAMT to start.

So add a parameter and make DPAMT default off.

Signed-off-by: Rick Edgecombe <rick.p.edgecombe@intel.com>
---
v2:
 - Adjust tags in kernel-parameters.txt (Yan)
 - Use core_param() instead of __setup() for simplicty (Yan)
---
 Documentation/admin-guide/kernel-parameters.txt | 7 +++++++
 arch/x86/virt/vmx/tdx/tdx.c                     | 7 +++++++
 2 files changed, 14 insertions(+)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 62868c7461439..047b6487cd814 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -7567,6 +7567,13 @@ Kernel parameters
 
 	tdfx=		[HW,DRM]
 
+	tdx_dpamt=
+			[KNL,X86-64] Controls whether TDX will use Dynamic PAMT
+			to save memory, when supported.
+
+			Valid parameters: "on", "off"
+			Default: "off"
+
 	test_suspend=	[SUSPEND]
 			Format: { "mem" | "standby" | "freeze" }[,N]
 			Specify "mem" (for Suspend-to-RAM) or "standby" (for
diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
index 96ced0494b687..648fd1dc095d0 100644
--- a/arch/x86/virt/vmx/tdx/tdx.c
+++ b/arch/x86/virt/vmx/tdx/tdx.c
@@ -50,6 +50,8 @@
 /* Number of DPAMT pages to be provided to TDX module per 2MB region of PA */
 #define TDX_DPAMT_ENTRY_PAGE_CNT 2
 
+static bool tdx_enable_dpamt __ro_after_init;
+
 struct tdx_module_state {
 	bool initialized;
 	bool sysinit_done;
@@ -2055,6 +2057,9 @@ EXPORT_SYMBOL_FOR_KVM(tdh_phymem_page_wbinvd_hkid);
 
 bool tdx_supports_dynamic_pamt(const struct tdx_sys_info *sysinfo)
 {
+	if (!tdx_enable_dpamt)
+		return false;
+
 	return sysinfo->features.tdx_features0 & TDX_FEATURES0_DYNAMIC_PAMT;
 }
 EXPORT_SYMBOL_FOR_KVM(tdx_supports_dynamic_pamt);
@@ -2316,6 +2321,8 @@ void tdx_free_control_page(struct page *page)
 }
 EXPORT_SYMBOL_FOR_KVM(tdx_free_control_page);
 
+core_param(tdx_dpamt, tdx_enable_dpamt, bool, 0);
+
 void tdx_sys_disable(void)
 {
 	struct tdx_module_args args = {};
-- 
2.56.1

