Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874464;
	b=nuztOJVoLqdof9NyreFxy9SAqgNYnE+TVfgXOSOfqbIqKaLOhKXrFCOnSFE1B8vaeZvn
	 ox9Zv31ZxG7be+bzIpmJuDeywXmQw5XjsHsiavVlK0X9GQ6x07YBsbWh6wNTsCwwDsA2S
	 SkzhWw97ZekauQz663zOWS50dkl3Ekh6ihRLWvgswbcX8RXvHXGeWpdRJdikvBFHKaFiC
	 ZE5nWPEoT7Z/LgUblNeUPORr8lHA2upbPEGLn4P5721uKCfgE6n6ebTpC5TGTMXqG/v9G
	 nGn7kj1jkaA9pVHQtzpUhDrzSOybMoT6L/shPwAH0dMAS25yBSOQF1c3tMxq955sTsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874464;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=rUhgA0Dw/XraK3KWfj/waltBX5hJcn6FkMYMgxf/pnc=;
	b=XPLl/Al+HawCEUTot1VrULqoftYFu2HFgYCW2XMAvdMZ5Ahtove3reQh8GGzj3ylrena
	 Z+Hn5+2TF1ZRTrfG9op4EgNgNsTCddnkLVQnvIKB/eemoDNsYP6Gsmlyc03t+6gUMfF0P
	 zQw7QsmsLltKp62qfGFrpZElewCE2o7BNq+R7XZ4/rYnfEgEJeMzyHv07PxYRm7M327h4
	 /vDSL2DzK/FYakXiXGT6AnjVuMV8njLFi6pmyuEtr4suWr/8K7yTpOAgBhQaQz0AoMKX9
	 h6HbcB7l17Wp1RzM3WAiyyK3vlzqNQvo30a28Jqbs9nPqDAGfzrZybWKsFuIqcmQOLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=ZUFBu8w3;
	arc=none smtp.remote-ip=113.46.200.220
Received: from canpmsgout05.his.huawei.com (canpmsgout05.his.huawei.com [113.46.200.220])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B89EF606A323;
	Thu, 10 Dec 2026 03:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B89EF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=ZUFBu8w3
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=rUhgA0Dw/XraK3KWfj/waltBX5hJcn6FkMYMgxf/pnc=;
	b=ZUFBu8w3ruziblPOTJ+SaCbfDsqivHpIM8P3WINIT6m6OzVppLV25SnR0nFGWZ8XEpbEHo4KL
	e7TIBeY4JLRA+4tYJbboFmooFEdfOUa9SdcsuoonGu4neWzR7JHb0gvlArZt7deyP/UT96sAVfc
	qeTcaQpRm1TYZa0Igi3Xc/Y=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout05.his.huawei.com (SkyGuard) with ESMTPS id 4jlJYC4DVyz12LfF;
	Thu, 10 Dec 2026 11:46:55 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 2C78140561;
	Thu, 10 Dec 2026 11:47:35 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 10 Dec
 2026 11:47:34 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <tony.luck@intel.com>, <reinette.chatre@intel.com>, <ben.horgan@arm.com>,
	<Dave.Martin@arm.com>, <james.morse@arm.com>, <babu.moger@amd.com>,
	<fustini@kernel.org>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <bp@alien8.de>, <tan.shaopeng@fujitsu.com>,
	<jic23@kernel.org>, <zengheng4@huawei.com>, <gshan@redhat.com>,
	<fenghuay@nvidia.com>, <x86@kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-doc@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH v9 6/8] fs/resctrl: Stop the limbo handler while resctrl is unmounted
Date: Thu, 10 Dec 2026 11:47:36 +0800
Message-ID: <20261210034738.4151622-7-ruanjinjie@huawei.com>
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

A monitoring group's RMID is not returned to the free list when the
group is removed. It stays in limbo until the cache occupancy still
counted against it has dropped low enough for the RMID to be reused,
which the limbo handler checks once a second.

The limbo handler keeps running after resctrl is unmounted, where there
is nothing for it to achieve. An RMID is only allocated when a group is
created, which needs resctrl to be mounted, so no RMID the limbo handler
returns to the free list can be used before the next mount, and that
mount can check them itself. The MBM overflow handler already stops for
this reason once resctrl_mounted is cleared.

Reading the RMIDs in limbo while resctrl is unmounted is not safe on
every architecture. On MPAM the counter of an RMID is selected by the
CLOSID that owns it, and the CLOSID depends on the CDP state. Unmount
clears the CDP state, so the limbo handler that keeps running reads the
RMIDs freed under CDP through the CLOSIDs of the cleared state.

Stop the limbo handler while resctrl is unmounted, as the overflow
handler does: wait for it at the end of the unmount, with
rdtgroup_mutex dropped so that the worker can run, and leave it
stopped until the next mount. Restart it after a mount on every domain
that still has RMIDs in limbo. Mounting is serialized with the unmount,
so the drain cannot cancel a worker that the next mount has queued.

Fixes: 6789fb99282c ("arm_mpam: resctrl: Add CDP emulation")
Suggested-by: Reinette Chatre <reinette.chatre@intel.com>
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
v9:
- Drain the handler at the end of the unmount and keep it from being
  queued again until the next mount, instead of cancelling a possibly
  running worker at every mount (Reinette).
- Serialize mount and unmount, so that the drain cannot cancel a worker
  that a new mount has queued (Reinette).
- Drop the Reviewed-by tags, as the patch changed substantially in
  response to the review.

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
index 0aac9bf3647c..23621a7a01e6 100644
--- a/fs/resctrl/monitor.c
+++ b/fs/resctrl/monitor.c
@@ -852,6 +852,13 @@ void cqm_handle_limbo(struct work_struct *work)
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
@@ -892,6 +899,12 @@ void cqm_setup_limbo_handler(struct rdt_l3_mon_domain *dom, unsigned long delay_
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
 
@@ -899,6 +912,27 @@ void cqm_setup_limbo_handler(struct rdt_l3_mon_domain *dom, unsigned long delay_
 		schedule_delayed_work_on(cpu, &dom->cqm_limbo, delay);
 }
 
+/**
+ * cqm_drain_limbo_handler() - Wait for the limbo handler to stop.
+ *
+ * The unmount clears resctrl_mounted and then waits for the worker of every
+ * domain, so that nothing is left queued or running for the next mount.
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
@@ -1001,8 +1035,8 @@ int setup_rmid_lru_list(void)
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
@@ -1033,6 +1067,29 @@ int setup_rmid_lru_list(void)
 	return 0;
 }
 
+/**
+ * cqm_resume_limbo_handler() - Restart the limbo handler after a mount.
+ *
+ * The limbo handler stops while resctrl is unmounted. Restart it on every
+ * domain that still has RMIDs in limbo.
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
index da66b9415679..4fad4ef15897 100644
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
@@ -3276,6 +3280,8 @@ static int rdt_get_tree(struct fs_context *fc)
 						   RESCTRL_PICK_ANY_CPU);
 	}
 
+	cqm_resume_limbo_handler();
+
 	/*
 	 * Ensure root remains accessible after mutex is unlocked so that
 	 * kernfs_kill_sb() can run safely if called by kernfs_get_tree()'s
-- 
2.34.1

