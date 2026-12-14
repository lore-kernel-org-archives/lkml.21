Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797235435;
	b=U13i4QROUJ33vts2krGFTC9dgl7Sju3PG/Ap07XllPTKE14qA50gFq7xcplkeE9wh00k
	 HJwgJ5DwAh/8oWJbPv4CiXe6GMG8yUE1h8DdN4X6nMlDZjY33rFXK/6otP43xJDGDMcqs
	 8mqTamzdFzZouIuiFmtEVx8Rh1eqx9VqPrwUpN2XVjOYs/TFN5DgFuZY6Yo9f8yfaS7iC
	 j7St3RT/wYlUrxhL5BzYdbo/pQAE50c466d/DdbzChWLRXdpwdxSrZc0kFykg6av7eeiM
	 kWaj4l/GP+DMxhYqhJHpogbd5yd7UTAPTaalQwFrxjyP3j5vFqFBksYcXZKbRySnoFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235435;
	h=DMARC-Filter:DKIM-Signature:X-MS-Exchange-Authentication-Results:
	 Received:Received:Received:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:CC:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=NLa7uxfNks99G1VxuxgxIiRLjO4kEpKuTNMkVT8obCg=;
	b=TM4rhXz+WLI0bqFXaT4CBw1e4V9YTC3dAGk0f7YpLjA0XiG426NAHZOwE1rnCRB6M28U
	 MxppAE/0weZ3/dG860c79fu8Vd5Zd9hhbvwA7v2D4JX7MEWyqkO8Mm6slkS++qhYJa64R
	 3uR2ZDfzxXsgWzU9LuWvSOjqDNFhK6lXjk2XRtRv5KnI53Ye+F1PGoGTRvyM1V5/Q78rh
	 e3x9jWHgK0z7x3ztdjEqiRd2MrLC1W3izT7h3eo67/ATP4ku5Pf/xKxtkGU9B4F5n2K0E
	 WGoLa4y5uX9UiQ0PnhaynYA5dNOLTuRK0vnqGct2mCCnp06rNgFHQHHWpWcw17ERxNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="EB/AEAsw";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.57
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010057.outbound.protection.outlook.com [52.101.46.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC5C606A681
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AC5C606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=EB/AEAsw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gjzh8oPofmH99DZy46Z9S8MY9BzurzOYzjl283NRsw/wUyBs4NdRaaN4EEzGzdmd4Do/PnmpcIpooOdo4qfjSSXvsWqHFuBTa+SDYuBkHN5EXgQ/ALLH99YFuCybgBlxXPLQeUWjh7MSLSRLlIvpvJmGlPgFnEh4REiIxsi9/rXjZsYImt2mE++3E6PYx0F7J4KpB8MtcyTFDry4eV8OfwpTF7C5T9cRfrtKQgNXkdmLyGx5HCCuehBEzq3RD8CIyxzFrPwwR/QVOjNiLlwyg2Kw5+xb+nxHdMPMCmWrpQ9PZLRPnlJRThPIIWWL64jbxug0y+4mjSBecaIcR+l2iQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NLa7uxfNks99G1VxuxgxIiRLjO4kEpKuTNMkVT8obCg=;
 b=GaOdoZ3tJHVMrvSLciuQSvt3hBZUj5nhMdcnUk893zg6MPXdwNxqw1HhhYGFvgu9KFBoVYM0eilyOxF27EqwSEjoNz66wb7f4bbejUR7KijMsmz6l+cn8oZyDp/TB1OjIKgVxXSH7fNPWoMUQjQ6t99XU10yXjR0WvgQG/tnxcFef+uaCNFrHCJ+xl8rVb8J/UjxzAZRV8ZXLgMlc5G11dwV0qm8Ideewtr41uEvmzf3EplnvTcA8R8mEJHPV7WvdLCFxEqRn1Q+qkHNol+li9p5EPQYKb3pzh/6hCXR/T8u7qLV1wB8ViYKGqiHoovtVBshBHw833n6NSviCjjsaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none
 action=none header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NLa7uxfNks99G1VxuxgxIiRLjO4kEpKuTNMkVT8obCg=;
 b=EB/AEAswaAb1qdGCL5C5D3Cb38LAdmj+lZLfNgugZSQxk5RsfRep1CScvhEN+8mISFCZJ9Qll9ZT8wYGxlb0+bBqbvaSKWTJ98D90hgQLDPgj8R4JAZesNC1brf2fUfSW7XjpnbcnklxlA1+JKeS6IbdvQWXGd4qRllvZAmSmXk=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; dkim=none (message
 not signed) header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SJ0PR03CA0199.namprd03.prod.outlook.com (2603:10b6:a03:2ef::24)
 by CH8PR12MB9837.namprd12.prod.outlook.com (2603:10b6:610:2b4::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 08:03:51 +0000
Received: from PH7PEPF0000000F.namprd21.prod.outlook.com
 (2603:10b6:a03:2ef:cafe::7) by SJ0PR03CA0199.outlook.office365.com
 (2603:10b6:a03:2ef::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.569.12 via Frontend Transport; Mon,
 14 Dec 2026 08:03:51 +0000
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH7PEPF0000000F.mail.protection.outlook.com (10.167.243.102) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.3 via Frontend Transport; Mon, 14 Dec 2026 08:03:51 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 02:03:39 -0600
Received: from [10.85.42.255] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 02:03:31 -0600
Message-ID: <525e8e49-f74d-42db-ad43-96fd13c146bf@amd.com>
Date: Mon, 14 Dec 2026 13:33:30 +0530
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
To: John Stultz <jstultz@google.com>, Peter Zijlstra <peterz@infradead.org>
CC: LKML <linux-kernel@vger.kernel.org>, Juri Lelli <juri.lelli@redhat.com>,
	Valentin Schneider <valentin.schneider@arm.com>, Connor O'Brien
	<connoro@google.com>, Ingo Molnar <mingo@redhat.com>, Thomas Gleixner
	<tglx@linutronix.de>, Vincent Guittot <vincent.guittot@linaro.org>, Valentin
 Schneider <vschneid@redhat.com>, Suleiman Souhlal <suleiman@google.com>,
	Andrea Righi <arighi@nvidia.com>, Johannes Weiner <hannes@cmpxchg.org>, Metin
 Kaya <Metin.Kaya@arm.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>, Zimuzo Ezeozue <zezeozue@google.com>,
	Waiman Long <longman@redhat.com>, Boqun Feng <boqun.feng@gmail.com>, "Paul E.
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
Content-Language: en-US
From: K Prateek Nayak <kprateek.nayak@amd.com>
In-Reply-To: <CANDhNCrcruBpooqLgvdQgisZzcqy-+QSEWBQtJv1=fu75a4Q_g@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PEPF0000000F:EE_|CH8PR12MB9837:EE_
X-MS-Office365-Filtering-Correlation-Id: a6f6fe3a-20ec-47a1-558c-08df59b8ca6b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|7416014|376014|18002099003|22082099003|10067099003|261021123027099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261009223027099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	2pzS+3HdSEyl7YVQmsUuGsyWseFBmodj954hqxw8Ycp96imjazoIri5acVJ0maO/8ksg/VS4SNdLvq8//MCkmA+t/3p06WibIwmOZh+ceeXbRSsfdr1yWMzCf8XGNnJOaSGLVKOzgBtbmOqN6grd1aFpGIIPO0jRCnUeMTHEGAyFDVqY6xG0mD8YcIsVSH/XBdA/HheMKpksqtFunSa34xTBRkVUkfWlohF2MhbMJO/tki4qjgjwbDIHttuSHfYjCBRhNds2CH2kXim7I5YYik4QCnFqIGHm1v8lbFp6JU+TmnMfprgEIHKzzUxWYDGO+/Dly7Uc2Hbq/94IimmpaaNvvBASqub/ef5X2uQikf9JDt2BF9BlNmTPG3GkpLA0Fal0SuIUWetWUB+i+Jd4HYeyXWI8t13U+mCPtVaO1jMNcU9thLHUHqtOA2vxZyZy7JzRAGa1Bv3MMgSgL0DQyAU0LDgz/Ux+5FDCOGf4ZEcx235QMTJb0zbmzc93/hMioS5Yn2vO4aMXP5ghYD7Qq38RWytG1SNIjf8vQsl8oX+3OTwQk0uV2uzL0ln1jrF6OzR57JDZ1MluP12ssOCK0qzBpYF/pZOlGpdQPrgV3Xzjcj7wPUMIvMxElLKiuQeXr5GE7QC26Gd39KMDNBmEpmWlaQiQe0flmVMGd/3er7U=
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(7416014)(376014)(18002099003)(22082099003)(10067099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261009223027099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ze14d6Z1Rza8tRLUwi7J/+q4AA5sr5Nvr3dMv2v0YskK6uqboy4WmuUahTOu6WyqB8sN/ySgSWnIdFYOfRu/zCcgaGP0U0cp3fORKeK2oytEt/UBb1Qxi7Jg1bf/hDtt0qo4LWRafVBBkR/yv14a7DDmojdcLcku5t/jEJY4g1xa3AKe6/A+7wdda/3bfsxA4x0/IAIQ0j06XCsCwZAnZQ+NeWvqnWAr2F6DQrVjJClz8Cp9GFvlJX1E0Ig5l+LkJ2LAEFK1cNyznaMeTrxjTD8+ekKgD6tcfK4snV8DXth723G2RFZvxeizxgqJGfDKgJse9MF803BI4dVcAhl/Yu9TOC5mIt9mpOOEKibQcRkbbJ5riY50BoaHckqIf8Y9OH56xpsgbqkPhWhy3e2FsEH1wXEJvq3NlMrid6hmj3obczB1DRdVrVrqDtpdsUkD
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 08:03:51.3733
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a6f6fe3a-20ec-47a1-558c-08df59b8ca6b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH7PEPF0000000F.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR12MB9837

Hello John, Peter,

On 12/12/2026 3:50 AM, John Stultz wrote:
>> Anyway, per the previous complaint, I tried moving it to where the
>> actual task activation lives, that puts it under rq->lock. That has the
>> obvious advantage that the real task and all its waiters get enqueued in
>> the same rq->lock section, so no intermediate state is available to
>> 'confuse' things.
>>
>> The immediate down-side is that well, its under rq->lock and you cannot
>> use pi->lock to close ttwu() races. So I had a wee ponder there.
>>
>> Previously I think you had blocked_lock in ttwu(), which is tempting. I
>> settled on something lockless, which I also don't like, but it might be
>> the least worst of everything I could come up with.
>>
>> Anyway, I poked at it for 2 days, it boots, it doesn't insta crash, but
>> I also didn't do very much with it, so it might be horribly broken.
> 
> 
> Oof! So I do deeply appreciate you spending so much time reworking
> this! I feel a bit badly as I hadn't intended it to take so much of
> your time.
> 
> Unfortunately it does crash for me on boot.  :(
> 
> The first thing that seems to go awry is hitting the WARN_ON in
> ttwu_do_wakeup() because p->blocked_head isn't empty and after some
> more warnings we eventually hit a crash. I'm digging into that now.

That warning might be from:

  ttwu_runnable()
    ttwu_do_wakeup()

I don't see anything that does activate_blocked_waiters() for the
delayed task.

I have once crashed from BUG_ON(p->sleeping_owner != owner) in
__proxy_remove_from_sleeping_owner() before applying the suggestion
from Peter on the thread which is included below (first hunk) - I hope
I have interpreted his words correctly. With that I don't see any
crashes / hangs.

I do see !list_empty() in ttwu_runnable() -> ttwu_do_wakeup() without
the below changes in proxy_needs_return() (which also required some
changes in proxy_enqueue_on_owner). I don't see a hang here as the
wakeup from unlock eventually wakes up the queued task.

I can boot to prompt and runs sched-messaging fine in my case with
the below changes:

  (Lightly tested; On top of queue:sched/proxy)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 5fe234586f62..70274e2a3d6e 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -4011,6 +4011,13 @@ static void activate_blocked_waiters(struct rq *rq, struct task_struct *owner, i
 				raw_spin_unlock(&owner->blocked_lock);
 			owner = p->sleeping_owner;
 			raw_spin_lock(&owner->blocked_lock);
+			/*
+			 * Something changed! Skip sub-chain. We've been dequeued
+			 * from this owner on the ttwu path and that will handle
+			 * activating blocked donors queued on p.
+			 */
+			if (owner != p->sleeping_owner)
+				continue;
 		}
 
 		list_splice_tail_init(&p->blocked_head, &stack);
@@ -4039,7 +4046,7 @@ static inline struct task_struct *proxy_resched_idle(struct rq *rq);
  */
 static inline bool proxy_needs_return(struct rq *rq, struct task_struct *p)
 {
-	bool dequeued;
+	bool dequeued, wakeup_local = false;
 
 	/*
 	 * If we're waking a blocked task and we are
@@ -4067,16 +4074,28 @@ static inline bool proxy_needs_return(struct rq *rq, struct task_struct *p)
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
 
@@ -7350,6 +7369,18 @@ static void proxy_enqueue_on_owner(struct rq *rq, struct task_struct *owner,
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

If you don't need the smp_mb() + lock-less list_empty() check, you'll
need to push the early return in proxy_needs_return() into the
p->blocked_lock region. I'll let Peter comment if he like one vs the
other given he suggested not taking any locks on the fast-path.

P.S. Your mileage may vary :-)

-- 
Thanks and Regards,
Prateek

