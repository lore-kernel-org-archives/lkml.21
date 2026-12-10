Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874466;
	b=VIwiXVayyNHlQUdQ5sbTMNVwAnLjif5qGNf4G/UJfz6qj29KmKRydhUU+gQjkj5KaBAl
	 GoSLpHSwSfMGW7O3KEYxzOwtoirLHE+6QsEdMue5QuscDnt7WXCLmXY4glM5Qe0Vc7DdR
	 CocBiMYQ2pCRyrW9uYyY2zHbIZx/ZWONOeb4Cog/TLQMxrWeLCYveNYfW77daa9I0CmxC
	 hL6IPuC0I+jkzrXf+GXCaYGd75O87qEzDqbjQlHJsXWIAwWKFIbtctOc4GGIn7p/siv1w
	 R36JGWBpYByifSBvHD8uK/sfRvXen72REvAV2IgaAKilfsWQYL+SYRIOFDcnOlphA7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874466;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=inb5Qmgzr3k4BotOvpMNbneUbot3u8VopK5mfGmeJIE=;
	b=jKkVnxHzcF5cdPIBohk0yv+wRpEO17NnzObIyPGT1bgF/Akg/OdHWxWtd9ro7fQJTPwd
	 KGCPC7DQv6tCBbyDWi8cgJImI9Vcd88rAzXhyFgWqxvS3xhud65n6PMaq+1qIIrrCBob+
	 F6C1w4pii5dmCsC/pg7+bcnE3LJZYluVIHaVYEpA/YCwsj8PixJd5ogS1zQrt+z4VcvhU
	 XFDJz0xDYdJ10+CJ0f43LgccYsHkJBLBJj5T0XYz258ZmbGr3Mx9H6ErPezIihZ5uBUF5
	 uul6aUEYeYDRcrNiNpofMggePD7SkJsDBFWxK5Po+pi68qRCzO1rOKRGvFeVFCM5MDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="20GENtz/";
	arc=none smtp.remote-ip=113.46.200.225
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD8C606A325;
	Thu, 10 Dec 2026 03:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AD8C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=20GENtz/
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=inb5Qmgzr3k4BotOvpMNbneUbot3u8VopK5mfGmeJIE=;
	b=20GENtz/19DMIHWjgEXgRr88dJTYcb/E/8CXvFd+sBQg/zIDddPuImQMgeFh5jegbleGrrdst
	V0EYoBpmPPEtKeHJxFnAHEBs8iba6MPORDBRlZl535J7xGKDItH0QSEXPOCcZJj/dZ5KWwevsKO
	UWptcQreIwyR7t0J+53aLP0=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jlJXH6CNjz1K9b3;
	Thu, 10 Dec 2026 11:46:07 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 4FD634055B;
	Thu, 10 Dec 2026 11:47:36 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 10 Dec
 2026 11:47:35 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <tony.luck@intel.com>, <reinette.chatre@intel.com>, <ben.horgan@arm.com>,
	<Dave.Martin@arm.com>, <james.morse@arm.com>, <babu.moger@amd.com>,
	<fustini@kernel.org>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <bp@alien8.de>, <tan.shaopeng@fujitsu.com>,
	<jic23@kernel.org>, <zengheng4@huawei.com>, <gshan@redhat.com>,
	<fenghuay@nvidia.com>, <x86@kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-doc@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH v9 8/8] fs/resctrl: Recreate the dirty RMIDs when the CDP state changes
Date: Thu, 10 Dec 2026 11:47:38 +0800
Message-ID: <20261210034738.4151622-9-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210034738.4151622-1-ruanjinjie@huawei.com>
References: <20261210034738.4151622-1-ruanjinjie@huawei.com>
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

Record the request to check the RMIDs from the CDP state a mount asks
for, before it applies anything. A mount that fails after enabling CDP
has already made the CPUs tag cache lines, so it must leave the request
for the next mount. Check the RMIDs from cqm_resume_limbo_handler()
before it restarts the handler, at the end of the mount, once the CDP
state and the number of CLOSIDs are known. A mount that fails earlier
leaves the request in place, so the RMIDs are never recorded as checked
without a worker queued to check them.

Fixes: 6789fb99282c ("arm_mpam: resctrl: Add CDP emulation")
Suggested-by: Ben Horgan <ben.horgan@arm.com>
Suggested-by: Reinette Chatre <reinette.chatre@intel.com>
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
v9:
- Decide the check from the CDP state the mount asks for, before it is
  applied, and keep the request until the check has run, so that a mount
  that fails after enabling CDP is not missed (Reinette).
- Check the RMIDs from cqm_resume_limbo_handler(), before it restarts
  the handler, so a mount that fails earlier leaves the request for the
  next one and the RMIDs are never recorded as checked without a worker.
- Skip the check without a monitor domain, where the RMIDs would be
  marked busy in no domain and never released, and without the occupancy
  event (sashiko).
- Describe the cost of checking every RMID (Reinette).
- Drop the leftover comment about the default RMID.
v8:
- Record the CDP state when the RMID LRU list is first built, and keep
  it as a bool now that the list is set up after closid_init().
- Mark the RMIDs dirty without arming the limbo handler, using the new
  limbo_add_entry().
- Walk the free list instead of every RMID index.
- Link to v7: <v7-link>
---
 fs/resctrl/internal.h |  2 +
 fs/resctrl/monitor.c  | 90 ++++++++++++++++++++++++++++++++++++++++++-
 fs/resctrl/rdtgroup.c |  3 ++
 3 files changed, 93 insertions(+), 2 deletions(-)

diff --git a/fs/resctrl/internal.h b/fs/resctrl/internal.h
index 2887cc58c219..31ceb72ae82a 100644
--- a/fs/resctrl/internal.h
+++ b/fs/resctrl/internal.h
@@ -405,6 +405,8 @@ void cqm_resume_limbo_handler(void);
 
 void cqm_drain_limbo_handler(void);
 
+void cqm_request_cdp_rebuild(bool cdp_enabled);
+
 void cqm_handle_limbo(struct work_struct *work);
 
 bool has_busy_rmid(struct rdt_l3_mon_domain *d);
diff --git a/fs/resctrl/monitor.c b/fs/resctrl/monitor.c
index dcc6e8db4e85..85f0b9d9f26b 100644
--- a/fs/resctrl/monitor.c
+++ b/fs/resctrl/monitor.c
@@ -70,6 +70,15 @@ static u32 *closid_num_dirty_rmid;
  */
 static unsigned int rmid_limbo_count;
 
+/*
+ * Only used when CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID is defined.
+ *
+ * @limbo_cdp_enabled - The CDP state the RMIDs were last checked under.
+ * @limbo_cdp_rebuild - True if the mount asked for a different CDP state.
+ */
+static bool limbo_cdp_enabled;
+static bool limbo_cdp_rebuild;
+
 /*
  * @rmid_entry - The entry in the limbo and free lists.
  */
@@ -1039,6 +1048,59 @@ void mbm_setup_overflow_handler(struct rdt_l3_mon_domain *dom, unsigned long del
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
+	struct rdt_resource *r = resctrl_arch_get_resource(RDT_RESOURCE_L3);
+	u32 num_closid = resctrl_arch_alloc_capable() ? closids_supported() : 1;
+	struct rmid_entry *entry, *tmp;
+	struct rdt_l3_mon_domain *d;
+
+	lockdep_assert_cpus_held();
+	lockdep_assert_held(&rdtgroup_mutex);
+
+	if (!resctrl_is_mon_event_enabled(QOS_L3_OCCUP_EVENT_ID) ||
+	    list_empty(&r->mon_domains))
+		return;
+
+	/* Only the default group exists, so this frees every other RMID. */
+	list_for_each_entry_rcu(d, &r->mon_domains, hdr.list, lockdep_is_cpus_held())
+		release_limbo_rmids(d);
+
+	/* The walk below relies on every RMID being on the free list. */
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
+ * cqm_request_cdp_rebuild() - Record that the RMIDs may need a rebuild.
+ * @cdp_enabled: True if the mount asks for CDP on any resource.
+ *
+ * The rebuild runs at the end of the mount, so a mount that fails before it
+ * leaves the request in place for the next one.
+ */
+void cqm_request_cdp_rebuild(bool cdp_enabled)
+{
+	if (!IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID))
+		return;
+
+	if (cdp_enabled != limbo_cdp_enabled)
+		limbo_cdp_rebuild = true;
+}
+
 int setup_rmid_lru_list(void)
 {
 	struct rmid_entry *entry = NULL;
@@ -1084,11 +1146,33 @@ int setup_rmid_lru_list(void)
 	return 0;
 }
 
+/**
+ * cqm_rebuild_rmids() - Rebuild the dirty RMIDs for the mount's CDP state.
+ *
+ * Called from cqm_resume_limbo_handler() before it restarts the handler.
+ */
+static void cqm_rebuild_rmids(void)
+{
+	struct rdt_resource *res;
+
+	if (!IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID) ||
+	    !limbo_cdp_rebuild)
+		return;
+
+	limbo_redirty_all();
+
+	limbo_cdp_enabled = false;
+	for_each_rdt_resource(res)
+		limbo_cdp_enabled |= resctrl_arch_get_cdp_enabled(res->rid);
+	limbo_cdp_rebuild = false;
+}
+
 /**
  * cqm_resume_limbo_handler() - Restart the limbo handler after a mount.
  *
- * The limbo handler stops while resctrl is unmounted. Restart it on every
- * domain that still has RMIDs in limbo.
+ * The limbo handler stops while resctrl is unmounted. Rebuild the dirty
+ * RMIDs if the mount changed how they are read, then restart the handler
+ * on every domain that still has RMIDs in limbo.
  */
 void cqm_resume_limbo_handler(void)
 {
@@ -1101,6 +1185,8 @@ void cqm_resume_limbo_handler(void)
 	if (!r->mon_capable || !resctrl_is_mon_event_enabled(QOS_L3_OCCUP_EVENT_ID))
 		return;
 
+	cqm_rebuild_rmids();
+
 	list_for_each_entry_rcu(d, &r->mon_domains, hdr.list, lockdep_is_cpus_held()) {
 		if (has_busy_rmid(d))
 			cqm_setup_limbo_handler(d, 0, RESCTRL_PICK_ANY_CPU);
diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index 4fad4ef15897..6051b60b6355 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -3220,6 +3220,9 @@ static int rdt_get_tree(struct fs_context *fc)
 	if (ret)
 		goto out;
 
+	/* Record the requested state before rdt_enable_ctx() applies it. */
+	cqm_request_cdp_rebuild(ctx->enable_cdpl2 || ctx->enable_cdpl3);
+
 	ret = rdt_enable_ctx(ctx);
 	if (ret)
 		goto out_root;
-- 
2.34.1

