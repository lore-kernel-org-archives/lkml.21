Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909783;
	b=dn5dwo1GNXeluobvt5XxddQa48l1hhCgNiWwJRMzOx/Iptr9gu99yVY87LgSq1+tjscI
	 51Nd+Qd/gfpVsRtjWPMMrhjLbbsbZKRqgbYIZqCSKlUiac/zWHliCT400yeQn11Itczub
	 XMiayqtBX2RRb5sSUhD1ASU2x4K3O6/hRGTN6Owt0XTujPsjMfKeG70Sp3bAbhNDijRTv
	 WVG3KOGNJ7SPM/WX5xQndujx8i8BW6UaC7W/J+M4RH2LUgvAKc3LQ6+gL4jhgd4u0fZQ8
	 QaVCrLl5e28iNSAEGQFRRnba0ioBv5/9V9OniU8DT0+yvkvWWwNZqZgHmMi0b/1iBTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909783;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vu9S5oDfO/OqyWv5a5QxP9+Vm57P+psI5acysqp9iLg=;
	b=dlZrUUWMZYL2lUeiLYCzxPm46htB6otX7AOJbNym7Nw+Ekd0FUelGgCa+Ow/qIxG2Skf
	 k/W4s83nnjcbPL+iu1kZh7q9f7jkI4kgZNArNOMEktTDeIdqiUSzWVShKlslh+GVIjMwI
	 Uuraz8hlWopWwsPStHCyap/ItTWNhN2LiX7VUjLXw5gm6m/9CfflgRY8YGdIi79dzTh8I
	 GyHEsxWn5vYD+w+j8feKinZWjAx5M3hvbINj49wH+qfqlXia2pvasGDrThTg9xYys/Wtk
	 XOBJws7aXWCzbuy3NZ4SXQiDRQzB8X8vJP72DKzbq6dQrm5BxX1WdOx21DUJbVgK3pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="IGU/n0v6";
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A754606A32E
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:36:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A754606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IGU/n0v6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796909784; x=1828445784;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=vu9S5oDfO/OqyWv5a5QxP9+Vm57P+psI5acysqp9iLg=;
  b=IGU/n0v62pYumz97QkOIkc37aEZF89uyne9gww1m+sPVEq9+645CRd2i
   l1l53yQNOUbCmHUq5sgm8zM8FGgQ1ZxRH1LI8zAxTTIT39drT8CZ0EuiX
   4cX+tmw2dn3y9PjKrlHkZSDYsCthzJEfiNR0e8vYKlB0EcKA3lAvoGyim
   ZMs+d57CwmiG4H73rm5vD8Ne7JIBQQqsDfNePNBMdfNLOgAHLrgaY4/9F
   4cNFUrxYHTws9P7W0/kouQxJwYM/hmrBB6achxZ6eHA7wNUTQHsPphqIe
   O8npkRfLcHwc2c6r9up/R+C7UVLjyVXBhBg7Dz7nzMy46cmLqGfSGum3M
   A==;
X-CSE-ConnectionGUID: p6aYHK2sSF63FknBZrECEg==
X-CSE-MsgGUID: vpsGmRy4TRSlRZ9IcB+sYQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5891232"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5891232"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 05:36:23 -0800
X-CSE-ConnectionGUID: ftNAtGEPRU+8sQ26cpHDGg==
X-CSE-MsgGUID: V1jK0pswSDqfqpouoI5Q7w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15699398"
Received: from chenyu-dev.sh.intel.com ([10.239.62.184])
  by fmviesa007.fm.intel.com with ESMTP; 10 Dec 2026 05:36:20 -0800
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
Subject: [PATCH v11 12/13] x86/resctrl: Refactor the monitor read function
Date: Thu, 10 Dec 2026 21:24:52 +0800
Message-Id: <f9c2ea2431718f8d6a9f84c9a603202c36f023c7.1796906740.git.yu.c.chen@intel.com>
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

Split the monitor read helper into an L3 read path and an AET (Intel Application
Energy Telemetry) read path. This makes the two distinct monitoring sources
easier to extend independently and prepares the L3 path for ERDT-based MMIO
reads.

An invalid L3 domain header and an unknown resource are both driver bugs that
the read cannot recover from. Return -EIO for them, which user space sees as
"Error", instead of -EINVAL, which user space sees as "Unavailable". Also warn
on an unknown resource.

Tested-by: Hongyu Ning <hongyu.ning@linux.intel.com>
Signed-off-by: Chen Yu <yu.c.chen@intel.com>
---
Changes since v10:
- Move this patch from patch 8 to patch 12, right before its consumer
  "x86/resctrl: Add MMIO-based LLC occupancy monitoring support".
  (Reinette Chatre)
- Return -EIO instead of -EINVAL for an invalid L3 domain header and for
  an unknown resource, and WARN_ON_ONCE() on an unknown resource, as
  both are driver bugs. (Reinette Chatre)
- Changelog: describe the -EIO change instead of "No functional
  change".

 arch/x86/kernel/cpu/resctrl/monitor.c | 29 ++++++++++++++++++---------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/arch/x86/kernel/cpu/resctrl/monitor.c b/arch/x86/kernel/cpu/resctrl/monitor.c
index cca25978fd96..80c255887aa1 100644
--- a/arch/x86/kernel/cpu/resctrl/monitor.c
+++ b/arch/x86/kernel/cpu/resctrl/monitor.c
@@ -237,9 +237,8 @@ static u64 get_corrected_val(struct rdt_resource *r, struct rdt_l3_mon_domain *d
 	return chunks * hw_res->mon_scale;
 }
 
-int resctrl_arch_rmid_read(struct rdt_resource *r, struct rdt_domain_hdr *hdr,
-			   u32 unused, u32 rmid, enum resctrl_event_id eventid,
-			   void *arch_priv, u64 *val, void *ignored)
+static int arch_l3_read_event(struct rdt_resource *r, struct rdt_domain_hdr *hdr,
+			      u32 rmid, enum resctrl_event_id eventid, u64 *val)
 {
 	struct rdt_hw_l3_mon_domain *hw_dom;
 	struct rdt_l3_mon_domain *d;
@@ -249,13 +248,8 @@ int resctrl_arch_rmid_read(struct rdt_resource *r, struct rdt_domain_hdr *hdr,
 	int cpu;
 	int ret;
 
-	resctrl_arch_rmid_read_context_check();
-
-	if (r->rid == RDT_RESOURCE_PERF_PKG)
-		return intel_aet_read_event(hdr->id, rmid, arch_priv, val);
-
 	if (!domain_header_is_valid(hdr, RESCTRL_MON_DOMAIN, RDT_RESOURCE_L3))
-		return -EINVAL;
+		return -EIO;
 
 	if (cpumask_empty(&hdr->cpu_mask)) {
 		pr_warn_once("Domain %d has no CPUs\n", hdr->id);
@@ -279,6 +273,23 @@ int resctrl_arch_rmid_read(struct rdt_resource *r, struct rdt_domain_hdr *hdr,
 	return ret;
 }
 
+int resctrl_arch_rmid_read(struct rdt_resource *r, struct rdt_domain_hdr *hdr,
+			   u32 unused, u32 rmid, enum resctrl_event_id eventid,
+			   void *arch_priv, u64 *val, void *ignored)
+{
+	resctrl_arch_rmid_read_context_check();
+
+	switch (r->rid) {
+	case RDT_RESOURCE_L3:
+		return arch_l3_read_event(r, hdr, rmid, eventid, val);
+	case RDT_RESOURCE_PERF_PKG:
+		return intel_aet_read_event(hdr->id, rmid, arch_priv, val);
+	default:
+		WARN_ON_ONCE(1);
+		return -EIO;
+	}
+}
+
 static int __cntr_id_read(u32 cntr_id, u64 *val)
 {
 	struct msr msr_val = {
-- 
2.25.1

