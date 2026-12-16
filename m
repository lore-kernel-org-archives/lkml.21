Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797410008;
	b=KTYhKI39w47CJB3yFN3o4lSv965WC7WXW4J8qMbQM/B6bPsu1Na/50MA+fNqY5eiYk+n
	 La1WnpnSHFrZI78SJyrucb5T/pV5/F+YPyX9HYz9GvmQgg88peRYBgEoxzVuz+XhgEzsx
	 24aFMch/sP3xyB14XAbbhJXWx6cuMZN3J1h06tP3+qJ5oY4e6EUkA8ODjHgwHyF6bNKsA
	 55Agf6Ku6uoIUyA71YCiM7aPvjhczyYu08dendrwxzrGBPTU+36Wnx8TtYD6LG5SAS+RE
	 Gy0Li2BHq1H+o4AFDsKTVRXeobzbjlZ6hAJ3/nD5uIwpy+9XLBpPNZDewFN/gxr/UiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410008;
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
	bh=0NxJVREpD4RsAu3tCYXF1RuAZDvzveRgiNyZVl8syIk=;
	b=FFfF+7qJ31NzzRZh3G0Aak986pKZAUpbMAeItN5KyKdl9M26dnT/YwKDxF5pqcw3SzWU
	 u3dqeLd67l/ivZKmmEOx+jg4cqRDJLql66NdtERjzeelvx2PNZKOnazzSPlMvO13zM+6h
	 avzDd4k/YY3/ENGPAY8mWwkqg2TE1qD2A1k67WS5ViBaAI6KbLDOOAWClSQe9FpX2b1Vz
	 aoW5lAtu/331p+xJXhZeGWq2bDYN7o+r7I05REoFwAhxVODSRKVls/I8LELFIA0eG51mP
	 itobeTej4dI0loQooTYd02rJpgR9ETCrABO3W8cfCvWgX36bwzQkg4cUdwXE0zqGsjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VwlHlVy2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.1
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010001.outbound.protection.outlook.com [52.101.46.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29B0F606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29B0F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=VwlHlVy2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Prz84dhGAPLs8ZgG5yAul72lHBHRLJlr03Q7DkL1tK71pvuWYwgFrBraIrTO9uPozNYhB34ihjKsSBDQdcDi+6mj/ChSVldLOv7t39533NU+DAC15l52pT1HwOn9gl4ggglIU3dnOy4c+ybu9zkwLO7gaAVG0B7xPNQmqVee0YL+ujwQGpBBo/pjPbAcxmwcXSXmPkwg6kt1EyrEgBawrKA+TJRsxhVCMgPc65EuHNFBthTRL7crXcDuBRD6mw4ByDaLQhqdFHzE7jE+F91tDpiu0/CHyeFviFXydhqlo2aB528IcyjEkY0LlA/iFLFL/UoI/lGhlzrjSqXsIgLdEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0NxJVREpD4RsAu3tCYXF1RuAZDvzveRgiNyZVl8syIk=;
 b=b+KZ+5HZN+FVkguPVbxhXyqiKDAGsFhSo/t3QRfWlUfADtFe3bFPjqFO/pnzM8jHlL1bp/ZjZ6sByXZttx5PZDE35TXrnVVp/rk7MpRI9mGbUTkJiBR5W89LHilB5xAlwhpijwcmlyVNAFdCRmW+ipNBmZdrN9rM6i4pQH96ODXBJev2FfWtMWKcLHSdF05HNONydl2DDUsSA7+UikaHy1wSBiyVtVzl+9cvbFWp48ZkIRp+Alccx9UOSGTAxL7GaWDrPLNaec8IIhQyAG7jFA0to4Vakku/ckItAAZWOsls6w/ElPLYzfEvIvvoj0Kd1kF7wBThs6Du6gxSD7a3ZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=google.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0NxJVREpD4RsAu3tCYXF1RuAZDvzveRgiNyZVl8syIk=;
 b=VwlHlVy2L1C1qPRgwD3DPDuJTH0MKKosPtq49JSndJ0W6gFE6UFzhDkINjFNPM2S227fpIzkiO+6X8HvcUyNL8wVbL7k0Q78f86zDOQhp8ZRuSUilp5aK+Mw9kCxfp5DBqaTLZ2b+ydt2G/2flB5VTliCqeQwv4QZPVp0Is61GA=
Received: from CH5PR05CA0018.namprd05.prod.outlook.com (2603:10b6:610:1f0::28)
 by CH3PR12MB8330.namprd12.prod.outlook.com (2603:10b6:610:12c::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 08:33:23 +0000
Received: from BL6PEPF0006C3E0.namprd02.prod.outlook.com
 (2603:10b6:610:1f0:cafe::19) by CH5PR05CA0018.outlook.office365.com
 (2603:10b6:610:1f0::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Wed, 16
 Dec 2026 08:33:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BL6PEPF0006C3E0.mail.protection.outlook.com (10.167.249.235) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Wed, 16 Dec 2026 08:33:22 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 02:31:21 -0600
Received: from [10.85.42.255] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Wed, 16 Dec 2026 02:31:14 -0600
Message-ID: <84c5299e-15c7-449e-93cc-6912a11c3151@amd.com>
Date: Wed, 16 Dec 2026 14:01:13 +0530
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
 <b615e46e-ba9c-475e-9283-4e55f9bab98b@amd.com>
 <CANDhNCrGMFTVYgkCoug6w-4CHgWXj+OOT4Wi8_f6x8wy4Do_9A@mail.gmail.com>
Content-Language: en-US
From: K Prateek Nayak <kprateek.nayak@amd.com>
In-Reply-To: <CANDhNCrGMFTVYgkCoug6w-4CHgWXj+OOT4Wi8_f6x8wy4Do_9A@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3E0:EE_|CH3PR12MB8330:EE_
X-MS-Office365-Filtering-Correlation-Id: 0aeca387-4eaf-4d23-8653-08df5b4f3f1d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|82310400026|36860700016|23010399003|1800799024|11063799006|56012099006|4143699003|261009223027099003|13003099007|18002099003|22082099003|261028144727099003|261026121527099003|261022075727099003|261026140227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	tct7n/4zQZ33b2xaX0eeBJpE7yeVFmFAo1NraL8KmqTTbLCj2gY7P4f31jMdnivnfBOtJGfAsMlt9nWVJH+rOdWlFX99CUSYsTbW7JMYH0I4E4EdE++mBfQoZcsEkxsBtYmtOxvdhPzvR6wT4iQz5g41bTAKnNVoUFFScucOLOvbRDxP22YhK4jl4mI28Zs8XSC60kNmT79QgSySJ+Kg/hZ8lpu1CNC512W1w1JcIeJB4IXfefc6q2ZbOWxPeVriTzrqkY10mEcKSMEbJMM86hoWqvvBK+s2taqcByvdxlRDRVQpnmncZlWKcfVQSWol4R03Kg/NqySbXMgqzF2IDXJhJGLe9HccnwnwxQLQiqmiQ1j2/WS5R4tGH6mZSNNO/FAWGsHbOjVeiVf3CVoN46I+CvMvGOjOlPd3RGfIQwOWfVAOHko6pyB1MXwoQ33Oan4l2rxaYY6OW59hBOWQhI8pvifQMnK9T96a/kJ8wVhbYl+JyzxpKlaIfmzChNni0gOI3Lyz1z6I2dLo3wOoTFlNaT6LIBz7WObM5TLhiO9ugOaUGiN/EooiMXj12pJ/8UP2kXCUez3E//TowqTNwben3ojxVlRoaTNu/Bx3eVQ7aujgO/5fuHgpJZh0kUKjlrk66WkQrJBVssiEcqHWpSrHqnaU7S9P8Ahzs5b9tTE=
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(56012099006)(4143699003)(261009223027099003)(13003099007)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261022075727099003)(261026140227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	M9tAlenMn7+5soaQfT8rBxdg5tm6MaJfqX2mLpzXXJCY7/B5xgFWlNS1Tvh4i9G3QGR6KeYLHeOack3vGUScrrNZY0JtMY8Ek7W1b1rdbk62kZJh2iu0daBH7l7QXaE/p27OTrrJGV/6qtk5ylENSuylbC36rppuYM9nCSvh1dHMPPVzwI7hx/mSVdQ3pmJFIbDONSehe+5Ue2UrpmByGih6T3FmG1Hwb3VM9hkyKl5IzqUkouMjmU6bCBZKlH8+zjdqJRPHQtOdutweRXCbNpO2YtL0fV5ymXnuS5K4DEpgz3B2IFQfed8fHYi28gLCn/OgwNQX07CdVVzEgEhKEmcvSI6+e1QgN9S9UbmB8wnwhi5hKqfxdcqveDBensSjlfr7A/flgwWw0W+zeRizv9tJQOjWRosSqNGHCswR7pSlO9BvK5zNvb8r0F98jSnC
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 08:33:22.8993
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0aeca387-4eaf-4d23-8653-08df5b4f3f1d
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL6PEPF0006C3E0.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8330

Hello John,

On 12/16/2026 7:14 AM, John Stultz wrote:
> Unfortunately I'm still seeing a lot of:
> 
> [    5.811153] ------------[ cut here ]------------
> [    5.811161] WARNING: kernel/sched/sched.h:1741 at

Interesting!

> do_set_cpus_allowed+0xaf/0xc0, CPU#47: torture_shuffle/443
> [    5.811668] CPU: 47 UID: 0 PID: 443 Comm: torture_shuffle Not
> tainted 7.4.0-rc6-00363-gb1b449b4691f #95 PREEMPT(full)
> [    5.811668] Hardware name: QEMU Standard PC (i440FX + PIIX, 1996),
> BIOS 1.17.0-debian-1.17.0-1 04/01/2014
> [    5.811668] RIP: 0010:do_set_cpus_allowed+0xaf/0xc0
> [    5.811668] Code: 48 8d 78 48 85 d2 74 0b 48 8b b8 68 13 00 00 48
> 83 c7 48 48 83 c7 18 be ff ff ff ff e8 fa 65 3c 01 85 c0 0f 85 6e ff
> ff ff 0
> [    5.811668] RSP: 0000:ffffc9000110fe20 EFLAGS: 00010046
> [    5.811668] RAX: 0000000000000000 RBX: ffff88810aed8000 RCX: 0000000000000001
> [    5.811668] RDX: 0000000000000001 RSI: ffffffff82f26df7 RDI: ffffffff82f4f818
> [    5.811668] RBP: ffffc9000110fea8 R08: 0000000000000001 R09: 00000000a0183787
> [    5.811668] R10: 000000000000002f R11: ffff888102c63038 R12: 0000000000000038
> [    5.811668] R13: ffffc9000110fe80 R14: ffffc9000110fea8 R15: ffffc90000017d58
> [    5.811668] FS:  0000000000000000(0000) GS:ffff8882353b3000(0000)
> knlGS:0000000000000000
> [    5.811668] CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
> [    5.811668] CR2: 0000000000000000 CR3: 000000000384c001 CR4: 0000000000370ef0
> [    5.811668] Call Trace:
> [    5.811668]  <TASK>
> [    5.811668]  __set_cpus_allowed_ptr_locked+0x143/0x220
> [    5.811668]  ? __pfx_torture_shuffle+0x10/0x10

We take the task_rq_lock here but I wonder if the activation of a
blocked_task doing proxy_set_task_cpu() in in activate_blocked_waiter()
changes this mid way in between an affinity change.

Now that I think about this, any task_rq_lock with sched/proxy version
cannot guarantee task_on_rq_queued() won't turn true suddenly between
the sched_change guard.

> [    5.811668]  __set_cpus_allowed_ptr+0x64/0xa0
> [    5.811668]  set_cpus_allowed_ptr+0x3a/0x60
> [    5.811668]  torture_shuffle+0x12b/0x230
> [    5.811668]  kthread+0x103/0x130
> [    5.811668]  ? __pfx_kthread+0x10/0x10
> [    5.811668]  ret_from_fork+0x27c/0x340
> [    5.811668]  ? __pfx_kthread+0x10/0x10
> [    5.811668]  ret_from_fork_asm+0x1a/0x30
> [    5.811668]  </TASK>
> [    5.811668] irq event stamp: 115948
> [    5.811668] hardirqs last  enabled at (115947):
> [<ffffffff8275cb10>] _raw_spin_unlock_irqrestore+0x50/0x60
> [    5.811668] hardirqs last disabled at (115948):
> [<ffffffff8275c624>] _raw_spin_lock_irqsave+0x54/0x60
> [    5.811668] softirqs last  enabled at (101236):
> [<ffffffff8132c3c9>] __irq_exit_rcu+0xf9/0x170
> [    5.811668] softirqs last disabled at (101231):
> [<ffffffff8132c3c9>] __irq_exit_rcu+0xf9/0x170
> [    5.811668] ---[ end trace 0000000000000000 ]---
> [    5.811668] ------------[ cut here ]------------
> 
> also at:
> [    5.811668] WARNING: kernel/sched/sched.h:1741 at
> sched_change_begin+0x1b6/0x2b0, CPU#47: torture_shuffle/443
> [    5.811668] WARNING: kernel/sched/sched.h:1741 at
> update_rq_clock+0x12d/0x290, CPU#47: torture_shuffle/443
> [    5.812311] WARNING: kernel/sched/sched.h:1741 at
> update_se+0xbe/0x570, CPU#47: torture_shuffle/443
> [    5.812311] WARNING: kernel/sched/sched.h:1741 at
> sched_change_end+0x14c/0x1a0, CPU#47: torture_shuffle/443
> 
> all down-call of set_cpus_allowed_ptr().
> 
> It did seem to boot, but eventually I hit:
> BUG: scheduling while atomic: lock_torture_wr/531/0x00000002

I think this might be be some kind of side-effect of the above
theory where something trips up from a concurrent state change
although that leading to scheduling while atomic is interesting.

> 
> I'm working on a series of just fixups for upstream (and changes in
> Peter's current sched/proxy stack), so let me get that cleaned up (and
> maybe even sent out), and I'll re-apply peter's version of sleeping
> owner and your fixup on top of that to make sure we're not hitting
> something earlier in the stack here.

I think the parts that assume sleeping task can't be queued under
task_rq_lock() goes sideways here. I had kinda stumbled on this in [1]
and that had forced me to use the rq_lock() + TASK_ON_RQ_MIGRATING for
added stability from other movements.

[1] https://lore.kernel.org/lkml/20260826062901.2137-1-kprateek.nayak@amd.com/

Lemme see if I can fit that on top of Peter's tree.

-- 
Thanks and Regards,
Prateek

