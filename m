Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796622511;
	b=KdlEaTwd+Casc4poGgy5YDxqhmg3qqbpHXm23YnHve1rngGClOmQfxSR4qnoSqbRZ1sT
	 GT4RMesDRBDDngXJ96iQ3onGmkriiZ7OFp37o+otCGRR3NPpiJHBAuEWm/JGIkQTOKm4f
	 OLtn04WUk1Mi6OQXR92grVARVga1l/yCdG9rThcWVQ3JZn8MPviRrTeHeGszJdJZnLl9B
	 mvMUNPi56JSmaMUbVG2OuyOJuTFWRpcTXp3RA3pqg7DSaa/tS0AfAgBtphMK6dre/azDa
	 rZ+KukSOcw6Fe9nfZkuJ0QCR+lRFTzXW5f247mNENEotXs+gOIhQp+mnuCfzRh4vHlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796622511;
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
	bh=wM7bHMr9YQh99yom0FOoFtgCBJ6ZUNTIxavlPqPMc3k=;
	b=3VR4XHjzbn4JOYmv6qkw5DfQTPLmiXLH/azHMr2qtijATBxKhxXSrkI3WnkmakdWHubH
	 w0n4xnZqzuE5JbxjWtrtQ9O+a/XxfJ9LymEeUlsZo27mdLtsR/VWBI0RiZbExOwGBH7Ys
	 OJLDfNN/t3PR0c92uHkPYXQmpPhrOmm26pmkYpHFFjlydhpV/PPl0UEHSXslMPVTp7ChN
	 SYyZ1i6cAQOz/1172oAVsYEVeVt9JttgxIv0A4JxB/YvrCz6r65CU5bZaPdF/eO2KSS6u
	 youAPKRmQMLf1JC08b8iuP4pN05VVvGw6Za5PYNiq49cQwWN6X3q/LBEVKpN1NLe70g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4WPZ3BFW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.37
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010037.outbound.protection.outlook.com [52.101.56.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49B99606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49B99606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4WPZ3BFW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kX+leChQNtMdV5McDslCX2jCyPdXrO/4ulS9KG6vaZ50UAAnaw4FACqFUSB2RlrUaN3dXFF8mR4tEDnSJG2899IBofMuNyXIz8SVm5YVhOfemsGQA4mxXHKl5xVVi4SsT0jLCLMZ4OURuRF+mag+nhJ7mjlJNP/kwmrXSPdKuWNOG/t6pDpcmJHkfseOqZSfr/4zPgADPUudtGOKyCu52WMAg8HaYrOP6z+b3A8ZotH4dvKk8dOeEsfi1ncN58g7lD5nJcXw4aTWqJ6rwQnyZIrHgjB0jCOtLyP/YHDTv9CrEbK4gQJBjQGaCoMDGzLcUHisetcI2NV/d5w0ROm/Qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wM7bHMr9YQh99yom0FOoFtgCBJ6ZUNTIxavlPqPMc3k=;
 b=KHcRJpXb4K66a/SUV50iiqqk2QmftaSTPY8clq7wkPm/+Zyxt46iOwNUhFbWAo2EsXfdWDhu6y6VecVWbOxR6nEF3L8UmK0dm3IRIoryiSkqK6t7WfkYD6rtaQF6EDe68wFNdBYBeByi2RiJu89bpB7eGetl3A6dQJzmEKzdg0xqjrVC37/aZ8xls7STvpr9mW/cEtcpINW2aPurJ7ZRvj1AJnbwdrqy0oRp7lp2C7byZuxFeliZnv62grCuyldA+Zf6shgW9KRjDmQYWidB7VJrsAcGEoMU9AXcgO74FtVWuNrCwUqlXbIT1fjQI//azOvNLxz2hBJZwabp3WUX/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wM7bHMr9YQh99yom0FOoFtgCBJ6ZUNTIxavlPqPMc3k=;
 b=4WPZ3BFWRfzO0CG92RP/xeyywnMiRYMyuUElaTjB6loCKTd4F7Ddwpmk6sz1KfZWuncggViP/oRQ8Q7uTZq2tj8C89jcX9Lg8y2pFsEH8hWBuT3FjSjgxgF3lkjwWjnzuvAVDol8aN/8C3OERKeyg+Qd7pEidbT5QlypIGIJkJs=
Received: from CY5PR15CA0151.namprd15.prod.outlook.com (2603:10b6:930:67::19)
 by IA0PR12MB8648.namprd12.prod.outlook.com (2603:10b6:208:486::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 05:48:26 +0000
Received: from CY5PEPF00000E88.namprd05.prod.outlook.com
 (2603:10b6:930:67:cafe::9b) by CY5PR15CA0151.outlook.office365.com
 (2603:10b6:930:67::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 05:48:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CY5PEPF00000E88.mail.protection.outlook.com (10.167.247.187) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 05:48:26 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 23:48:25 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 6 Dec
 2026 23:48:25 -0600
Received: from [192.168.0.152] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Sun, 6 Dec 2026 23:48:21 -0600
Message-ID: <680788a8-064f-4a3c-ac31-b8706219f77e@amd.com>
Date: Mon, 7 Dec 2026 11:18:21 +0530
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
X-MS-TrafficTypeDiagnostic: CY5PEPF00000E88:EE_|IA0PR12MB8648:EE_
X-MS-Office365-Filtering-Correlation-Id: fe38806e-dfa1-45ed-eaa9-08df5425b671
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|7416014|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261009223027099003|5023799004|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	qMlCNmFkiSTfBAPPBkFA4loXxuX687/US7gJo+hZiXFJXMURRMbP8MjtLGtY848OCSxX3Mx/8J3kndyRMXoR7twarqG+tWipqNSqxwHDX4MAi/Qhl0nWCS97nbniCWTgzPz1ocrzI4NXTSYQcpMBk0oBogvDGB03RnqtCEfAN9ovV96uwHeHBPS51Q6k/twVq/oyb14BgyWzPSqEIP4zRJJFOXp5yRxARxkYbmeutnABPjuFRDwGAc/N3YOTJEehG8bDcVuXeDPOzn2TERRZ2rFFFBWTRaTtEOdZsMTrtT/KpBsc6QYNSA4GsUhVjGTUaCtKWPZygfP/2t03QcJzrhdIP/vqO+81OBPOmiULFLYW8QegHNzW5cLr/H8enTRRMXmZ/+68gEPlnWm/OQ4PYyUdKhu8KK6uSXbtsT65uJ2h4ndn7wUTqZ3USteRlxk6PrQmC6k4IngEbi1il8pJx9BL13ulqMNQA+7iXL3pRBq35ZgYTPqJY3CroJ1B2WIwsaR4YGfyUlGqc6BZGLhFIfIZM+S2vryRzKr0Y1GdOPCwCwNTyv7S/OxwrBcIx7PKhQazaODMVa5Z8+JoGKweo6XY86zT6yKFIBcdtPF+rFORT5E9J9Jja1f6iocUQRF6EgXrpxFVo5XKeDgsctOaQKCC+IMn2bbbYyIvrNfTlfwx/2LVkIUgVhSvTTFjHl8Yd4CSr5DGM0jDPKibiQ8zfQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261009223027099003)(5023799004)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	vJgKcYoOSIazxqFcIo+lORWDR03zzBr2kz5pbIoonuzFHKdL3VEJ15FzOwSJeLjbDB+YC9z4cQOeLy07f4JbI5NQ/PdGy43u55YjULjX22r3POtZZko8UDqPb1pI4CDP7LdY2j3KmMI4d4NxO4NQ4yPuI+y1Q86ouvpKje4aEW7LUnJzrrlNkpQIfapBu8U9jTWIEmSBDPBgTwB+vZ7rd1ig7I9Ny20nkP9c8Gi+EI3ZDE43TfG36LGQVRnAgLH5YxbI/EwHPzPgjZS76e14ff27Sc3wI5soyW719qJ5j7BoX3JuvXso0qkEg4TQPwnyBUqdPwBP62JpL9n5iWCSpDObvBRaRcpqwinSW3+ss90XpAYzdt+nXER6icdsdlBKoLRtbFnaYnh4IgAkfeoizStVpCnlRRmTfvrZapV7a7StjdZ8YXSzOqVydq1/9P7Z
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 05:48:26.0458
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fe38806e-dfa1-45ed-eaa9-08df5425b671
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY5PEPF00000E88.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8648

On 07-Dec-26 11:13 AM, Bharata B Rao wrote:
> Test results summary
> ====================
> All runs are on an AMD EPYC system with two DRAM nodes and one CXL
> node, comparing NUMAB2 on the base kernel (sync, migration in the
> hint fault) against async-mig (kmigrated, default batch of 64).
> Detailed results for each benchmark follow as separate replies.
Redis GET latency: NUMAB0 vs NUMAB2 (sync) vs async-mig b=1 / b=64
=====================================================================

Machine:  AMD EPYC 9756, nodes 0/1 DRAM (with CPUs), node 2 CXL
          (memory only, lower tier).
Kernels:  7.4.0-rc3-base+      hint fault migrates the folio itself
          7.4.0-rc3-asyn-mig+  hint fault records the PFN, kmigrated2
                               promotes; kmigrated_batch_nr 1 or 64,
                               kmigrated_sleep_ms 100 (default)
          All other NUMA balancing tunables at defaults.

Workload
--------
redis-server 8.8 (jemalloc, io-threads 1) on CPU 64 (node 1), memory
policy MPOL_BIND nodes 1,2 with MPOL_F_NUMA_BALANCING. 62.2M keys with
1 KiB values are loaded with numa_balancing=0 (77 GB used_memory,
81 GB RSS), then the whole process is moved to the CXL node with
migratepages. numa_balancing is set to 0 or 2 when the measurement
starts. Node 1 has ~256 GB free, so every lower-tier hint fault is a
promotion candidate (no hot threshold, no demotion).

Load: memtier_benchmark 2.5.1 on node 1, GET only, uniform random keys
over the whole dataset, 8 connections x 12,500 req/s = 100K GET/s
fixed, pipeline 1, 900 s. Redis is ~35% busy at this rate, so the
server is not saturated.

Two pageable-memory variants:
  4K   redis default (disable-thp yes): 20.3M base pages
  THP  THP=always, disable-thp no: 39.7K 2 MiB folios (100% of anon)

Metrics and where they come from:
  client  memtier's own latency output (round trip over loopback).
          Whole-run p50-p99.99 and max are memtier's standard
          figures. Promotion-phase ranges are derived: 30 s windows
          built from the per-second percentiles in memtier's JSON
          time series (request-weighted mean of each second's value).
  server  Redis's built-in latency tracking (INFO latencystats) and
          INFO commandstats for GET. These are standard Redis
          metrics, but they are cumulative. The benchmark dumps them
          and runs CONFIG RESETSTAT every 10 s, so each 10 s window
          has exact percentiles; "worst window" and the whole-run
          totals are derived from those windows. The figure is GET
          execution time: a page fault taken while executing GET is
          included; work outside a command (e.g. task_numa_work on
          return to user) is not.
  CPU     redis main thread utime+stime (/proc/PID/task/PID/stat)
          divided by memtier's request count. Network syscalls
          included.

Fault timing comes from a separate run per config with fentry/fexit
probes on the redis main thread (handle_mm_fault,
migrate_misplaced_folio, migration_entry_wait, task_numa_work) and on
promote_misplaced_memcg_folios (kmigrated). One run per config.

Results, 4K pages
-----------------
Whole 900 s run:

                              base     base     async    async
                              NUMAB0   NUMAB2   b=64     b=1
  delivered GET/s             100.0K   99.73K   99.91K   99.91K
  pages promoted              0        20.07M   20.06M   20.07M
  GiB in DRAM at 360 s        0        66.5     65.8     66.2
  client p50 (us)             31       31       31       23
  client p99 (us)             47       55       47       47
  client p99.9 (us)           55       79       63       55
  client p99.99 (us)          71       535      95       79
  server GET time (s)         142.9    126.4    109.5    110.4
  server GET mean (us)        1.60     1.42     1.23     1.24
  server p99.99, worst
    10 s window (us)          17       366      15       18
  redis CPU per GET (us)      3.79     3.65     3.43     3.47
  - last 300 s (us)           3.79     3.22     3.16     3.20

Promotion phase (first 300 s, 20-89K hint faults/s). Ranges are over
30 s windows; client values are the request-weighted mean of
memtier's per-second percentiles:

                              base     base     async    async
                              NUMAB0   NUMAB2   b=64     b=1
  client p99.9 (us)           49-55    170-359  58-64    54-59
  client p99 (us)             47       47-63    47-55    43-53
  server GET mean (us)        1.60     1.55-2.65 1.30-1.95 1.31-2.06

Redis main thread, fault probe runs:

                                       base     async
                                       NUMAB2   b=64
  page faults                          20.56M   20.07M
  time in page faults (s)              42.45    15.71
    - in migrate_misplaced_folio (s)   30.47    -
  mean fault (us)                      2.06     0.78
  faults > 131 us                      10,058   0
  migration-entry waits                0        26 (1 ms total)
  task_numa_work time (s)              6.71     4.21
  kmigrated2 batches / time (s)        -        326,847 / 25.89

Results, THP
------------
Whole 900 s run:

                              base     base     async    async
                              NUMAB0   NUMAB2   b=64     b=1
  delivered GET/s             100.0K   100.0K   100.0K   100.0K
  THP migrated                0        39,370   39,367   39,368
  client p50 (us)             31       23       23       23
  client p99 (us)             47       47       47       47
  client p99.9 (us)           55       159      55       55
  client p99.99 (us)          71       287      87       87
  client max (us)             511      911      303      319
  server GET time (s)         119.6    66.5     61.7     61.7
  server GET mean (us)        1.34     0.75     0.69     0.69
  server p99.9, worst
    10 s window (us)          4        126.5    4        4
  redis CPU per GET (us)      3.50     3.00     2.95     2.93
  - last 300 s (us)           3.50     2.93     2.92     2.91

Promotion phase (first 90 s, ~450 PMD hint faults/s, ~230K pages/s):

                              base     base     async    async
                              NUMAB0   NUMAB2   b=64     b=1
  client p99 (us)             47       148-165  45-47    46-47
  client p99.9 (us)           56       256-287  61-62    60-61
  server p99.9 (us)           4        125-127  3-4      3-4

Redis main thread, fault probe runs:

                                       base     async
                                       NUMAB2   b=64
  page faults                          80,089   41,784
  time in page faults (s)              4.87     0.04
    - in migrate_misplaced_folio (s)   4.80     -
  in-fault THP migrations              40,644   0
  mean in-fault migration (us)         118      -
  migration-entry waits                0        2
  kmigrated2 batches / time (s)        -        2,761 / 5.60

Observations
------------
1. Promotion helps this workload. Once promoted, GET executes in
   ~1.2 us instead of 1.60 us (4K) and 0.66 us instead of 1.34 us (THP)

2. With sync promotion the promotion phase raises tail latency, and
   async-mig removes that. Async-mig keeps all three at NUMAB0 levels
   (server p99.9 3-4 us, client p99 ~46 us, p99.9 ~61 us).

3. The work moves off the latency-critical thread; at this
   concurrency it is not reduced. At 4K, redis spends 42.5 s in page
   faults on base and 15.7 s on async, and kmigrated2 spends 25.9 s.
   The sum is about the same as base (1.29 us per page in kmigrated
   vs 1.52 us in the fault). With one faulting thread there is no
   fault-path contention to remove.

4. b=1 and b=64 perform the same here. Redis is single threaded and
   touches a page under migration very rarely (26 migration-entry
   waits in 20M promotions at b=64, 2 with THP). So the larger unmap
   window of a 64-folio batch costs nothing measurable.

Caveats
-------
- One run per config. p99.99 and max are single-run values.
- Probe runs add fentry/fexit cost per fault. Absolute fault times are
  slightly high on both kernels, and latency figures are from the
  runs without probes.
- No memory pressure: node 1 never fills, so demotion, the hot
  threshold and the promotion rate limit are not exercised.

