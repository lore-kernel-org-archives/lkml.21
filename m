Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796192661;
	b=DHCj/gf7ujPBiUnGs3f2t3jw8QYWmKQT8VESqFPbBbdsb/h4cicP55LnyfsZFnrKtagr
	 0+BQYWxnBhx62KCzvMRN1rxGa3kVAWta6bnNkaHefEL6IB9oPdDjvo5QI3h8/38I9Maeb
	 tOsNRu6z1mYPftksuzHxvwEPeZSWItuLG5ND7YrgiNPuWkp62iqGpvHUbfbkWkfyI25A9
	 UUL0cFsH2RDHGSeFnHKf2UE36svScsI8z0AIGoSveXOLaxEFulx4b2BgAT7uxadk1UdoN
	 6DD8Gum8wYT0qwezMRqNFItYsz85QxuXB9Y6gY07y5Q5MO3G+QmAyt+tb8E1HOccglw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192661;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:
	 CC:References:Content-Language:From:In-Reply-To:Content-Type:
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
	bh=m6U0pVHEEtoil4g1SHnsEscz4dWxsBiHLLjL1ZCuB0w=;
	b=l5DBfWgzyAPkcoiyp5kPsDq1wW15xqgSbzmYT4HFh2RUp+whDPN6RHf53n5tKrjaODW4
	 DjPAbW9PLnX/MPlehxNoZV85jOjfh3TACm22IJEZaG5Lkvhn92o+ZNHUTZeazJNv9cJvB
	 7p+TJvoIaRzoOVxgc4JVJRxnn6HR5NHhuf++wWEbnRLhR0yzezWC7KuTk2TDVPbaE2+HI
	 JCkflLSMyyo/rB4OqvFcMfunEBJ1iuOsHYwMArew+WB4UBa6UJ4+auF8doTey9zcHr2Xt
	 MV0nNkNk3S3YsGUmmJqTQaUJnDpxvEm0rhajCCXtKT1Gek+eSpcxzA6JVeU4wyOQJHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Yqa3ymc9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.12
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013012.outbound.protection.outlook.com [40.107.201.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFEAA606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:24:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFEAA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Yqa3ymc9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yn9MuPZHo/k5rnN/UWtesjWEZQ4TXav1WWzAxMqUUfqLIITdOjo6Egc1BOOXOueslbPCGsWNDmq7rL1hbZCQZN/iteseO2g63WKm9g9fW1TwfB5cVs2kCUDXEa+DHSfxkN5VXd/gomFVlB9LLuBWODwkoFu+a4JUZAtYt0JYz+/kMtfQuFoafetGz00wda8fONgYHctXOXDXmtIOXKAFUMiPHMu0hJk6MV7gFAt27Iy+FxRg3kt/lofMPM2o6oxIsHxjygDqdevLsIGtl1O3LBvgCMcwnKSFFN0yt25Mh71ErKvu+HAKNzlnQPBJhf102xHRG6X9/tvGQd41+somwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m6U0pVHEEtoil4g1SHnsEscz4dWxsBiHLLjL1ZCuB0w=;
 b=MyX4+grnH1s3USCNGz+5F4Q8EMFlFp97tpzgEtwKRFjzuYBlhbsy7+Co7aewNFCDplxo7THuVA2+KUDkTpwszH10ISnsnCJmibOlEccxRhXDe1BGl/aNELX1Ff/bOsKnNtB85cuzBohhqJ27H0nACY0Lte8fHx3xgnUoG3RE2AeQOfdW1/D634+tIyZ5SBFJVXsZ2wAIyCD7+cSCiUjEAExEbZYQcyVadpzoVH3gXqUo2FjUt59p8/kgASHXoXMu77oQI4ZoSPDD1Rf+JKO0pd3F+q69noS8JDKn+c5nR4sJ4m3Bq9DgUQbz3PcAbpEWPh9VUOUXjcagvFjheb6GRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=google.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m6U0pVHEEtoil4g1SHnsEscz4dWxsBiHLLjL1ZCuB0w=;
 b=Yqa3ymc9HNoMUSSFXm726buGKlDUdYJR6RRG0Unix+W/1siETW73ESEc9IoTmyM8gu90IKf7rNhEfXiciOV+lKaaUEM9IoU39mz0Pl1op3+c4UvHs86cf+r65/r65vo9t5RG3Oos4vo6QkrTDVLvo4BWQozZIBTqb6VwDaLOWZE=
Received: from MW4PR04CA0128.namprd04.prod.outlook.com (2603:10b6:303:84::13)
 by PH0PR12MB8151.namprd12.prod.outlook.com (2603:10b6:510:299::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 06:24:14 +0000
Received: from CO1PEPF00018864.namprd03.prod.outlook.com
 (2603:10b6:303:84:cafe::a3) by MW4PR04CA0128.outlook.office365.com
 (2603:10b6:303:84::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Wed, 2
 Dec 2026 06:24:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CO1PEPF00018864.mail.protection.outlook.com (10.167.249.152) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 06:24:14 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 00:24:13 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 00:24:13 -0600
Received: from [10.136.42.27] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 00:24:06 -0600
Message-ID: <acd1232d-fde5-41ae-93af-73b6b9998fae@amd.com>
Date: Wed, 2 Dec 2026 11:54:05 +0530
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
Subject: Re: [PATCH v34 03/14] sched/proxy: Reschedule when a blocked task is
 woken under a proxy
To: John Stultz <jstultz@google.com>
CC: LKML <linux-kernel@vger.kernel.org>, Mathieu Desnoyers
	<mathieu.desnoyers@efficios.com>, Peter Zijlstra <peterz@infradead.org>,
	"Ingo Molnar" <mingo@redhat.com>, Thomas Gleixner <tglx@linutronix.de>, Juri
 Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>,
	Valentin Schneider <vschneid@redhat.com>, Suleiman Souhlal
	<suleiman@google.com>, Andrea Righi <arighi@nvidia.com>, Johannes Weiner
	<hannes@cmpxchg.org>, Metin Kaya <Metin.Kaya@arm.com>, Dietmar Eggemann
	<dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, "Zimuzo
 Ezeozue" <zezeozue@google.com>, Waiman Long <longman@redhat.com>, Boqun Feng
	<boqun.feng@gmail.com>, "Paul E. McKenney" <paulmck@kernel.org>, "Joel
 Fernandes" <joelagnelf@nvidia.com>, Qais Yousef <qyousef@layalina.io>,
	"Xuewen Yan" <xuewen.yan94@gmail.com>, kuyo chang <kuyo.chang@mediatek.com>,
	hupu <hupu.gm@gmail.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>, "zhidao su
 (Xiaomi)" <soolaugust@gmail.com>, Hui Su <sh_def@163.com>, "Shubhang Kaushik
 (Ampere)" <sh@gentwo.org>, <kernel-team@android.com>
References: <20261202035248.1210026-1-jstultz@google.com>
 <20261202035248.1210026-4-jstultz@google.com>
 <03af50f0-fa65-4abb-8053-79b65318ebd8@amd.com>
 <a97433d3-3c8f-467b-b5c4-c67580f8e005@amd.com>
 <CANDhNCoo4KK54GP1xLtEZ38P0c7t0W1V6UUJepaJ59xtPNhSxQ@mail.gmail.com>
Content-Language: en-US
From: K Prateek Nayak <kprateek.nayak@amd.com>
In-Reply-To: <CANDhNCoo4KK54GP1xLtEZ38P0c7t0W1V6UUJepaJ59xtPNhSxQ@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PEPF00018864:EE_|PH0PR12MB8151:EE_
X-MS-Office365-Filtering-Correlation-Id: fb9b47cc-5909-4cc4-00d4-08df503ce2e9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|7416014|376014|56012099006|10067099003|261026121527099003|261021135927099003|261022075727099003|22082099003|18002099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	2uJcrcGIZYOAjkl08QG+TizKPMauZbupTjPjt723yGIknDeRhD0alM3DymwhHKueJxzagtxmkEFlR+aZP38rLgpP6WbfPg1yry0hqo16BvHn+j0iUsBX3M8Cpb4OK2MnnsY30AtTJunLe7PzNuVpQ7hSqPc86Q7DVTY32CWADLIJKjilnf/JH0BwU4RD5uzORkmJR3d5321pO5mwyR0y03K3zvtVZqMvzVIK4c79xnddPzGV1jffwzRawTLhkTLQvFxVA0oaVMjDtn0rk4m0aOqJfQ7cLDS3HzNo0c2ucShSxY8F21G1UXimtTbSX6zSevN+7/n3cuPFzZVVxCJEG8ykrrzfg7zpY1SO65A3IivVhJHsiFqzpPOp02P6PLeZvfo/495cRuBqrXatgaknIRd747VIErvnoB/pCI7p6EjTYVRwfA9uydT8iZ4qrhjHgoqsRCuNIds+OjLRZyGLd2j1Ya5WYDx6q9K3ZnVW9aIxnPzLEdhwH1vN32bo/wQH38Jo/sqsuamzZ512Uu7Vp1S3pnUAfK63ljZnuGH2STwhbkFI4Ozi8mqhn8eLo86exDqCD5XX8DTuA/gBdI//nGkL2FDwKKStsywd6c5UvIOg6y5ENQkl0+O2vFdC7rF56Y6orRiJuteVZSeK51yL2UnujX8uJe09AL09nyYZJy3YfS5sIfcjf4DICU3OpBw/W+AKS2tXs2ktQr8xoHFN2g==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(7416014)(376014)(56012099006)(10067099003)(261026121527099003)(261021135927099003)(261022075727099003)(22082099003)(18002099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	PjF2HQCXXdYvNCLrVy7Fqw10yIJK1JN5ddM07H9cz5l8zwZWCs22pbSPMvRURA+V2q/mUn7xMVs77/FWJ+LHIU3r2J7SMNv11O+64vW40T8nA417wQR0nh/jHVDRxzJN4zVPBK1NLh/ctq0HYs8RenPhkhM+eXrHh4YLvC58HSYTNyNtVC4dbjdENp9I3oXlf+q38voxROOxQk5KaaU/K+84cn5IMIn74SP1wzdr0EChLHKXNNBHCvDQt6uRrWJxyyYr9V50tmXsaTNi6d7qeB/KtW6ee/95Uo7kjJSl3G2/2vKSpBeDSmU4BhoZekNZb+TB+HpW+k70T98+jwjcoHw39wzgkLmynbdlEADQm/60DLG23J+cC+vZ/ZeNrMtmu/uSBuYRWy0Z/RSu4v6i7bjX3IlrqMvEsyXUF7lIrc1s1akY9XuilrN5UrDrozCU
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 06:24:14.3717
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fb9b47cc-5909-4cc4-00d4-08df503ce2e9
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CO1PEPF00018864.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB8151

Hello John,

On 12/2/2026 11:36 AM, John Stultz wrote:
> On Tue, Dec 1, 2026 at 9:06 PM K Prateek Nayak <kprateek.nayak@amd.com> wrote:
>> On 12/2/2026 10:30 AM, K Prateek Nayak wrote:
>>> We can perhaps re-arrange the checks in proxy_needs_return() as:
>>>
>>>   if (task_current(rq, p)) /* implies p->on_cpu && task_cpu(p) == p->wake_cpu */
>>>       return false;
>>>
>>>   if (task_current_donor(rq, p)
>>>       proxy_reset_donor(rq)
>>>
>>>   if (task_cpu(p) == p->wake_cpu && !rt_dl_task(p))
>>>       return false;
>>>
>>>   /* Do the dequeue; Don't touch p->blocked_on. */
>>
>> So the enqueue_task_rt() and enqueue_task_dl() do actually look
>> at p->blocked_on to queue that balance callback so I guess that
>> clearing is needed after all.
>>
>> But the re-ordering should be still fine - if task_current() is
>> true we still haven't lost to schedule and the task is still
>> queued on the original rq.
> 
> So just that I'm understanding you properly, the idea is just to
> rework the logic currently done under the blocked_lock, so after the
> patches in this series, proxy_needs_return() would look like:
> 
> {
>     proxy_clear_curr_donor(rq, p);
>     if (rq->donor != rq->curr)
>         resched_curr(rq);
> 
>     if (task_current(rq, p))
>         return false;
> 
>     if (task_cpu(p) == p->wake_cpu && !rt_or_dl_task(p))
>         return false;
> 
>     if (task_current_donor(rq, p))
>         proxy_reset_donor(rq);
> 
>     clear_task_blocked_on(p, NULL);
>     block_task(rq, p, TASK_WAKING, 0);
> }
> 
> ?

Almost! what I thought looks like:

{
    if (task_current(rq, p))
        return false;

    if (task_current_donor(rq, p))
        proxy_reset_donor(rq); /* Do proxy_clear_curr_donor() within */

    if (task_cpu(p) == p->wake_cpu && !rt_or_dl_task(p))
        return false;

    clear_task_blocked_on(p, NULL);
    block_task(rq, p, TASK_WAKING, 0);
}

> I'll give that a shot here.
> 
> I'm wondering if a if (!sched_proxy_exec()) return; shortcut at the
> top might be nice too since we may not want to trip up the rt/dl task
> case and do all the work, but I know Peter wasn't happy with that
> being sprinkled around.

Ack! That makes sense given the rt_or_dl_task() condition.

-- 
Thanks and Regards,
Prateek

