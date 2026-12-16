Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797443079;
	b=2K8mnBYE6jGzUyQNMtf5nji7TmxeT9wVMetGHsAa527anAL5EoxTKm3tblRduiF6aznC
	 lvfPWCNFMmwixWTD0DPxEIzIMMGkkd+N0SYb44ddzWLtYUM2PCBG3trHHEbHsaNOpNpMg
	 Z8j88UegqLfwusu2RD2uHS+C1k5tTdGngBPF9N0HH93LvyzPCKdlzChmM0HBjQbClsxoJ
	 gmfDmHpB05X9U6KS5I+AsBWQfyeyynYEoPGH70/2mtGHD7LJ5ViFG6jSgHkMt896/POux
	 CNGWnnfVaG86OwIb+/MXyUCmD0etV+geRZt4Pvd+OOP6WWZ2sRn3lP4R6rn1qT+GsMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443079;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=7Av8bd+VtcbE4hlPwM/C2XR71vf4/kXNBpxsMhd1Ezc=;
	b=PDIFwpN1HdNOeF21agPddHVemorQ/bhog+5OiNLCO5jCl2G2jLf5MSwq/YCPWRzTDXw+
	 zevS0B6fFINnYU76zCbWghOYrC5JbdCKxMbzFUW5R/mpHbYWhIe3Flp0A7EI0P+cHC+TL
	 8exwDXi2yG3vwM7dSR3freLkbLiEwE6DoyBakzTIg5bf8oWY0C6/ZkiNDIJKtz46eVWt3
	 hJH9JQu4nXg9coM4qTAXoEAFvsWEUHRf9eHX/OC6cOYu5hqHTsf2K9EeHkXPtrCYwjzt+
	 Jkt0AQss8Q19y49V9PK10eYA39qsXWjg/Naw4TQCAbhgNxoM+sI+V9PMk/PjgT54aMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RYVqIBQV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.48
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012048.outbound.protection.outlook.com [40.93.195.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E4B606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:44:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64E4B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RYVqIBQV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KLolESHYYUVyKuI+NZXarQBjcKPxe5NoMyfxVzZvAZwL+HeVxGtRjTqz042LlfIzjm+2oooZoT8SC/UxRj4G4oTKRiz2doWA+VgvDp/xXiPvUp7Ykd3tMoTra1+gsBIc/IWdIe7EazYVUXwY5tuUlZ5ER1RKbQ1ueWvu4B248Qip0AlD3HtNXpvck4bBKvkSemqwqY9Rmzq73ojXP891R0cSgV0lvWBq2gzdeqOiqWzonCUHhnRz7LS1+G8ACDU+7p3WtbhHYcpiaet9qjpyEY8kQRlJUDiMMb3HvwKNhcWI/5AZaLA4kERpAiyMHk437PwvE5I/z+bcHDcBX+3MvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7Av8bd+VtcbE4hlPwM/C2XR71vf4/kXNBpxsMhd1Ezc=;
 b=CqjjqeVjoSzaxTUnKmrPAqQCyTzYCFx+CYAYYiada9hGdJHAaZF9KmdG0OgdPhzfxQRdVvMd23+rmkkHZ2pR50yFkACykT3kEYB0b9UsR6GWZa1AECoC/F7tOHjdu7yqYmZd3pZkxrNCBong3+g8rxVgPTa1KhktZ9nT1uyvWs6Qbd6poB7XvFOWj++fLBDd3XavLJJZDCsIH5OgF883hrzMj5JgQOamuJThZXqA20CsE8TAUQBAP8yLb7Jl84n0pOl/Orkl/x1djacweNPex1tEap54ZIs2CXv4CPsPKC9o/HoneM3XdX8g+883o/ahLKATCAUCiBWU94OTzWFnNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7Av8bd+VtcbE4hlPwM/C2XR71vf4/kXNBpxsMhd1Ezc=;
 b=RYVqIBQVrZ+T6npdyx3aRAUCBe03q7Oi7J+3YfQHLwaeS7I1JbagCXJHYVEZJQlOTAQ+wJK8huGqtTey6x5rJc8LaMpq6ycvgvB82c72WLs451RCXCkYNW+Zj/kZ0Xu2+bnQSYdJDT366Y3ejyww7baVAoK72a0GTn8aL5Qirhm2drZlD2tdS265MOmLTlh1uT4xNAsawITKt6fKoZ6nLyxAiS5HILjflvj/1mIwhp3+6kgjMxXLmrUpcaT8VaElJ//+ECsiU/O0Yl3mv4FoF5odYC/zDsrFe5Gnc/Edb9dqqPuEnnYSaeKpaDfdePJPLV4/ustqwqDLac14v5fPRw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by FT1PR12MB475569.namprd12.prod.outlook.com (2603:10b6:170:33::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 17:44:34 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 17:44:34 +0000
From: Andrea Righi <arighi@nvidia.com>
To: Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Chen Yu <yu.c.chen@intel.com>,
	Usama Arif <usama.arif@linux.dev>,
	Arnav Aghav <aghav@meta.com>,
	James Buck <jbuck2005.linux@outlook.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] sched/fair: Ignore marginal capacity gaps in asym idle selection
Date: Wed, 16 Dec 2026 18:44:19 +0100
Message-ID: <20261216174419.2427463-1-arighi@nvidia.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MI2PEPF00000B7B.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::411) To BL1PR12MB5174.namprd12.prod.outlook.com
 (2603:10b6:208:31c::19)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|FT1PR12MB475569:EE_
X-MS-Office365-Filtering-Correlation-Id: d080cf2a-19d6-473f-a7b0-08df5b9c3ede
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|18002099003|10067099003|261021121427099003|261021123027099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261009223027099003|261022105027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	tzOE9VP6UC7YwG5hsc0LdmEDUSWJIdfeqebfoCN/mNMTdUA93wLZRvt9+L5n2hGQCMM4/Achp534/LOoYOivURQTWkDDXOaCfGNlf2TdbpCNJ+miTNW5nLBept+FK6rds28zda5UBF2e5W4UYJ8RAM43vY+47muAdnWuBLaljkDDOtq5NOT+7ptEqggBhyTJhgB0L71UGL0wqgHpbFmYku9LShHAzefdGyDF18x7037og13Z+2y32LKCtiH5EnZ0IuajKm55aKKsptLUXGkjf/9WwwYakDrWhCaafuDm+kZubK/PqvLVMp8dMD82R/Pj1jUt1D9NB7/3cvV4XscaZ5ldpb6J1rE5x9V2dWDhn0cbX9CBmvR8C3qlNanypNEwD/sSlK15+hs3TKckLookfICJrogpeBn9DBoIDr5fcVWXsqUytgnlYsOoPdZkPZRb/Ft4vhHymYVxwuGOXRf2WMRmsPvkCyDjODHL1sXQcYl0tAc56JBxRbTs3Dh9Ee5fPhiBLk1Dn11dOde+y7OiNMw/Fo+02DovekhS6p0PvcTM3Wwly4fIUU9KwGmTkqa/3gM2BUng5orZVrHXKUoS0PzZZFI+v2XouJZnnpGLYKZ1+BidUnUWtQjCuQYS6bo2hG4PGiIfsdfdUhmgnQ0Odt1tRkmgwybgSQWOFnJm9rM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261009223027099003)(261022105027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?e9yncsGEa7RMVZMrcKvxE7lKaBkUZ0TzCO6aaYI7wrJn5B9iX33eBRHzjQTL?=
 =?us-ascii?Q?DB5XFbGAwwlF5d9YAQOLNWb4zYDNnDYKGyV+c8g3/g9DjRj1q4dB2pPQZ9nA?=
 =?us-ascii?Q?zh5xNDH9U7/4zAZvJGMp6TUAey/G0RFwBuAoLcofAq4bqcLfL2fkF82O4/vv?=
 =?us-ascii?Q?iAOHffRcZWfxdu/IBZh4kFlnZ1TFnfh8/qsd5YvCQpi/1t5JU5cK3JDTO9eN?=
 =?us-ascii?Q?0b9qlfrlapCxJPcYwylA0I7T7hbC6ogSS5MiQja0SbIvh+i4t0pDi7bwWthB?=
 =?us-ascii?Q?m8Wc1VGErbbg/WQAfuM/xpO5zc7Ueh78qcHmSQKT0Wz2Pftrp/zmj5IYlIGD?=
 =?us-ascii?Q?WJKRCM/zFYvN6iPJ1u5R+ndW0taOsc3a0jimoCnZzdEdRszKH7jVcZsxtFJA?=
 =?us-ascii?Q?pDOWs1izsi2SFsX/2czy6WoddHK28gzE99QNn4WLLq2JXVx/tLd0R5jAhGeD?=
 =?us-ascii?Q?WceAyy0Etw1MVxC7VHO1/mfL4teD+YK/g/ADGgsAzEQ7Hgtj2Aiq0zYOrMbz?=
 =?us-ascii?Q?Je2Jn5kWFMfe5dvF1CoASOJPO9S+F8H1/iUH/O08plFrVPXN2M/xng5yD8ik?=
 =?us-ascii?Q?Nk7hmafSo77ImAcoo5lbINYJ05g+khA58/yjdSrj+T0TmG0RgO8u+UdbWLNF?=
 =?us-ascii?Q?A5wSoD8w9bD30CyJt00ChuBRxrWbRHKEqBs6WLGu7LkIKUCTbhlWAiSoHnBz?=
 =?us-ascii?Q?7B22ZawiKg+JfBbnU5GcdAuxH3x+EZ3gbq/L4E6VWMHqd7WXPzg/PQ6B6Z5x?=
 =?us-ascii?Q?bS9Xff9S3Am6SbllMN9K74LjbptkLnsXS3iHZmYKL+qrsYJevjqjt9M3KzqC?=
 =?us-ascii?Q?Gb3CKUG6Q3ldKcdifXWdYF7pY6BdIGNKXCt3hrExJcjUwTlN/wsY/OtsJYA5?=
 =?us-ascii?Q?CLHvbuWaOHMhzf1OnQ2NYaLHSSQtdeDSjyNCf0aIMovW9Rns5dwogB0fcEih?=
 =?us-ascii?Q?HEngrgOCxeU3BhjqwbqkY5mLRW9TWgmz5zq02ZWZQ8E8Mrr6BPgQEwTckvyg?=
 =?us-ascii?Q?403e/qxvJm8omY7QKCBBahjnxjUnzCkZfn/Qxcr9nka0xjsi8CjS3BMB6uZf?=
 =?us-ascii?Q?nodEzexue1FEc9VvLM8s7q8xQ1c2E5fCP9dOYkQwjSO36ha9EmlcZWmdMqZ1?=
 =?us-ascii?Q?Mt2mkKYdUgV1LP/o0Cjhu8R+YUyrRPgUOL2t1NEjqFYugVnRpEkGK2B6hw2Q?=
 =?us-ascii?Q?AQkCdC+kfnkConR4OVABqcTv2G3lx3/k2FQvvP47grGT4IjVQadJLqX/S0ot?=
 =?us-ascii?Q?tNyd4vq6UpY4ARr6l1LoaUoA+cNbTIQUAddTUSvSFKxhcTnKOHbCbRP2b10k?=
 =?us-ascii?Q?uLGcw+2oyUTG9e9kpVcxDSftZzOrHFTMHHMc6YqZ11HHfvwyK1cZLCgOt/o5?=
 =?us-ascii?Q?XdwngFU1iIPDH6te19FIKsacQiwQwasdbh8+BCtYIHN/tPRo0M3jpgwSnip0?=
 =?us-ascii?Q?R0GRPcmpAXEVM6h7Nxi7nFVIfyUoMO+ZHVo3Uut/w9g/xQOzbMvLc4CfwOBR?=
 =?us-ascii?Q?NYTPRZTNQrY2s0RHcvvM5iox5D1aMb80oLZmePX0twzMbfvEqFrGKbNsEqAn?=
 =?us-ascii?Q?lb4c+Tmpyk7+daZW1a8fdAilG/vPtFuTnpURnHjwRHUKNmiqai1EVJ16CuiD?=
 =?us-ascii?Q?0EOGryJmgaJj9ZGaGhPXW6sYrfiHVHvrDplWmSceDubwiNGRNGn+J8qJbkw/?=
 =?us-ascii?Q?tx+05RjZ3CdOVjsFvcXH5Z6cE5Rlb/LA6loLrVVgbir4Z8zjlY7ZGfJq4BWK?=
 =?us-ascii?Q?/NfMMrWsLA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d080cf2a-19d6-473f-a7b0-08df5b9c3ede
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 17:44:34.0251
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Xo2uFpowvPMmW90leO6DtEabkFe1lliNHBX048MzyOVQM3N/1Mwixt7lP7ySaR6MDcVFce7Z3fwPvL+Nr/NlBQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR12MB475569

On asym CPU capacity systems, util_fits_cpu() requires a ~20% margin
between the task utilization and the CPU capacity. When CPU capacities
differ by only a few percent, tasks with utilization above ~80% can't
fit on any CPU.

Such a task never passes asym_fits_cpu(), so select_idle_sibling() skips
all its fast paths (target, prev, recent_used_cpu) and every wakeup
falls back to select_idle_capacity(), which scans the whole
sd_asym_cpucapacity domain looking for the idle CPU with the largest
capacity. That costs scan time and drags the task to whichever CPU
happens to have a slightly higher capacity, regardless of cache
locality, while the load balancer would never move the task for such a
small difference (capacity_greater() requires a ~5% margin to migrate a
misfit task).

Treat a CPU as a fit for the idle selection when no CPU the task is
allowed to run on is capacity_greater() than it. Use capacity_of(), so a
CPU under significant RT/IRQ/thermal pressure is still not considered a
fit. On systems with clearly distinct capacities (e.g., big.LITTLE)
smaller CPUs are not affected, a heavy task simply stops the scan at the
first idle big CPU instead of scanning the whole domain for an equally
big one.

Tested on an NVIDIA Vera system (2 sockets x 88 cores x SMT2, CPPC
capacities between 999 and 1024), 10 rounds:

                                        before     after
  schbench -m 4 -t 22           (rps)     6862      7134
                       wake p99 (us)       910        31
  schbench -m 4 -t 44           (rps)    12799     13853
                       wake p99 (us)      2209        69
  schbench -m 4 -t 88           (rps)    12299     12321
                       wake p99 (us)       802       628
  hackbench pipe   -g 8         (s)       7.21      5.12
  hackbench thread -g 8         (s)       8.43      7.73
  hackbench thread -g 16        (s)      15.75     15.31

Signed-off-by: Andrea Righi <arighi@nvidia.com>
---
 kernel/sched/fair.c | 46 +++++++++++++++++++++++++++++++++++++--------
 1 file changed, 38 insertions(+), 8 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 96e6a3b1b38ca..e0de112008a2c 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -8998,6 +8998,33 @@ enum asym_fits_state {
 	ASYM_IDLE_CORE_BIAS = -3,
 };
 
+/*
+ * util_fits_cpu() for idle CPU selection on asymmetric CPU capacity systems.
+ *
+ * A task that does not fit @cpu is still considered a fit when no CPU it is
+ * allowed to run on is meaningfully bigger, by the same margin the load
+ * balancer requires to move a misfit task (see capacity_greater()): looking
+ * further cannot give the task more capacity, it only costs scan time and
+ * cache locality.
+ *
+ * Without this, when CPU capacities differ only by a few percent, a task with
+ * a utilization above ~80% fits no CPU at all: it never takes the fast paths
+ * of select_idle_sibling() and every wakeup scans the whole asym domain to
+ * chase the biggest idle CPU.
+ */
+static inline int asym_idle_fits_cpu(struct task_struct *p, unsigned long util,
+				     unsigned long util_min,
+				     unsigned long util_max, int cpu)
+{
+	int fits = util_fits_cpu(util, util_min, util_max, cpu);
+
+	if (fits <= 0 && p->max_allowed_capacity &&
+	    !capacity_greater(p->max_allowed_capacity, capacity_of(cpu)))
+		fits = 1;
+
+	return fits;
+}
+
 /*
  * Scan the asym_capacity domain for idle CPUs; pick the first idle one on which
  * the task fits. If no CPU is big enough, but there are idle ones, try to
@@ -9050,7 +9077,7 @@ select_idle_capacity(struct task_struct *p, struct sched_domain *sd, int target)
 		if (!choose_idle_cpu(cpu, p))
 			continue;
 
-		fits = util_fits_cpu(task_util, util_min, util_max, cpu);
+		fits = asym_idle_fits_cpu(p, task_util, util_min, util_max, cpu);
 
 		/*
 		 * Perfect fit: capacity satisfies util + uclamp and the CPU
@@ -9120,7 +9147,8 @@ select_idle_capacity(struct task_struct *p, struct sched_domain *sd, int target)
 	return best_cpu;
 }
 
-static inline bool asym_fits_cpu(unsigned long util,
+static inline bool asym_fits_cpu(struct task_struct *p,
+				 unsigned long util,
 				 unsigned long util_min,
 				 unsigned long util_max,
 				 int cpu)
@@ -9128,7 +9156,9 @@ static inline bool asym_fits_cpu(unsigned long util,
 	if (sched_asym_cpucap_active()) {
 		/*
 		 * Return true only if the cpu fully fits the task requirements
-		 * which include the utilization and the performance hints.
+		 * which include the utilization and the performance hints, or
+		 * if no CPU the task can run on is meaningfully bigger (see
+		 * asym_idle_fits_cpu()).
 		 *
 		 * When SMT is active, also require that the core has no busy
 		 * siblings.
@@ -9139,7 +9169,7 @@ static inline bool asym_fits_cpu(unsigned long util,
 		 * NO_ASYM path does not do.
 		 */
 		return (!sched_smt_active() || is_core_idle(cpu)) &&
-		       (util_fits_cpu(util, util_min, util_max, cpu) > 0);
+		       (asym_idle_fits_cpu(p, util, util_min, util_max, cpu) > 0);
 	}
 
 	return true;
@@ -9172,7 +9202,7 @@ static int select_idle_sibling(struct task_struct *p, int prev, int target)
 	lockdep_assert_irqs_disabled();
 
 	if (choose_idle_cpu(target, p) &&
-	    asym_fits_cpu(task_util, util_min, util_max, target))
+	    asym_fits_cpu(p, task_util, util_min, util_max, target))
 		goto select_smt_priority;
 
 	/*
@@ -9180,7 +9210,7 @@ static int select_idle_sibling(struct task_struct *p, int prev, int target)
 	 */
 	if (prev != target && cpus_share_cache(prev, target) &&
 	    choose_idle_cpu(prev, p) &&
-	    asym_fits_cpu(task_util, util_min, util_max, prev)) {
+	    asym_fits_cpu(p, task_util, util_min, util_max, prev)) {
 
 		if (!static_branch_unlikely(&sched_cluster_active) ||
 		    cpus_share_resources(prev, target)) {
@@ -9203,7 +9233,7 @@ static int select_idle_sibling(struct task_struct *p, int prev, int target)
 	    in_task() &&
 	    prev == smp_processor_id() &&
 	    this_rq()->nr_running <= 1 &&
-	    asym_fits_cpu(task_util, util_min, util_max, prev)) {
+	    asym_fits_cpu(p, task_util, util_min, util_max, prev)) {
 		target = prev;
 		goto select_smt_priority;
 	}
@@ -9216,7 +9246,7 @@ static int select_idle_sibling(struct task_struct *p, int prev, int target)
 	    cpus_share_cache(recent_used_cpu, target) &&
 	    choose_idle_cpu(recent_used_cpu, p) &&
 	    cpumask_test_cpu(recent_used_cpu, p->cpus_ptr) &&
-	    asym_fits_cpu(task_util, util_min, util_max, recent_used_cpu)) {
+	    asym_fits_cpu(p, task_util, util_min, util_max, recent_used_cpu)) {
 
 		if (!static_branch_unlikely(&sched_cluster_active) ||
 		    cpus_share_resources(recent_used_cpu, target)) {
-- 
2.56.1

