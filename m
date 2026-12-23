Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797995193;
	b=SKbsQ5vtK1ThJ/UvdpiNp9hZM8qBP/n+hwCAluuJKfaKnboPHw3FzzShat9UfTM9TZz7
	 LY2kLhxF6iipz6a5aE8sfUhPaR7ut/Xul3aOGXiwipkS4zhwayEesH8QBwek+nVLD4Z9F
	 tq3Xlxd0jHBwUc/mmY4ifFZ6HdBfOa4TbMcq8bLl39AyhhqftxFUFTC/CNCEgVEEuO2+s
	 bGID6sJuJYga/gZBfZ9N3t7ww0szIcUw+tbFbyhy5wxHaQ0UfLGcct1fuWXIuZSoKchAl
	 VKAOTVSq1mufQqpGYXCkWrwmHx9/BdR91wDPS6oPNLYf/1IgNxGihHPQvGd/2Jk0lqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797995193;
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
	bh=E2/OOL8nx3n0RbZIbF+11B3bBg4dnPIZcSGNgutfW8M=;
	b=uPaw6yfPYX+NvmkvyP6PqnQA/kvYqjlB//lrn2XVyAswOUDs/VkEN4gMo560681imBBc
	 zKf4Dvz33Nq1JMi9VfAQCIY1a5dlC6vct9eFZyAFpt/7TwoDQCPuoaYEa3a3Fa9cSD0u0
	 Us2NIxIbwx6IJ9wZN7Z8qmqf2HYca40OtLTkFzuD01fjfY38LaSWUXquN7tJMec8iCagJ
	 nnwGtvtTFpYR5Z+0oEuYz7bRDgF2ord8yRo94r1NjG5iuntRKnY/ibiot4lY+22gxTW8X
	 1bG5n50YT0vL45X1Ot9PjO/GYfvj6w9XRwkSG3cU3qJcp2VTDIzFL6qSWoYKFKtCrWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Rn95vhg4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.69
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013069.outbound.protection.outlook.com [40.93.201.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 533AC606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 533AC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Rn95vhg4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nBMXAIdCOpyQwUEpSuZ3TwvGtgPX3WO32h1OYaJmuZsAkJSGQcYGu+xkri2eKWJM5z5nCX/tq1K+pxo9ZaBU7dN5wWfWP1vs5pYbAWraIcBHx9ZWvIE3ylZWV4fYuQqqFvP9IZ92dkodSFTl9soISGoNZeRdw0BW/8J2TT5OSa96WofJJ02YmG4fMmRdFV2wSvq/gK2r6I6N3DJH9azVHrslwFV3S1w5Pp2h7p0Ao6wA4MS03n+Z7OHjy5vnmB0VGDqwDsCwUWgT1BhLBfVToqk80ObPA9SAMh50AoTRrzutYJd8w9d1RghntCKGVeTHk4llVETWDj9hK3Lgu5fjhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E2/OOL8nx3n0RbZIbF+11B3bBg4dnPIZcSGNgutfW8M=;
 b=Bjr/YEWnLDBstbV+3/xblVmTcyTmfPdaZQnzQfwr+SupGBRVY6P4/movRA6i5LP6dxZKMaqH5h8BEATTagCwsy790kq2ok8Of2aS9bxl9r9gQzNy5PcMT9BlmyO87nLDlIv5S474PJ+qd+Q1BxCNHbCqB5wKJyZ86ePdTccuJtbKVkv7RisgVEdy2dlzBZKppRpTYNKL6D9j5Dae8kIq2mXgtZoaO9T+RAVBdmiH0zoYRfO/+flJdGTnDbRuJdJFpTU9HPw+X2l1nL/sIAWJpxFpXzO9gLqtB6vkdrMJK+J1Jy7UnH18KwXVPFO+UGxc2y54VNpIvCbVs+WDfYpfOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E2/OOL8nx3n0RbZIbF+11B3bBg4dnPIZcSGNgutfW8M=;
 b=Rn95vhg4czag86+iWdk/KjWqVVVT0d1maVHz4ZXl/XcLGEgn/1c4BZRT9pjNb9YPQnm85P1cyQpG4DampVIBsCGNREXiSRYttHyiTi8L+yL4+X21nib3A9LmCg6Ocme7Uu0OApXRc3J4vSxljO/hMERiJmKMHXXdWsRiNIjyzM4=
Received: from CH2PR02CA0010.namprd02.prod.outlook.com (2603:10b6:610:4e::20)
 by DS0PR12MB8456.namprd12.prod.outlook.com (2603:10b6:8:161::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 03:06:29 +0000
Received: from CH1PEPF0005BD5F.namprd02.prod.outlook.com
 (2603:10b6:610:4e:cafe::12) by CH2PR02CA0010.outlook.office365.com
 (2603:10b6:610:4e::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Wed,
 23 Dec 2026 03:06:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH1PEPF0005BD5F.mail.protection.outlook.com (10.167.244.248) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 03:06:29 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 21:06:29 -0600
Received: from [10.85.37.185] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 22 Dec 2026 21:06:26 -0600
Message-ID: <79fe78ef-1fe0-47ba-95dd-e14b2c38b12a@amd.com>
Date: Wed, 23 Dec 2026 08:36:20 +0530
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
Subject: Re: [PATCH] sched/fair: Cap per-CPU group shares at tg->shares in
 calc_concur_shares()
To: Taehyun Kim <taehyunkim.mail@gmail.com>, Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>
CC: Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt
	<rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman
	<mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
	<linux-kernel@vger.kernel.org>
References: <20261222163945.101132-1-taehyunkim.mail@gmail.com>
 <20261222184201.108586-1-taehyunkim.mail@gmail.com>
Content-Language: en-US
From: K Prateek Nayak <kprateek.nayak@amd.com>
In-Reply-To: <20261222184201.108586-1-taehyunkim.mail@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD5F:EE_|DS0PR12MB8456:EE_
X-MS-Office365-Filtering-Correlation-Id: 3cf4b7d9-a824-442d-ac30-08df60a1bd75
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|82310400026|36860700016|23010399003|56012099006|11063799006|4143699003|22082099003|18002099003|261026140227099003|261022075727099003|261021135927099003|261028144727099003|261026121527099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	UBpNhwzr95hbjg9SlSnGcigc6jjIyZCIygCk5DLyeH/d4xQRm0fsuuVZug7r704n4FhWD/TDNTwDjkvQaAmQfvZ4+jKb0ldxOcwusTNhKGwC+/NS0W/Jk0aXq0FFpvVS9kMen6XGkRFeSDeokVPuU7zLqHyQaceElqEpdL8dWKh5oujUdYC0fM1nn4gePkD03O12XV/DyK9nzdunLDeGXDONhi10s5fKKiT2rEGoVCNmEbN8O9WBCXxPur/1ME8tqW2JQzTW7/ETAGIxAdPrVe2oL9kekC6wUMUpbCAfVig5auGWYTgvM0DkCCR3H/t87I9ZYLotjpGtQeoIrpNS+TZdM7MM7OCU4C2+gEIlDwEv8noRWZNj+tQP3Kw+nPkYMfkmdPKD+Ie4zxJUFXs0MdDcpPgqeYlybmVOxu4ZAhkmkTEvImLQfgUYYbxEwPD7j5+WHanSYWrJJuTN70HM6OYAzwdvDL5QQwA1pbFHgCCAfbDE1zgWoY69+nZ1iFQaMs2ID8Mb1arVvyHMifXIW7O2XOD35ls/jE9tieQ5rm0uY8/fcl+R3xYOpRdfIhhqfyryKnPC8mBTNfqTh+gV5B+RvGWbbqt/9ma+Y1GyUkSDjEHm27o5GVbcCw/EDNvKGP9ypL20SLukisatYySeizq5Df8mQI0tOWvpKps32zm+1FtArYFNA6vJ/Lz+7V3brNGq3FJThx1pCbIQSZJtpw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(82310400026)(36860700016)(23010399003)(56012099006)(11063799006)(4143699003)(22082099003)(18002099003)(261026140227099003)(261022075727099003)(261021135927099003)(261028144727099003)(261026121527099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	VLOyqTgtehSIxBhosy5pVBJOpmSoQhdUqGu0P1YI51//Fk2Y4GHaJdN0atpoYSxnSzpTOSc4EGy2DRgNW2LExN7irAeczp7Qr1oRSQkrcFjAki05HMyV7zybRLV1S782d19KV2CAJWqySmBdZuTdUwUR/fJCpF7mk05PbwfBuDtWh2+ukYqLuKa3ALvwyaeDYCg242GSI2cDpHKdirGW5e0DyhBLAMVirH0LSNm23vWEmPVpsJmsgKJ4MqkcPV6rVG46Y+8n6rTis+WIQdOkF/8rSGhxN6cfcl6StlYQPQaBRilCphpdSjUJDRiavNySFZIGnKMhZplr7muy/TLG/nccMTrw49MZ6DXjx+uSDeIRVKngvry6OQGRpQYE2ruMcXKd6EGD5exI69u/ZwWl005DAZdlAPNKjPs6Fc5s5mO0idrvaYLdR4Io1l5Hbutj
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 03:06:29.4211
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3cf4b7d9-a824-442d-ac30-08df60a1bd75
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH1PEPF0005BD5F.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8456

On 12/23/2026 12:12 AM, Taehyun Kim wrote:
> Following up with a caveat found during non-adversarial workload testing
> (Linux v7.4 KVM, N=8 vCPUs, sibling cgroup v2 with cpu.weight 100:100,
> 5 runs of 5s each):
> 
> Capping shares_max at tg->shares introduces a load-balancing regression
> for unpinned bursty nice-0 workers when a sibling group saturates all
> CPUs (1x busy coordinator on CPU 0 + 7x unpinned nice-0 workers doing
> 5ms work / 20ms period vs. 8x busy nice-0 sibling):
> 
>   staggered wakeups:
>     concur orig:    wakeup p99 1.41 ms, completion p99  9.75 ms,   0 overruns
>     concur patched: wakeup p99 4.51 ms, completion p99 18.02 ms, 469 overruns (>20ms, total across 5 runs)
>   synchronized wakeups:
>     concur orig:    wakeup p99 1.40 ms, completion p99 10.99 ms,   0 overruns
>     concur patched: wakeup p99 5.62 ms, completion p99 17.96 ms,   0 overruns
> 
> When 2+ unpinned workers transiently land on the same CPU, capping that
> CPU at tg->shares flattens the per-CPU load gradient (1 vs 2+ tasks look
> similarly weighted at the root rq, attenuating per-task h_load), which
> can cause sticky co-location similar to 'up' mode (where 3 workers stayed
> co-located in one run). This may be part of why calc_concur_shares()
> originally left shares_max uncapped.
> 
> For completeness, pinned bursty workers (completion p99 9.51 -> 9.51 ms),
> fork-join serial phases (mean 28.77 -> 28.68 ms), and cpuset-constrained
> groups showed no regression; intra-group nice asymmetry (1x nice-0 + 7x
> nice +10 vs. uniform sibling) traded -9.3% aggregate throughput (3.12 ->
> 2.83 cores) for restoring CPU 0 sibling p99 (14.86 -> 5.26 ms).
> 
> Feedback on whether this trade-off is acceptable or if a different
> direction is preferred for 'concur' mode would be appreciated.

Does the max_shares cap from calc_max_shares() of:

  max_shares = scale_load(sched_prio_to_weight[0]);

make the situation any better?

-- 
Thanks and Regards,
Prateek

