Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796622581;
	b=JvKjoo+WY0fWuiDyd7NkuwWzGjboKaJwp4NUCPCJRKTPUjAV8WxJy6/RKZMBxbDUIwM0
	 /VtIvtsCco9gnIhZyVswJ6NG2YB680rAllxSawdrvSeMDhuoHtsbG+m2Q9uwFPGqTWxzv
	 yiQleUMQHz+2n0D4mdaZzbvzZRj/L1oWl4ems1X3GQK1+OM9Ihts4v0ZAXDujWN7K+mQ2
	 vy/Y12fCKjiZoiOlJKQG28R857XhLK4zHXXAtzRVNtUs1CzOVvjOUcN47IS2VEhrHFQF8
	 qKr1zDf52iQcx4ngng2wqf8yhyVWkeAmo9VezepS11Tb6md6DUttUq1DmbuULoDobYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796622581;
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
	bh=vUJCy6CU3VqZY247E1faVLBf0/WP9V3FCs/mIxmfKDU=;
	b=iKDC6mHWGa1IQv2K++FhwsDaTUHm/YF+0jtyBroLf/Jp092Ru1RjHqb3A3GCGWm/UBqw
	 odDxozhlj/Zosl+LhIxLlnUVXpRwFloxsVTrWktbp0OviacQFX9abrIU80JhbipjcKLfF
	 kPWaco9W7r0z2giVhVvWls5SrGmNlH38QN2StSo8XXydx7V8TNBat/rdhaN8sRb1FGwtH
	 hVHCYoKW1M/xSDFlpfQr8ch2MtQnClDYqP60jP+QB0BM1DpfQlGET5ZUTCbtSosmkevVg
	 7KAjlOnGdsQgKyJCyaCpvsZpf8kl71qa/VP2ZTgbwT8UMZknJqhZSbmQ12/cAIf8UDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nQbyXKWm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.69
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011069.outbound.protection.outlook.com [52.101.52.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71766606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:49:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71766606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nQbyXKWm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vqpcpdDDvApLy6oSoJ20t0VbYLD5Frd6mg9GfdvkjtADJt6BxbxPQuOWC7EOJkjnmwd4lJ93l1QhGFd9ThmbrAOVFwtHVSobiH3pm4Sjxguzy/5vXwn1YXLAdQ3qXGilIS1WiaI988ir5YycD6XRkQDB5h03WFLR3DXXOzfAM7OsbyvRb2Ulhr4R5TtHIa3HXtjfdz7a2CuBFd+9XWtUbE8MXfDdFDQPxKtWEwJ3LUbc8OVcQyBIn3FMrzM7P8A930pQ1mAQRTKgsXg/ak6ESE5TL3rp6eVxBazdWnA1l9UybA/9IDnqHPapwpFVJMwKfC2uMJYHN69l6O0RV8pATA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vUJCy6CU3VqZY247E1faVLBf0/WP9V3FCs/mIxmfKDU=;
 b=s54kp9Tv87vebrLXhvD8eZTTEGLkJ3MMHl0MuPFxaJFKky0LyS+zV2FpiAfUrxrzJLE+AKMdA0awPMPHyA2nIQJ53zBFh42I9hxonNTJUibkCRQ3xCL/VeQNDRr5Fi5Q/3/VE6XXfe3d/gqDRDtjUUObgz4rxYCA4zKs2ZhL7CAhaPzO1YJ0sKbOdeIPmFFWERWPktR6uCo1rIl+c6AODKg2NhgY5B68EFFOwykmUyzR7ONvfPhGglLlpExyk6WGv4PuHR2KC583osK4cZBiURALBURrCwpyvZ/iifZclgneuEUH2w50nQu5HR8ZmfiveooxLgM5jRLujs0WhHm07g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vUJCy6CU3VqZY247E1faVLBf0/WP9V3FCs/mIxmfKDU=;
 b=nQbyXKWmBuUnuXnT58DDgcEaP59UvSbx+c3ap//LYXscojiC4knGyRHVJG+3UHx1soX5EAsNDN1TmWnB8O7Jyh18srX3m2Vy9OBJzfkN6H2q/5C6qNrAD/8bylhBYMf3V33NhVnWRO5K7cXvkjspFK9TXuLq1kOwECxyKezC7FU=
Received: from CH5P223CA0005.NAMP223.PROD.OUTLOOK.COM (2603:10b6:610:1f3::17)
 by BL3PR12MB6617.namprd12.prod.outlook.com (2603:10b6:208:38c::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 05:49:35 +0000
Received: from CH01EPF000BE949.namprd02.prod.outlook.com
 (2603:10b6:610:1f3:cafe::26) by CH5P223CA0005.outlook.office365.com
 (2603:10b6:610:1f3::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 05:49:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CH01EPF000BE949.mail.protection.outlook.com (10.167.244.197) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 05:49:35 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 23:49:35 -0600
Received: from [192.168.0.152] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Sun, 6 Dec 2026 23:49:31 -0600
Message-ID: <be09de02-256e-4a6f-a210-51173c584eb9@amd.com>
Date: Mon, 7 Dec 2026 11:19:31 +0530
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
Subject: Re: [RFC PATCH v0 0/4] pghot: Async batched hot page promotion
To: <linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>
CC: <jic23@kernel.org>, <gourry@gourry.net>, <rientjes@google.com>,
	<weixugc@google.com>, <ying.huang@linux.alibaba.com>, <dave@stgolabs.net>,
	<yiannis@zptcorp.com>, <kinseyho@google.com>, <joshua.hahnjy@gmail.com>,
	<yuanchu@google.com>, <linyongting@bytedance.com>
References: <20261207054318.416224-1-bharata@amd.com>
Content-Language: en-US
From: Bharata B Rao <bharata@amd.com>
In-Reply-To: <20261207054318.416224-1-bharata@amd.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE949:EE_|BL3PR12MB6617:EE_
X-MS-Office365-Filtering-Correlation-Id: 76e3408e-3112-40d2-597d-08df5425dfcb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|7416014|82310400026|18002099003|22082099003|10067099003|56012099006|261021123027099003|261022105027099003|261028144727099003|261026140227099003|261102123227099003|261021121427099003|261026121527099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	5BLHM1V62bgKcnv1gSAkRyFF1E1ii3Z5R1KyMhgDCjl6obQzOhODEMv2nOICxQnfC7BzLVGGhMsn8woA2x5qL0xxp6rqEDJYTlWlGxhwdaIzEU6owF3XGlDUmX0faoF2mvwhmYXHd9zFNd5e4J3JiCmToHHPsaH/YWDcNKrb1UO8xIf12U0Cz1axtZeXt5k+Ayel8ZN4Kxya5OFUnELoHDoXTB5vH+/ZAzZYZW6kwo3puBuyxOy+1x4pEg4yIGOy0LQNuPXQcLdCLPFurjBFkUgfUvYEYa71tkTcoGKCPEWjef1jlejlBFkBT0ls+YMTLd3b8AWGGR04os5lWJW+/oHepe9JTbgY7BptVU58kqGJuX6H466WPJ4MbzDzsYcKfGhy0caXWGzz2ZU11Wzf/CUys/McKCVZhnRlIN8avOa90/Nr24upAIgdq7BAS/EwUpWsEys4OoAXLL7/lPp9EgJt8+I3v5Narl66x51b84WhrM3bRtznSVXML33i7pI6uR6Qh7jV5bgKnF6aDTc8Y7Rri9GPkUXEkjk7UOu90gRjhBZYYxku8HzTfIbCCmHh747eI/OHwjUz274wnwzhSMKT+GYBvwS/KjkIBdwmWp13lWsdGqQXGaWTAYYHDQuCblFaI4kLzQFmfTFqUvscyApaR21CxwEoFFhmjf15Vl9fPwF2rBIvBIqNv7SLxaYS5rNFBR159g4wLv6LT6mvnQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(7416014)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261021123027099003)(261022105027099003)(261028144727099003)(261026140227099003)(261102123227099003)(261021121427099003)(261026121527099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	c3jC7kDyfPQebbmvjJmAMD+0ylrSq6mHxLqPv1aDrOvtY5M1476YxGIaHWtGc3rhBCUUpU7iXy5vzVfDkR7cZDjSdV92nWQBq0J5Whi1+4UgrAwD4WrDmll9FAuZKEYsRgI/Kmq2gOccqAQfjxWd2OOBvEN41FOTrJVWy8Wul7DlxJG0Hi9dOggyUFSkEo85gCDcP0009J4cgJMrTXjuTikCEFozYCHdtWF2RStIXm9J2mXoOd/xUpHuAC1K58taJB0tPlMeljP6YPPgTpSbFn2IjfZYnsmNAt6TBGc74+pqQRAcbKQY1qiqxOZXS9TXJqmTEkNimLiW1Hqq6L7gIrWz3kisLJtDml7sjPei6Xils+DpT3m8uAdvMqFrJjX9m1L+SDvBuDGyF6C0DtjwNjj1t4Af/zxSb2WFnrNuX1puI4fmbVDPKLlr+FAKkUqU
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 05:49:35.4517
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 76e3408e-3112-40d2-597d-08df5425dfcb
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE949.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6617

On 07-Dec-26 11:13 AM, Bharata B Rao wrote:
> Test results summary
> ====================
> All runs are on an AMD EPYC system with two DRAM nodes and one CXL
> node, comparing NUMAB2 on the base kernel (sync, migration in the
> hint fault) against async-mig (kmigrated, default batch of 64).
> Detailed results for each benchmark follow as separate replies.
NUMAB0 vs base NUMAB2 vs async-mig NUMAB2, W32 pointer-chase phase shift
=======================================================================

Machine:  congo, AMD EPYC 9756, nodes 0/1 DRAM (CPUs), node 2 CXL.
Kernels:  7.4.0-rc3-base+      hint fault migrates the folio itself
          7.4.0-rc3-asyn-mig+  hint fault records the PFN; kmigrated
                               promotes in batches
Workload: pghot_phase W32: 32 threads, eight 1 GiB phases on CXL, 4 KiB
          pages, 8 GiB, 83,886,080 dependent loads per thread per phase,
          40 s spin warm-up so each phase takes all 262,144 of its hint
          faults in its first lap. Defaults for all NUMA balancing and
          kmigrated tunables except kmigrated_batch_nr as labelled.
Cgroup:   every run is inside one cgroup v2 group which is a child of the
          root with the cpu, memory and pids controllers. The memcg is
          therefore active and the benchmark's 8 GiB is charged to that
          memcg. The cgroup PSI rows below are this group's pressure files
          and count only the benchmark's tasks.

Results (mean +- sd over score runs; each boot runs its own configs
interleaved)
-----------------------------------------------------------------------
                          base       base        async      async
                          NUMAB0     NUMAB2      b=64       b=1
  runs                    5          5           5          5
  busy_s (s)              198.7+-8.5 84.6+-1.1   85.4+-0.6  85.5+-0.6
  busy_s range            184-206    83.5-86.3   84.7-86.2  84.8-86.2
  pages promoted          0          2,097,151   2,097,152  2,097,152
  migration failures      0          0           0          0
  user CPU (s)            7,144      3,694       3,861      3,837
  benchmark sys CPU (s)   0.20       23.3+-0.7   4.30+-0.18 4.39+-0.24
  kmigrated2 CPU (s)      -          -           2.48+-0.01 4.13+-0.07
  sys + kmigrated (s)     0.20       23.3        6.78       8.52
  first 6 laps/phase (s)  1.015      0.489       0.612      0.686
  cgroup memory PSI (ms)  0          0           0          0
  cgroup CPU PSI (ms)     1.8        5.2+-0.8    0.72+-0.10 0.63+-0.07
  cgroup IO PSI (ms)      0.01       0.02        17.3+-3.0  1.2+-2.5

Async-kernel NUMAB0 on the same boot as the async runs: busy_s 185.7+-9.7
(n=3), benchmark sys CPU 0.17 s, same PSI as base NUMAB0.

pftrace run, benchmark threads only (one run per config)
---------------------------------------------------------
                                    base NUMAB2  async b=64  async b=1
  page faults (all)                 2,097,156    2,122,003   2,098,804
  page faults (all)                 2,097,156    2,122,854   2,098,852
  NUMA hint faults                  2,097,152    2,097,152   2,097,152
  time in page faults (s), total    21.80        1.88        1.42
    - in migrate_misplaced_folio    12.75        -           -
    - in migration_entry_wait       -            0.55        0.004
    - remainder                     9.05         1.34        1.42
  migrate_misplaced_folio calls     2,097,152    0           0
  migration-entry waits             0            25,299      935
  mean fault, total (us)            10.40        0.89        0.68
  mean fault, remainder (us)        4.32         0.63        0.67
  kmigrated batches                 -            32,771      2,097,152
  time in batches (s)               -            2.32        4.42
  kmigrated per page (us)           -            1.11        2.11

Observations
------------
1. Hot page promotion helps the benchmark. NUMAB2 finishes in 84.6 s (base)
   and 85.6 s (async b=64) against 198.7 s for base NUMAB0: 2.35x and 2.32x.
   NUMAB2 runs promoted the full 8 GiB.

2. Moving migration out of fault context cuts system time.
   Benchmark system CPU falls from 23.3 s to 3.91 s (-83%) at b=64. Adding
   kmigrated's 2.47 s, total kernel CPU spent on promotion falls from
   23.3 s to 6.38 s (-73%). In the bpftrace run, time inside page faults
   (inclusive of migration on base and of migration-entry sleeps on async)
   falls from 21.8 s to 1.88 s (11.6x) and mean fault latency from 10.4 us
   to 0.89 us, with no migrate_misplaced_folio call left in the fault path.

3. Batching does not hurt through PSI.
   Memory PSI is 0 for every run of every config. CPU PSI is below 1 ms on
   async (base NUMAB2: 5.2 ms). IO PSI is the one signal that rises: 17 ms
   per 85 s run at b=64 (0.02%), against 0.02 ms on base. It comes from
   threads waiting on pages kmigrated has unmapped for a batch.

4. Single folio async migration is not advantageous; 64 is a good value.
   Compared with b=64, b=1 costs 67% more kmigrated CPU (4.13 vs 2.48 s),
   1.8x more per page (2.03 vs 1.10 us), and delays promotion: first six
   laps of a phase take 0.686 vs 0.612 s, and the per-second promotion
   counters show about 2 s per phase instead of 1 s. busy_s is the same
   (85.5 vs 85.4, sd 0.6 each), so completion time does not favour b=1.
   What b=1 does win: IO PSI (1.2 vs 17 ms) and no migration-entry
   waits.
