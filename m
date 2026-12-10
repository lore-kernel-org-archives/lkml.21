Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933499;
	b=r4EAOy8G7sPzZu2GhMQNbxMPYEIg69xILdn7GNg3zcFscaD2fmRay4KYVptxawnPWNkM
	 zM+thwu4xUnLcYC4bmR4aLCTegrX1jHyV0Z4nLDg6OPBvkHtP2QLNY8pglkFrZEL880Xq
	 51IEXcIFgkpg0cffarYpueJtQzPeal3PBA7bAhWrrawNnfAGH+3/bZPY1AkH78UGzX6w3
	 YDGaRDUv123R21n+bcBwXcVjE9qie9UNwmADIO+Ep2m6b/kdIQ0rmMtXZxdTuz6uCNjRM
	 T6gQwEUIQjoo3T7IAyzJVD0K8rziO3WRevDecsBfc4aO5XWKLUAPZBHqPvX+ePzb74g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933499;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H6LYGjK8d1wfi/tElOCQazZk7Ob4u+yQqozXLN/UnUo=;
	b=WzvZOqa8Z/oiN8CM0Huvt6Bn/QbNP4Mc7+reXsJavrOPppleCHWwwTE4+8RELwEb+mM3
	 p8Kk3OZxbHc9FiUzPUwr/YFlvT/iVVgQ2WnuE5gEUn7PlLQ8h4uLdgPE/9WdmBhLA+PQ6
	 6rLROu3BLYPfG6z2P5OOzbAFqKKJT2viYg3yWlxHVHK8+OvR0MUiIGcgwZZMBUnlY2Sqe
	 DTWxUWUl76iewTnJApOciMfG3u0+zElXDoISuVqMZublKJL4GndDd2s1HN5KM8waLyyV4
	 5OuuLNqAx+qo43+GWCRy8IXCRcDksLI82EXqdOOlh5gwzNJCcNDjUboh4ujg0x3Gg5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FV4VUVFD;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EDD5606A338
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:11:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EDD5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FV4VUVFD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796933499; x=1828469499;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=H6LYGjK8d1wfi/tElOCQazZk7Ob4u+yQqozXLN/UnUo=;
  b=FV4VUVFDcYZhocIf4YLT4Az0V0lHxEVXByRl9FnKtIqYAS6Yb0h8/ftC
   pvQ2k8HRU03pIFJ+GVwdACrwnFQ9b3XOqLd+uPnxYVspm8TKBYxlUbEb9
   5GL/eTt46QbEyx/FkIhQs+acjbCcqkWxaI8Kn+zn8gmh72u8GgJyXjHCC
   G4Me7Q7yeyyF7N4ej9F+VYmShxJCtgVi82v3skNl4mW2nxuJ9jktOPRZn
   dfKs0Vn8wLZIXRFB+BU6+y8RmhZqRh9wA5RYaIcr9iaVallcjHJUu2lny
   CrQeGIOz9JlPt8oBTbKpbVguKuJPFUJPjqKuZ/p1EwEJ5SEMAF3Bt0loy
   w==;
X-CSE-ConnectionGUID: ETjp4dYnQ1uyQDXgBwqF/Q==
X-CSE-MsgGUID: KM7LFd/VTdSe1sWM4+o/gQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5929120"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5929120"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 12:11:37 -0800
X-CSE-ConnectionGUID: OlWQIQo1RNS7LkvR+hmI6g==
X-CSE-MsgGUID: 9W0akKdmSqamwuHHRqvSUA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17638088"
Received: from rchatre-desk1.jf.intel.com ([10.165.154.99])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 12:11:37 -0800
From: Reinette Chatre <reinette.chatre@intel.com>
To: ben.horgan@arm.com,
	james.morse@arm.com,
	Dave.Martin@arm.com,
	fenghuay@nvidia.com
Cc: ruanjinjie@huawei.com,
	tony.luck@intel.com,
	yu.c.chen@intel.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	tan.shaopeng@jp.fujitsu.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	patches@lists.linux.dev,
	reinette.chatre@intel.com
Subject: [PATCH v4 3/8] arm_mpam: resctrl: Rename ctrl_comp in mpam_resctrl_alloc_domain()
Date: Thu, 10 Dec 2026 12:11:26 -0800
Message-ID: <18ba4f4493d06ac8eacc11059a76100025e07c83.1796932700.git.reinette.chatre@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796932700.git.reinette.chatre@intel.com>
References: <cover.1796932700.git.reinette.chatre@intel.com>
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

mpam_resctrl_alloc_domain() looks up the component of the resource's
class that contains the CPU and fails the domain allocation if there is
none. The component is held in a local variable named ctrl_comp and, when
the resource supports allocation, it also backs the control domain.

The lookup and its check apply to every resource, including one that
supports only monitoring. For such a resource the component does not
back a control domain, so the name ctrl_comp is misleading. The name also
makes a comment in the same function ambiguous. The comment notes that
there may be no ctrl_comp for the L3, which is true of the control
domain's component but contradicts the local variable, which always
refers to a component once the lookup succeeds.

Rename the local variable to comp. Keep the ctrl_comp name for the
control domain's reference to its component because it only ever refers
to the component that backs the control domain. Leave the comment
unchanged since it now unambiguously refers to that component.

No functional change.

Signed-off-by: Reinette Chatre <reinette.chatre@intel.com>
Tested-by: Jinjie Ruan <ruanjinjie@huawei.com>
Tested-by: Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>
Reviewed-by: Jinjie Ruan <ruanjinjie@huawei.com>
Reviewed-by: Ben Horgan <ben.horgan@arm.com>
Reviewed-by: Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>
---
Changes since v3:
- Add Shaopeng's Reviewed-by and Tested-by tags.

Changes since RFC v2:
- Add Reviewed-by tags from Jinjie and Ben.
- Add Jinjie's Tested-by tag.
---
 drivers/resctrl/mpam_resctrl.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index a6dcea58502f..b2837cb8d4f8 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -1632,14 +1632,14 @@ mpam_resctrl_alloc_domain(unsigned int cpu, struct mpam_resctrl_res *res)
 	struct rdt_l3_mon_domain *mon_d;
 	struct rdt_ctrl_domain *ctrl_d;
 	struct mpam_class *class = res->class;
-	struct mpam_component *ctrl_comp;
+	struct mpam_component *comp;
 	struct rdt_resource *r = &res->resctrl_res;
 
 	lockdep_assert_held(&domain_list_lock);
 
-	ctrl_comp = find_component(class, cpu);
+	comp = find_component(class, cpu);
 	/* class has no component for this CPU */
-	if (WARN_ON_ONCE(!ctrl_comp))
+	if (WARN_ON_ONCE(!comp))
 		return ERR_PTR(-EINVAL);
 
 	dom = kzalloc_node(sizeof(*dom), GFP_KERNEL, cpu_to_node(cpu));
@@ -1647,10 +1647,10 @@ mpam_resctrl_alloc_domain(unsigned int cpu, struct mpam_resctrl_res *res)
 		return ERR_PTR(-ENOMEM);
 
 	if (r->alloc_capable) {
-		dom->ctrl_comp = ctrl_comp;
+		dom->ctrl_comp = comp;
 
 		ctrl_d = &dom->resctrl_ctrl_dom;
-		mpam_resctrl_domain_hdr_init(cpu, ctrl_comp, r->rid, &ctrl_d->hdr);
+		mpam_resctrl_domain_hdr_init(cpu, comp, r->rid, &ctrl_d->hdr);
 		ctrl_d->hdr.type = RESCTRL_CTRL_DOMAIN;
 		err = resctrl_online_ctrl_domain(r, ctrl_d);
 		if (err)
-- 
2.56.0

