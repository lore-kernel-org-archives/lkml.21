Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874459;
	b=AcGeiDw8BzzzRnqBAWe9oD8GSObzXrVEBSGN6EbIuibq6D2+FlO8EfJRfmEAeYpoBMOw
	 STeoJ/DxEFWJ6Yz5PGoQ3Vgj6Yh7mBzi/RA8xiQCgLKHhKcbTr6sxdGpHtH6X8iWogPs7
	 bxoyYnKVAfVNb6JaY3v6PDY89Kfjo11bUWHC/dHxpjueEut5UwmtCJhtsrwQ2oZ0vJ+Dh
	 1zq+omFt9dv9lW74lTHLBlTT+6qPTUlqHs0XeTSuTfqtZzdSfvaOrvOe33SwXEj2adDsY
	 K6X8GpylMbwBlpg3DN1Dv5wt9bCx5nsms5PA6SS5swJo5WJBD5KHxWhbysgnHOmnLaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874459;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=6/rnzJH5AEGdjn6rvp7bIKy0+h7NW6C0XhlRTm2dRhg=;
	b=rjkoGZsQYv4zCOMRJuEfLytuy5EH61vwa2kX+gGDur1oLXeQlxwEITTc+/Lx62Wixeob
	 3D6A6FL69KclsgTYQ2ebJ9u7KyjUZb1XAZzAu5QjXMprNtVEVwsdSYESi5kuoJueLD+Dx
	 TJblgLsnFssHoe3DUztDyGwhQ7P26/X7h57RwewSYRtGoWNtfee1Sz1YHqR3xW4sbd0Cu
	 B7GdIadN6sIqISvVPuawwzuhv8OS5aaifNx2xewMLFxyHqo5mJ2DTqb5oj67wx/kLgByd
	 T5PUuLrmnNdJfh5MaD8hAl0DpXnl1wsdDK9/cmifDEjp8HzQvob4fXURVpM7K4WRoYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b="4z/8SY9j";
	arc=none smtp.remote-ip=113.46.200.223
Received: from canpmsgout08.his.huawei.com (canpmsgout08.his.huawei.com [113.46.200.223])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26281606A335;
	Thu, 10 Dec 2026 03:47:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26281606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=4z/8SY9j
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=6/rnzJH5AEGdjn6rvp7bIKy0+h7NW6C0XhlRTm2dRhg=;
	b=4z/8SY9jQ4nRIRGAQ0AqV5qEkRqURGm7Dz4AKPy/ylfv4ZXyX/9oeUJWcLX7sT9DwHFmX87iw
	GDocGre+KCv1Jcmgpoyc3U3PmBs0itcwwDaCdPGx9snxZkFItVT3RK0IUjLtp5XYmBHYqdjkVPJ
	AOgkkLZEBjKmBY4JGqu8GGk=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout08.his.huawei.com (SkyGuard) with ESMTPS id 4jlJX82GsYzmVCs;
	Thu, 10 Dec 2026 11:46:00 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id B2D7D4055B;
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
Subject: [PATCH v9 7/8] fs/resctrl: Separate marking an RMID busy from arming the limbo handler
Date: Thu, 10 Dec 2026 11:47:37 +0800
Message-ID: <20261210034738.4151622-8-ruanjinjie@huawei.com>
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

add_rmid_to_limbo() puts a freed RMID in limbo by marking it busy in
every monitor domain. It also starts the limbo handler a second later
on each domain that had no RMID in limbo yet to give the occupancy of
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
v9:
- Reword the subject and the changelog: the helper marks an RMID busy
  but is not symmetric with limbo_release_entry(), and the change is
  preparation for batching rather than something "a later change"
  needs (Reinette).
---
 fs/resctrl/monitor.c | 33 +++++++++++++++++++++++++--------
 1 file changed, 25 insertions(+), 8 deletions(-)

diff --git a/fs/resctrl/monitor.c b/fs/resctrl/monitor.c
index 23621a7a01e6..dcc6e8db4e85 100644
--- a/fs/resctrl/monitor.c
+++ b/fs/resctrl/monitor.c
@@ -324,7 +324,8 @@ int alloc_rmid(u32 closid)
 	return entry->rmid;
 }
 
-static void add_rmid_to_limbo(struct rmid_entry *entry)
+/* Mark an RMID dirty in every domain, without arming the limbo handler. */
+static void limbo_add_entry(struct rmid_entry *entry)
 {
 	struct rdt_resource *r = resctrl_arch_get_resource(RDT_RESOURCE_L3);
 	struct rdt_l3_mon_domain *d;
@@ -339,13 +340,6 @@ static void add_rmid_to_limbo(struct rmid_entry *entry)
 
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
@@ -355,6 +349,29 @@ static void add_rmid_to_limbo(struct rmid_entry *entry)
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
+	 * This has to happen before limbo_add_entry() sets the busy bits.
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

