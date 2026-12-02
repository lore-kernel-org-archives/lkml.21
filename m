Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796192951;
	b=GhayyjMtiaNknhXBWBktWqHJ9QWqlo3J49gHHLUh0n3dWnVhcG1lEOmGGSW4h3umw0lU
	 mHEixPpojAFPE5K2ZiK8ey1EBlIo09Y63uZrhlA+YNg4ldKbIlsOhunjJ+nsi9EdP2axx
	 1c/rvnZ854djJfJrkVWRKdTaR1jtF9Ig0Q1FOh2uQjypNOV0BBG5SpO++toH7UcLYb5mj
	 +JM0RR3Ap6dg20ygYJERvFfCBcN4siPLCtLWP3rwRmB37N4yr76bZh2h1bv+LNBlf5gcu
	 idJuy9g8n/duZGxd5OhZqdlmys1Ls/5lkoLjV5V2EFMXKlwnpR+wK5dYNLuCSV+qY5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192951;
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
	bh=uIGojF16kCe0rxTfo13OYGBM+NQpQMcMIN58OjakW5c=;
	b=ocwICosL7pyjRcDjuptJ7vgol+vckHmjUL6h/SxjzYj3XDPO94cPiS+bCVijeztw7tEB
	 TjE1eAtAUHfdrpYzre8DjpVzoAIjncczPZ40gw56B0ABMmwWQWsb/YjFWQ76ODqMY/UNY
	 ymm+T9qWQcA7WhCcqstZLcfth43B3wH+hR1XNzz4MfDKaVTnmiXgvOVOdPDST4vqMPkJi
	 tuBUW9Sr0to/vc/UvtxMS66PJJiGJuhgt5iz2moj6m+l315O6CxZTIQeVc5xwQzx+AP5i
	 viz4f1KVakqJ/txuEbTkcLHjNrK9axam7zyYjj/bLT9cJT2dEZ3RP5YdZTTm3M1tISA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="vx/WN8P4";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.5
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010005.outbound.protection.outlook.com [52.101.61.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92665606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:29:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92665606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vx/WN8P4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VkM/O4PXVaTWxmESOljAz718ruLy9YhNci/zc6ynm0Q008e+obWAnO6MqEKXrq1ywPI03jFG8t7Bfg2qsHa2vYkUXYTQp3n6dmtJVu0nXNDVHUQgcdU180VhqJBY+AqUck5M4K9Lyml4NQzxmoTtXWc3APbEsrr/IDT6VTdUmNmr736TSy4OdxGTmrKBivkFBzn7ATlDf1+pZzScCCjkRbZ5ymtEJ8uGDcvdztoxXJYZrnju/VNbJZr/mtMXVxWJUSRf5tG4sEGD06FezQpDNjqByMK6fDxPGl2LyX7THzG4wzsgwo5EkD5bRzDIU5WlS8cRIGQs226IpPF2QxCxww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uIGojF16kCe0rxTfo13OYGBM+NQpQMcMIN58OjakW5c=;
 b=J8l6GyxetCJA/qAdkqaztuyGOKZ0JHwWupI02sAw9Hyjqpq2pVvvgk2aXq7RKKXTcgi8FAkNKyXnmMKbQKnC4R+4ViAP5KIaMg9Zpyr2lXddH+lGoWox1w6as8UIizj46GcBmffGYwcDs58r3OEGkKmTttBQVc3pU2pSjrns/s9vWLnvL7gjvnwGFrsmdmbkbMzPTT7Cm1dvxGR7sWhVw+N3zUoKDI/V6qEpYZZ9K3QGx1bm24+9LkedVCekfBqSsGdVk4vIfyK1vboS/AVERs4to3xaQkdbWLxq69zgEZlz12fE81/6+YJHIftSULNtU/S2X3YvHns+Qj7EFS816w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=google.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uIGojF16kCe0rxTfo13OYGBM+NQpQMcMIN58OjakW5c=;
 b=vx/WN8P4ZJxbwTw1bi5rhbjPR5hjyPd0cV6EKG9opaoN/Kw/llDAV8nVsKPKstaURYbsaNk9WnGhNKAwdUiwZ9elwjGUVM0DfqWnfOt6yDJmOw2cWANc/pUy5LqUiZRtWOaKQVcrp8f4fKlRqTPtJBXzNnKePYeb9H7ouOAedG8=
Received: from PH8PR15CA0020.namprd15.prod.outlook.com (2603:10b6:510:2d2::20)
 by BL4PR12MB9483.namprd12.prod.outlook.com (2603:10b6:208:590::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Wed, 2 Dec
 2026 06:29:06 +0000
Received: from PH2PEPF00048917.namprd05.prod.outlook.com
 (2603:10b6:510:2d2:cafe::8) by PH8PR15CA0020.outlook.office365.com
 (2603:10b6:510:2d2::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 06:29:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 PH2PEPF00048917.mail.protection.outlook.com (10.167.243.73) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 06:29:05 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 2 Dec
 2026 00:29:05 -0600
Received: from [10.136.42.27] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 2 Dec 2026 00:28:58 -0600
Message-ID: <5034ed73-911d-4212-b78f-39b1b845a1aa@amd.com>
Date: Wed, 2 Dec 2026 11:58:51 +0530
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
Subject: Re: [PATCH v34 07/14] sched/proxy: Avoid transient blocked_donor
 cycles
To: John Stultz <jstultz@google.com>, LKML <linux-kernel@vger.kernel.org>
CC: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Thomas Gleixner <tglx@linutronix.de>, Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>, Valentin Schneider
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
 <20261202035248.1210026-8-jstultz@google.com>
Content-Language: en-US
From: K Prateek Nayak <kprateek.nayak@amd.com>
In-Reply-To: <20261202035248.1210026-8-jstultz@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH2PEPF00048917:EE_|BL4PR12MB9483:EE_
X-MS-Office365-Filtering-Correlation-Id: 242db2c2-d03d-47d5-33fd-08df503d909b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|7416014|1800799024|36860700016|23010399003|4143699003|11063799006|18002099003|22082099003|261026121527099003|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info:
	7Yo3IOyQCYcDeilVAk6ps/z4hgDfIXAd93BzqIfQm5kBp4S0rgwSRmQ4hwERcbt+vXHLvpWzOoxTY8whxWsONZ1sE0E+YYF0g+zwaZ0GtmVrRva4UxBfoC6Ec5D87yrwX1LPRtz41mVwyp7dG4mHmcTK372SaNFXuMgAOk/Dq46mbN5BU6bYoJ7O4OIJ7hzPqn8ndtFdP8FkBzXquO3suLltmvMoyfuXvXLMDOxZnesIOg5iNVTvl4ARSW+ZvivYfFWoAB3ZEd4Y6CwLZ9viqL0I7Qgad3UWNoaqtg/LwbBySymg/WROPWmJ2Sj/nxG6zglcZg81cO9mMdjKnz92HIGEkyGibZKTb+RDVkvd8aFDa/QkSeJpieOYLVA3wWz6lFZgMbVNJqJz8jTWMWzOdJcaZ0TNn0pVBU3HG7PTRPg6tofi9YEZsN6m0Wsw+SV3J3irCdo6CUNy1itbit6c2bMh2Cdxf4SawVVn9NCcwEYXLIMS3ShYmyoSnB128E7WyuZWjBaWM/bbnrtlgXL/NanFvLM70qh1RlvsDUNBBbKcwtJ3uQc3iwUCrBX/vhq/iX0BAioiwtPaE3si+nnxvVErcXFYeWVIYRInYeg9wVhNUh7lRzeiPUKcO6Lt6ujSaa3wor4JL4vJD7XTqeyWZxptrdYmB7YlLpY5ysr/lAgzdD+4y3h2H/driaZJ0V10kOdFRVwF1spXmc9tuiC9uA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(7416014)(1800799024)(36860700016)(23010399003)(4143699003)(11063799006)(18002099003)(22082099003)(261026121527099003)(56012099006)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	GcUUvzuznKUavELbPqOQkE1aRmfyGUQTmxhqT7sas44I6FI1DjYUM4Z0HXTqTeIKT+BHWTfwA9U6mJ9TeoLLwxQZa0OCS9TXDw3m3nLtl/qEH1iS6mieTCOcf8Y4zpHKAeL5KyiHuLxIC/kv8/MBpwdJvHrolcdYGfNbha0gBQHkXN48dO7DCNX46NTGNThPF2wCdi8qpd5XYYBkVoz2SZaC+TqVN1V0tPsZa47RDJzOH0AmV49bHqVggK1moJG+6ipZ/KpPHdjk3brK7qCBW8GZSlzoMyqUq+TGtgCP4baTl+3rFEAqGLRjX9hCZDvm8/1D1TxJQEajYnhMsQJ9D6OX947qeTRzuBvMnS0CRJrf+tTHy4MNudBMWFdW6Z1Fw4gLH5rUq9jCguY1xmRXhM7p/8CpafX3Id4drrDCeTVrEDxDDW+8yYfyoDUhX+BR
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 06:29:05.8097
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 242db2c2-d03d-47d5-33fd-08df503d909b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH2PEPF00048917.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL4PR12MB9483

Hello John,

On 12/2/2026 9:22 AM, John Stultz wrote:
> diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> index 17871c8a5ab30..6a9fec7a26f67 100644
> --- a/kernel/sched/core.c
> +++ b/kernel/sched/core.c
> @@ -7050,7 +7050,11 @@ static void proxy_migrate_task(struct rq *rq, struct rq_flags *rf,
>  	 * before we release the lock.
>  	 */
>  	proxy_resched_idle(rq);
> -	for (; p; p = READ_ONCE(p->blocked_donor)) {
> +	while (p && task_on_rq_queued(p)) {
> +		struct task_struct *next = READ_ONCE(p->blocked_donor);
> +
> +		/* clear blocked_donor so we can't end up in cycles */
> +		WRITE_ONCE(p->blocked_donor, NULL);

Ooo! Interesting. I suppose this is still needed with Patch 10 and 11
because a ww_mutex unlock can suddenly clear a cycle before the
Brent checkpoint can converge but the backwards link are already
cyclic?

>  		WARN_ON(p == rq->curr);
>  		deactivate_task(rq, p, DEQUEUE_NOCLOCK);
>  		proxy_set_task_cpu(p, target_cpu);

-- 
Thanks and Regards,
Prateek

