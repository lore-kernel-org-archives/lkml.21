Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494913;
	b=vYf3WLA6zWp5aSscrnilaRrQVEUYxgUU6wOvYJRFSXLp++ZNP/t45RUJ+dSKifpjJRv3
	 I66N96SzpNoXV3c5f320pae+z/tTIw1Wd3kp2HZw5vsR1EvnLBd3lE8mrMCdP/MJJngS1
	 O5nGlQplTUX6WbW06HGq9umJtJFmA0YJa3storzB4Ar3s9Q4rrUI4Ta5asi7U/VkvOxg2
	 8BOhA2L362lG6kCk7t8WN5gvxKlPRO2jP7CqWba2KJ9FYzrqgEwunOZeHeGDucOzgnCfX
	 I5e3j+8bNb9Xc8EXJiiCoK02CWyTyoMcZgbVCB6l9TWeJhMyimTm9GEBTF89E5NSFAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494913;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=2T7z5dZCTKIwEDFigLxvMclr4Ac229BgKKxIR8SGrnI=;
	b=fJ9P89HeYOV+8/xeqoiDYVmx1RYUdcx+LUmQfwGaG9TjvB4yvHsK6b9a24q/ekUj6OCH
	 K7ny+Ff6wkfVOmctduD8nuTpRMgb34R8ubPe1LXIvD7C2mxH4PQUAmO08hMlVT8NWXVM4
	 b6goC6wxgKPgdXfibHSgjo+K2zQHl5co+C50qPT6W+kjJKOgb0HEzkdd70SkI2SVx1V8F
	 loBVG9tVBcRUsv3xpG9eoO0dMyLb5RZTzN6F68ZqtuSaAyIOU4ZFopYgrKqIEbeEsssYG
	 Rl6C7KbC0uaxx9+XfMgXnNRIWruFevudjCb8n0BVG4VMxojJobrVnTnhNbsdB7I/XQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=b2fVGP3e;
	arc=none smtp.remote-ip=113.46.200.223
Received: from canpmsgout08.his.huawei.com (canpmsgout08.his.huawei.com [113.46.200.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A58A606A69B;
	Thu, 17 Dec 2026 08:08:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A58A606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=b2fVGP3e
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=2T7z5dZCTKIwEDFigLxvMclr4Ac229BgKKxIR8SGrnI=;
	b=b2fVGP3eyiWId2bwhoIZQ19OuRa8CsfyV0cPuA/MTDBaEZb6y8sVNlX01GBZwjIOOF4hJG8jz
	dli57QdlV/2fsWbgozqxR3QPjOKe8PrXcUpIE9OXdBQ92vzoQb6UCc4aCekTem3fo7B2KOBC2PJ
	B/sr6P4qlxfUH1mL8BJ5/Uk=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jqjzm09ljzmVCr;
	Thu, 17 Dec 2026 16:06:44 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id D9BA940563;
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
Subject: [PATCH v10 08/10] fs/resctrl: Separate marking an RMID busy from arming the limbo handler
Date: Thu, 17 Dec 2026 16:08:14 +0800
Message-ID: <20261217080816.1253135-9-ruanjinjie@huawei.com>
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

add_rmid_to_limbo() puts a freed RMID in limbo by marking it busy in
every monitor domain. It also starts the limbo handler a second later
on each domain that had no RMID in limbo yet, to give the occupancy of
a freshly freed RMID time to drop.

Putting many RMIDs in limbo at once, such as every RMID when a mount
changes the CDP state, needs them marked busy without starting the
limbo handler for each one. When they are all in place the handler can
be started once, without that delay. add_rmid_to_limbo() always does
both.

Split marking an RMID busy out of add_rmid_to_limbo() into
limbo_add_entry(), in preparation for that. Leave starting the handler
in add_rmid_to_limbo() so that freeing an RMID behaves as before.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
v10:
- Mark an RMID "busy", not "dirty", in the limbo_add_entry() comment to
  match the subject and the busy count, and fix a comma typo (Reinette).
v9:
- Reword the subject and the changelog: the helper marks an RMID busy
  but is not symmetric with limbo_release_entry(), and the change is
  preparation for batching rather than something "a later change"
  needs (Reinette).
- Link to v8: https://lore.kernel.org/all/20261208120853.4042454-9-ruanjinjie@huawei.com/
---
 fs/resctrl/monitor.c | 34 ++++++++++++++++++++++++++--------
 1 file changed, 26 insertions(+), 8 deletions(-)

diff --git a/fs/resctrl/monitor.c b/fs/resctrl/monitor.c
index 9ef2e31f1f6b..910297ac2886 100644
--- a/fs/resctrl/monitor.c
+++ b/fs/resctrl/monitor.c
@@ -324,7 +324,8 @@ int alloc_rmid(u32 closid)
 	return entry->rmid;
 }
 
-static void add_rmid_to_limbo(struct rmid_entry *entry)
+/* Mark an RMID busy in every domain, without arming the limbo handler. */
+static void limbo_add_entry(struct rmid_entry *entry)
 {
 	struct rdt_resource *r = resctrl_arch_get_resource(RDT_RESOURCE_L3);
 	struct rdt_l3_mon_domain *d;
@@ -349,13 +350,6 @@ static void add_rmid_to_limbo(struct rmid_entry *entry)
 
 	entry->busy = 0;
 	list_for_each_entry_rcu(d, &r->mon_domains, hdr.list, lockdep_is_cpus_held()) {
-		/*
-		 * For the first limbo RMID in the domain,
-		 * setup up the limbo worker.
-		 */
-		if (!has_busy_rmid(d))
-			cqm_setup_limbo_handler(d, CQM_LIMBOCHECK_INTERVAL,
-						RESCTRL_PICK_ANY_CPU);
 		set_bit(idx, d->rmid_busy_llc);
 		entry->busy++;
 	}
@@ -365,6 +359,30 @@ static void add_rmid_to_limbo(struct rmid_entry *entry)
 		closid_num_dirty_rmid[entry->closid]++;
 }
 
+static void add_rmid_to_limbo(struct rmid_entry *entry)
+{
+	struct rdt_resource *r = resctrl_arch_get_resource(RDT_RESOURCE_L3);
+	struct rdt_l3_mon_domain *d;
+
+	lockdep_assert_held(&rdtgroup_mutex);
+
+	/* Walking r->domains, ensure it can't race with cpuhp */
+	lockdep_assert_cpus_held();
+
+	/*
+	 * For the first limbo RMID in the domain, set up the limbo worker.
+	 * has_busy_rmid() is how a domain with no RMID in limbo is found,
+	 * so arm its worker before limbo_add_entry() marks this RMID busy.
+	 */
+	list_for_each_entry_rcu(d, &r->mon_domains, hdr.list, lockdep_is_cpus_held()) {
+		if (!has_busy_rmid(d))
+			cqm_setup_limbo_handler(d, CQM_LIMBOCHECK_INTERVAL,
+						RESCTRL_PICK_ANY_CPU);
+	}
+
+	limbo_add_entry(entry);
+}
+
 void free_rmid(u32 closid, u32 rmid)
 {
 	u32 idx = resctrl_arch_rmid_idx_encode(closid, rmid);
-- 
2.34.1

