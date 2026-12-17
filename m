Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.224
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494907;
	b=eYQ1WVV2XJhPtnZaS8kkVjvN9os+mggtEz2z1BOHpTJ/N32FDrrxtgc4X/RwdpxRIq0V
	 hiOyJmE2CgT4pcpxtWiYP/hIO4XVTfTYBNPYjlLXogljwmAJq9gHPwIvVNVsDdBmRsy+g
	 jgfCAmBtXi2egKbNxpWl537z/4qZFI81UHoDvlQl4Mjlzly7iLnP9Q2Um4E+jJOfx6mNj
	 v2aGdUgNLaB8e2NFBJ4Me34THpwGOW4nMe52lPq79QAPD+jZ5tZGfN8XnpZghakuo8IHo
	 Pxzki9ACPVQ6m0n3Nnaiy5Wd+aPyEBDC5gK0EGbithjZYEEapvUQ+V6C12E4byxNMQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494907;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=FRrxBgtmBP9vIVEqtdgepmglNYCQ8Wc6oOFCyWTLRFM=;
	b=CBNtV3bMELLWPhUvm/msO1tLgsEmw+FKWa2LK+WZVw8EiQzsQFhqzbfzDgdx2tqFxlI1
	 fXcgZ4MuASSMDXoXKLXQmQD7RoupNsvsfETITxoEy4kmsC3MsEBgzrdE8q+Xmc5KnkBpI
	 0SmpXiA8GrJjWFJx/xwOy5nv1oBSBjLyaZ+7biiV2M5NIgT1bomtAMs+GBuqxM7oEEFeE
	 du3QLc0iLJY+ClNldW7HU+kREENfNTry0alvbpSPu8pm8KBae8N1146flS2Sk6yd7YS+s
	 ZXSj+vcgMQeNF/qhduNF9rUihZcDPZfU+wc9B8mA9J8YQ7C0jk0CXjYZA9JDdGXVj+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="D95/spPO";
	arc=none smtp.remote-ip=113.46.200.224
Received: from canpmsgout09.his.huawei.com (canpmsgout09.his.huawei.com [113.46.200.224])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A5D5606A33C;
	Thu, 17 Dec 2026 08:08:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A5D5606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=D95/spPO
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=FRrxBgtmBP9vIVEqtdgepmglNYCQ8Wc6oOFCyWTLRFM=;
	b=D95/spPOTsPw4QJiutslBs8qgjdiHc0BZntuQChKjL4dL7LSpbOgO/28JqGcvsuUv7GHXDhZ9
	NY9lIxFFhGdL/VpCiLoCtYSGb7UnLYYUHNAmbZkSgokYxO3TBLWTkdGFdL8qmBicR5842FoOQyg
	r1jKQ+rxGvrh+V29l3+QmV8=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout09.his.huawei.com (SkyGuard) with ESMTPS id 4jqjzl5QKVz1cyV7;
	Thu, 17 Dec 2026 16:06:43 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 1D6B240563;
	Thu, 17 Dec 2026 16:08:23 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 16:08:22 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <tony.luck@intel.com>, <reinette.chatre@intel.com>, <ben.horgan@arm.com>,
	<Dave.Martin@arm.com>, <james.morse@arm.com>, <babu.moger@amd.com>,
	<fustini@kernel.org>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <bp@alien8.de>, <tan.shaopeng@fujitsu.com>,
	<zengheng4@huawei.com>, <jic23@kernel.org>, <tglx@kernel.org>,
	<vikas.shivappa@linux.intel.com>, <will@kernel.org>, <gshan@redhat.com>,
	<x86@kernel.org>, <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH v10 07/10] fs/resctrl: Stop the limbo handler while resctrl is unmounted
Date: Thu, 17 Dec 2026 16:08:13 +0800
Message-ID: <20261217080816.1253135-8-ruanjinjie@huawei.com>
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

A monitoring group's RMID is not returned to the free list when the group
is removed. It stays in limbo until the cache occupancy still counted
against it has dropped low enough for the RMID to be reused, which the
limbo handler checks once a second.

The limbo handler keeps running after resctrl is unmounted, where there
is nothing for it to achieve. An RMID is only allocated when a group is
created, which needs resctrl to be mounted, so no RMID the limbo handler
returns to the free list can be used before the next mount, and that
mount can check them itself. The MBM overflow handler already stops for
this reason once resctrl_mounted is cleared.

Reading the RMIDs in limbo while resctrl is unmounted is not safe on
every architecture. On MPAM the counter of an RMID is selected by the
CLOSID it was allocated with, and the CDP state decides which counter a
CLOSID selects. Unmount clears the CDP state, so a limbo handler that
keeps running reads the RMIDs freed under CDP through the wrong counters.

Stop the limbo handler while resctrl is unmounted, as the overflow
handler does: wait for it at the end of the unmount, with rdtgroup_mutex
dropped so that the worker can run, and leave it stopped until the next
mount. Restart it after a mount on every domain that still has RMIDs in
limbo. Waiting also matters for the worker itself: a worker that is
still queued or running when the next mount restarts the handler stays
on the CPU it runs on, not on the one resctrl records for it, so CPU
hotplug can no longer move it and the limbo handler can stop for good.
Mounting is serialized with the unmount, so the drain cannot cancel a
worker that the next mount has queued.

Fixes: 6789fb99282c ("arm_mpam: resctrl: Add CDP emulation")
Suggested-by: Reinette Chatre <reinette.chatre@intel.com>
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
v10:
- Describe how MPAM selects the counter of an RMID instead of saying the
  CLOSID depends on the CDP state, and motivate why the unmount waits for
  the worker (Reinette).
v9:
- Drain the handler at the end of the unmount and keep it from being
  queued again until the next mount, instead of cancelling a possibly
  running worker at every mount (Reinette).
- Serialize mount and unmount, so that the drain cannot cancel a worker
  that a new mount has queued (Reinette).
- Drop the Reviewed-by tags, as the patch changed substantially in
  response to the review.
- Link to v8: https://lore.kernel.org/all/20261208120853.4042454-9-ruanjinjie@huawei.com/

v6:
- Explain first why stopping the limbo handler is fine on every
  architecture, and describe MPAM by CLOSID only (Reinette).
- Rename resctrl_limbo_resume() to cqm_resume_limbo_handler() and declare
  it with the other limbo handler helpers (Reinette).
- Return early when the L3 resource is not mon_capable (Reinette).
- Drop the stable version range, the Fixes tag already gives it.
---
 fs/resctrl/internal.h |  4 +++
 fs/resctrl/monitor.c  | 61 +++++++++++++++++++++++++++++++++++++++++--
 fs/resctrl/rdtgroup.c |  6 +++++
 3 files changed, 69 insertions(+), 2 deletions(-)

diff --git a/fs/resctrl/internal.h b/fs/resctrl/internal.h
index 1c85e06f09bf..2887cc58c219 100644
--- a/fs/resctrl/internal.h
+++ b/fs/resctrl/internal.h
@@ -401,6 +401,10 @@ bool is_mba_sc(struct rdt_resource *r);
 void cqm_setup_limbo_handler(struct rdt_l3_mon_domain *dom, unsigned long delay_ms,
 			     int exclude_cpu);
 
+void cqm_resume_limbo_handler(void);
+
+void cqm_drain_limbo_handler(void);
+
 void cqm_handle_limbo(struct work_struct *work);
 
 bool has_busy_rmid(struct rdt_l3_mon_domain *d);
diff --git a/fs/resctrl/monitor.c b/fs/resctrl/monitor.c
index 513238e0aae7..9ef2e31f1f6b 100644
--- a/fs/resctrl/monitor.c
+++ b/fs/resctrl/monitor.c
@@ -862,6 +862,13 @@ void cqm_handle_limbo(struct work_struct *work)
 	 */
 	mutex_lock(&rdtgroup_mutex);
 
+	/*
+	 * If the filesystem has been unmounted this work no longer needs to
+	 * run. cqm_resume_limbo_handler() restarts it on the next mount.
+	 */
+	if (!resctrl_mounted)
+		goto out_unlock;
+
 	/*
 	 * Ensure the worker is dedicated to a CPU as intended and not
 	 * relocated by workqueue subsystem as part of CPU going offline.
@@ -902,6 +909,12 @@ void cqm_setup_limbo_handler(struct rdt_l3_mon_domain *dom, unsigned long delay_
 	unsigned long delay = msecs_to_jiffies(delay_ms);
 	int cpu;
 
+	lockdep_assert_held(&rdtgroup_mutex);
+
+	/* The limbo handler does not run while resctrl is unmounted. */
+	if (!resctrl_mounted)
+		return;
+
 	cpu = cpumask_any_housekeeping(&dom->hdr.cpu_mask, exclude_cpu);
 	dom->cqm_work_cpu = cpu;
 
@@ -909,6 +922,28 @@ void cqm_setup_limbo_handler(struct rdt_l3_mon_domain *dom, unsigned long delay_
 		schedule_delayed_work_on(cpu, &dom->cqm_limbo, delay);
 }
 
+/**
+ * cqm_drain_limbo_handler() - Wait for the limbo handler to stop.
+ *
+ * Wait for the delayed work on every domain to finish, so that nothing
+ * is left queued or running. resctrl_mounted must already be cleared so
+ * that a worker that runs exits instead of rearming itself.
+ */
+void cqm_drain_limbo_handler(void)
+{
+	struct rdt_resource *r = resctrl_arch_get_resource(RDT_RESOURCE_L3);
+	struct rdt_l3_mon_domain *d;
+
+	lockdep_assert_cpus_held();
+	lockdep_assert_not_held(&rdtgroup_mutex);
+
+	if (!r->mon_capable || !resctrl_is_mon_event_enabled(QOS_L3_OCCUP_EVENT_ID))
+		return;
+
+	list_for_each_entry_rcu(d, &r->mon_domains, hdr.list, lockdep_is_cpus_held())
+		cancel_delayed_work_sync(&d->cqm_limbo);
+}
+
 void mbm_handle_overflow(struct work_struct *work)
 {
 	unsigned long delay = msecs_to_jiffies(MBM_OVERFLOW_INTERVAL);
@@ -1011,8 +1046,8 @@ int setup_rmid_lru_list(void)
 	/*
 	 * Called on every mount, but the number of RMIDs cannot change
 	 * after the first mount, so keep using the same set of rmid_ptrs[]
-	 * until resctrl_exit(). Note that the limbo handler continues to
-	 * access rmid_ptrs[] after resctrl is unmounted.
+	 * until resctrl_exit(). Note that the RMIDs in limbo stay in limbo
+	 * across an unmount and are checked again after the next mount.
 	 */
 	if (rmid_ptrs)
 		return 0;
@@ -1043,6 +1078,28 @@ int setup_rmid_lru_list(void)
 	return 0;
 }
 
+/**
+ * cqm_resume_limbo_handler() - Restart the limbo handler.
+ *
+ * Restart the handler on every domain that still has RMIDs in limbo.
+ */
+void cqm_resume_limbo_handler(void)
+{
+	struct rdt_resource *r = resctrl_arch_get_resource(RDT_RESOURCE_L3);
+	struct rdt_l3_mon_domain *d;
+
+	lockdep_assert_cpus_held();
+	lockdep_assert_held(&rdtgroup_mutex);
+
+	if (!r->mon_capable || !resctrl_is_mon_event_enabled(QOS_L3_OCCUP_EVENT_ID))
+		return;
+
+	list_for_each_entry_rcu(d, &r->mon_domains, hdr.list, lockdep_is_cpus_held()) {
+		if (has_busy_rmid(d))
+			cqm_setup_limbo_handler(d, 0, RESCTRL_PICK_ANY_CPU);
+	}
+}
+
 void free_rmid_lru_list(void)
 {
 	if (!resctrl_arch_mon_capable())
diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index c95dd5bdd991..2cca14dcfc2f 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -3176,6 +3176,10 @@ static void resctrl_unmount(void)
 		resctrl_arch_disable_mon();
 	resctrl_mounted = false;
 	mutex_unlock(&rdtgroup_mutex);
+
+	/* The worker takes rdtgroup_mutex, so wait for it without it. */
+	cqm_drain_limbo_handler();
+
 	cpus_read_unlock();
 	mutex_unlock(&resctrl_mount_lock);
 }
@@ -3277,6 +3281,8 @@ static int rdt_get_tree(struct fs_context *fc)
 						   RESCTRL_PICK_ANY_CPU);
 	}
 
+	cqm_resume_limbo_handler();
+
 	/*
 	 * Ensure root remains accessible after mutex is unlocked so that
 	 * kernfs_kill_sb() can run safely if called by kernfs_get_tree()'s
-- 
2.34.1

