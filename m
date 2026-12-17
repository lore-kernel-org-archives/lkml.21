Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494909;
	b=vZrBrJJkJVICbDEShvejaQMtFMj4NIayw3FRvkMKLJ4hGhohFMvC5YK9pg5EajNQsg07
	 GyQZCfAuEnKamLCxdvlrAfdMro5CveiFV/wry1HLzuDWQr5JzbhQUEHSKCk72l2AsKknR
	 3kSoruTh6/KkgT0d+2pGrtXkrhJdc3YIEXu7x5wqirlGmo/+EI3pzFpvTXCh6KG6nfLBc
	 A83vdnft7iufQHe5dGIGkSC/ZNXz7hJyZovY5W3XiVSpbyhH7Zwlq9PDF0LlWRhIiAAYR
	 fc7GglINrPyX16iw+2OeZbYs+J9cOXyuA8imEodJ/W+X1OtWf/crLVZ+WHwrCsMymnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494909;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=abTiEglmXK6CMoKwgJrKLQRT84+X6YBJnQV0UOv9sUI=;
	b=SGwixhqBNIbmwC3Uu9C59C9qS5sZ1aejjAYAq+/DWx2U5ZbbfzakS6WwHQe6sRWu69lo
	 Gk1hgbup0Gt4AsyZs6WGeETmq04BDqbmw2NHybQr4VsK95G7C7OAsXNOPynYqw7mGs46t
	 Riqe7Z1LneGaC9i19xqVLO7YkyRyI4cRUDFjwnHDCOLSHwuPcQDn968PyA4wQJ+vyvum0
	 WRxH5bGirjTVg4W+hO3EL69E0ceOEytKNi4Qt9S7Ml3Abmzm56g8BZgHOg4+HDUIjXF+o
	 mBvRYu9pQ6T/Cv2f+yDKg/6/AimMqiyBOF0boywvyRcWD5/DIa4cR8tn966LWRC5mrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=uD86fcbS;
	arc=none smtp.remote-ip=113.46.200.219
Received: from canpmsgout04.his.huawei.com (canpmsgout04.his.huawei.com [113.46.200.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3857A606A69C;
	Thu, 17 Dec 2026 08:08:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3857A606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=uD86fcbS
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=abTiEglmXK6CMoKwgJrKLQRT84+X6YBJnQV0UOv9sUI=;
	b=uD86fcbSEO27AqN190fivD+uRpSNZn9RTuB0bzWVyuiI1HrqTaiuIdhNcr34IVXCxcndhjvu/
	D/vaqQJ6sdzISNzxzAO/Byhm0MAaqU6HFKC8JM3oZR7WI1ihviIu1s4azdmu+66jFxvAOFwpIMZ
	Bwi8+oWH4UvNUBRrRsyRALw=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout04.his.huawei.com (SkyGuard) with ESMTPS id 4jqjzr13Xqz1prLB;
	Thu, 17 Dec 2026 16:06:48 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 0BD1A20333;
	Thu, 17 Dec 2026 16:08:21 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 16:08:20 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <tony.luck@intel.com>, <reinette.chatre@intel.com>, <ben.horgan@arm.com>,
	<Dave.Martin@arm.com>, <james.morse@arm.com>, <babu.moger@amd.com>,
	<fustini@kernel.org>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <bp@alien8.de>, <tan.shaopeng@fujitsu.com>,
	<zengheng4@huawei.com>, <jic23@kernel.org>, <tglx@kernel.org>,
	<vikas.shivappa@linux.intel.com>, <will@kernel.org>, <gshan@redhat.com>,
	<x86@kernel.org>, <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH v10 04/10] fs/resctrl: Clear the CDP state after the cleanup
Date: Thu, 17 Dec 2026 16:08:10 +0800
Message-ID: <20261217080816.1253135-5-ruanjinjie@huawei.com>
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

To support CDP, resctrl halves the number of CLOSIDs available to
resource groups and gives each remaining CLOSID two hardware
configurations instead of one, distinguished by index: 2 * CLOSID for
data and 2 * CLOSID + 1 for code. Without CDP a CLOSID has a single
configuration, at index CLOSID. Every architecture computes these
indices the same way.

Unmounting clears the CDP state before it undoes what the groups were
given, so the cleanup computes index CLOSID where the group was set up
with 2 * CLOSID and 2 * CLOSID + 1. The group's two configurations are
left in place and index CLOSID is cleared instead, which with CDP
enabled is a configuration of a different CLOSID.

Only MPAM can reach this today. Of everything the cleanup has to undo,
MPAM addresses only the MBM counter assignment by the translated CLOSID,
and it only began doing so when it implemented assignable counters. x86
addresses its counters by RMID alone.

Nothing visible goes wrong. resctrl keeps its own record of the counter
assignments, discards it on unmount and only reads a counter it has
assigned, and each new assignment overwrites the architecture's mapping.
The architecture is still left holding assignments that resctrl no
longer knows about.

Clear the CDP state after the cleanup, so that the cleanup runs with the
CDP state the groups were set up under.

Fixes: 6e0e538a75ce ("arm_mpam: resctrl: Add resctrl_arch_config_cntr() for ABMC use")
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Reviewed-by: Reinette Chatre <reinette.chatre@intel.com>
---
v7:
- State that the stale assignments have no visible effect (Ben).
- Drop the stable tag, as nothing visible goes wrong.
v6:
- Describe the CDP indices as resctrl filesystem behavior that applies
  to every architecture, and the flow instead of the code (Reinette).
- Drop the stable version range, the Fixes tag already gives it.
---
 fs/resctrl/rdtgroup.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index 208382306bc6..8aafabf02138 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -3150,13 +3150,19 @@ static void resctrl_unmount(void)
 	cpus_read_lock();
 	mutex_lock(&rdtgroup_mutex);
 
-	rdt_disable_ctx();
-
 	/* Put everything back to default values. */
 	for_each_alloc_capable_rdt_resource(r)
 		resctrl_arch_reset_all_ctrls(r);
 
 	resctrl_fs_teardown();
+
+	/*
+	 * Clear the CDP state after the cleanup. The CDP state decides
+	 * which hardware configuration a CLOSID refers to, so the teardown
+	 * must run with the state the configuration was created under.
+	 */
+	rdt_disable_ctx();
+
 	if (resctrl_arch_alloc_capable())
 		resctrl_arch_disable_alloc();
 	if (resctrl_arch_mon_capable())
-- 
2.34.1

