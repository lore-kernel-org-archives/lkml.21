Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595150;
	b=fnjf89pSB1HpaK42Ik0qXmJmp/QlNVpOE3xF8VT0QicFcHpKvlaD6xZ6ii3Nk3Ld/LHk
	 QVTJmalc2xpPQxoM69IRcIsWau6RzmWoiup05pehKXZ1RgBGzD/tDFk2fpN24fT/y7uov
	 B61IZ7EoknWjZTCNjRAE0pvK5EclORAExdN2QaVh3SfI9gPtCtyQks+unz5+UcIEbwJL2
	 cGbbaEsfNefi/GLRS6xq8kmc8gd+lDMaLcsc3zDp9CEDAyhz1k/xfh5quWHuJj5sDq4Sa
	 3C+Q3AagoKXUYFfGq4NeRPM8fx8CtCGt95No+QBk/lPxnbXivPcOzKOUVPz+kB6Jk3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595150;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fulmT9TZ/+eVp/AZEn2X4fB3KLN/0quXWoX0FfovEMs=;
	b=tVVRuTxiPMfqZaGgxGq/oLfdJtnvCd/PavjpV4HvcVvfK+S2Jl/yRvGSdtI4oE9PQ9vC
	 a1B6yU4+6AwuHjnC5UWdYZ+Gb4WrkAeVsCz9bIFTvKTB/5cCRZHTMW9G33o8ryxYlH/11
	 TO4axOuWxH5325RkNagCObdhm9uB0vQGNrAkbbEQMPF+h5xGWPq4JHKZduhCxDT5JuHio
	 UAaikUgSoTa9Abvl1EJDI0fhkGmkr5DA3//wcxE1f7lDfUnlN/mC0WcGTZfSiYN7VyWwg
	 If9/XlX78KP4qd7e94jTLBmX9wpAaF06kQ+BrULAjGDwsQs8ENFYhwGBTZ+2STrxiKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=jrTh+Iqr;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0F235606A33D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F235606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=jrTh+Iqr
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id BF7631476;
	Fri, 18 Dec 2026 03:59:06 -0800 (PST)
Received: from e134344.cambridge.arm.com (e134344.arm.com [10.2.212.8])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id BE2273F632;
	Fri, 18 Dec 2026 03:59:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797595149; bh=bDVdQmf1ogbv4WWJ4KccHuYJ7lpTsgynu6AfidVK1f0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=jrTh+Iqr6ckg6vq22iDZvDOaf2X3nhPAyb09hz48Vlc6VWL7E/OHzbo7qiNHmbSI6
	 luuji/dMwQW/iEq0tmOJoiSNsFN+V/ImWo4/nLWWHAvbXjidtr7LMuQDjT7XjG1UVO
	 niIF65nG/9pUkd0m8AENQi55a8tC9Iv71z1oxdWk=
From: Ben Horgan <ben.horgan@arm.com>
To: ben.horgan@arm.com
Cc: tony.luck@intel.com,
	reinette.chatre@intel.com,
	x86@kernel.org,
	Dave.Martin@arm.com,
	james.morse@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	fenghuay@nvidia.com,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH 1/2] x86,fs/resctrl: Introduce resctrl_mon::max_num_mbm_cntrs
Date: Fri, 18 Dec 2026 11:58:54 +0000
Message-ID: <20261218115855.2962497-2-ben.horgan@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218115855.2962497-1-ben.horgan@arm.com>
References: <20261218115855.2962497-1-ben.horgan@arm.com>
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

On an MPAM system the number of usable mbm_cntrs, resctrl_mon::num_mbm_cntrs,
depends on whether or not CDP is enabled on any resource. When CDP is enabled
there are half as many usable mbm_cntrs as when its not. Hence, the number of
usable mbm_cntrs depends on the options resctrl was mounted. However, on
creation of a monitoring domain the cntr_cfg array is allocated and sized by the
number of usable counters. If a monitoring domain comes online whilst resctrl is
mounted with CDP enabled then the cntr_cfg array will be sized by half the
number of hardware. When CDP is disabled, notably at unmount, the MPAM driver
increases num_mbm_cntrs to the non-CDP value. As resctrl expects the cntr_cfg
array to be sized by num_mbm_cntrs this leads to out of bounds accesses. For
instance:

[  173.302978] ==================================================================
[  173.303222] BUG: KASAN: slab-out-of-bounds in rdtgroup_free_unassign_cntr.isra.0+0x1d0/0x248
[  173.303816] Read of size 8 at addr fff00000c767d778 by task umount/130
[  173.303883]
[  173.304384] CPU: 2 UID: 0 PID: 130 Comm: umount Not tainted 7.4.0-rc2-00008-g3a14e1e09757 #1802 PREEMPT
[  173.304514] Hardware name: QEMU QEMU Virtual Machine, BIOS 2024.02-2ubuntu0.8 12/10/2025
[  173.304695] Call trace:
[  173.304821]  show_stack+0x18/0x24 (C)
[  173.304913]  dump_stack_lvl+0x8c/0xcc
[  173.304953]  print_report+0x118/0x5d4
[  173.304985]  kasan_report+0xa0/0x108
[  173.305013]  __asan_report_load8_noabort+0x20/0x2c
[  173.305041]  rdtgroup_free_unassign_cntr.isra.0+0x1d0/0x248
[  173.305070]  rdtgroup_unassign_cntrs+0xd0/0x1c4
[  173.305098]  resctrl_fs_teardown+0x33c/0x57c
[  173.305125]  resctrl_unmount+0x10c/0x15c

Introduce resctrl_mon::max_num_mbm_cntrs for the architectures to provide the
maximum number of mbm_cntrs available independent of mount option and use it to
size cntr_cfg. Set max_num_mbm_cntrs to num_mbm_cntrs for x86 systems.

Fixes: 779cfd653168 ("arm_mpam: resctrl: Pre-allocate assignable monitors")
Signed-off-by: Ben Horgan <ben.horgan@arm.com>
---
 arch/x86/kernel/cpu/resctrl/monitor.c | 1 +
 fs/resctrl/monitor.c                  | 2 +-
 fs/resctrl/rdtgroup.c                 | 2 +-
 include/linux/resctrl.h               | 2 ++
 4 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kernel/cpu/resctrl/monitor.c b/arch/x86/kernel/cpu/resctrl/monitor.c
index a6a9090c4808..a9b5911c69bb 100644
--- a/arch/x86/kernel/cpu/resctrl/monitor.c
+++ b/arch/x86/kernel/cpu/resctrl/monitor.c
@@ -472,6 +472,7 @@ int __init rdt_get_l3_mon_config(struct rdt_resource *r)
 		cpuid_count(0x80000020, 5, &eax, &ebx, &ecx, &edx);
 		/* cntr_id is 12 bits and can only encode 4096 counters. */
 		r->mon.num_mbm_cntrs = min((ebx & GENMASK(15, 0)) + 1, BIT(12));
+		r->mon.max_num_mbm_cntrs = r->mon.num_mbm_cntrs;
 	}
 
 	r->mon_capable = true;
diff --git a/fs/resctrl/monitor.c b/fs/resctrl/monitor.c
index b9336464cc53..c31c878aa66b 100644
--- a/fs/resctrl/monitor.c
+++ b/fs/resctrl/monitor.c
@@ -1196,7 +1196,7 @@ ssize_t resctrl_mbm_assign_on_mkdir_write(struct kernfs_open_file *of, char *buf
  */
 static void mbm_cntr_free_all(struct rdt_resource *r, struct rdt_l3_mon_domain *d)
 {
-	memset(d->cntr_cfg, 0, sizeof(*d->cntr_cfg) * r->mon.num_mbm_cntrs);
+	memset(d->cntr_cfg, 0, sizeof(*d->cntr_cfg) * r->mon.max_num_mbm_cntrs);
 }
 
 /*
diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index 57ab090072c2..e96b7e0764b8 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -4641,7 +4641,7 @@ static int domain_setup_l3_mon_state(struct rdt_resource *r, struct rdt_l3_mon_d
 
 	if (resctrl_is_mbm_enabled() && r->mon.mbm_cntr_assignable) {
 		tsize = sizeof(*d->cntr_cfg);
-		d->cntr_cfg = kcalloc(r->mon.num_mbm_cntrs, tsize, GFP_KERNEL);
+		d->cntr_cfg = kcalloc(r->mon.max_num_mbm_cntrs, tsize, GFP_KERNEL);
 		if (!d->cntr_cfg)
 			goto cleanup;
 	}
diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index 10dfdca7f4bf..d4a8ced2e596 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -291,6 +291,7 @@ enum resctrl_schema_fmt {
  * @mbm_cfg_mask:		Memory transactions that can be tracked when
  *				bandwidth monitoring events can be configured.
  * @num_mbm_cntrs:		Number of assignable counters.
+ * @max_num_mbm_cntrs:		Maximum possible number of assignable counters.
  * @mbm_cntr_assignable:	Is system capable of supporting counter assignment?
  * @mbm_assign_on_mkdir:	True if counters should automatically be assigned to MBM
  *				events of monitor groups created via mkdir.
@@ -301,6 +302,7 @@ struct resctrl_mon {
 	u32			num_rmid;
 	unsigned int		mbm_cfg_mask;
 	int			num_mbm_cntrs;
+	int			max_num_mbm_cntrs;
 	bool			mbm_cntr_assignable;
 	bool			mbm_assign_on_mkdir;
 	bool			mbm_cntr_configurable;
-- 
2.43.0

