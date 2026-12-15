Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797327297;
	b=m+yabvGaELlsLQ4YLkYHYgIU0cgy/joUHDrrZQFpbxJkplqrtr//t7eoCdi9lEd7Lcqh
	 5UXZkd0ZunGZI5n8Q9+0rpIHYBhPiqxTIWNNcAeQFnVQmhaNekx/UCjCdeTHIzi7vEy58
	 U6y76bkBUvpIv+obOthBey1l2s+ufXdCWOO5AVm0TzoAWsX0gOIofnhvhyapTW478cqI7
	 NH4Gx8dEo8m3aaCBAcBSy4srpYARE98tTLAH/j874r5EG3mkol15w/eGB+rj4maPCiwff
	 i7kKBKvo9+xjuWoUYmRO7Y5N8n9AOMjauRvEuPY/n35yqe6nUKPr2NJrbMxyY/0t++w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327297;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=1uHCj8dge/NvDgsTbCrZVpgMqEo8Wwv3C3r3OaWQyqY=;
	b=hBXDaUeUlINJ8gn+ZXASaEC1Xia5iMIrv3Is1tLPa3oawD8qwhNQX08V+ucCAg6Ewmkh
	 qKh+y8G8ghAQ/x//v0B9vc1kRfp1JOgcA8XY4YC817xhcLSx/OtR94aXecoCAMEc3ohqj
	 kAOItEF8Dnb4J3z8i1RrCv5as3EVVESna+Z+gB1zaKgwfB6jbFKr0wIVwiAdUKpmZrmdg
	 uDoAakdh+9cZndnETQQDjJW5rptLZ95s5wJUyCK8PLTg9VvsMp+1yIymgFZbQZ/pcs+Ou
	 PSz86HFAy8jNcYm7EqJYDyjORdNkZgz65TnnUe/j5puqU91fGloL2BZi54bq9tueq9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VIjH04fX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.66
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013066.outbound.protection.outlook.com [40.93.196.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9011606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9011606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VIjH04fX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HbYaC51o9tQ6SSSA7xfxPefzGhny2KafpcK5ZnTUFMR+3SF8eDmD8LI+a/bk3ECqA4c0rJSkS8jlhlnsPqOCnwwnS2CRilRXaufVdZFys29FE3mi30IszxKQc96fLkY17QYqQs7t4oY4eJAdlOshiDgrHouPgK29BB/Rund8catZOgzyaDSy35Bm0LHaQKnWSmGmU2Ek4Co3ER7YWg+nWATsgGRWp9+eRxdX6cRd0Gx6KwsW9fSvZrTQZ6XmUq1/E6i0lAyU4pHhqo9PNQToj2tjvaOdPqrm+4Yv8Og10YQhw2pPFb5DiGYrHTKcCrJi6exLcSd55DJDVMoZ9RVHXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1uHCj8dge/NvDgsTbCrZVpgMqEo8Wwv3C3r3OaWQyqY=;
 b=YiPkn4u3qLBOquL4AduVNXn2lzf6a+CH/u86SC45UUoV0I2ripPQof6KwP+bKfsRSyurzO/zNbYrLqZ5QbjT8smTc6P+2znJtUiXNX6wss58IzbaqW6NYW+BJ0zzmkNruvwh2xRibYUWl2tX+vF3JwGMqYo3paXFCKAscFHKkKrbE3s7WzkhC6oykfdAe/rIHzj+CkXfeFlZINPxQ3vCPxBsijxZ6r99wv53AxCrC+MNZWCTCJBRXxuvLeLpX/3Nc1Hf9nYVZ2xPahoBDsahsQMMVdfRnzCHwqB0UhynMJKDVsa9yJ1s4EtHSi/1KferHLlcrx34ln/i0JrKWh+6Fw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=google.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1uHCj8dge/NvDgsTbCrZVpgMqEo8Wwv3C3r3OaWQyqY=;
 b=VIjH04fXaHqXq/KAJlsER3izlWIvo7+6+w5dbLqce9M6FFySHn/8/kEB/ljP5n9vQGLFVOEhyzIRVf9RxOcz29vqsSmERUo71/oi0VYfiPaI8ay+keeRC+WtIWaoLKV7nfVIfUFAqdlnCH2AJE/WWgHfJDfn/JpIkLxZr0Sat1w=
Received: from BYAPR06CA0023.namprd06.prod.outlook.com (2603:10b6:a03:14b::45)
 by CYYPR12MB8751.namprd12.prod.outlook.com (2603:10b6:930:ba::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 09:34:51 +0000
Received: from BY1PEPF0001AE1C.namprd04.prod.outlook.com
 (2603:10b6:a03:14b:cafe::a5) by BYAPR06CA0023.outlook.office365.com
 (2603:10b6:a03:14b::45) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 15
 Dec 2026 09:34:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BY1PEPF0001AE1C.mail.protection.outlook.com (10.167.242.105) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 15 Dec 2026 09:34:51 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 15 Dec
 2026 03:34:48 -0600
Received: from [10.136.40.217] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 15 Dec 2026 03:34:40 -0600
Message-ID: <b615e46e-ba9c-475e-9283-4e55f9bab98b@amd.com>
Date: Tue, 15 Dec 2026 15:04:34 +0530
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v34 14/14] sched/proxy: Add deactivated (sleeping) owner
 handling to find_proxy_task()
To: John Stultz <jstultz@google.com>
CC: Peter Zijlstra <peterz@infradead.org>, LKML
	<linux-kernel@vger.kernel.org>, Juri Lelli <juri.lelli@redhat.com>, Valentin
 Schneider <valentin.schneider@arm.com>, Connor O'Brien <connoro@google.com>,
	Ingo Molnar <mingo@redhat.com>, Thomas Gleixner <tglx@linutronix.de>, Vincent
 Guittot <vincent.guittot@linaro.org>, Valentin Schneider
	<vschneid@redhat.com>, Suleiman Souhlal <suleiman@google.com>, Andrea Righi
	<arighi@nvidia.com>, Johannes Weiner <hannes@cmpxchg.org>, Metin Kaya
	<Metin.Kaya@arm.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven
 Rostedt <rostedt@goodmis.org>, Zimuzo Ezeozue <zezeozue@google.com>, Waiman
 Long <longman@redhat.com>, Boqun Feng <boqun.feng@gmail.com>, "Paul E.
 McKenney" <paulmck@kernel.org>, Joel Fernandes <joelagnelf@nvidia.com>, Qais
 Yousef <qyousef@layalina.io>, Xuewen Yan <xuewen.yan94@gmail.com>, kuyo chang
	<kuyo.chang@mediatek.com>, hupu <hupu.gm@gmail.com>, Zhan Xusheng
	<zhanxusheng@xiaomi.com>, "zhidao su (Xiaomi)" <soolaugust@gmail.com>, Hui Su
	<sh_def@163.com>, "Shubhang Kaushik (Ampere)" <sh@gentwo.org>,
	<kernel-team@android.com>
References: <20261202035248.1210026-1-jstultz@google.com>
 <20261202035248.1210026-15-jstultz@google.com>
 <20261211163400.GF2668804@noisy.programming.kicks-ass.net>
 <CANDhNCrcruBpooqLgvdQgisZzcqy-+QSEWBQtJv1=fu75a4Q_g@mail.gmail.com>
 <525e8e49-f74d-42db-ad43-96fd13c146bf@amd.com>
 <CANDhNCrZnA93dMCxNb0auqaH=HpO9UUzXjEYgNQWLjD=qZ0Afw@mail.gmail.com>
Content-Language: en-US
From: K Prateek Nayak <kprateek.nayak@amd.com>
In-Reply-To: <CANDhNCrZnA93dMCxNb0auqaH=HpO9UUzXjEYgNQWLjD=qZ0Afw@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0001AE1C:EE_|CYYPR12MB8751:EE_
X-MS-Office365-Filtering-Correlation-Id: 898949ad-e0ae-41e2-6b8e-08df5a8eab68
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|7416014|82310400026|22082099003|18002099003|10067099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261022075727099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	LNYuGxb6AMGSga54XCuaGdNmzYd3a3BW6CwtmBb6fDfVVUI5t5X7nEiZSEKzppGRzibihBTualkqXtgi8bpajaO6TeGPrtZtpBg0W8JdmutYYXzFwgG7TCengpY2Lyx7PexfpL/bxpNK3Hdj2puC7WBZd53x5vFh4e8867DKF+bfRjNx/B/Xak2ugh6ZjcmAuHibvwfw8ai81w28+a1QjlULRMsx6tUVWdQs/ykV/3T1rP7ITb+KHfajTI6vzOxCwWKtHCN1V0W903XEIUSFoTMYdQvrwse+0Dz66vwrXjwH5gnH5McjpgTbcVAzah4m4WfitTbNBqQKKK2GmTXpITIrpBqI0fYF43iIeCZKdVuJS7GYkK1sUzj/RcsYIS0KX3g7DrGWLER8A4B/tRB2BUjkoTrROlhbal+z9FOdGBirZI9xKmKf87d4P+y/FY66qpTJBfA0rqXp9MsA9+VX+FgbxZubWegO3/6RlVJsS4MRKFll+SeBzz5hjbR+mAm24Yb1081bTEyCJl+rX74GMfJlPnroCopix5pzkCUNc5P30D8ynM8lwUW7WuGaSOpOP+FroDOa/dXZxgn3gwgXOuaDoLrJKNqZY+WxYpMsrNfgdmg7p3FkABTFA1uctPaEZFsKHI2TJA5CgXLAp3TOtmuL390IsRaOXFUSAFA9q8DXOSk3tZozZuIuHSAUacCEE+ENtfzz2KdJ1lRyW0K+DA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(7416014)(82310400026)(22082099003)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022075727099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	0qV93GHo3FhLzPqplQKO9JrRuQm53XzoqpkKS4Q8Fhplia4lDlXZ1HBdGmyBR6bWQqnOrOiR2reT+OeXq3HIp7HwF6pWQ581O9AgGkhfHohz9tCLA9ljVbmrWM/vTuoaXOI5pXFJW8npU+fuFTf1rL8cFz4jX4hgP/KQotRzO+iyS/s3GaVZMI0Mv/uyLjkAtrcvvEP/0kfAcyXTkymqtaLoFFuPa2et4Z1w31sGsTokp+FGbO35e5Na+bzG1pydEMmUSUJFebM3hRwX2OWRlcnxC20h8ejdds5JTzoxIAgxkXmcYO6ZlMeHPivanqm6yFpk9N1U0usT3QLXsotDov3SnVLFXsXAuWO6b50nOtPvcfu+8AUhl0kvUFR9QvrlHc3tDq66DZkJ0jBf+9RLBmvyoEMImsgXQmwYA33wmy6ZupstwO4tro0SMBcidqEI
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:34:51.6492
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 898949ad-e0ae-41e2-6b8e-08df5a8eab68
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF0001AE1C.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR12MB8751

Hello John,

On 12/14/2026 11:56 PM, John Stultz wrote:
>> P.S. Your mileage may vary :-)
> 
> Unfortunately it falls over for me, though differently. I start seeing
> list corruption warnings and shortly after a null pointer crash:

Thanks a ton again for testing during the holidays. I think I chased
the lis corruption races using ww_mutex selftest:

- activate_blocked_donors() splices the owner->blocked_head and drop the
  owner->blocked_lock way too early. ttwu() can then concurrently try
  to remove p->blocked_head from the list while holding individual
  p->sleeping_owner->blocked_lock which leads to "stack" list
  corruption.

I've pasted the full diff with individual explanation in comments below.
I hope I've covered all (most?) edge cases this time around.

  (Tested a bit more with ww-mutex selftest and sched messaging)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 5fe234586f62..cef8649391b2 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -3975,8 +3975,8 @@ static void activate_blocked_waiter(struct rq *rq, struct task_struct *p, int en
 static void activate_blocked_waiters(struct rq *rq, struct task_struct *owner, int wake_flags)
 {
 	int en_flags = ENQUEUE_WAKEUP | ENQUEUE_NOCLOCK;
-	struct task_struct *p;
-	LIST_HEAD(stack);
+	struct task_struct *p, *tmp, *current_owner;
+	LIST_HEAD(active_donors);
 
 	if (!sched_proxy_exec())
 		return;
@@ -3987,45 +3987,77 @@ static void activate_blocked_waiters(struct rq *rq, struct task_struct *owner, i
 	if (list_empty(&owner->blocked_head))
 		return;
 
-	list_splice_tail_init(&owner->blocked_head, &stack);
-
-	/*
-	 * Now that owner is on_rq and we've 'stolen' all the waiters, drop
-	 * owner->blocked_lock to recursively wake the whole block graph.
-	 *
-	 * Notably we hold rq->lock over this entire ordeal such that there is
-	 * no concurrent scheduling to see half states and push tasks back on
-	 * the sleep list.
-	 *
-	 * Furthermore, since the primary @owner; the root of the block tree;
-	 * is now @owner->on_rq, no further sleepers will be enqueued. As
-	 * such, it is safe to drop @owner->blocked_lock.
-	 */
 	guard(inv_raw_spinlock)(&owner->blocked_lock);
 
-	owner = NULL;
-	while ((p = list_first_entry_or_null(&stack, struct task_struct, blocked_node))) {
+	/* XXX: Leads to an unnecessary lock bounce on first iteration. */
+	current_owner = owner;
+	do {
+		/*
+		 * ttwu() can remove the donors off the list it is queued on
+		 * with p->sleeping_owner->blocked_lock held. It is not safe
+		 * to drop the blocked_lock until all the tasks queued on
+		 * current_owner have been activated and their
+		 * ->sleeping_owner pointer is cleared.
+		 *
+		 * Once activated, concurrent wakeup at ttwu() will observe
+		 * p->on_rq = 1 and stall at ttwu_runnable() since we hold the
+		 * rq_lock throughout (See the comment below).
+		 */
+		guard(raw_spinlock)(&current_owner->blocked_lock);
+
+		list_for_each_entry_safe(p, tmp, &current_owner->blocked_head, blocked_node) {
+			BUG_ON(current_owner != p->sleeping_owner);
 
-		if (owner != p->sleeping_owner) {
-			if (owner)
-				raw_spin_unlock(&owner->blocked_lock);
-			owner = p->sleeping_owner;
-			raw_spin_lock(&owner->blocked_lock);
+			activate_blocked_waiter(rq, p, en_flags);
+			/*
+			 * Now that p->on_rq, clear sleeping_owner and take us
+			 * off the blocked_head.
+			 */
+			smp_wmb();
+			__proxy_remove_from_sleeping_owner(current_owner, p);
+			/*
+			 * At this point, p->blocked_head is free since we have
+			 * cleared p->sleeping_owner and p->on_rq = 1 while we
+			 * are still holding rq_lock.
+			 *
+			 * ttwu() can see one of two things:
+			 *
+			 * ttwu()
+			 *   retry:			  	activate_blocked_waiters()
+			 *   LOAD p->sleeping_owner (lockless)	  LOCK   owner->blocked_lock
+			 *   LOCK owner->blocked_lock		  STORE  p->sleeping_owner = NULL
+			 *   LOAD p->sleeping_owner (locked)
+			 *   if (lockless != locked)
+			 *   	goto retry
+			 *
+			 *   Serialized by owner->blocked_lock on both ends.
+			 *
+			 *					LOCK rq_lock
+			 * 					activate_blocked_waiters()
+			 * 					  STORE  p->on_rq = 1
+			 * ttwu()				  STORE  p->sleeping_owner = NULL
+			 *   LOAD p->sleeping_owner (NULL)	  UNLOCK owner->blocked_lock
+			 *   LOAD p->on_rq (1)
+			 *   ttwu_runnable()
+			 *     LOCK rq_lock
+			 *
+			 *  Serialized by rq_lock on both ends.
+			 */
+			list_add(&p->blocked_node, &active_donors);
 		}
 
-		list_splice_tail_init(&p->blocked_head, &stack);
-		activate_blocked_waiter(rq, p, en_flags);
 		/*
-		 * Now that p->on_rq, clear sleeping_owner and take us off the stack.
+		 * It is safe to unlock the current owner and switch to next
+		 * activated task now since all the tasks on the active_donors
+		 * list are ->on_rq = 1 and ->sleeping_owner = NULL.
 		 *
-		 * See the ordering comment in ttwu() near
-		 * proxy_sleeping_owner().
+		 * No concurrent list operations are possible for their
+		 * ->blocked_head without taking the rq_lock which we hold.
 		 */
-		smp_wmb();
-		__proxy_remove_from_sleeping_owner(owner, p);
-	}
-	if (owner)
-		raw_spin_unlock(&owner->blocked_lock);
+		current_owner = list_first_entry_or_null(&active_donors, struct task_struct, blocked_node);
+		if (current_owner)
+			list_del_init(&current_owner->blocked_node);
+	} while (current_owner);
 }
 
 static inline struct task_struct *proxy_resched_idle(struct rq *rq);
@@ -4039,7 +4071,7 @@ static inline struct task_struct *proxy_resched_idle(struct rq *rq);
  */
 static inline bool proxy_needs_return(struct rq *rq, struct task_struct *p)
 {
-	bool dequeued;
+	bool dequeued, wakeup_local = false;
 
 	/*
 	 * If we're waking a blocked task and we are
@@ -4067,16 +4099,28 @@ static inline bool proxy_needs_return(struct rq *rq, struct task_struct *p)
 	 * wake-up path too.
 	 */
 	if (task_cpu(p) == p->wake_cpu && !rt_or_dl_task(p) &&
-	    cpumask_test_cpu(task_cpu(p), p->cpus_ptr))
-		return false;
+	    cpumask_test_cpu(task_cpu(p), p->cpus_ptr)) {
+		/*
+		 * At this point, p->on_rq = 1 and p->se.sched_delayed = 0
+		 * and no other task can queue on us. Order clear_delayed()
+		 * against the list_empty() check below.
+		 */
+		smp_mb();
+		if (list_empty(&p->blocked_head))
+			return false;
+
+		wakeup_local = true;
+	}
 
 	scoped_guard(raw_spinlock, &p->blocked_lock) {
 		/* Task is waking up; clear any blocked_on relationship */
 		__clear_task_blocked_on(p, NULL);
 
 		/* If already current, don't need to return migrate */
-		if (task_current(rq, p))
+		if (task_current(rq, p) || wakeup_local) {
+			activate_blocked_waiters(rq, p, 0);
 			return false;
+		}
 	}
 	dequeued = dequeue_block_task(rq, p, TASK_WAKING, 0);
 
@@ -7350,6 +7394,18 @@ static void proxy_enqueue_on_owner(struct rq *rq, struct task_struct *owner,
 	 */
 	list_add(&p->blocked_node, &owner->blocked_head);
 	proxy_resched_idle(rq);
+
+	/*
+	 * Order against proxy_needs_return() checking list_empty()
+	 * after clearing p->se.sched_delayed in ttwu_runnable().
+	 */
+	smp_mb();
+	if (READ_ONCE(owner->on_rq) && !READ_ONCE(owner->se.sched_delayed)) {
+		WRITE_ONCE(p->sleeping_owner, NULL);
+		list_del_init(&p->blocked_node);
+		return;
+	}
+
 	/*
 	 * Explicitly pass DEQUEUE_SPECIAL to avoid tasks being
 	 * set sched_delayed and being unintentionally left on
---

Based on queue:sched/proxy at commit 0aabd2a8cd2f ("sched/proxy: Add
deactivated (sleeping) owner handling to find_proxy_task()").

Full disclaimer: On a 512 CPU system, the ww (die) mutex selftests
hangs but if I boot with maxcpus=8, it does finish. I've considered
not-crashing as a success criteria for the fully online system and
a complete run as a success criteria for maxcpus=8 config but my
testing is nowhere as extensive as yours.

If I find anything else, I'll update the thread but don't let me
keep you guys away from your holiday plans :-)

-- 
Thanks and Regards,
Prateek

