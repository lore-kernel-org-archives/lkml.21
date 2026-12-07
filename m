Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796622246;
	b=gMKsPa+fneEVCqBdWAOuiZPp0zoKa7Ktta29Rggh2eClGKuGFi8XNilFA920OLWJy5H/
	 Dss/87F0kv+oV+MiLkLPVrAt/XOjxZVbkEXgEisK9RXWQo7aAmAb4Qa6+T83Dnk2kDJYF
	 MZIP/x0EYJYPFgp8mrW/FUbK9WNgrnFgt3qi1uZV+rEKfBEqey4s7zGJKAr06MPjwahSD
	 v6Rt9r7u9Fg6/bS5C/jE1J8i3+/mTA2CMO3EWuFdnf7Ts8F4FMK5Brur7E/vAFih9Ws+N
	 GIZyI44lr38RnwpcL8HTqLgSgP1M0WQVt07m3e35Rfag4QxJFEqHvFX+QaQqfB+xykA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796622246;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=f6nXTkdCjGbVZUsKMLKi75OkBQV1UooQUbXvFSuE7Ro=;
	b=EBUPr+Qwu5R3mYWT23tF4j+P2kLM9W0hE+ui2VTPPwYrskVVaIfml/wGdJIf5WQzRTwc
	 aGTrFArtLio2Wenbe01sToPFaK0UQ+SEW76/V+19dDBQpcKBK6Pr/Pvcri7FID3Q23TRE
	 lTALtEmmt4XRglNYCXuBH3p00F8YfVNRpq/UvIsieNZlI70JRzcojjBOif23ULfG1QhXS
	 oGekoB/RwzbeScNijtnsWFR/HeoTTPb+OrwaoJQWI7RSpXUMC64l2PJkSG4dAHivTjOv9
	 KBv1vbuVzTNO1PMQkWazD0luLhCYhbENNREU6NunQ/Q7nxQnQWC6Puyhsqskiqyk3KQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=pN6ahmES;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.48
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012048.outbound.protection.outlook.com [52.101.43.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BC17606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:44:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BC17606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=pN6ahmES
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KYhxMOjgLgsK8vKlglH/mTaLDJlwGHsE8EPBoryWPIvDAO1ZcNKf+GC1xnWRS1ruSbgYJ6Jqd5nSMEu2JuhzDgIjUa6Ptn7V2fv+0sGIsxsBCWH6JutVbQyr8Wn8k1m2Ui6Tn7h6qeQ4bq43GdubFYuZl+Swo/tPHliLdoPSjDIyxMkKMTgPgx7r+vKhRXqQ8mBRuti9iHJ+GVzgK6KOboUzVpX4T+1birQZQ4//ADMwFS06Xc6/C5S/PxoHxquaQvvdmOR/+N+wm+yKyA4Mv2zqtzn4pKr2eZ58zQksK8T5Bqw74dVLY7rwfoOW87RG5Rz3vh0HzZFpbyhxqmLQMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=f6nXTkdCjGbVZUsKMLKi75OkBQV1UooQUbXvFSuE7Ro=;
 b=iCXkCfckfqUyn26LLPZkAcDM2UysrWRcU1NlqmbzKiFHl5/q8yjKGJ8OYvsd4/UUVuyGO1gLIR5QNagkAytwtA6TavPCZzrecbXc3AF2OvoLrQ4u8Lc/ta0HNKjfjyFdhhsew4Jk/T4bTQ7fa4FH8Z/3/ZhsgE3zHECgCygC6U7IliIbTge5mIEz5dmkAE2gVlz/Ey2xk5I5LuU1IULZ1Kgt0QafQxNg1Kcfh0DAN7rE2TnwIfUQs4Ol7yn4b7eAYjXpoPHFhfhlN+AR2NtcJnCpNZtaxya9yeSTiFZGmHDOoj+dyRbZz1I4/jtH8SF92SYjDaUEMWMXCEdlvWEPog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=f6nXTkdCjGbVZUsKMLKi75OkBQV1UooQUbXvFSuE7Ro=;
 b=pN6ahmESY9Crak+YkSiCzsTTjoSzQlX9DyZWrt6+9lRnU1Pc2ivpOzQN8MONlR8Ampw49KKf1gBTHrscVUDO76hqTrSZOKro3duVC8fnQe96KujgwxGr4jXNefxMd4xtDCCaviXL6Nt5sswp7uArnqosnJEr+Vq6GaHxypItv7c=
Received: from MW4PR03CA0311.namprd03.prod.outlook.com (2603:10b6:303:dd::16)
 by SA1PR12MB6678.namprd12.prod.outlook.com (2603:10b6:806:251::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 05:43:59 +0000
Received: from MWH0EPF000A6735.namprd04.prod.outlook.com
 (2603:10b6:303:dd:cafe::4) by MW4PR03CA0311.outlook.office365.com
 (2603:10b6:303:dd::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 05:43:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MWH0EPF000A6735.mail.protection.outlook.com (10.167.249.27) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 05:43:58 +0000
Received: from BLR-L-BHARARAO.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 23:43:53 -0600
From: Bharata B Rao <bharata@amd.com>
To: <linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>
CC: <jic23@kernel.org>, <gourry@gourry.net>, <rientjes@google.com>,
	<weixugc@google.com>, <ying.huang@linux.alibaba.com>, <dave@stgolabs.net>,
	<yiannis@zptcorp.com>, <kinseyho@google.com>, <joshua.hahnjy@gmail.com>,
	<yuanchu@google.com>, <linyongting@bytedance.com>, Bharata B Rao
	<bharata@amd.com>
Subject: [RFC PATCH v0 2/4] mm: migrate: Add promote_misplaced_memcg_folios()
Date: Mon, 7 Dec 2026 11:13:16 +0530
Message-ID: <20261207054318.416224-3-bharata@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207054318.416224-1-bharata@amd.com>
References: <20261207054318.416224-1-bharata@amd.com>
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
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000A6735:EE_|SA1PR12MB6678:EE_
X-MS-Office365-Filtering-Correlation-Id: 67ab1fc3-80ba-4779-cfeb-08df542516e6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|7416014|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	FRIzqzCiR1JR1eg5vERxXCT4zWttMsnR6wqy6MgwpyjCZ4N0pXf1Rjgl6pga6aeRKQCGtX08S2lnw/XmdjjIrNW4utELYv54sqrosKAq38Uqlk7hAqj/+98oepYu3jp7jziFyeHrvlKf2vq8NORLYTpzYtYgDH+/vvlGX9MVhL6rwryCoM6VQmygV0nCDfGZ3ec2UEtdwVIiCBCv3gamgE0OUiaJNXSC9Mndxuwyi4e9GOBRE3UhpCKDe7hWMxaX5oRZVeV5tYdkJVco87rkMQorojHpXgWo1wu59Le5/0PdyIWTYbnWLCSbKPdQoTLHmQ8p8PkR/T1Ap6QcUPpZteic1MWYZrxJbjdXgT31zrRpHK6Wxz60LRJ4naC8qkIPLccsdl5+HOVieY+aZ478HO+im2fx4RTTpb7hLDtvYROYfljJVOcKqRa5lKx1gyKUdbn/uONo/LQrWRQcH/difUROHtx4k/oVOoRhGJHsDhTNHcP+Z2lxZ2E4iB0QhQJiWMpMVZe15HI5JyVaoU20zrMez/3j03TdlSzTLt0XrFcgveIjH9BuFyxm5CcBTYuU0YxonZMgr9Tns7HH31nPk6Y33l9EfShdzCO+suuf1BDhW5lvWyuQmPW62dKLnio8cQhy8p2sN6gTkI1jcNPXoSqXr7t0/SdkyuXWo6WBdBE0uXhif1celt6fzQQMkuOG8NNnXDE1EznAFWFQm34Htw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(7416014)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	LdSxiIt90zgjMwUXyK5L8+vo0xa4cytV4tXBTJqA835/YHtXJ5D1EaipsgaeN3uJiC5JSEBK4MmYRQ1eesvteSrogat/2HrzCdC/t9Kq3RG7xUW55hIHWOeDyr7dm1nzRxUmOgUMues5vN4K36AIcdAQ7q+DmhEtlX683G1bVQlGhIoNNEGEFxDmNqt5pHo12gNEfM6HWVGWDWIi/xnU/UdVZn/uQkYBFK4b0qRuGQGwh3ZIO+Fqj3PDpEedpQXsMebUkQop+ZGmjsZQ1lZdDs+HDJhWilNViO4d/TIZccdgNQIOU2eEj3ijxfr8VjSMVBKp4XJKxjw+Hu+RRzxepENaWA9nNQCC/0Y21eyHksr5l6oEVXMqkugAJ6AZuqopRSt/H2q0rUZpL4LXDO8r5cdk3ykJVlgqLu9bSrKLc+tJJFjdCCvc9xFs5VTXBBVP
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 05:43:58.3308
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 67ab1fc3-80ba-4779-cfeb-08df542516e6
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000A6735.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6678

From: Gregory Price <gourry@gourry.net>

This patch introduces promote_misplaced_memcg_folios(), a batch
variant of migrate_misplaced_folio(). It hands the whole list to
migrate_pages() in one call so that the unmap and TLB flush costs
are amortized across the batch instead of being paid per folio.

The caller must isolate folios beforehand using
migrate_misplaced_folio_prepare(). Additionally all the folios in the
isolated list must belong to the same memcg. On return, the folio list
will be empty regardless of success or failure.

This function will be used by pghot kmigrated thread and is intended
to be called only for batched promotion of hot pages from lower tier
nodes.

Signed-off-by: Gregory Price <gourry@gourry.net>
[Rewrote commit description, memcg awareness]
Signed-off-by: Bharata B Rao <bharata@amd.com>
---
 include/linux/migrate.h |  1 +
 mm/migrate.c            | 61 +++++++++++++++++++++++++++++++++++++++++
 2 files changed, 62 insertions(+)

diff --git a/include/linux/migrate.h b/include/linux/migrate.h
index 78424b3824c2..3bf0bada0594 100644
--- a/include/linux/migrate.h
+++ b/include/linux/migrate.h
@@ -113,6 +113,7 @@ static inline void softleaf_entry_wait_on_locked(softleaf_t entry, spinlock_t *p
 int migrate_misplaced_folio_prepare(struct folio *folio,
 		struct vm_area_struct *vma, int node);
 int migrate_misplaced_folio(struct folio *folio, int node);
+int promote_misplaced_memcg_folios(struct list_head *folio_list, int node);
 #else
 static inline int migrate_misplaced_folio_prepare(struct folio *folio,
 		struct vm_area_struct *vma, int node)
diff --git a/mm/migrate.c b/mm/migrate.c
index 72624f81cc7a..99a191f6ddd7 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -2807,4 +2807,65 @@ int migrate_misplaced_folio(struct folio *folio, int node)
 	BUG_ON(!list_empty(&migratepages));
 	return nr_remaining ? -EAGAIN : 0;
 }
+
+/**
+ * promote_misplaced_memcg_folios() - Batch variant of migrate_misplaced_folio()
+ *
+ * Attempts to promote a folio list to the specified destination.
+ * @folio_list: Isolated list of folios to be batch-promoted.
+ * @node: The NUMA node ID to where the folios should be promoted.
+ *
+ * Caller is expected to have isolated the folios by calling
+ * migrate_misplaced_folio_prepare(), which will result in an
+ * elevated reference count on the folios. All the isolated folios
+ * in the list must belong to the same memcg so that NUMA_PAGE_MIGRATE
+ * and PGPROMOTE_SUCCESS stats can be attributed correctly to the memcg.
+ *
+ * This function will un-isolate the folios, drop the elevated reference
+ * and remove them from the list before returning. This should be called
+ * only for batched promotion of hot pages from lower tier nodes.
+ *
+ * Return: 0 on success and -EAGAIN on failure or partial promotion.
+ *         On return, @folio_list will be empty regardless of success/failure.
+ */
+int promote_misplaced_memcg_folios(struct list_head *folio_list, int node)
+{
+	struct mem_cgroup *memcg = NULL;
+	unsigned int nr_succeeded = 0;
+	struct folio *first;
+	int nr_remaining;
+
+	if (list_empty(folio_list))
+		return 0;
+
+	first = list_first_entry(folio_list, struct folio, lru);
+#ifdef CONFIG_DEBUG_VM
+	{
+		struct folio *f;
+
+		rcu_read_lock();
+		list_for_each_entry(f, folio_list, lru)
+			VM_WARN_ON_ONCE(folio_memcg(f) != folio_memcg(first));
+		rcu_read_unlock();
+	}
+#endif
+	memcg = get_mem_cgroup_from_folio(first);
+
+	nr_remaining = migrate_pages(folio_list, alloc_misplaced_dst_folio,
+				     NULL, node, MIGRATE_ASYNC,
+				     MR_NUMA_MISPLACED, &nr_succeeded);
+	if (nr_remaining)
+		putback_movable_pages(folio_list);
+
+	if (nr_succeeded) {
+		count_vm_numa_events(NUMA_PAGE_MIGRATE, nr_succeeded);
+		count_memcg_events(memcg, NUMA_PAGE_MIGRATE, nr_succeeded);
+		mod_lruvec_state(mem_cgroup_lruvec(memcg, NODE_DATA(node)),
+				 PGPROMOTE_SUCCESS, nr_succeeded);
+	}
+
+	mem_cgroup_put(memcg);
+	WARN_ON(!list_empty(folio_list));
+	return nr_remaining ? -EAGAIN : 0;
+}
 #endif /* CONFIG_NUMA_BALANCING */
-- 
2.34.1

