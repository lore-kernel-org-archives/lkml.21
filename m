Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731748;
	b=Zw4NNBRZS092GcLwf4onAgByQ2VcQ2gFRldRzb4GC88CAi1GdmOZOzwWpjICssHBn4F/
	 o/qUDwxWDinVXN2qpx4d1WRBEpTz5zsMLhYHdrqot5F90E6ltNJtFtaswogQYkBCsfLwm
	 /xlP5y31tqan3LZVxKhNQvV6q15BjUmAwDXIBDvmG+1bdTzIA4U2fQKfW69orojr2Ue1E
	 YohmVUHhpjLy0zPL9wDNLHp7RHypx1iSPGZBevvG2IOIhSp80wsQEk5g1pPKr1+ad9R96
	 ShzWEd22DtSFFWZ79a9btkHKzj5t3T89drjVCFmOEktKadmLRq1OB0vcSHhXKxyousg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731748;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=mGHnm3TtFCcYPkyxqRQAt+rQ2QJguxbNg73mx6W7QBo=;
	b=Dc3Rz2eYZaWy5jTfre7wHhlfFBCrQI0VXUgobEbyC4NPt0PHEnAnaK7tGXAsNee8aYWO
	 uai9oCEvNRMY8jWIUmZ7y2y0r0utqqcR72Iaf9d2meCuQ8WwjPXD2pXzYEXSeTHlT8Yh6
	 E0w7V0oVx/7zhgUZYpwE3sVtJaD8eCnFNImgaZ+Dh7WhCtRlSK+bRf4zQeYcU6kXM1W2X
	 AxN8q1GEMKvppm6mAZ4WOStzh6FpU3zX4rPsyUD5OFjn6LqVtzdYv3NH+d0RM/v4ebuK8
	 cvui95dTaQ8aW+ZwljqCaqaxDOVjwdkKLKZICJSr3P9ERCtlSmwkwEXo/t9I0cRZx+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=h1yMem8d;
	arc=none smtp.remote-ip=113.46.200.219
Received: from canpmsgout04.his.huawei.com (canpmsgout04.his.huawei.com [113.46.200.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE9D606A31D;
	Tue,  8 Dec 2026 12:09:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCE9D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=h1yMem8d
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=mGHnm3TtFCcYPkyxqRQAt+rQ2QJguxbNg73mx6W7QBo=;
	b=h1yMem8dc6zHrEaEOcQEfkWA/ABTf8u7nZfxd6y3YyLhVGGvx0ze7wpyzgYzyNn9uDPV2f8xR
	Tt8tkhTJ07Xd/lLOpEHnpYDJoWgJ8ncmph6m6qy9f5UrMvIy4ACAT7CXxa+qxX0mJhf3jc1zXYe
	U9WCdWnqaa0GlmS/KciLrtE=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jkHlj65sNz1prPW;
	Tue,  8 Dec 2026 20:07:29 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 8238540575;
	Tue,  8 Dec 2026 20:08:57 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 20:08:56 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <tony.luck@intel.com>, <reinette.chatre@intel.com>, <ben.horgan@arm.com>,
	<Dave.Martin@arm.com>, <james.morse@arm.com>, <babu.moger@amd.com>,
	<fustini@kernel.org>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <bp@alien8.de>, <tan.shaopeng@fujitsu.com>,
	<gshan@redhat.com>, <jic23@kernel.org>, <fenghuay@nvidia.com>,
	<will@kernel.org>, <zengheng4@huawei.com>, <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH v8 8/8] fs/resctrl: Recreate the dirty RMIDs when the CDP state changes
Date: Tue, 8 Dec 2026 20:08:53 +0800
Message-ID: <20261208120853.4042454-9-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208120853.4042454-1-ruanjinjie@huawei.com>
References: <20261208120853.4042454-1-ruanjinjie@huawei.com>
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

Fixes: 6789fb99282c ("arm_mpam: resctrl: Add CDP emulation")
Suggested-by: Ben Horgan <ben.horgan@arm.com>
Suggested-by: Reinette Chatre <reinette.chatre@intel.com>
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
v8:
- Record the CDP state when the RMID LRU list is first built, and keep
  it as a bool now that the list is set up after closid_init().
- Mark the RMIDs dirty without arming the limbo handler, using the new
  limbo_add_entry().
- Walk the free list instead of every RMID index.
- Cancel any limbo worker the unmount left queued on every domain, and
  restart it only where RMIDs are busy.
- Link to v7: https://lore.kernel.org/all/20261126095038.2276975-1-ruanjinjie@huawei.com/
v7:
- Recreate the dirty RMIDs instead of releasing the ones in limbo: the
  cache lines of every RMID may now be accounted to a different RMID,
  including the RMIDs that were free, so all of them are checked with
  the new mapping before they can be reused (Ben, Reinette).
- Trigger the recreation on the CDP change alone, without testing
  whether a domain has RMIDs in limbo (Reinette).
- Leave the RMIDs of a CLOSID that is out of range under the new CDP
  state on the free list instead of reading them.
- Do not recreate the dirty RMIDs on the first mount, before which only
  the default RMID is used, so that a group can be created right after
  the first mount with CDP.
- Link to v6: https://lore.kernel.org/all/6dd79d09-576b-4086-ba5c-7f8663292a6e@arm.com/
---
 fs/resctrl/monitor.c | 80 +++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 71 insertions(+), 9 deletions(-)

diff --git a/fs/resctrl/monitor.c b/fs/resctrl/monitor.c
index 40e93ee91f3e..1cc653d3279f 100644
--- a/fs/resctrl/monitor.c
+++ b/fs/resctrl/monitor.c
@@ -70,6 +70,13 @@ static u32 *closid_num_dirty_rmid;
  */
 static unsigned int rmid_limbo_count;
 
+/*
+ * @limbo_cdp_enabled - True if the RMIDs in limbo were placed there while CDP
+ *     was enabled. Only used when CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID is
+ *     defined.
+ */
+static bool limbo_cdp_enabled;
+
 /*
  * @rmid_entry - The entry in the limbo and free lists.
  */
@@ -1032,6 +1039,13 @@ int setup_rmid_lru_list(void)
 	if (rmid_ptrs)
 		return 0;
 
+	if (IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID)) {
+		struct rdt_resource *res;
+
+		for_each_rdt_resource(res)
+			limbo_cdp_enabled |= resctrl_arch_get_cdp_enabled(res->rid);
+	}
+
 	idx_limit = resctrl_arch_system_num_rmid_idx();
 	rmid_ptrs = kzalloc_objs(struct rmid_entry, idx_limit);
 	if (!rmid_ptrs)
@@ -1058,11 +1072,45 @@ int setup_rmid_lru_list(void)
 	return 0;
 }
 
+/*
+ * A change of the CDP state changes how every RMID is read, so any RMID, free
+ * or in limbo, may now count cache lines left by another. Put every RMID that
+ * can be allocated in limbo. The others can neither be read nor allocated
+ * until the CDP state changes back. Without a resource that can allocate, only
+ * the default CLOSID is used.
+ */
+static void limbo_redirty_all(struct rdt_resource *r)
+{
+	u32 num_closid = resctrl_arch_alloc_capable() ? closids_supported() : 1;
+	struct rmid_entry *entry, *tmp;
+	struct rdt_l3_mon_domain *d;
+
+	lockdep_assert_cpus_held();
+	lockdep_assert_held(&rdtgroup_mutex);
+
+	/* Only the default group exists, so this frees every other RMID. */
+	list_for_each_entry_rcu(d, &r->mon_domains, hdr.list, lockdep_is_cpus_held())
+		release_limbo_rmids(d);
+
+	/* The walk below relies on every RMID being on the free list. */
+	WARN_ON_ONCE(rmid_limbo_count);
+
+	/* Skip the default RMID, which stays allocated. */
+	list_for_each_entry_safe(entry, tmp, &rmid_free_lru, list) {
+		if (entry->closid >= num_closid)
+			continue;
+
+		list_del(&entry->list);
+		limbo_add_entry(entry);
+	}
+}
+
 /**
  * cqm_resume_limbo_handler() - Restart the limbo handler after a mount.
  *
  * The limbo handler stops while resctrl is unmounted. Restart it on every
- * domain that still has RMIDs in limbo.
+ * domain that still has RMIDs in limbo, after checking every RMID again if
+ * the mount changed how they are read.
  */
 void cqm_resume_limbo_handler(void)
 {
@@ -1075,16 +1123,30 @@ void cqm_resume_limbo_handler(void)
 	if (!r->mon_capable || !resctrl_is_mon_event_enabled(QOS_L3_OCCUP_EVENT_ID))
 		return;
 
-	list_for_each_entry_rcu(d, &r->mon_domains, hdr.list, lockdep_is_cpus_held()) {
-		if (!has_busy_rmid(d))
-			continue;
+	/*
+	 * Only MPAM selects CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID. Its CDP
+	 * emulation gives every CLOSID two PARTIDs in every MSC as soon as
+	 * CDP is enabled on any resource, so CDP enabled on the L2 alone also
+	 * changes how the L3 monitors read an RMID. Check the CDP state of
+	 * every resource to accommodate that.
+	 */
+	if (IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID)) {
+		struct rdt_resource *res;
+		bool cdp_enabled = false;
 
-		/*
-		 * The unmount may have left the worker queued. Cancel it so
-		 * it is queued again on a CPU picked now.
-		 */
+		for_each_rdt_resource(res)
+			cdp_enabled |= resctrl_arch_get_cdp_enabled(res->rid);
+
+		if (cdp_enabled != limbo_cdp_enabled)
+			limbo_redirty_all(r);
+		limbo_cdp_enabled = cdp_enabled;
+	}
+
+	list_for_each_entry_rcu(d, &r->mon_domains, hdr.list, lockdep_is_cpus_held()) {
+		/* Drop any worker the unmount left queued. */
 		cancel_delayed_work(&d->cqm_limbo);
-		cqm_setup_limbo_handler(d, 0, RESCTRL_PICK_ANY_CPU);
+		if (has_busy_rmid(d))
+			cqm_setup_limbo_handler(d, 0, RESCTRL_PICK_ANY_CPU);
 	}
 }
 
-- 
2.34.1

