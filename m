Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252947;
	b=SF9C2D2Llp0DrRfrJxcXwQqO9noDEzADSjz715pi7nWzwUWFpde1kUxYcvi2yZBJ8jyY
	 R/UnMJCjf/6Bdm9gFUi4Dq9OWgTd3Rx/I5bMQNTNljBZ0HE152voqrLSyCsV07SayzyId
	 OJGiXHv4WdUKlUqKXZzcvzY4dUTKRI+3hNoVaQvJGI4FUXv/Pwk5ZVHPD5b/JVv1Yx/J0
	 y3buKn17weVCEE1pEDZHEUcjWcr1jjrxcLgKyP9blL+dOD8GLIImFZYRrIAUWGXOUQPtf
	 QdXCF/74uVgRtqwXD0IWPCgQi2Kt4XKvdw1ui89tKwnBeI3OysuH6tEwkxXPcW5TMZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252947;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=Lc7GBQRB8oXuFKRWwayzPdqrCW6yZd9FyasWqFErXH0=;
	b=HhkFVfbuUgVpkQUehCl2Ksc0IKyNd9x7qiOq5l9CPy3F47HBIme1SAE6W3gh3xQs0sdO
	 4zOskxhe7qqtRHLS+aj8LyI9niDfiScCiI1o3Qg4lGR5t1VQ2OcqWmzj3VSfyYhLyUJcF
	 qxecVe128/lxAX6Jc7kkBMC5/BA2aAG7Uz1qFsKqTceGhVsBG3A5khw0KrSQxCDkxb5ud
	 F9GEMc41at9vAgrFTWlpXjrzpPyiNtJCKPz+cQUMCg+SdJu8jp/bMIXL6SmRvKArM2IOf
	 aaN/Apn+AGmX938jilIXWEBjPRTm0xVAOFLnug/EXz31aFApNLX60MNtM2kUdLK1x3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=cXvic5DO;
	arc=none smtp.remote-ip=113.46.200.225
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E84E606A692
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:55:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E84E606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=cXvic5DO
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=Lc7GBQRB8oXuFKRWwayzPdqrCW6yZd9FyasWqFErXH0=;
	b=cXvic5DORQJkbdRk4AbC5E9R72O73FoHs4+TR2jUDpbO2MaK0XAEvWBNGGSl95QVUZQi22pwa
	eR9o29ZO2A2gAB5nLs/dNGi7hahT8oO2MukEvzLxMjRGjluUMkg8JQjTahV8VkXdQhbVeOxxd0v
	QElXrvmcPZXs2XWg3fS4+Jk=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jp0Vs0hM9z1K9Cm;
	Mon, 14 Dec 2026 20:54:13 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 4559C40586;
	Mon, 14 Dec 2026 20:55:44 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 20:55:43 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <james.morse@arm.com>, <ben.horgan@arm.com>, <reinette.chatre@intel.com>,
	<fenghuay@nvidia.com>, <tony.luck@intel.com>, <Dave.Martin@arm.com>,
	<babu.moger@amd.com>, <fustini@kernel.org>, <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH v11 8/9] arm_mpam: Derive the PARTID mapping from setup-time constants
Date: Mon, 14 Dec 2026 20:55:47 +0800
Message-ID: <20261214125548.532139-10-ruanjinjie@huawei.com>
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

resctrl_arch_rmid_idx_decode() and resctrl_partid_in_closid() test CDP
and the extra request PARTIDs directly, so the mapping is scattered
over the monitoring and task paths. CDP changes what a CLOSID means,
which shouldn't be part of the RMID index logic.

Calculate the translation when the PARTID split is chosen and whenever
CDP changes: the number of allocatable monitoring groups, how a group
wraps onto a control group, and how many internal PARTIDs a control
group owns. The hot paths then reduce a group or request PARTID with
the same arithmetic:

	CLOSID = (request PARTID % resctrl_num_closid) / partids_per_closid
	CLOSID = monitoring group % closid_mod

The constants live in one struct with a single writer, which also
hands the grouping to mpam_devices.c, so the driver's map and the
decode arithmetic cannot drift apart. Dropping the grouping resets the
translation to its identity defaults. The RMID entries are re-decoded
by setup_rmid_lru_list() once the mount options are known, so they
follow the same arithmetic as the hot paths.

Suggested-by: James Morse <james.morse@arm.com>
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 drivers/resctrl/mpam_resctrl.c | 109 ++++++++++++++++++++++++---------
 1 file changed, 81 insertions(+), 28 deletions(-)

diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 14cbf4140462..341d3a0c4adf 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -68,6 +68,69 @@ static u32 resctrl_num_partid = 1;
 /* If resctrl is leveraging extra request PARTIDs for monitoring. */
 static bool resctrl_using_extra_partids;
 
+/*
+ * Maps the flat monitoring index and a request PARTID onto a CLOSID, so the
+ * hot paths only do arithmetic:
+ *
+ *	CLOSID = (request PARTID % resctrl_num_closid) / partids_per_closid
+ *	CLOSID = monitoring group % closid_mod
+ *
+ * The RMIDs stay dependent on the CLOSID allocator: the flat index decodes
+ * to exactly one control group and the allocator only hands a group the
+ * RMIDs that map to it, so CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID stays set.
+ *
+ * resctrl_update_partid_translation() is the only writer. It runs at setup
+ * and when CDP changes, both under rdtgroup_mutex, which the readers also
+ * hold, so no lock is needed here. A reader added without that mutex must
+ * use READ_ONCE().
+ */
+struct resctrl_partid_translation {
+	u32 partids_per_closid;	/* 2 with CDP, 1 otherwise */
+	u32 num_mon_groups;
+	u32 closid_mod;
+};
+
+static struct resctrl_partid_translation partid_translation = {
+	.partids_per_closid = 1,
+	.num_mon_groups = 1,
+	.closid_mod = 1,
+};
+
+/* Hand the grouping to mpam_devices.c, which programs it into the MSCs. */
+static void resctrl_update_partid_translation(void)
+{
+	struct resctrl_partid_translation *t = &partid_translation;
+	u32 num_partid = (u32)mpam_partid_max + 1;
+
+	t->partids_per_closid = cdp_enabled ? 2 : 1;
+
+	if (resctrl_using_extra_partids) {
+		/*
+		 * A monitoring group is one request PARTID, or a (data, code)
+		 * pair of them with CDP. Leave room for every request PARTID
+		 * of a group, and wrap the group onto the control group that
+		 * owns its internal PARTID.
+		 */
+		t->num_mon_groups = num_partid / t->partids_per_closid;
+		t->closid_mod = resctrl_num_closid / t->partids_per_closid;
+	} else {
+		t->num_mon_groups = resctrl_num_closid;
+		t->closid_mod = resctrl_num_closid;
+	}
+
+	mpam_partid_map_init(resctrl_num_partid, resctrl_num_closid);
+}
+
+/* resctrl is gone: the driver falls back to the 1:1 mapping. */
+static void resctrl_forget_partid_translation(void)
+{
+	mpam_partid_map_exit();
+	resctrl_using_extra_partids = false;
+	partid_translation.partids_per_closid = 1;
+	partid_translation.num_mon_groups = 1;
+	partid_translation.closid_mod = 1;
+}
+
 /*
  * We use cacheinfo to discover the size of the caches and their id. cacheinfo
  * populates this from a device_initcall(). mpam_resctrl_setup() must wait.
@@ -244,6 +307,9 @@ int resctrl_arch_set_cdp_enabled(enum resctrl_res_level rid, bool enable)
 	else
 		l3->mon.num_rmid = resctrl_arch_system_num_rmid_idx();
 
+	/* CDP changes what a CLOSID means. */
+	resctrl_update_partid_translation();
+
 	/* The mbw_max feature can't hide cdp as it's a per-partid maximum. */
 	if (cdp_enabled && !mpam_resctrl_controls[RDT_RESOURCE_MBA].cdp_enabled)
 		mpam_resctrl_controls[RDT_RESOURCE_MBA].resctrl_res.alloc_capable = false;
@@ -320,7 +386,7 @@ u32 resctrl_arch_rmid_idx_encode(u32 closid, u32 rmid)
 
 void resctrl_arch_rmid_idx_decode(u32 idx, u32 *closid, u32 *rmid)
 {
-	u32 grp, num_mon_groups, closid_mod;
+	u32 grp;
 
 	if (!resctrl_using_extra_partids) {
 		*closid = idx / (mpam_pmg_max + 1);
@@ -331,21 +397,13 @@ void resctrl_arch_rmid_idx_decode(u32 idx, u32 *closid, u32 *rmid)
 	grp = resctrl_rmid_to_grp(idx);
 	*rmid = idx;
 
-	if (!cdp_enabled) {
-		*closid = mpam_partid_to_intpartid(grp);
-		return;
-	}
-
 	/*
 	 * With CDP a control group owns a (data, code) pair of request
 	 * PARTIDs, so only the lower half of the monitoring groups can
 	 * form a pair.
 	 */
-	num_mon_groups = resctrl_num_partid / 2;
-	closid_mod = resctrl_num_closid / 2;
-
-	if (grp < num_mon_groups) {
-		*closid = grp % closid_mod;
+	if (grp < partid_translation.num_mon_groups) {
+		*closid = grp % partid_translation.closid_mod;
 	} else {
 		/* Never matches a target CLOSID. */
 		*closid = resctrl_num_closid - 1;
@@ -427,18 +485,14 @@ void resctrl_arch_set_closid_rmid(struct task_struct *tsk, u32 closid, u32 rmid)
 
 static bool resctrl_partid_in_closid(u16 partid, u32 closid)
 {
+	u32 grp = partid % resctrl_num_closid;
+
 	/*
-	 * Translate the request PARTID to its internal PARTID first, then
-	 * halve it for CDP. Doing it the other way round wraps the upper
-	 * odd internal PARTIDs and maps them to the wrong control group.
+	 * A control group owns the request PARTIDs whose internal PARTID
+	 * is either half of the group's (data, code) pair, reduced with
+	 * the same setup-time arithmetic as the RMID decoding.
 	 */
-	if (resctrl_using_extra_partids)
-		partid = mpam_partid_to_intpartid(partid);
-
-	if (cdp_enabled)
-		partid >>= 1;
-
-	return partid == closid;
+	return grp / partid_translation.partids_per_closid == closid;
 }
 
 bool resctrl_arch_match_closid(struct task_struct *tsk, u32 closid)
@@ -2050,7 +2104,7 @@ static void mpam_resctrl_configure_partids(void)
 		resctrl_num_partid = num_closid;
 	}
 
-	mpam_partid_map_init(resctrl_num_partid, resctrl_num_closid);
+	resctrl_update_partid_translation();
 
 	pr_debug("PARTIDs: monitor=%u closid=%u extra=%u\n",
 		 resctrl_num_partid, resctrl_num_closid,
@@ -2115,7 +2169,7 @@ int mpam_resctrl_setup(void)
 	if (resctrl_using_extra_partids && !resctrl_arch_mon_capable()) {
 		resctrl_using_extra_partids = false;
 		resctrl_num_partid = resctrl_num_closid;
-		mpam_partid_map_init(resctrl_num_partid, resctrl_num_closid);
+		resctrl_update_partid_translation();
 	}
 
 	cpus_read_unlock();
@@ -2123,13 +2177,13 @@ int mpam_resctrl_setup(void)
 	if (!resctrl_arch_alloc_capable() && !resctrl_arch_mon_capable()) {
 		pr_debug("No alloc(%u) or monitor(%u) found - resctrl not supported\n",
 			 resctrl_arch_alloc_capable(), resctrl_arch_mon_capable());
-		mpam_partid_map_exit();
+		resctrl_forget_partid_translation();
 		return -EOPNOTSUPP;
 	}
 
 	err = resctrl_init();
 	if (err) {
-		mpam_partid_map_exit();
+		resctrl_forget_partid_translation();
 		return err;
 	}
 
@@ -2140,7 +2194,7 @@ int mpam_resctrl_setup(void)
 internal_error:
 	cpus_read_unlock();
 	/* mpam_disable() resets the RIS with the 1:1 mapping. */
-	mpam_partid_map_exit();
+	resctrl_forget_partid_translation();
 	pr_debug("Internal error %d - resctrl not supported\n", err);
 	return err;
 }
@@ -2153,8 +2207,7 @@ void mpam_resctrl_exit(void)
 	WRITE_ONCE(resctrl_enabled, false);
 	resctrl_exit();
 
-	/* resctrl is gone: forget how the PARTIDs were grouped. */
-	mpam_partid_map_exit();
+	resctrl_forget_partid_translation();
 }
 
 static void mpam_resctrl_teardown_mon(struct mpam_resctrl_mon *mon, struct mpam_class *class)
-- 
2.34.1

