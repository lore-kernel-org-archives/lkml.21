Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494914;
	b=f/ka3Vw2VySm4oMNB9Fpd3Flpb+co0rZ1WXJJU86UMG3J+kyT+eSOABYy03qaDOUF9FQ
	 AocoKN2w/AbViz+DYQYErAlkn5civXj9TKdsk6vs3IoYup0I98x2zn0RIgSt0Eqt1VoC3
	 4SibsSllghH1BhElaaUzO15mPdgVk5PA6S6U0tdrHzcCLYKakkBZi99JMhx/iJD2EiKkV
	 K5onayWcVopahY1cMwxm/ivVoJ5XvNy0veLBzzMhY1QVmNfqfmPIPQWFao29pbRKtx06S
	 RCb8oe4NJHMd/N8jhZsbVC+YHDFTWAmKuMRt9z4OF6RgUO9hJJREPfNYeZynuTZ1HGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494914;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=9ClVgIbvHXngy+8X3/Gpy1i4pYBZgQWwOnySMqThBrU=;
	b=UJLz8tHXCeIqF+2d+jgZ/9AK6oLVj3pioSiqA2zbIvJPcVgvRtNY36qJV7zH0KmXEaBo
	 vsOZN+b098t38vDKCaUeezuHBk/VvkR8mT+la+QHWTr9u70FcYN0R4o5AtWapidCDA2H8
	 +7DYwA1rSJKrFDE2KU8iaCN+IFI+AlLd+rSI9Ykqu+nZh2FgftEkB7iJqKKtfQ+V2uPtW
	 ik0FfiTJh6BZ3ewzAeDQqIuzUqEDFNHZlNlxyCIrZ1pWBZD3YpTSbNNKkDq43IJTXVKqU
	 Cbv1XEpg81N3JZCPeSNADLd6BJXWPCw3RHoKAQrJuctsDcVdLREGOah6GCGeHrRNgZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=JrhkOfdP;
	arc=none smtp.remote-ip=113.46.200.223
Received: from canpmsgout08.his.huawei.com (canpmsgout08.his.huawei.com [113.46.200.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13EF960A2604;
	Thu, 17 Dec 2026 08:08:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13EF960A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=JrhkOfdP
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=9ClVgIbvHXngy+8X3/Gpy1i4pYBZgQWwOnySMqThBrU=;
	b=JrhkOfdPR2szXqh3b6/mdTzyAhbpBE7mdpV58HsidZX7ooljIc8CoP3Fu4PKdGPkSCR0J4giN
	Fuk4Fy1/6ncOhE3XSeuNF1M4J3AhTC0bxn2oeG5D1DMG5GVfLBHV8Pd2lIJXUd3cLbQpiZQt1rT
	TuDA2WHkddzZxpYCf4KVOW0=
Received: from mail.maildlp.com (unknown [172.19.162.92])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jqjzn24j1zmV7y;
	Thu, 17 Dec 2026 16:06:45 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 279FE40565;
	Thu, 17 Dec 2026 16:08:25 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 16:08:24 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <tony.luck@intel.com>, <reinette.chatre@intel.com>, <ben.horgan@arm.com>,
	<Dave.Martin@arm.com>, <james.morse@arm.com>, <babu.moger@amd.com>,
	<fustini@kernel.org>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <bp@alien8.de>, <tan.shaopeng@fujitsu.com>,
	<zengheng4@huawei.com>, <jic23@kernel.org>, <tglx@kernel.org>,
	<vikas.shivappa@linux.intel.com>, <will@kernel.org>, <gshan@redhat.com>,
	<x86@kernel.org>, <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH v10 10/10] fs/resctrl: Recreate the dirty RMIDs when the CDP state changes
Date: Thu, 17 Dec 2026 16:08:16 +0800
Message-ID: <20261217080816.1253135-11-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217080816.1253135-1-ruanjinjie@huawei.com>
References: <20261217080816.1253135-1-ruanjinjie@huawei.com>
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
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 kwepemk200008.china.huawei.com (7.202.194.74)

On MPAM an RMID is read through the PARTIDs of its CLOSID: CLOSID c is
PARTID c without CDP, and PARTIDs 2c and 2c+1 with CDP. A mount that
changes the CDP state changes how every RMID is read, but the RMIDs keep
the dirty state they had under the previous CDP state.

With 5 PARTIDs:

  mount                  CDP off, CLOSID c -> PARTID c
  mkdir g1..g4           CLOSIDs 1..4
  umount                 RMIDs enter limbo with CLOSIDs 1..4
  mount -o cdp           CDP on, CLOSID c -> PARTIDs 2c, 2c+1
  limbo handler          reads CLOSID 2 as PARTID 5 > PARTID_MAX 4

  mpam:__mpam_irq_handler: error irq from msc:1 'MSMONCFG_ID_RANGE', partid:5, pmg: 0, ris: 0
  mpam:mpam_disable: MPAM disabled due to hardware error interrupt

The other direction fails silently, and the free RMIDs are affected too.
With CDP the default group's code accesses tag cache lines with PARTID 1.
Mounted again without CDP, a new group given CLOSID 1 and RMID 0 starts
out counting those lines, although that RMID was never in limbo.

When a mount changes the CDP state, put every RMID that can be allocated
in limbo, so that each one is checked as it is now read before it is
reused. Until then, creating a group may fail with -EBUSY. The RMIDs of
a CLOSID that is out of range under the new CDP state can neither be
read nor allocated, and stay free. Compare the CDP state of every
resource, since CDP on any resource changes how every CLOSID is
monitored. Leave the limbo handling unchanged where the RMID does not
depend on the CLOSID, as on x86.

Checking every RMID takes as long as the MPAM implementation needs to
read each counter, which can be slow where a read programs a monitor or
sleeps. The limbo handler holds rdtgroup_mutex for the whole pass, so
resctrl operations wait for the check as well.

Once the architecture enables CDP the CPUs may tag cache lines through
a different CLOSID mapping, so record that the RMIDs are stale as soon
as each enable succeeds. A mount that fails before the RMIDs are checked
leaves them stale for the next one, while a mount whose CDP request the
architecture rejects records nothing. Check the RMIDs from
setup_rmid_lru_list(), after the mount has applied the CDP state and set
up the CLOSIDs, comparing the CDP state the architecture reports with
the state the RMIDs were last checked under. The limbo handler starts
when the mount finishes, on every domain that has an RMID in limbo. On
the first mount, rebuild only if a failed mount left the recorded state
stale and this mount does not use CDP. Otherwise record the state: no
allocatable RMID has been handed out, and for a mount that uses CDP no
CDP mapping has been active before it.

Fixes: 6789fb99282c ("arm_mpam: resctrl: Add CDP emulation")
Suggested-by: Ben Horgan <ben.horgan@arm.com>
Suggested-by: Reinette Chatre <reinette.chatre@intel.com>
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
v10:
- Record that the RMIDs are stale right after each successful CDP
  enable, and even before the RMID LRU list is set up, so that a mount
  that enables CDP and then fails does not lose the record (Reinette).
- On the first mount, rebuild only if the recorded state is stale and the
  mount does not use CDP, so that a first mount with -o cdp does not walk
  every free RMID through limbo (sashiko).
- Check the RMIDs from setup_rmid_lru_list() instead of
  cqm_resume_limbo_handler(), so the RMID management stays with the
  function that sets the RMIDs up (Reinette).
- Check r->mon_capable instead of using the occupancy event as the
  proxy, and merge the two comments above the release loop and the
  WARN_ON_ONCE() (Reinette).
- Make cqm_request_cdp_rebuild() and cqm_rebuild_rmids() stand on their
  own: check the CDP state in cqm_request_cdp_rebuild() itself with a
  new limbo_cdp_enabled_any() helper, and describe the parameter of
  cqm_rebuild_rmids() without naming its caller (Reinette).
- Drop the MPAM-specific "PARTID" from the comments and refer to a
  failure later in the mount (Reinette).
- Rename limbo_cdp_rebuild to limbo_cdp_stale, which pairs with
  limbo_cdp_enabled as the state of what it records instead of a request
  (Reinette).
- Link to v9: https://lore.kernel.org/all/20261210034738.4151622-1-ruanjinjie@huawei.com/
v9:
- Record the rebuild request once the architecture enables CDP, and
  compare the state at the end of the mount, so that a mount that fails
  after enabling CDP is not missed and a CDP request the architecture
  rejects does not rebuild.
- Check the RMIDs from cqm_resume_limbo_handler(), before it restarts
  the handler, so a mount that fails earlier leaves the request for the
  next one and the RMIDs are never recorded as checked without a worker.
- Skip the check without a monitor domain, where the RMIDs would be
  marked busy in no domain and never released, and without the occupancy
  event (sashiko).
- Describe the cost of checking every RMID (Reinette).
- Drop the leftover comment about the default RMID.
- Link to v8: https://lore.kernel.org/all/20261208120853.4042454-9-ruanjinjie@huawei.com/
v8:
- Record the CDP state when the RMID LRU list is first built, and keep
  it as a bool now that the list is set up after closid_init().
- Mark the RMIDs dirty without arming the limbo handler, using the new
  limbo_add_entry().
- Walk the free list instead of every RMID index.
- Link to v7: https://lore.kernel.org/all/20261126095038.2276975-1-ruanjinjie@huawei.com/
---
 fs/resctrl/internal.h |   2 +
 fs/resctrl/monitor.c  | 119 +++++++++++++++++++++++++++++++++++++++++-
 fs/resctrl/rdtgroup.c |   7 +++
 3 files changed, 127 insertions(+), 1 deletion(-)

diff --git a/fs/resctrl/internal.h b/fs/resctrl/internal.h
index 2887cc58c219..80e106e0431c 100644
--- a/fs/resctrl/internal.h
+++ b/fs/resctrl/internal.h
@@ -405,6 +405,8 @@ void cqm_resume_limbo_handler(void);
 
 void cqm_drain_limbo_handler(void);
 
+void cqm_request_cdp_rebuild(void);
+
 void cqm_handle_limbo(struct work_struct *work);
 
 bool has_busy_rmid(struct rdt_l3_mon_domain *d);
diff --git a/fs/resctrl/monitor.c b/fs/resctrl/monitor.c
index 910297ac2886..6faf9d5c1b49 100644
--- a/fs/resctrl/monitor.c
+++ b/fs/resctrl/monitor.c
@@ -70,6 +70,15 @@ static u32 *closid_num_dirty_rmid;
  */
 static unsigned int rmid_limbo_count;
 
+/*
+ * Only used when CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID is defined.
+ *
+ * @limbo_cdp_enabled - The CDP state the RMIDs were last checked under.
+ * @limbo_cdp_stale - True if CDP was enabled since they were checked.
+ */
+static bool limbo_cdp_enabled;
+static bool limbo_cdp_stale;
+
 /*
  * @rmid_entry - The entry in the limbo and free lists.
  */
@@ -1051,6 +1060,110 @@ void mbm_setup_overflow_handler(struct rdt_l3_mon_domain *dom, unsigned long del
 		schedule_delayed_work_on(cpu, &dom->mbm_over, delay);
 }
 
+/*
+ * A change of the CDP state changes how every RMID is read, so any RMID, free
+ * or in limbo, may now count cache lines left by another. Put every RMID that
+ * can be allocated in limbo. The others can neither be read nor allocated
+ * until the CDP state changes back. Without a resource that can allocate, only
+ * the default CLOSID is used.
+ */
+static void limbo_redirty_all(void)
+{
+	u32 num_closid = resctrl_arch_alloc_capable() ? closids_supported() : 1;
+	struct rdt_resource *r = resctrl_arch_get_resource(RDT_RESOURCE_L3);
+	struct rmid_entry *entry, *tmp;
+	struct rdt_l3_mon_domain *d;
+
+	lockdep_assert_cpus_held();
+	lockdep_assert_held(&rdtgroup_mutex);
+
+	if (!r->mon_capable ||
+	    !resctrl_is_mon_event_enabled(QOS_L3_OCCUP_EVENT_ID) ||
+	    list_empty(&r->mon_domains))
+		return;
+
+	/*
+	 * Only the default group exists, so once every RMID in limbo is
+	 * released, every other RMID is on the free list for the walk below.
+	 */
+	list_for_each_entry_rcu(d, &r->mon_domains, hdr.list, lockdep_is_cpus_held())
+		release_limbo_rmids(d);
+
+	WARN_ON_ONCE(rmid_limbo_count);
+
+	list_for_each_entry_safe(entry, tmp, &rmid_free_lru, list) {
+		if (entry->closid >= num_closid)
+			continue;
+
+		list_del(&entry->list);
+		limbo_add_entry(entry);
+	}
+}
+
+/**
+ * limbo_cdp_enabled_any() - Check if any resource has CDP enabled.
+ *
+ * Where the RMID depends on the CLOSID, enabling CDP on any resource
+ * changes how every CLOSID is read.
+ */
+static bool limbo_cdp_enabled_any(void)
+{
+	struct rdt_resource *res;
+	bool enabled = false;
+
+	for_each_rdt_resource(res)
+		enabled |= resctrl_arch_get_cdp_enabled(res->rid);
+
+	return enabled;
+}
+
+/**
+ * cqm_request_cdp_rebuild() - Record that the RMIDs may need a rebuild.
+ *
+ * If CDP has been enabled since the RMIDs were last checked, mark the
+ * recorded state as stale so that they are rebuilt before being reused.
+ */
+void cqm_request_cdp_rebuild(void)
+{
+	if (!IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID))
+		return;
+
+	if (limbo_cdp_enabled_any() && !limbo_cdp_enabled)
+		limbo_cdp_stale = true;
+}
+
+/**
+ * cqm_rebuild_rmids() - Rebuild the dirty RMIDs if the recorded state is stale.
+ * @first: True if the RMIDs have just been set up and none have been handed out.
+ *
+ * Rebuild the dirty RMIDs when the recorded state is stale or the CDP
+ * state changed. With @first, rebuild only when the recorded state is
+ * stale and CDP is not enabled: no allocatable RMID has been handed out,
+ * and if CDP is enabled no CDP mapping has been active yet. Record the
+ * CDP state the RMIDs are checked under either way.
+ */
+static void cqm_rebuild_rmids(bool first)
+{
+	bool cdp_enabled;
+	bool rebuild;
+
+	if (!IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID))
+		return;
+
+	cdp_enabled = limbo_cdp_enabled_any();
+
+	if (first)
+		rebuild = limbo_cdp_stale && !cdp_enabled;
+	else
+		rebuild = limbo_cdp_stale || cdp_enabled != limbo_cdp_enabled;
+
+	if (rebuild)
+		limbo_redirty_all();
+
+	limbo_cdp_enabled = cdp_enabled;
+	limbo_cdp_stale = false;
+}
+
 int setup_rmid_lru_list(void)
 {
 	struct rmid_entry *entry = NULL;
@@ -1067,8 +1180,10 @@ int setup_rmid_lru_list(void)
 	 * until resctrl_exit(). Note that the RMIDs in limbo stay in limbo
 	 * across an unmount and are checked again after the next mount.
 	 */
-	if (rmid_ptrs)
+	if (rmid_ptrs) {
+		cqm_rebuild_rmids(false);
 		return 0;
+	}
 
 	idx_limit = resctrl_arch_system_num_rmid_idx();
 	rmid_ptrs = kzalloc_objs(struct rmid_entry, idx_limit);
@@ -1093,6 +1208,8 @@ int setup_rmid_lru_list(void)
 	entry = __rmid_entry(idx);
 	list_del(&entry->list);
 
+	cqm_rebuild_rmids(true);
+
 	return 0;
 }
 
diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index 235077ced9e0..e0636a08b8b9 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -2829,16 +2829,23 @@ static int rdt_enable_ctx(struct rdt_fs_context *ctx)
 {
 	int ret = 0;
 
+	/*
+	 * Record each CDP enable as it happens. The CPUs may tag lines
+	 * through a different CLOSID mapping from then on, and a failure
+	 * later in the mount must not lose the request.
+	 */
 	if (ctx->enable_cdpl2) {
 		ret = resctrl_arch_set_cdp_enabled(RDT_RESOURCE_L2, true);
 		if (ret)
 			goto out_done;
+		cqm_request_cdp_rebuild();
 	}
 
 	if (ctx->enable_cdpl3) {
 		ret = resctrl_arch_set_cdp_enabled(RDT_RESOURCE_L3, true);
 		if (ret)
 			goto out_cdpl2;
+		cqm_request_cdp_rebuild();
 	}
 
 	if (ctx->enable_mba_mbps) {
-- 
2.34.1

