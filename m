Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797952554;
	b=M9cUqDJ7XN2wOQue2YkLumZxcyL6BcVxG73cvKTVnW6Wu0Ad0i1+MsXgZ+3Na/g3DOPJ
	 edkt6zIxOaeOLLuZVLVpTaHms49jk0AjrhbnMi1Y15pzFcMSg8us0ZG/7f2aIFROWeriM
	 vL8zzqtF5jVftLjOVpMwgfGwJQ6/3nylffelkq3aOvfjAyNQ8gTzsZWhOdTbbFDL3a5we
	 G1qXmi7cCr+8LKJt1SdAoABRyOZEVCpMPgNcejNaIzeFg2wyJMHWTGCz6sAcktvrRXkNl
	 VkinNKrmWudI+mUAMmxXerHrFzfUaKm4c0OwXXZKIxsx36aRf9JUTXKNDmFQwKHtCag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952554;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 From:To:CC:References:Content-Language:In-Reply-To:Content-Type:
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
	bh=2uViHULF+ixs3KLEavtXb4ekTpZuozw04rlyzD+Jtx0=;
	b=MBN9qBkkM5UEVzNg8g9h9ffFooURHI7azNEPJ3JwydwcE3tLAlqElgm+kJ6FDPr3vRTJ
	 GFkw+vNOpn0Jrdsv3DDiUUs6lcQvZEeztVHixjpyre3jQmKfNWrz5YhTy799T6UC4rcVd
	 0PBlvI/l0D9TwPzm00krNX3xX8MK2qYm0hK1L37y7zpyOOGHD7w1lOYk4bcZfgd8kie4q
	 sFma6/teeu9/hBKKDPE7gar03dFouzItIG7ZRvOiZXY8jiWRdQJVaow2vjBdwrWLkNtqH
	 +7vGKP59erMteWan/c6KxrYTVN0U7YgptX7RQxsPU0cLiO+soV29VmsSGQbu2sI3OTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Jeq3AXwo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.32
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012032.outbound.protection.outlook.com [40.107.209.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12A9F606A33D
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:15:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12A9F606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Jeq3AXwo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iJWm/z762GZNrDdfLwJxbZJGIxoX/qm0YIxTPcpcoEq3GdQ236+wP3jBLmHeaZlC6rFQ/FdR+Pwt6kLBYg2r2/73IHRkKqCXRoiQVuhBwUwGpDJ8odGEWnEfq0vGXM8kFQ7suASJtSiD0Cl5fdmftSoquu7lPfhcZRfC74g8Jo8Ki5LSqx9FWmpAuRUOQUxGjmmtY90nOP1sfV8piqomY5E7uQovd26RHnEvjidrkbY9DUhlMGdhebCEi+lAf/juu/RTMUKXkAerTMYpEYUeM7y0nht74tHI9NWlalCV8gFojVc/5ZToTf8BuyVgZYpURNVwOUqqMpJa8DNoPhXbyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2uViHULF+ixs3KLEavtXb4ekTpZuozw04rlyzD+Jtx0=;
 b=Dzeosy/6i7dmbLSnMVK/5oTCKDgHqwfjy/scNtBVXfr1/0o4QSmbWuEtmGnm3CwVODMhjzevi6DeiE0IU4pgWuKlI4tpw9KsJI8RUkET/oolftoZO3/qbzgM31ZWU2Gnen0/L9rBjypgHQTCAIPmFymqbh2I7HB0Vn7HIlbP7ot/t5rmltbrhIMmZHqOYKSMjTZvphMSBmg+nzhMUlDxANbDHofjveftAneL+IBy3lW5/8gJ0SUSNi6BKuD0PzCAi7l+AF4rVoPLQk5nDboalpSkPaNeCuBh9nCc4eJHuDPZdU3uiwaKpOlzr5oaA5MnUGbS/69QyfTKAC+L5ALrlg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=google.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2uViHULF+ixs3KLEavtXb4ekTpZuozw04rlyzD+Jtx0=;
 b=Jeq3AXwo/i39cczkCix1HO5cFTDXJ8uMI1BaQYzVRPfR1Y7pTp/1wP/ZdF0Df8svFbNYyHtAKDn8Cheg1t67aWQCYuWBVZhnu40rVxTYZAIc3uu7kSpmlLbTi18I4LQwbGCppUdJm+pwqdUROWRB1C+Eu7GbP0HUYu7ekUK1DYE=
Received: from MN0PR05CA0009.namprd05.prod.outlook.com (2603:10b6:208:52c::29)
 by SJ2PR12MB7992.namprd12.prod.outlook.com (2603:10b6:a03:4c3::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Tue, 22 Dec
 2026 15:15:45 +0000
Received: from BL2PEPF000352CA.namprd02.prod.outlook.com
 (2603:10b6:208:52c:cafe::78) by MN0PR05CA0009.outlook.office365.com
 (2603:10b6:208:52c::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Tue,
 22 Dec 2026 15:15:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BL2PEPF000352CA.mail.protection.outlook.com (10.167.249.132) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 15:15:45 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 09:15:31 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 07:15:30 -0800
Received: from [192.168.0.226] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 22 Dec 2026 09:15:22 -0600
Message-ID: <034d97f9-5a1e-40c1-a3b5-7d0a60e79142@amd.com>
Date: Tue, 22 Dec 2026 20:45:21 +0530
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
From: K Prateek Nayak <kprateek.nayak@amd.com>
To: John Stultz <jstultz@google.com>
CC: Peter Zijlstra <peterz@infradead.org>, LKML
	<linux-kernel@vger.kernel.org>, Juri Lelli <juri.lelli@redhat.com>, "Valentin
 Schneider" <valentin.schneider@arm.com>, Connor O'Brien <connoro@google.com>,
	Ingo Molnar <mingo@redhat.com>, Thomas Gleixner <tglx@linutronix.de>,
	"Vincent Guittot" <vincent.guittot@linaro.org>, Valentin Schneider
	<vschneid@redhat.com>, Suleiman Souhlal <suleiman@google.com>, Andrea Righi
	<arighi@nvidia.com>, Johannes Weiner <hannes@cmpxchg.org>, Metin Kaya
	<Metin.Kaya@arm.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, "Steven
 Rostedt" <rostedt@goodmis.org>, Zimuzo Ezeozue <zezeozue@google.com>, "Waiman
 Long" <longman@redhat.com>, Boqun Feng <boqun.feng@gmail.com>, "Paul E.
 McKenney" <paulmck@kernel.org>, Joel Fernandes <joelagnelf@nvidia.com>, "Qais
 Yousef" <qyousef@layalina.io>, Xuewen Yan <xuewen.yan94@gmail.com>, kuyo
 chang <kuyo.chang@mediatek.com>, hupu <hupu.gm@gmail.com>, Zhan Xusheng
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
 <84c5299e-15c7-449e-93cc-6912a11c3151@amd.com>
Content-Language: en-US
In-Reply-To: <84c5299e-15c7-449e-93cc-6912a11c3151@amd.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL2PEPF000352CA:EE_|SJ2PR12MB7992:EE_
X-MS-Office365-Filtering-Correlation-Id: c83df9c9-2635-492d-9551-08df603e73c6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|1800799024|23010399003|7416014|376014|56012099006|11063799006|4143699003|22082099003|18002099003|261009223027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	vXfSbK5v2KUIedQcN/WeGQAj2gAsaca0nShQFiFFD3KWs2areOMK8KXE672LIU77zjrgrv3XX9sMKmTsRxCb+1wAO0NLJKD3ohMYAE8ciNIU0WaNMtVJF8BZu68odNbkeh00KtlmpWLDfmWykJF+nRrCbEnO8MfNvpQyrdep8cAYis1CsgidHy1/adVU4Mi+uTmblchOEYHvfovHyWsd5AwEDRcjw8uQb+pQz1rtjTUx7aBYVb2QPs5j8g9TwtgfD+Hub5TyTAW3UPGVIx6tUW43XszTUYXtq+uUJiNUl9DP5WaJYx7WbQPJ8JDm1zItXFMUJ7Y92y2IoHIv9QByAj8kzxn5bx4gHh8U1/PcZDax5TkSmDMKMMZfom1dhqXKR2sxJ0uxF17stQifpksLLwWrKGJbxgXJ0heRDZp8fq5C9B3h2+k0vB6THqkO8YPYIMMgoyEBNqE4VldyyHc06oTSeWc4vYMKtmsP7+4CJc+CWvyigOXPvlAT7/atQd1NWujPlrt7efm43Rd71ufCxO87wluWzTqe0y2Erhm1ufhigZquh+nFGFPZEviKJAJI0HmdSzDMMZ/8l59WUOA8IkCQtxl620Nz23Bv3Rq95o3e1ASSWJy2aGQLLCXaq76MZOiOJLC/InEURbom30FB28CPjK0FL9u/wyEe19OmWqA=
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(1800799024)(23010399003)(7416014)(376014)(56012099006)(11063799006)(4143699003)(22082099003)(18002099003)(261009223027099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	te4L1XpMX/YQwBVHa29kkTcZ66wAX6Hx3yFCDLDb/r/bBw9OJAmv6xuCARlzv8pEF2vGTaN1Ku7tQy6IkMSaZ5asWAKo3w7IMYFhHnKqXLZHMYJcbUYjd4kOB8iJtlvq8pYIJui6wv2RNayRaNM1abWGyiFJcK/YXEHpllXAk+kuBp9wbmFqoS2bpR9J4tVuIn64QEUDl+0lF+q8cLMesOTVFCi1fKEFVIz0o6ol+//Ci/m6GsOCBWaI1ukt7FeE+Ot41+uxRdZ/r1ezUGVm1Tmiq2r2lA6SJNJef3j8x/6+1LkeBLc8LMh7ydnxB7jnD24uAWMyERV5tgJhGd1VKeFq705AA11/qmXR7wABG2wPgSt8vaglvzZ9uHMLRBwwlhChPWWZMZgXZsJIzIs7OpYfmw6iIEzyQLyz3ri+pJb/uQQfIBWPrtiFzu3hhNml
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 15:15:45.6097
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c83df9c9-2635-492d-9551-08df603e73c6
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL2PEPF000352CA.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB7992

Hello John,

On 12/16/2026 2:01 PM, K Prateek Nayak wrote:
>> I'm working on a series of just fixups for upstream (and changes in
>> Peter's current sched/proxy stack), so let me get that cleaned up (and
>> maybe even sent out), and I'll re-apply peter's version of sleeping
>> owner and your fixup on top of that to make sure we're not hitting
>> something earlier in the stack here.
> 
> I think the parts that assume sleeping task can't be queued under
> task_rq_lock() goes sideways here. I had kinda stumbled on this in [1]
> and that had forced me to use the rq_lock() + TASK_ON_RQ_MIGRATING for
> added stability from other movements.
> 
> [1] https://lore.kernel.org/lkml/20260826062901.2137-1-kprateek.nayak@amd.com/
> 
> Lemme see if I can fit that on top of Peter's tree.

So this is what I ended up with:
https://github.com/kudureranganath/linux/tree/wip/sched/sleeping_onwer_rfc_v0

I'll probably rebase them on top of your other fixes and send an
official RFC once everyone is back but so far it has survived more
than a couple hours of locktorture, rcutorture, ww_mutex selftest
and sched-messaging each so a tad bit more testing than last time.

Happy holidays! We can take a look at these after the new years.

-- 
Thanks and Regards,
Prateek

