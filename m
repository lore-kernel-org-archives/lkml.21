Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252947;
	b=1oQDkKVlEJSLvncrp1nHqtPrYBAjm1zKPkDIsWY+46PhhSi6urXtcQVeidlYSv2uF3mS
	 3gerftKSAhoRgbvdGLSIXuQk3LQ6bAvBYqTCOxrGjEhFPcrmP590JmsZe2cz9ZVmo3W8r
	 IChJWsm9WPr24a7Au6GZuoxc5hH4s3z7+nySVhG1SAJFUqoxgEXOVcviH/VHFCzlT2ig6
	 HNe8dOT7R+pdO3g0zPKffGwEEvGkWAbL/9L8Rfgsl8bduEoNpZ+GjO3C9JvDKRuHVLIWZ
	 /PFu/INvFeOygDrjUR9b8HgGyz7NqVjERavCukB5ZePkAeVyVFAvmQneIIV6f5Hl69A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252947;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=JTOdG4cEisrKJIFBOEOs+LVhI5bgMOg3F7FzdTvel+c=;
	b=2cydFJwv0eZU84u4hRZs0vbokyTfRZiaR5g9YxgFB9xWCjteZnbhbKTzGeR6xukedq0I
	 JS9clljEB99ANrVKsKNT6KftOiwndO7j9ibRBJuf81ceOtu2WPYcbNB3DMMrlLw6b5xQG
	 q+2r0VzBNVrfPvRyHAmY7FCYgQIq+OVkFyfO+kAjBEaC4HcJFXG/cXzFL3ZqreBqZb6hT
	 EHtZjrSrPJ/RHqXBv4+70SNDIfxpCIRc8gcL8XNI1UCZs+PBarZpWHic/R0IpfRukILMy
	 /u6qG/PMit/7vSx8ROh8ez/BZ2j80a8W5WQHAxKJvn+gY+DUfOEU+s3vSMG0xd64tDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=c8h3oHut;
	arc=none smtp.remote-ip=113.46.200.217
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86FD0606A69F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:55:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86FD0606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=c8h3oHut
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=JTOdG4cEisrKJIFBOEOs+LVhI5bgMOg3F7FzdTvel+c=;
	b=c8h3oHutMUMtHNTt/ygKuM3UKwCU563QbcPS7Y6G18e+/y0BclfRE8keBO32cRXW/gSXqit5m
	IyMDwjE6bQvaUKyR16dUP8bbdlgHbgDgKrVjFvplspSdXZr5blBPX5WfBy1YjCQTgNPdOSlPNOi
	3Swa5CHQLXjvhP6VuCsoHMU=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jp0Vf6PRdzcZyB;
	Mon, 14 Dec 2026 20:54:02 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id AC29840577;
	Mon, 14 Dec 2026 20:55:43 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 20:55:42 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <james.morse@arm.com>, <ben.horgan@arm.com>, <reinette.chatre@intel.com>,
	<fenghuay@nvidia.com>, <tony.luck@intel.com>, <Dave.Martin@arm.com>,
	<babu.moger@amd.com>, <fustini@kernel.org>, <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH v11 7/9] arm_mpam: Use the request PARTIDs beyond the internal range
Date: Mon, 14 Dec 2026 20:55:46 +0800
Message-ID: <20261214125548.532139-9-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214125548.532139-1-ruanjinjie@huawei.com>
References: <20261214125548.532139-1-ruanjinjie@huawei.com>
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
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)

A class that implements PARTID narrowing maps several request PARTIDs
onto one internal PARTID. The internal PARTIDs hold its controls; the
request PARTIDs can each be a monitoring group.

The extra request PARTIDs are only used when no class would lose a
non-aliasing control, and when the request PARTID range is larger than
the internal one.

Every class limits the number of control groups resctrl advertises,
including the classes resctrl does not use: an unknown class can gain
a resctrl schema later, and its internal PARTID range would then
constrain the control groups retroactively.

Without resctrl managing the mapping, the 1:1 fallback would program a
request PARTID beyond the internal range with an out-of-range internal
PARTID. Wrap it onto the internal range, like the mapping resctrl
programs.

Cc: James Morse <james.morse@arm.com>
Cc: Ben Horgan <ben.horgan@arm.com>
Cc: Reinette Chatre <reinette.chatre@intel.com>
Cc: Fenghua Yu <fenghuay@nvidia.com>
Suggested-by: James Morse <james.morse@arm.com>
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
v10 -> v11:
- Check resctrl_num_closid (and that it is even with the extra request
  PARTIDs) when enabling CDP.
- Decode the CLOSID from the request PARTID for CDP: a control group
  owns the (data, code) pair, and the upper half of the index range is
  never allocated.
- Inspect the RIS, not the class, for non-aliasing controls.
- Require the system-wide request PARTID range to be larger than the
  internal one.
- Disable the expansion when no monitor is usable.
- Clear the PARTID map on every setup error path.
- Program the request PARTIDs beyond the control groups when the
  expansion is blocked.
- Drop a dead num_closid check.
---
 drivers/resctrl/mpam_devices.c  |  60 +++++++++-
 drivers/resctrl/mpam_internal.h |   2 +
 drivers/resctrl/mpam_resctrl.c  | 190 ++++++++++++++++++++++++++++++--
 3 files changed, 242 insertions(+), 10 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 59729974a2f2..0b47d3e0d475 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -161,6 +161,18 @@ static DEFINE_SPINLOCK(partid_max_lock);
 static u32 mpam_num_closid;
 static u32 mpam_num_partid;
 
+void mpam_partid_map_init(u32 num_partid, u32 num_closid)
+{
+	mpam_num_partid = num_partid;
+	mpam_num_closid = num_closid;
+}
+
+void mpam_partid_map_exit(void)
+{
+	mpam_num_partid = 0;
+	mpam_num_closid = 0;
+}
+
 /*
  * Map a request PARTID onto its owning control group using modulo
  * interleaving, which keeps the request PARTIDs below the control group
@@ -1157,6 +1169,9 @@ static int mpam_ris_hw_probe(struct mpam_msc_ris *ris)
 	 *
 	 * A RIS that implements PARTID narrowing has one configuration per
 	 * internal PARTID, and several request PARTIDs share it.
+	 * Keep msc->partid_max at the full request PARTID range. The resctrl
+	 * glue code will broadcast a control group's configuration to every
+	 * request PARTID that maps onto that group's internal PARTID.
 	 */
 	props->partid_max = FIELD_GET(MPAMF_IDR_PARTID_MAX, ris->idr);
 	props->intpartid_max = props->partid_max;
@@ -1173,7 +1188,6 @@ static int mpam_ris_hw_probe(struct mpam_msc_ris *ris)
 
 		mpam_set_feature(mpam_feat_partid_nrw, props);
 		props->intpartid_max = min(props->intpartid_max, intpartid_max);
-		msc->partid_max = min(msc->partid_max, intpartid_max);
 	}
 
 	return 0;
@@ -1881,6 +1895,15 @@ static int mpam_reprogram_ris_partid(struct mpam_msc_ris *ris, u16 partid,
 		/* Update the intpartid mapping */
 		u16 intpartid = mpam_partid_to_intpartid(partid);
 
+		/*
+		 * The request PARTID may be unmapped: without resctrl's map
+		 * it is 1:1, and the PARTIDs past the grouped range map onto
+		 * themselves. Clamp onto the RIS's internal PARTID range so
+		 * the hardware does not reject it.
+		 */
+		if (intpartid > rprops->intpartid_max)
+			intpartid %= (u32)rprops->intpartid_max + 1;
+
 		ret = mpam_write_partsel_reg(msc, INTPARTID,
 					     MPAMCFG_INTPARTID_INTERNAL | intpartid);
 		if (ret)
@@ -2219,6 +2242,27 @@ static u32 mpam_num_cfg(void)
 	return mpam_num_closid ? : mpam_partid_max + 1;
 }
 
+struct mpam_reset_range_arg {
+	struct mpam_msc_ris *ris;
+	u32 first;
+	u32 last;
+};
+
+static int __reset_partid_range(void *arg)
+{
+	struct mpam_reset_range_arg *r = arg;
+	struct mpam_config reset_cfg = {};
+	int ret;
+
+	for (u32 partid = r->first; partid <= r->last; partid++) {
+		ret = mpam_reprogram_ris_partid(r->ris, partid, &reset_cfg);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
 static void mpam_reprogram_msc(struct mpam_msc *msc)
 {
 	bool reset;
@@ -2252,6 +2296,20 @@ static void mpam_reprogram_msc(struct mpam_msc *msc)
 			arg.partid = partid;
 			mpam_touch_msc(msc, __write_config, &arg);
 		}
+
+		/*
+		 * Request PARTIDs past resctrl's range still exist in
+		 * the hardware and may hold stale controls: reset them.
+		 */
+		if (mpam_num_closid) {
+			struct mpam_reset_range_arg range = {
+				.ris = ris,
+				.first = mpam_num_partid,
+				.last = mpam_partid_max,
+			};
+
+			mpam_touch_msc(msc, __reset_partid_range, &range);
+		}
 		ris->in_reset_state = reset;
 
 		if (mpam_has_feature(mpam_feat_msmon_mbwu, &ris->props))
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 40742634ac42..1bbc5b3e7091 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -544,6 +544,8 @@ extern u16 mpam_partid_max;
 extern u8 mpam_pmg_max;
 
 u16 mpam_partid_to_intpartid(u16 partid);
+void mpam_partid_map_init(u32 num_partid, u32 num_closid);
+void mpam_partid_map_exit(void);
 
 /* Scheduled work callback to enable mpam once all MSC have been probed */
 void mpam_enable(struct work_struct *work);
diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 5337f44f038d..14cbf4140462 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -62,6 +62,9 @@ static DEFINE_MUTEX(domain_list_lock);
  */
 static bool cdp_enabled;
 
+static u32 resctrl_num_closid = 1;
+static u32 resctrl_num_partid = 1;
+
 /* If resctrl is leveraging extra request PARTIDs for monitoring. */
 static bool resctrl_using_extra_partids;
 
@@ -210,8 +213,24 @@ int resctrl_arch_set_cdp_enabled(enum resctrl_res_level rid, bool enable)
 		return -EOPNOTSUPP;
 	}
 
-	if (enable)
+	if (enable) {
+		/* CDP needs a (data, code) pair of PARTIDs per control group. */
+		if (resctrl_num_closid < 2) {
+			pr_warn("CDP not supported: not enough PARTIDs\n");
+			return -EINVAL;
+		}
+
+		/*
+		 * With PARTID narrowing the request PARTIDs are paired as
+		 * well, so the internal PARTID count must be even.
+		 */
+		if (resctrl_using_extra_partids && resctrl_num_closid % 2) {
+			pr_warn("CDP not supported: odd number of internal PARTIDs\n");
+			return -EINVAL;
+		}
+
 		pr_warn("CDP is an expert feature and may cause MPAM to malfunction.\n");
+	}
 
 	/*
 	 * resctrl_arch_set_cdp_enabled() is only called with enable set to
@@ -242,9 +261,6 @@ int resctrl_arch_set_cdp_enabled(enum resctrl_res_level rid, bool enable)
 		mpam_resctrl_controls[RDT_RESOURCE_MBA].resctrl_res.alloc_capable = true;
 
 	if (enable) {
-		if (mpam_partid_max < 1)
-			return -EINVAL;
-
 		partid_d = resctrl_get_config_index(RESCTRL_RESERVED_CLOSID, CDP_DATA);
 		partid_i = resctrl_get_config_index(RESCTRL_RESERVED_CLOSID, CDP_CODE);
 	}
@@ -274,12 +290,12 @@ static bool mpam_resctrl_hide_cdp(enum resctrl_res_level rid)
  */
 u32 resctrl_arch_get_num_closid(struct rdt_resource *ignored)
 {
-	return mpam_partid_max + 1;
+	return resctrl_num_closid;
 }
 
 u32 resctrl_arch_system_num_rmid_idx(void)
 {
-	return (mpam_pmg_max + 1) * (mpam_partid_max + 1);
+	return (mpam_pmg_max + 1) * resctrl_num_partid;
 }
 
 /* The flat RMID's monitoring group: (mpam_pmg_max + 1) RMIDs per group. */
@@ -304,8 +320,36 @@ u32 resctrl_arch_rmid_idx_encode(u32 closid, u32 rmid)
 
 void resctrl_arch_rmid_idx_decode(u32 idx, u32 *closid, u32 *rmid)
 {
-	*closid = idx / (mpam_pmg_max + 1);
-	*rmid = idx % (mpam_pmg_max + 1);
+	u32 grp, num_mon_groups, closid_mod;
+
+	if (!resctrl_using_extra_partids) {
+		*closid = idx / (mpam_pmg_max + 1);
+		*rmid = idx % (mpam_pmg_max + 1);
+		return;
+	}
+
+	grp = resctrl_rmid_to_grp(idx);
+	*rmid = idx;
+
+	if (!cdp_enabled) {
+		*closid = mpam_partid_to_intpartid(grp);
+		return;
+	}
+
+	/*
+	 * With CDP a control group owns a (data, code) pair of request
+	 * PARTIDs, so only the lower half of the monitoring groups can
+	 * form a pair.
+	 */
+	num_mon_groups = resctrl_num_partid / 2;
+	closid_mod = resctrl_num_closid / 2;
+
+	if (grp < num_mon_groups) {
+		*closid = grp % closid_mod;
+	} else {
+		/* Never matches a target CLOSID. */
+		*closid = resctrl_num_closid - 1;
+	}
 }
 
 void resctrl_arch_sched_in(struct task_struct *tsk)
@@ -1907,6 +1951,112 @@ void mpam_resctrl_offline_cpu(unsigned int cpu)
 	}
 }
 
+/*
+ * Inspect the RIS, not the class: aliasing RIS of the same vMSC have their
+ * features merged with a bitwise-or, so the class can advertise narrowing and
+ * a non-aliasing control at the same time even though no single RIS has both.
+ *
+ * Report through @blocked whenever a RIS would lose a control: the caller
+ * uses it to refuse the extra request PARTIDs, even if some other RIS could
+ * otherwise expand them.
+ *
+ * Return whether any RIS narrows its own request range below its internal
+ * one. A class can advertise narrowing while another requestor limits the
+ * system-wide partid_max, so the extra PARTIDs are only usable when a RIS's
+ * own request range is the larger one.
+ */
+static bool mpam_vmsc_can_expand_partids(struct mpam_class *class,
+					 struct mpam_vmsc *vmsc,
+					 bool *blocked)
+{
+	struct mpam_msc_ris *ris;
+	bool can_expand = false;
+
+	list_for_each_entry_srcu(ris, &vmsc->ris, vmsc_list,
+				 srcu_read_lock_held(&mpam_srcu)) {
+		struct mpam_props *rprops = &ris->props;
+		bool nrw = mpam_has_feature(mpam_feat_partid_nrw, rprops);
+
+		if (!nrw && mpam_props_has_non_aliasing_controls(rprops)) {
+			pr_debug("class %u has non-aliasing controls without narrowing\n",
+				 class->level);
+			*blocked = true;
+		}
+
+		can_expand |= nrw && rprops->intpartid_max < rprops->partid_max;
+	}
+
+	return can_expand;
+}
+
+static bool mpam_class_can_expand_partids(struct mpam_class *class,
+					  bool *blocked)
+{
+	struct mpam_component *comp;
+	struct mpam_vmsc *vmsc;
+	bool can_expand = false;
+
+	list_for_each_entry_srcu(comp, &class->components, class_list,
+				 srcu_read_lock_held(&mpam_srcu)) {
+		list_for_each_entry_srcu(vmsc, &comp->vmsc, comp_list,
+					 srcu_read_lock_held(&mpam_srcu))
+			can_expand |= mpam_vmsc_can_expand_partids(class, vmsc,
+								   blocked);
+	}
+
+	return can_expand;
+}
+
+/*
+ * Decide how the PARTID space is presented to resctrl, once the classes are
+ * known and before resctrl_init() advertises any limits. Every class is
+ * considered, including unused ones: an unknown class may gain a resctrl
+ * schema later, which the grouping would prevent.
+ *
+ * The extra request PARTIDs are borrowed for monitoring groups only when
+ * both hold:
+ *
+ *  - No RIS would lose a control. A control group's configuration is
+ *    written to every request PARTID it owns, and a non-aliasing control
+ *    does not tolerate that. mpam_class_can_expand_partids() walks the
+ *    RIS and reports such a case through @blocked.
+ *
+ *  - The request PARTID range is larger than the internal one. Merging
+ *    request PARTIDs onto fewer internal ones is the only reason the extra
+ *    PARTIDs exist; a RIS that narrows makes them usable, but another
+ *    requestor may still cap the system-wide partid_max.
+ */
+static void mpam_resctrl_configure_partids(void)
+{
+	u32 num_closid = (u32)mpam_partid_max + 1;
+	bool can_expand = false, blocked = false;
+	struct mpam_class *class;
+
+	guard(srcu)(&mpam_srcu);
+	list_for_each_entry_srcu(class, &mpam_classes, classes_list,
+				 srcu_read_lock_held(&mpam_srcu)) {
+		num_closid = min(num_closid, (u32)class->props.intpartid_max + 1);
+		can_expand |= mpam_class_can_expand_partids(class, &blocked);
+	}
+
+	resctrl_num_closid = num_closid;
+
+	/* The extra PARTIDs help only if the request range is the larger one. */
+	if (can_expand && !blocked && num_closid < (u32)mpam_partid_max + 1) {
+		resctrl_using_extra_partids = true;
+		resctrl_num_partid = (u32)mpam_partid_max + 1;
+	} else {
+		resctrl_using_extra_partids = false;
+		resctrl_num_partid = num_closid;
+	}
+
+	mpam_partid_map_init(resctrl_num_partid, resctrl_num_closid);
+
+	pr_debug("PARTIDs: monitor=%u closid=%u extra=%u\n",
+		 resctrl_num_partid, resctrl_num_closid,
+		 resctrl_using_extra_partids);
+}
+
 int mpam_resctrl_setup(void)
 {
 	int err = 0;
@@ -1928,6 +2078,8 @@ int mpam_resctrl_setup(void)
 	mpam_resctrl_pick_caches();
 	mpam_resctrl_pick_mba();
 
+	mpam_resctrl_configure_partids();
+
 	/* Initialise the resctrl structures from the classes */
 	for_each_mpam_resctrl_control(res, rid) {
 		if (!res->class)
@@ -1954,17 +2106,32 @@ int mpam_resctrl_setup(void)
 		}
 	}
 
+	/*
+	 * The extra request PARTIDs only exist to provide monitoring groups.
+	 * Without a usable monitor there is nothing to gain, and deriving the
+	 * task's PARTID from an RMID that was never allocated would put every
+	 * control group on the same PARTID.
+	 */
+	if (resctrl_using_extra_partids && !resctrl_arch_mon_capable()) {
+		resctrl_using_extra_partids = false;
+		resctrl_num_partid = resctrl_num_closid;
+		mpam_partid_map_init(resctrl_num_partid, resctrl_num_closid);
+	}
+
 	cpus_read_unlock();
 
 	if (!resctrl_arch_alloc_capable() && !resctrl_arch_mon_capable()) {
 		pr_debug("No alloc(%u) or monitor(%u) found - resctrl not supported\n",
 			 resctrl_arch_alloc_capable(), resctrl_arch_mon_capable());
+		mpam_partid_map_exit();
 		return -EOPNOTSUPP;
 	}
 
 	err = resctrl_init();
-	if (err)
+	if (err) {
+		mpam_partid_map_exit();
 		return err;
+	}
 
 	WRITE_ONCE(resctrl_enabled, true);
 
@@ -1972,6 +2139,8 @@ int mpam_resctrl_setup(void)
 
 internal_error:
 	cpus_read_unlock();
+	/* mpam_disable() resets the RIS with the 1:1 mapping. */
+	mpam_partid_map_exit();
 	pr_debug("Internal error %d - resctrl not supported\n", err);
 	return err;
 }
@@ -1983,6 +2152,9 @@ void mpam_resctrl_exit(void)
 
 	WRITE_ONCE(resctrl_enabled, false);
 	resctrl_exit();
+
+	/* resctrl is gone: forget how the PARTIDs were grouped. */
+	mpam_partid_map_exit();
 }
 
 static void mpam_resctrl_teardown_mon(struct mpam_resctrl_mon *mon, struct mpam_class *class)
-- 
2.34.1

