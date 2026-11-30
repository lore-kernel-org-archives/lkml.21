Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796009119;
	b=bLJXdTRh4rR4xIF2BGf8wWczw09ypFf4ioSAX2zQGkyCTjqxVUb89lnc6Fej1OJpbpsR
	 c0Ox0iyI+l4oFPLzNy7gAIEvYr1GhWvP7FmIGB7Wvw4xCZAHXG8875Zbbtc+LGDyDewAz
	 h/gXbkuntmVi2CuSnPWn6r9S0htdg1SKthspGRMjxS/kdeyJ/YDfNJzEuKZT4fJhPpFcU
	 q3XJoxIGAU9bn+rnSj9jaqd8xr/OxMl6BjviZ3LWHcpsUoipHuqw/6mdSmR3X7il/3Uob
	 DFsiZLregzPVnjWym5JMzwmkFAY6rVqyny0JVwSGCnTj/zzYYFQ5RzDygKb1zC7VrxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796009119;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=sCedepWH+aqpImEqcqEKfU+5BNDbT5X0tPyQxcxC8z8=;
	b=mHgzBolaMKH8xb82hrviOVOUDGNfGF5FWzeY1AXIwGz6ef2ZMMw+pLYLdQFH+qsvuwo+
	 yXnufvHLmtb7EXPosk/Qj57e0Lk5eNBdkqDyB9AFFF2nn+mjmSpmv5LOCS2/ngRCJFW9Q
	 6gkgswUjL+mtqsZCgkbdbMgVAqurD1D8LEzHAyqUhg7TTkPJvD1scY84GuNmmVAg/5Y61
	 KBojQPrOkjfk4kjqNZlTpF32W4iSkUHjTyVba0KUqsGCvSUUgyBFX4pAv5or/Ui1FskNx
	 vtCpjxFgFDGXosFZF9AOTsU0z0Brh8CfqTeysf9U5jObiuScCYEh9Ktcn8S77KHpKLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=IxHafpxT;
	arc=none smtp.remote-ip=113.46.200.220
Received: from canpmsgout05.his.huawei.com (canpmsgout05.his.huawei.com [113.46.200.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9DE4606A332;
	Mon, 30 Nov 2026 03:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9DE4606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=IxHafpxT
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=sCedepWH+aqpImEqcqEKfU+5BNDbT5X0tPyQxcxC8z8=;
	b=IxHafpxT8p2A7p4avTAtFDxNZsDca39JeJPUHjRN9zGDlwL0G5px6nsqCDiY0ixnVhZqH3vaa
	hZ4Y2tMe4V5k6/+FbRh/bamdW1n9G1Yz7CvTdGtMZkANp7X+tmWQWZbjJWT6ILVXyYad00pz5ey
	yk16a+Szy8QH5Y7LiDmTu6E=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jd8Ws1zSDz12Lk1;
	Mon, 30 Nov 2026 11:24:25 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id A8B264057D;
	Mon, 30 Nov 2026 11:25:10 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 11:25:09 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <tony.luck@intel.com>, <reinette.chatre@intel.com>, <ben.horgan@arm.com>,
	<Dave.Martin@arm.com>, <james.morse@arm.com>, <babu.moger@amd.com>,
	<fustini@kernel.org>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <tglx@kernel.org>, <mingo@redhat.com>,
	<bp@alien8.de>, <dave.hansen@linux.intel.com>, <hpa@zytor.com>,
	<fenghuay@nvidia.com>, <tan.shaopeng@fujitsu.com>, <quic_jiles@quicinc.com>,
	<x86@kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-doc@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH 11/12] fs/resctrl: Allow mba_MBps with assignable MBM counters
Date: Mon, 30 Nov 2026 11:24:46 +0800
Message-ID: <20261130032447.3400694-12-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130032447.3400694-1-ruanjinjie@huawei.com>
References: <20261130032447.3400694-1-ruanjinjie@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemk200008.china.huawei.com (7.202.194.74)

The controller needs a counter for the event selected by mba_MBps_event
in every monitoring group, so mba_MBps is refused when MBM counters are
assignable. On MPAM the counters are always assignable, so mba_MBps
cannot be used.

Allow the controller when the counter assignment mode can be switched:
mounting then switches to the default assignment mode, where the
architecture gives every monitoring group a counter, and restores the
mode the user selected when resctrl is unmounted. set_mba_sc() switches
the mode before the number of CLOSIDs is read, so the reset of the
bandwidth targets covers the CLOSIDs the controller may use. The reset
is skipped when the controller is disabled: the targets are not read
while it is off, and a domain that came online while it was enabled may
have allocated mbps_val for the capped, smaller number of CLOSIDs.

The mode cannot be switched back to "mbm_event" while the controller is
enabled, as the groups it measures would lose their counters.

The assignment interfaces are only usable in the "mbm_event" mode,
which the mount leaves, so there is no need to force automatic
assignment on or to keep the controller's counter assigned. The files
that manage the counters are still present, as they are when mbm_event
mode is off, and fail with -EINVAL and an explanation in
last_cmd_status. Document the mount option, and the lower num_closids
and num_rmids until resctrl is unmounted.

On x86 nothing changes: the only systems with assignable counters
refuse the controller, as their MBA is not linear.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 Documentation/filesystems/resctrl.rst |  9 ++++-
 fs/resctrl/monitor.c                  |  9 +++++
 fs/resctrl/rdtgroup.c                 | 52 +++++++++++++++++++++------
 3 files changed, 59 insertions(+), 11 deletions(-)

diff --git a/Documentation/filesystems/resctrl.rst b/Documentation/filesystems/resctrl.rst
index 5bec3d2197ac..8b1523b2e1de 100644
--- a/Documentation/filesystems/resctrl.rst
+++ b/Documentation/filesystems/resctrl.rst
@@ -47,7 +47,12 @@ mount options are:
 	Enable code/data prioritization in L2 cache allocations.
 "mba_MBps":
 	Enable the MBA Software Controller(mba_sc) to specify MBA
-	bandwidth in MiBps
+	bandwidth in MiBps. On architectures that assign MBM counters to
+	monitoring groups the default counter assignment mode is used
+	while the controller is enabled. The number of CLOSIDs and of
+	RMIDs may then be limited to the number of counters, and
+	"num_closids" and "num_rmids" report the limited numbers until
+	resctrl is unmounted, when the mode the user selected is restored.
 "debug":
 	Make debug files accessible. Available debug files are annotated with
 	"Available only with debug option".
@@ -391,6 +396,8 @@ with the following files:
 	limited to the number of counters: "num_rmids" reports the limited
 	number, "num_closids" keeps the value from the mount, and monitoring
 	groups beyond them cannot be read until the mode is switched back.
+	While the MBA software controller is enabled the mode cannot be
+	switched back, as the controller measures every monitoring group.
 
 	* To enable "mbm_event" counter assignment mode:
 	  ::
diff --git a/fs/resctrl/monitor.c b/fs/resctrl/monitor.c
index 8ca9477ed825..7edd5458f1aa 100644
--- a/fs/resctrl/monitor.c
+++ b/fs/resctrl/monitor.c
@@ -1588,6 +1588,13 @@ int resctrl_mbm_assign_mode_set(struct rdt_resource *r, bool enable)
 	struct rdt_l3_mon_domain *d;
 	int ret;
 
+	/*
+	 * The MBA software controller measures every group, which would
+	 * lose its counter.
+	 */
+	if (enable && resctrl_arch_get_resource(RDT_RESOURCE_MBA)->membw.mba_sc)
+		return -EBUSY;
+
 	if (enable == resctrl_arch_mbm_cntr_assign_enabled(r))
 		return 0;
 
@@ -1665,6 +1672,8 @@ ssize_t resctrl_mbm_assign_mode_write(struct kernfs_open_file *of, char *buf,
 		}
 
 		ret = resctrl_mbm_assign_mode_set(r, enable);
+		if (ret == -EBUSY)
+			rdt_last_cmd_puts("mbm_assign_mode: mba_MBps needs the default mode\n");
 		if (ret)
 			goto out_unlock;
 
diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index ac674f830c58..2d7237ba2bfb 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -2610,10 +2610,10 @@ static void mba_sc_domain_destroy(struct rdt_resource *r,
  * The MBA software controller is supported only if MBM is supported and MBA is
  * in linear scale, and the MBM monitor scope is the same as MBA control scope.
  *
- * The software controller cannot be supported when the MBM counters are
- * assignable.  There is no guarantee that MBM counters are assigned to the
- * event backing the software controller in all monitoring domains of all
- * monitoring groups.
+ * The controller measures every monitoring group, so every group needs
+ * a counter for the event selected by mba_MBps_event. Counters that
+ * are not assignable always provide one, and mounting switches
+ * assignable counters to the default mode, which has to be switchable.
  *
  * The maximum control must also be a hard limit, see max_is_soft_limit.
  */
@@ -2626,36 +2626,68 @@ static bool supports_mba_mbps(void)
 		r->alloc_capable && is_mba_linear() &&
 		r->ctrl_scope == rmbm->mon_scope &&
 		!r->membw.max_is_soft_limit &&
-		!rmbm->mon.mbm_cntr_assignable);
+		(!rmbm->mon.mbm_cntr_assignable ||
+		 !rmbm->mon.mbm_cntr_assign_fixed));
 }
 
+/*
+ * Set while the MBA software controller is enabled and its mount switched
+ * the counter assignment mode, which is restored when it is disabled.
+ */
+static bool mba_sc_switched_mode;
+
 /*
  * Enable or disable the MBA software controller
  * which helps user specify bandwidth in MBps.
  */
 static int set_mba_sc(bool mba_sc)
 {
+	struct rdt_resource *rmbm = resctrl_arch_get_resource(RDT_RESOURCE_L3);
 	struct rdt_resource *r = resctrl_arch_get_resource(RDT_RESOURCE_MBA);
-	u32 num_closid = resctrl_arch_get_num_closid(r);
 	struct rdt_ctrl_domain *d;
 	unsigned long fflags;
-	int i;
+	int i, ret;
 
 	if (!supports_mba_mbps() || mba_sc == is_mba_sc(r))
 		return -EINVAL;
 
+	if (mba_sc) {
+		/*
+		 * The controller measures every monitoring group, so every
+		 * group needs a counter. Switch before the number of CLOSIDs
+		 * is read below, as the switch caps it.
+		 */
+		mba_sc_switched_mode = resctrl_arch_mbm_cntr_assign_enabled(rmbm);
+		ret = resctrl_mbm_assign_mode_set(rmbm, false);
+		if (ret) {
+			mba_sc_switched_mode = false;
+			rdt_last_cmd_puts("mba_MBps: cannot switch the assignment mode\n");
+			return ret;
+		}
+	}
+
 	r->membw.mba_sc = mba_sc;
 
 	rdtgroup_default.mba_mbps_event = mba_mbps_default_event;
 
-	list_for_each_entry_rcu(d, &r->ctrl_domains, hdr.list, lockdep_is_cpus_held()) {
-		for (i = 0; i < num_closid; i++)
-			d->mbps_val[i] = MBA_MAX_MBPS;
+	if (mba_sc) {
+		u32 num_closid = resctrl_arch_get_num_closid(r);
+
+		list_for_each_entry_rcu(d, &r->ctrl_domains, hdr.list, lockdep_is_cpus_held()) {
+			for (i = 0; i < num_closid; i++)
+				d->mbps_val[i] = MBA_MAX_MBPS;
+		}
 	}
 
 	fflags = mba_sc ? RFTYPE_CTRL_BASE | RFTYPE_MON_BASE : 0;
 	resctrl_file_fflags_init("mba_MBps_event", fflags);
 
+	if (!mba_sc && mba_sc_switched_mode) {
+		mba_sc_switched_mode = false;
+		if (resctrl_mbm_assign_mode_set(rmbm, true))
+			pr_warn("Failed to restore the counter assignment mode\n");
+	}
+
 	return 0;
 }
 
-- 
2.34.1

