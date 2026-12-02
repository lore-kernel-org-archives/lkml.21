Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796189876;
	b=5T2/dEBdMnmiBpXhlUdbpGLOPn9oP2s4Nof0HxhsqqNpeUzHw5PUPkjo4n349WD+Vj3q
	 H+j863oUWeU49q6BceeJ2ij633UVYswWu8d/tRzqJ6V1UoyIuF/0Rb6oa3aTGenBXztMA
	 wkVwmtJI/HUdrjkfl99asgUOFipSoWnwZW2WuCg9DycrZAaEf1+1wHUninB+p9eYHzwFr
	 cAnXWJcwNNSpgSTC9v92fr4qVZP3ZBS08DF1mBJ9ZQ6ZOixWZrv47cONaN7fCu5hb44dm
	 /eSDZpmNNS8xivHPWjKHLK6ftQ5vGFwWAWY5MP7yWUz7ka7bz47C7HrQlrr5sYBeaqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796189876;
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
	bh=EkcLFE3juFuBhStco5ZuBYJii3quISwXuyGIorapRDs=;
	b=efhWhM1EtqkZo5GGLnNYgz6/AylPhoP+xT9Evye8H54FQ0jbZjHMlooxlce1mtGaTJfF
	 I6LcHoMOaLDnxffRmMAYL22LFYuedJpSW/aCkiVQwTsJxYl2hfR5FUtZnWniaEd1Um5lY
	 hOkhoBr8p6QkFdUjhaxeuTXtfyV+CGWig87xG7+Ovzb8R7kw7Ux+p6zgVC36s5cmWLFa0
	 Lmhmdn7EKTBINAbUxRWc2mR65G6NDb4+O69Rqe9LZoB8p07aRis1P9KLQIWemAcPFvOZ+
	 6104zbICKTOQez9LI5l1cTRgk/8MxWd4sq2/IKZS9ZMu3ZIutk72j6K071kJZiZshqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gAAGlj1T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.48
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013048.outbound.protection.outlook.com [40.107.201.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2B43606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 05:37:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2B43606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gAAGlj1T
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p9/IFY5P/p7W2DZ6If6J2jiq+k7xsKorRlekPbjeohirV0Myf5JW6NoSB5WxK3zXOHReGvamugwbCHm/jSFyOUtkzTYihzxIcMPxheQ+hBQE2esTBDMitJCU3iASDP1YiK1Zb6n/Vc422uYzJJyDVlZcHvCNeODiUsv3Y4Kmn52+Oo8gPYDdfyYNUfibRbkz2DHvYEJkpWtSVgmXQ/7gUvmynOkR97A40/w21RH9JbG1fqglE/Db0M1Kk+memjjMKvBVTjFwzK3QJCtbxnCa814OfYFjQbqPTgW57Ke5h9Z1I9/z2F2m0Nu7lMlq2X9ICgj+nn8Qm06pLMkw+GU8tQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EkcLFE3juFuBhStco5ZuBYJii3quISwXuyGIorapRDs=;
 b=cmqVqIMK7pJLLCPqyYxeuNZsecH7qehTO4ZZSO6iWbC/0Lfl+oo5qip8INV1mLwuQdsIV7h+GxadEPO5jssrcRPZ3imr1/rc6LCvjjzFrEQlvB4VrN7O7u3I51WZZJPvjG+0Juu6eDhFETuCSUZQ/mfGbf8Fd+nbcowXOxCc+PbhOev9dqA93YFbH0qIbaQ4yAE6ANbKRI/LfSk3+1U7kr46+9Eg8T+diRdkc2f7U0XrFrbdkj4nWCwDAFdUTdwWRsJ+Lqxvt6JMG8n0d9TfK4BLSMqH373bibodn0b9cf7plL4B0BbzCV2UFi8f5vJHn1MtmpcV6ohiwmKqd4Y5Pg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=google.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EkcLFE3juFuBhStco5ZuBYJii3quISwXuyGIorapRDs=;
 b=gAAGlj1T6MyAV4+c8SS3KiatJ0zyWbYSOyecHm0QL92YgzAN502LV+RI02SdIpuulFJk8mhIIyjjp3k+Iw/lS0KpCpX8vd9Wr8rJfPs6H+1QrD6eXyFCD29M/4YUd1qB5LLMaksxk7jrfBkjO+667odjs11oclIzZxm4Yt3HIxY=
Received: from MW4PR04CA0054.namprd04.prod.outlook.com (2603:10b6:303:6a::29)
 by CY8PR12MB8412.namprd12.prod.outlook.com (2603:10b6:930:6f::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 05:37:51 +0000
Received: from CO1PEPF00018867.namprd03.prod.outlook.com
 (2603:10b6:303:6a:cafe::31) by MW4PR04CA0054.outlook.office365.com
 (2603:10b6:303:6a::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Wed, 2
 Dec 2026 05:37:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CO1PEPF00018867.mail.protection.outlook.com (10.167.249.151) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 05:37:51 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 23:37:49 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 23:37:48 -0600
Received: from [10.136.42.27] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 1 Dec 2026 23:37:42 -0600
Message-ID: <045839d9-e3b6-4798-86b1-a300e95162f3@amd.com>
Date: Wed, 2 Dec 2026 11:07:36 +0530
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
Subject: Re: [PATCH v34 04/14] sched/proxy: Wake blocked RT and deadline tasks
 through the full path
To: John Stultz <jstultz@google.com>, LKML <linux-kernel@vger.kernel.org>
CC: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Peter Zijlstra
	<peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Thomas Gleixner
	<tglx@linutronix.de>, Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot
	<vincent.guittot@linaro.org>, Valentin Schneider <vschneid@redhat.com>,
	Suleiman Souhlal <suleiman@google.com>, Andrea Righi <arighi@nvidia.com>,
	Johannes Weiner <hannes@cmpxchg.org>, Metin Kaya <Metin.Kaya@arm.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt
	<rostedt@goodmis.org>, Zimuzo Ezeozue <zezeozue@google.com>, Waiman Long
	<longman@redhat.com>, Boqun Feng <boqun.feng@gmail.com>, "Paul E. McKenney"
	<paulmck@kernel.org>, Joel Fernandes <joelagnelf@nvidia.com>, Qais Yousef
	<qyousef@layalina.io>, Xuewen Yan <xuewen.yan94@gmail.com>, kuyo chang
	<kuyo.chang@mediatek.com>, hupu <hupu.gm@gmail.com>, Zhan Xusheng
	<zhanxusheng@xiaomi.com>, "zhidao su (Xiaomi)" <soolaugust@gmail.com>, Hui Su
	<sh_def@163.com>, "Shubhang Kaushik (Ampere)" <sh@gentwo.org>,
	<kernel-team@android.com>
References: <20261202035248.1210026-1-jstultz@google.com>
 <20261202035248.1210026-5-jstultz@google.com>
Content-Language: en-US
From: K Prateek Nayak <kprateek.nayak@amd.com>
In-Reply-To: <20261202035248.1210026-5-jstultz@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PEPF00018867:EE_|CY8PR12MB8412:EE_
X-MS-Office365-Filtering-Correlation-Id: 3d92fee6-95f5-4172-c486-08df5036681a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|7416014|36860700016|1800799024|23010399003|4143699003|11063799006|18002099003|22082099003|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	FmBBSsj0CjtZRtd7QQNRxOYQDu7lnYYjVHiMOHRIl/5Dc4FQiGgI1mk+QnoGNNOXIs2Vy5LjEM7skPvYT3QhjpQ4VNElT3FXW96C7OdGLcAwSomECT4/FYhKHSN11LdXwLen/ZyIlqEyHZHXZAxNFZFvrGcw1LfOh5+lMD8GHfHW2i84LjZxHhSjfoHJIkTYE5s3WSOIdCwB3UAUKjVaNlRSLjGrwo2jiShKVKa2gdLQCysMFmqvxyRsjX6jVOu+eoawTo1z+xVsa9WZ0og6Ggo3UjBQwaErbk39+ChsH+mP/Ctr3Isqxge6YNgUaMpNsYjCSpRUhLZoigKQe9ujxm/qHshiPEBAI2rVEGtxWt4FYrC6pUpX2dcCbPdagnETEMTvuETHvEB+WC3bhijYmnSnEb4zQjuqOGwkEuR4a8XUuED2U8CQux6ZNvW2Is0WTT4ubT1bLL7D4PSxPQQdVs9OgwaFoUs9tMrO1ZHW+EjpUhREXENO3Jl1bBNhMVv7ibVFiotE4wArcpfhJyy+6RnaY8nAM/JdwlEfdCCR0sLTsxLf3auCWEr045FBCeI4FkmUZCEA9ylljdJeyOa9gFMeDePLJ/gpkRVvajQjXwWB0pYzztmsIVOxtUQAOW3EDngScrGg/daVpELdCzy71c75vDnCr7ZoZ2ePwE3fexbsWPFamyfw0OLVgNVS9h+fwIfxAapi3/iKIZAZPd+Dfw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(7416014)(36860700016)(1800799024)(23010399003)(4143699003)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	BCYA4W2iAXFIhwXT2p8O4J1yJjOZznUh0XQ7J9g+maamRxXlfTPGFiAQsu0LCIOmgP5d8SlQDh/+e2uxXSUuVdnIjG+eNEPFfjQOZGrK0Sv+61XN8Yq3FwZWLpNU6qKl1q5XicfVOYhcVo3g20345ONxPi2fMBZwdkV7bCrFZ4EFx/sYEgaZaI0u+xLvHFqRBqRRrox1hB2lMs3Fmq32eHKGhvSyjhOG+dodR2dlQDUTfWL6WgB/lzePLSF+c7n1zi2J5lK2RPuq1qkM027fm0UQZSh12NREP8Un4wRVqQAFXODL3txRVgia4IR2OFaSWfX2967eWq71ITJlH3F1R3xUwDRrOHpta7Xy+dsM/ttDutTIXr1dgBVWzM1/84J5RJlkxF8j0aMdUFUQCI9iJxhoCDNmVrzIBE87dff/o8t9hHZ6jnzeNjEbYWXPpwI2
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:37:51.3576
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d92fee6-95f5-4172-c486-08df5036681a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CO1PEPF00018867.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB8412

Hello John,

On 12/2/2026 9:22 AM, John Stultz wrote:
> From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
> 
> With proxy execution, a task blocked on a mutex stays on its runqueue.
> The RT and deadline classes do not put such a task on their pushable
> lists. enqueue_task_rt() and put_prev_task_rt() skip a blocked task.
> enqueue_task_dl() and put_prev_task_dl() do the same. find_proxy_task()
> migrates it instead.
> 
> Commit 7918cf369361 ("sched/proxy: Only return migrate when needed")
> wakes a blocked task in place when it is still on its original CPU.
> That wake-up does no enqueue. It also skips select_task_rq() and the
> task_woken() method of the class. So the woken task is runnable, but it
> is not pushable, and no other CPU can pull it.
> 
> A SCHED_FIFO task woken this way waits behind a higher priority task
> while another CPU is idle. In a test on two CPUs, it ran 500ms after
> the mutex was released, when the higher priority task stopped. Without
> proxy execution it ran at once on the idle CPU. The test uses
> SCHED_FIFO. The deadline class has the same code path.
> 
> Fix this in proxy_needs_return(). An RT or deadline task takes the full
> wake-up path, as a task that was proxy-migrated does. The other classes
> keep the in-place wake-up.
> 
> Fixes: 7918cf369361 ("sched/proxy: Only return migrate when needed")
> Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
> [jstultz: Simplified the conditional check a touch]
> Signed-off-by: John Stultz <jstultz@google.com>

Feel free to include:

Reviewed-by: K Prateek Nayak <kprateek.nayak@amd.com>

-- 
Thanks and Regards,
Prateek

