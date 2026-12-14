Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252946;
	b=EVO6w/CVFSCga357s9Us92xZ72XvFbqm/QSSMCSRh6imqKCk9IlskUA0Fb8azAzsCLqs
	 m6yD1qsyXEnSjmizg7zO0wlp/CG6oHrmTbc0CUH+sz+TqJIYQ8yT2PTY4NNPpLvoORsZ6
	 guoR8IapKwM0KHo8Wobg6wQeH2DSr7Yfj0R2VYDUJBxUNlR8CRmcK6wJaZ0b/Cfzh/4C0
	 xERi4gXNDH6fHUfAeyD2Ot3NDSuUymrstuMCsz2SLKgEu0DELcVVpVzqeSeFqFxPSfAYh
	 UD2PIuSy2xCmYk2k1y+1L+s8+4ckM6kmg1J3mqowWC0AK1RIbKRemAm55Jjyy+5Dl+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252946;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=TP7S/FGj8Og60Rm/W+LY4sk7Qs5zd7MW9BqX5TASuZs=;
	b=E0iZsjBLJ7rAgfs4xyJs037/I0Q//HzSo9noyFih8ZpCRs9dhw48rNHx2UrW2FyyovXh
	 hm62Cs/tFaA0/aVmlN4HbIe+l9ILcHX2v06rcz5QtXY8M8RZ1zethaYWQHky8iMVqXplH
	 fdAtT7oPRgZyjuF1ULoMu5hxwSnCqdhTJewqcY3hpftz7HZ22rxoi0qL4VODC4UmmoY4d
	 Uc/b4v0hWr1d4QTGuxv8+/xuaaOY6WS03wOPIocBFEK4FgNXzZ1hZO6CZLnHkoJXz+tV5
	 oRn/oNgX9Zanv/ZUUFb5YlY9Hl7oaBBcdlIK7uxqrueUGfvjGGK78Uq7wvZPCpAt7Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=YuE8WB9O;
	arc=none smtp.remote-ip=113.46.200.217
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AEF3606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:55:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AEF3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=YuE8WB9O
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=TP7S/FGj8Og60Rm/W+LY4sk7Qs5zd7MW9BqX5TASuZs=;
	b=YuE8WB9OZLdZ/LKAcTs64Ak1EyyAeXYTTC+pBDd79Z4CJq7CI1TYDTaeAnJOkFnN3eaetQ2rn
	LJ+gqzv1gLfKJjLyITGwW/ylllH5+qUDN+sfbkRvWWba+3UEByOZHBcuaq1RDs6OKV9yprF/nVm
	tL46TsDBEmJDTGwpRhcXQ7M=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jp0Vd54PJzcZyB;
	Mon, 14 Dec 2026 20:54:01 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 8085140577;
	Mon, 14 Dec 2026 20:55:42 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 14 Dec
 2026 20:55:41 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <james.morse@arm.com>, <ben.horgan@arm.com>, <reinette.chatre@intel.com>,
	<fenghuay@nvidia.com>, <tony.luck@intel.com>, <Dave.Martin@arm.com>,
	<babu.moger@amd.com>, <fustini@kernel.org>, <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH v11 5/9] arm_mpam: resctrl: Map resctrl RMIDs onto the request PARTIDs
Date: Mon, 14 Dec 2026 20:55:44 +0800
Message-ID: <20261214125548.532139-7-ruanjinjie@huawei.com>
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

The current RMID encoding assumes one PARTID per CLOSID, which limits
the number of monitoring groups to the CLOSID count. With the extra
request PARTIDs, make the RMID a flat monitoring index.

When those PARTIDs are active, the task's PARTID and PMG are derived
from the RMID by modulo division; otherwise the legacy 1:1 mapping is
kept. No functional change yet, as resctrl_using_extra_partids is false.

The allocator picks a free RMID for a CLOSID by comparing the index
the free RMID has with the index it would have with the requesting
CLOSID. With the flat monitoring index the encoded values no longer
depend on the CLOSID, so the comparison accepts every free RMID, and
the allocator hands a control group an RMID that belongs to another
control group's request PARTIDs. Compare the CLOSID the free RMID was
decoded with instead: x86, where the RMID is independent of the
CLOSID, keeps taking the first free RMID.

Cc: James Morse <james.morse@arm.com>
Cc: Ben Horgan <ben.horgan@arm.com>
Cc: Reinette Chatre <reinette.chatre@intel.com>
Cc: Fenghua Yu <fenghuay@nvidia.com>
Suggested-by: James Morse <james.morse@arm.com>
Link: https://lore.kernel.org/all/2944b506-a462-42f8-95cf-404241fb27f0@arm.com/
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
v10 -> v11:
- Translate a request PARTID to its internal PARTID before halving it
  for CDP.
- Replace the resctrl_arch_rmid_idx_match() arch hook of v10 and the
  allocator's index comparison with a comparison of the CLOSID the
  free RMID was decoded with.
---
 drivers/resctrl/mpam_resctrl.c | 49 +++++++++++++++++++++++++++++-----
 fs/resctrl/monitor.c           | 14 +++-------
 2 files changed, 47 insertions(+), 16 deletions(-)

diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index d12c105d3c34..5337f44f038d 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -62,6 +62,9 @@ static DEFINE_MUTEX(domain_list_lock);
  */
 static bool cdp_enabled;
 
+/* If resctrl is leveraging extra request PARTIDs for monitoring. */
+static bool resctrl_using_extra_partids;
+
 /*
  * We use cacheinfo to discover the size of the caches and their id. cacheinfo
  * populates this from a device_initcall(). mpam_resctrl_setup() must wait.
@@ -279,8 +282,23 @@ u32 resctrl_arch_system_num_rmid_idx(void)
 	return (mpam_pmg_max + 1) * (mpam_partid_max + 1);
 }
 
+/* The flat RMID's monitoring group: (mpam_pmg_max + 1) RMIDs per group. */
+static u16 resctrl_rmid_to_grp(u32 rmid)
+{
+	return rmid / (mpam_pmg_max + 1);
+}
+
+/* The PMG within that monitoring group. */
+static u8 resctrl_rmid_to_pmg(u32 rmid)
+{
+	return rmid % (mpam_pmg_max + 1);
+}
+
 u32 resctrl_arch_rmid_idx_encode(u32 closid, u32 rmid)
 {
+	if (resctrl_using_extra_partids)
+		return rmid;
+
 	return closid * (mpam_pmg_max + 1) + rmid;
 }
 
@@ -301,21 +319,32 @@ static void resctrl_closid_rmid_to_partid_pmg(u32 closid, u32 rmid,
 					      u32 *partid_d, u32 *partid_i,
 					      u8 *pmg_d, u8 *pmg_i)
 {
+	u16 grp = closid;
+	u8 pmg = rmid;
+
 	WARN_ON_ONCE(closid > U16_MAX);
-	WARN_ON_ONCE(rmid > U8_MAX);
+	WARN_ON_ONCE(!resctrl_using_extra_partids && rmid > U8_MAX);
+
+	/*
+	 * With the extra request PARTIDs the task's PARTID and PMG come from
+	 * the flat RMID, which is the monitoring group's index.
+	 */
+	if (resctrl_using_extra_partids) {
+		grp = resctrl_rmid_to_grp(rmid);
+		pmg = resctrl_rmid_to_pmg(rmid);
+	}
 
 	if (!cdp_enabled) {
-		*partid_d = *partid_i = closid;
-		*pmg_d = *pmg_i = rmid;
+		*partid_d = *partid_i = grp;
 	} else {
 		/*
 		 * When CDP is enabled, resctrl halves the closid range and we
 		 * use odd/even partid for one closid.
 		 */
-		*partid_d = resctrl_get_config_index(closid, CDP_DATA);
-		*partid_i = resctrl_get_config_index(closid, CDP_CODE);
-		*pmg_d = *pmg_i = rmid;
+		*partid_d = resctrl_get_config_index(grp, CDP_DATA);
+		*partid_i = resctrl_get_config_index(grp, CDP_CODE);
 	}
+	*pmg_d = *pmg_i = pmg;
 }
 
 void resctrl_arch_set_cpu_default_closid_rmid(int cpu, u32 closid, u32 rmid)
@@ -354,6 +383,14 @@ void resctrl_arch_set_closid_rmid(struct task_struct *tsk, u32 closid, u32 rmid)
 
 static bool resctrl_partid_in_closid(u16 partid, u32 closid)
 {
+	/*
+	 * Translate the request PARTID to its internal PARTID first, then
+	 * halve it for CDP. Doing it the other way round wraps the upper
+	 * odd internal PARTIDs and maps them to the wrong control group.
+	 */
+	if (resctrl_using_extra_partids)
+		partid = mpam_partid_to_intpartid(partid);
+
 	if (cdp_enabled)
 		partid >>= 1;
 
diff --git a/fs/resctrl/monitor.c b/fs/resctrl/monitor.c
index b9336464cc53..e0e57b50622a 100644
--- a/fs/resctrl/monitor.c
+++ b/fs/resctrl/monitor.c
@@ -205,23 +205,17 @@ bool has_busy_rmid(struct rdt_l3_mon_domain *d)
 static struct rmid_entry *resctrl_find_free_rmid(u32 closid)
 {
 	struct rmid_entry *itr;
-	u32 itr_idx, cmp_idx;
 
 	if (list_empty(&rmid_free_lru))
 		return rmid_limbo_count ? ERR_PTR(-EBUSY) : ERR_PTR(-ENOSPC);
 
 	list_for_each_entry(itr, &rmid_free_lru, list) {
 		/*
-		 * Get the index of this free RMID, and the index it would need
-		 * to be if it were used with this CLOSID.
-		 * If the CLOSID is irrelevant on this architecture, the two
-		 * index values are always the same on every entry and thus the
-		 * very first entry will be returned.
+		 * Any free RMID fits unless the RMID depends on the
+		 * CLOSID: then it must be one decoded with this CLOSID.
 		 */
-		itr_idx = resctrl_arch_rmid_idx_encode(itr->closid, itr->rmid);
-		cmp_idx = resctrl_arch_rmid_idx_encode(closid, itr->rmid);
-
-		if (itr_idx == cmp_idx)
+		if (!IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID) ||
+		    itr->closid == closid)
 			return itr;
 	}
 
-- 
2.34.1

