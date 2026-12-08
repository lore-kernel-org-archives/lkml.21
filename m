Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731748;
	b=NFsel0swi/+Skp8hfJtSysm90BKwJgay05QoVHVyAo4qv5Ph3oKb9GFDO+kqseO6Xc+8
	 DQXobtG+8dwqyiCo+yCIP09C0t9YZjHMmbQYTmBSLFUojCoy1o68cGkwSmxvjJFXc2RmV
	 GvrJoqCJ37KlUoueRKRjtJGnWaJgTE5ZvoU9fPYeyc/0qbVSO495ZcAR8irUpExMQfvTm
	 MobyN+uBw+PM1Es80iMiZIR3HjDs7Zfj5Z7sb/HO63pfIKh5tkGZFPS1k5corgQ7ZS/6a
	 fUJlxc1tGrpwYYdc3qwIX/C8GIqTFhuAebGzWOiprrMjZdumB7yQ3lhDetPR1hiharg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731748;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=l43RnLfBtC+HbNL8XPYJ+D752QQA63MmZXmupDGGif0=;
	b=mlhjGxxnsVz7SSc31Z6qGcTKHXEjAabgkREDHGTazCVNcilWnnNXwcO0c7P4j4NFoD5d
	 Ld/grKqDMN6SGDboVpMP/O/y5jql8tCgrbOWGCS9DVb3/YwwS5nGZ3uRrGxDAcNjn4esX
	 B5ZBa34RGhK2rfH3o0BSkDR6aOwCxIumUReqcmr37lh3Hx2MbQit+ClLtGAu90AiX3vGY
	 U0I+gGHKAFLaGhYkM9p5BeIYoDE+e5v+/sCLbyBOmXiSAHcsht9pyPgO+UurGxytC3B3k
	 fR4rwrcOjYvb3NeHFAed83LpF211C+jt37LybJp7Bk5r3TK59nfDEpnet90lq9qM4pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=4tsuAjYM;
	arc=none smtp.remote-ip=113.46.200.219
Received: from canpmsgout04.his.huawei.com (canpmsgout04.his.huawei.com [113.46.200.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCEC7606A32F;
	Tue,  8 Dec 2026 12:09:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCEC7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=4tsuAjYM
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=l43RnLfBtC+HbNL8XPYJ+D752QQA63MmZXmupDGGif0=;
	b=4tsuAjYM9ZcsQD7CV/a59btvv36eyaqtQ+ZGzIOuelkuscGFIjNDZ+2QZapWZNgfqhasZ827L
	rbpBvQOVU614nnUKcXmru3871nMY5FdgrvFcBXMeIf4RDbkog21jwUeM64Fa9e+Oljqe1vVY3nk
	bDoDZCxD5l60nnKDRbZ6HK4=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jkHlj1Gxcz1prMt;
	Tue,  8 Dec 2026 20:07:29 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id D09B240579;
	Tue,  8 Dec 2026 20:08:56 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 20:08:55 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <tony.luck@intel.com>, <reinette.chatre@intel.com>, <ben.horgan@arm.com>,
	<Dave.Martin@arm.com>, <james.morse@arm.com>, <babu.moger@amd.com>,
	<fustini@kernel.org>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <bp@alien8.de>, <tan.shaopeng@fujitsu.com>,
	<gshan@redhat.com>, <jic23@kernel.org>, <fenghuay@nvidia.com>,
	<will@kernel.org>, <zengheng4@huawei.com>, <x86@kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH v8 7/8] fs/resctrl: Mark an RMID dirty without arming the limbo handler
Date: Tue, 8 Dec 2026 20:08:52 +0800
Message-ID: <20261208120853.4042454-8-ruanjinjie@huawei.com>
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

add_rmid_to_limbo() marks the RMID dirty in every domain and arms the
limbo worker on each domain that had no busy RMID. A later change needs
to mark every RMID dirty without arming the worker, since it restarts
the handler itself.

Split limbo_add_entry() out of add_rmid_to_limbo(), symmetric with
limbo_release_entry(), and leave arming the worker to add_rmid_to_limbo().

Suggested-by: Reinette Chatre <reinette.chatre@intel.com>
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 fs/resctrl/monitor.c | 44 +++++++++++++++++++++++++++++++-------------
 1 file changed, 31 insertions(+), 13 deletions(-)

diff --git a/fs/resctrl/monitor.c b/fs/resctrl/monitor.c
index f85d698d9120..40e93ee91f3e 100644
--- a/fs/resctrl/monitor.c
+++ b/fs/resctrl/monitor.c
@@ -113,6 +113,31 @@ static inline struct rmid_entry *__rmid_entry(u32 idx)
 	return entry;
 }
 
+/* Mark an RMID dirty in every domain, without arming the limbo handler. */
+static void limbo_add_entry(struct rmid_entry *entry)
+{
+	struct rdt_resource *r = resctrl_arch_get_resource(RDT_RESOURCE_L3);
+	struct rdt_l3_mon_domain *d;
+	u32 idx;
+
+	lockdep_assert_held(&rdtgroup_mutex);
+
+	/* Walking r->domains, ensure it can't race with cpuhp */
+	lockdep_assert_cpus_held();
+
+	idx = resctrl_arch_rmid_idx_encode(entry->closid, entry->rmid);
+
+	entry->busy = 0;
+	list_for_each_entry_rcu(d, &r->mon_domains, hdr.list, lockdep_is_cpus_held()) {
+		set_bit(idx, d->rmid_busy_llc);
+		entry->busy++;
+	}
+
+	rmid_limbo_count++;
+	if (IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID))
+		closid_num_dirty_rmid[entry->closid]++;
+}
+
 static void limbo_release_entry(struct rmid_entry *entry)
 {
 	lockdep_assert_held(&rdtgroup_mutex);
@@ -328,31 +353,24 @@ static void add_rmid_to_limbo(struct rmid_entry *entry)
 {
 	struct rdt_resource *r = resctrl_arch_get_resource(RDT_RESOURCE_L3);
 	struct rdt_l3_mon_domain *d;
-	u32 idx;
 
 	lockdep_assert_held(&rdtgroup_mutex);
 
 	/* Walking r->domains, ensure it can't race with cpuhp */
 	lockdep_assert_cpus_held();
 
-	idx = resctrl_arch_rmid_idx_encode(entry->closid, entry->rmid);
-
-	entry->busy = 0;
+	/*
+	 * For the first limbo RMID in the domain, set up the limbo worker.
+	 * has_busy_rmid() is how a domain with no RMID in limbo is found,
+	 * so arm its worker before limbo_add_entry() marks this RMID busy.
+	 */
 	list_for_each_entry_rcu(d, &r->mon_domains, hdr.list, lockdep_is_cpus_held()) {
-		/*
-		 * For the first limbo RMID in the domain,
-		 * setup up the limbo worker.
-		 */
 		if (!has_busy_rmid(d))
 			cqm_setup_limbo_handler(d, CQM_LIMBOCHECK_INTERVAL,
 						RESCTRL_PICK_ANY_CPU);
-		set_bit(idx, d->rmid_busy_llc);
-		entry->busy++;
 	}
 
-	rmid_limbo_count++;
-	if (IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID))
-		closid_num_dirty_rmid[entry->closid]++;
+	limbo_add_entry(entry);
 }
 
 void free_rmid(u32 closid, u32 rmid)
-- 
2.34.1

