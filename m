Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252951;
	b=Fd8KcvrZGx4QwgOMCi46x/uaK14j/sYFl2AiAK2T5R3CFEpVu5PpBJsCb14SX75XnsRn
	 mzdnOQS6tSKudyGKbLVuWKytCjcGbc9gUAmLgFQCtL3Cb6qWiUrUOreEAzEmq6XVp89rH
	 TE26pTxRXgIWRKqZ4Yany59dl3cympy5KQIURQ1/vKeogDvpgIht83RxkfH/XvrxiAyof
	 leDeSw2BrREeZOQV30SpyT1qqVQ4sVxzZQFHk7qJ7YidVlCYWBEiZT2KbkpkIYmeU5Yyt
	 eKokEyxLWzj2syWXse0JUQd4qiSZgoYwhDZIS5udndi0U9bQ8cpJilfGoFT6jBsQQdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252951;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=i9s097le7X7o/p7l1897rpsdIffDhBF9pAtnPpoLcvE=;
	b=O41ijv4kMfsHHK9NaY3dY+0gemF8UwCX493U5XWbR91Flk0FBzZLq1oI2MR9mQPvZJai
	 ryztrwl+TaxnrbICN1QZZWAH+Wo5cQ6MTFUbyUT6prIMZ1uVod0hyWWf42DASPj5tO1EQ
	 LHqbC//XYqlU54nasFBJPVuyS7hstR7m3Xe5A81j0NMazFAPoJ7MZwmMj80r/65wIYP+Z
	 abFlueCcJhzkqc/5DeKC2eucFQ8ffv8L+vHeU0PssPn2zYyycV8TGPmombUk7O6c/GXy7
	 Rkd5U58NdRTeqL34WPM/MUt2kJGW3n8w13uuSQ4fTmjt1uJGmsbyBM9mlwyhxnT5zfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=C2UzQDIX;
	arc=none smtp.remote-ip=113.46.200.221
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com [113.46.200.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E97F60A3810
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:55:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E97F60A3810
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=C2UzQDIX
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=i9s097le7X7o/p7l1897rpsdIffDhBF9pAtnPpoLcvE=;
	b=C2UzQDIXIT0jOkPaihZzDqB+nTyodb3NU45oASmJqOaFO1ifa6N5O7rbC4Dfru30aWWxDTjzX
	U/TrcGfXBs+o8VOVbYND8bsffuDOY8zSJVAZi1xdIbtobABYWU4lbjxArYdCKN3ezhAmWphV2Pm
	fK4CjURsLOVHOmGkNR3NMYQ=
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jp0Vn6xDdzRhQQ;
	Mon, 14 Dec 2026 20:54:09 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id EBECC4058B;
	Mon, 14 Dec 2026 20:55:41 +0800 (CST)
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
Subject: [PATCH v11 5/9] arm_mpam: Map resctrl RMIDs onto the request PARTIDs
Date: Mon, 14 Dec 2026 20:55:43 +0800
Message-ID: <20261214125548.532139-6-ruanjinjie@huawei.com>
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
 drivers/resctrl/mpam_resctrl.c | 60 ++++++++++++++++++++++++++++------
 fs/resctrl/monitor.c           | 14 +++-----
 2 files changed, 54 insertions(+), 20 deletions(-)

diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 2860ddd94440..199869016b56 100644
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
@@ -279,8 +282,26 @@ u32 resctrl_arch_system_num_rmid_idx(void)
 	return (mpam_pmg_max + 1) * (mpam_partid_max + 1);
 }
 
+/*
+ * The monitoring group and PMG a flat RMID maps onto. The group's
+ * request PARTID is the group index, or the (data, code) pair of
+ * request PARTIDs 2*grp and 2*grp+1 with CDP.
+ */
+static u16 resctrl_rmid_to_grp(u32 rmid)
+{
+	return rmid / (mpam_pmg_max + 1);
+}
+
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
 
@@ -301,21 +322,32 @@ static void resctrl_closid_rmid_to_partid_pmg(u32 closid, u32 rmid,
 					      u32 *partid_d, u32 *partid_i,
 					      u8 *pmg_d, u8 *pmg_i)
 {
+	u16 grp = closid;
+	u8 pmg = rmid;
+
 	WARN_ON_ONCE(closid > U16_MAX);
-	WARN_ON_ONCE(rmid > U8_MAX);
+	WARN_ON_ONCE(!resctrl_using_extra_partids && rmid > U8_MAX);
 
+	/*
+	 * With the extra request PARTIDs the task's PARTID and PMG come from
+	 * the flat RMID, which is the monitoring group's index.
+	 */
+	if (resctrl_using_extra_partids) {
+		grp = resctrl_rmid_to_grp(rmid);
+		pmg = resctrl_rmid_to_pmg(rmid);
+	}
+
+	/*
+	 * When CDP is enabled, resctrl halves the closid range and we use
+	 * odd/even partid for one closid.
+	 */
 	if (!cdp_enabled) {
-		*partid_d = *partid_i = closid;
-		*pmg_d = *pmg_i = rmid;
+		*partid_d = *partid_i = grp;
 	} else {
-		/*
-		 * When CDP is enabled, resctrl halves the closid range and we
-		 * use odd/even partid for one closid.
-		 */
-		*partid_d = resctrl_get_config_index(closid, CDP_DATA);
-		*partid_i = resctrl_get_config_index(closid, CDP_CODE);
-		*pmg_d = *pmg_i = rmid;
+		*partid_d = resctrl_get_config_index(grp, CDP_DATA);
+		*partid_i = resctrl_get_config_index(grp, CDP_CODE);
 	}
+	*pmg_d = *pmg_i = pmg;
 }
 
 void resctrl_arch_set_cpu_default_closid_rmid(int cpu, u32 closid, u32 rmid)
@@ -354,6 +386,14 @@ void resctrl_arch_set_closid_rmid(struct task_struct *tsk, u32 closid, u32 rmid)
 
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
index 9d796c55ad5a..ce21a923968a 100644
--- a/fs/resctrl/monitor.c
+++ b/fs/resctrl/monitor.c
@@ -236,20 +236,14 @@ bool has_busy_rmid(struct rdt_l3_mon_domain *d)
 static struct rmid_entry *resctrl_find_free_rmid(u32 closid)
 {
 	struct rmid_entry *itr;
-	u32 itr_idx, cmp_idx;
 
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

