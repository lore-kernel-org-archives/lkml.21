Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797443429;
	b=oIAZodekxtB7j7XHmhzGJPOeiF/Rssk1KnUK29J1vK9CUyn3XO7F2IKdMnnhGWeMXR7v
	 fdAOLnnDHUYyWHIvB4ZpfxbZCsBO8L9EfOjGDDmU9iifIqPwWJLZKR27gKdgOB9E48+2k
	 MC2VZDb0LIq0fR9jxOGamM0T2VG+Md/EfnLZxbHUUO8fAm1YHh69pWmBwjLvG5c1Ru0+u
	 V7TA3jIpq0tCDlLPLPSP4T9DdL9EHEOxpEaTcINKIMdtkWDvXop022VPUrn8pm/Ci/Fdb
	 pj2DGV9k+gPUzQzUZ6pNoxKmotCnRMOv0eEKyj0h5zueYsQKUuA5T01V4S7FUX8FzHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443429;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=Rr7x9mI3PkgNAXfQLyVxj5T+jbhXirPaLWmWXWQ9WLM=;
	b=4+oP6f08AGCzlf0Vuhyd4xDbJFUcOORM/M0D2x5jB5sofZueIBFk4euJiUF7NRYIkMpe
	 xdP+g8bRpQzKcVPGgoxAp5UULsxhaGWJLN2znv/U5V15P13Xu+4HfpOWX8zg+ITYpieKF
	 P/n18QzfQ5JBWd9T7kwQgt1B+pM19BlMjHwCe9eKCHOkQMR41xr9SFHpIO7MV8qv7IMPK
	 ENxSj4NKETV5tV8h+iIwwZ9bhxss+k2B38JGX8MBVG4cS4eQRs7CaTL/0VO0wPv7FYi+b
	 OMao5dIsoWzCEDG39Lw102fJnQPKR0lDE0WkhExMn8KAeQfUs7VImjBYJyRSJwapd3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mfHm27fA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.13
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011013.outbound.protection.outlook.com [40.93.194.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B90F4606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B90F4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=mfHm27fA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e9W8vLUlshraNliCAvZN0QuK1XvlgjHH1z6eRfUau8a4qW6UJ75az9zgvoAxQHCgpeOK2ovm1bjZWMCnKJfbyeZPu6KF0H01HYqUo7BVqiMCdK4sMh6kSpq7hqhRega2hgoqlj8rnViwOixncER1NkiBzCcgnirUYdGHbW/rOYob41Ufn3+nNio3RfXPFZuEVe8uAALmm2KB+73/yZghUkq0l6LxcLO466ylnvT4LuDpc1WnK0oiRUy+QkNxP7PoToUeI2uUYL30jVhJ9ptWtnjWZWxffTgK7/T8ndElrNzTo8t/0kislU6yDaDfyUkxfE1TdjJcKRSoWaoaOZ/jDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Rr7x9mI3PkgNAXfQLyVxj5T+jbhXirPaLWmWXWQ9WLM=;
 b=JO/24ny2Y6l50OvbAHFSxfOT4bofsYA8LaoFGABwTXRsdMk77s6uJobMWhiY3mUdV1DpGYGRwEiRcA79PelJtuFVLcaPJqvsrDqLmL0fHUQziCTPdtHyHfuiUMw3r/a3arqsQ54fKK3vCqD+uDVy8gCCa6pCLKMzAWU+8KQGwmWIVBk7DY3qWUuHb4sewCFM6wpYnjs1qCpdx17pDNxKJoqSOck4diKDimqrRVdA8veWrCwN7kSf3L8N9D/UJ6cKPYbbYAvjTV5XDoQn/A/oLDJ4k2FZSgjj3obnzcvTE/8BLOJoEfud9bKp4yKMt/fmSS0kjEr2oLDHiGr6KGo2CQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Rr7x9mI3PkgNAXfQLyVxj5T+jbhXirPaLWmWXWQ9WLM=;
 b=mfHm27fAj3eVFmg2kRaZotxrGkD6WV92FQE7tHZ1kfOSSVwnnFYrOh8P7g2PWUxYNDOn/rjMzGhUBq9hkFxKiHMv3u2iYbIUzeOAgYt+mpTGdpRXTU+WWEZX5VT+UPHHg6AyjRmCgxlZGobJ+ULeUY2ObVRKRfhXSI2wJOFzbJv7IdlazChIHwuNIMkl0h0fkQPqYdwRRrJgvdNdFctLsj5fQ8EEeUdCUoUVUh1jabHxMxdJ7FPa17XEddUGk0sPseT4mE3Mx0NCUdYAes+rhxzvh0HuUxMTniMKURxIiF4qyre3pz/5XBMqNr96Von6VDPkPUWFnHiHUD3uhxdHLg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by CH8PR12MB9813.namprd12.prod.outlook.com (2603:10b6:610:260::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 16 Dec
 2026 17:50:22 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 17:50:21 +0000
Date: Wed, 16 Dec 2026 18:50:17 +0100
From: Andrea Righi <arighi@nvidia.com>
To: Usama Arif <usama.arif@linux.dev>
Cc: peterz@infradead.org, mingo@redhat.com, juri.lelli@redhat.com,
	vincent.guittot@linaro.org, linux-kernel@vger.kernel.org,
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com,
	yu.c.chen@intel.com, Arnav Aghav <aghav@meta.com>,
	James Buck <jbuck2005.linux@outlook.com>
Subject: Re: [PATCH] sched/fair: Use the idle hint to bypass SIS_UTIL on !SMT
 asym systems
Message-ID: <ayLPWU6u75qIfimV@gpd4>
References: <20261216141724.1653121-1-usama.arif@linux.dev>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216141724.1653121-1-usama.arif@linux.dev>
X-ClientProxiedBy: BY3PR04CA0024.namprd04.prod.outlook.com
 (2603:10b6:a03:217::29) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|CH8PR12MB9813:EE_
X-MS-Office365-Filtering-Correlation-Id: 24bc909c-43ab-4753-f22b-08df5b9d0e54
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|7416014|376014|56012099006|11063799006|261009223027099003|18002099003|22082099003|261022075727099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	V1m5knnU2XYBSE4tbPJiLnEW9K9jhBmwIGMcpK6BZnw2zOLPEIEcGHJmytOlYl9gNk3Ijyt1eZR2kzKonZQ3eAXk+hBFmSdW+gPJyhMkoZr6y1t2SRTgpV1bfWGoSdlklh5CMEyHCvxo4ibrx5Ri9+bUHLdBx2sf76DJZFxqrbrJi7zjoqaKnR3v7ScIG1FtagyfGxdFBxCMsHkuhDGlPvgGwQNzR1SY6BjzrJOlKmMqz/9eYzO1o0AYU9SSIOTORXqrq+TA4ld7dwmTnpTAoFoKdFwU62w505v90frZt4n7P8FNa52Pq7Kh4uJLL0lcJ/hzGU9r/fSHYhA2ctukWZ9v/FsJNPWvTLkl4GoWqYrcVoK8zkrJo2DUYdGD1/XYz+1EFkP3iyn+DXQv39pnqG3IUn64L8OK3aYRkaIaI+ID7V8POOWBmwTQ8Jh45nBiv7/w+ZKd2KTpX59HkF+AKMcixXC0NmECo3iE7nJG1epazBm9QxfZZvqFkTE1M3I+QZEQWmB33ufIdBpalz8vV3BV6hLoYsbMMDhbNtctqsm8FowDAoKCn4r1ibp4DK75fKZDGyEmmPsT/2RKAevvd1sIqF/ZKIJCcpLhJUTRKZLpcHMwGAt4fomid/add94qzlCIiTH5mPXOU4P2/jVb11Xeli88vK5yOm0aEh1UajE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(7416014)(376014)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(261022075727099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?emJKAjTHMc87RFBBtuwZ5DTPqeV/A/U6GzVBIAbhiBuIEvvdYdrCFu+ycqCR?=
 =?us-ascii?Q?z5ZAmyiuNQ146lR1vIKPHBC0f+xr+32OdBxmZL+Z6Rq79HFv7XTluo2mcEac?=
 =?us-ascii?Q?iIdQdIJrfHr+JxZeXY63YgaNwaINa0q45PyJLkvkQuKv7WvXZXwhxFGfr4+W?=
 =?us-ascii?Q?Wwl3Zd19nghX9pVkyTWdl/Qc+jHB+twYaOxiCoaofINEUI8854EQ8iQslkCK?=
 =?us-ascii?Q?IeJb5w5CHmxxIYm8GbbWoOQYtR+ek0KaoQsPzwdQfFW1uSgwvMMMMNfZ1/tv?=
 =?us-ascii?Q?SUXPodPV93o18AFWb8UgSHHul+fjbo+SDOyjeuZZjlA5gwbjR2/oOD6kAZRw?=
 =?us-ascii?Q?wqmQHpILR3zK6cCdI7riVZrzkX0UVFCR6Nc/81OOIjzobiepbN0wv2iCsQ7g?=
 =?us-ascii?Q?62IS4LyM/DRtOlcxjCWaX/iGmbK/CuGYw8t6kg4aUih+/e14M1uD7GF7pLhv?=
 =?us-ascii?Q?GpRchOiYRNDgh2m5OVeb7UJuGRKY6eUUmXALKTLu4kbDgWop5PKRvbRchIeV?=
 =?us-ascii?Q?4rjTrNx9Yf9ojW+ANDLVqhGmaubcgHwGREUto57628Oc2iREAjQ5m3WyjaD4?=
 =?us-ascii?Q?DU8vUsh97keR9G02wcjMkiW3Jfzv06nNFqz4+MdnP5d/5gKlXjq2LxK4/N9V?=
 =?us-ascii?Q?8mI1mb4xVUCbsWPCJU4AiFhKBFfB4ssQsKNGqcg6wuPNdNtUy2TZIC51UuQe?=
 =?us-ascii?Q?0dYQEjGntBd7EcP6XAkHx5Tjn3W9xiIWNgQ0XA0cmRI7LdJAhUbSViU2Irfc?=
 =?us-ascii?Q?tQc6mShIft0pjOXjWTD25W0V13sNEq2W7sEQRUcfO5gJvgnR0Qgvr+LeNZGS?=
 =?us-ascii?Q?ID3msZlXvMAYj+r0QjqTCNwC0blxJ2WKXrndV6ilyBXKe2+HQdLkESubWIPa?=
 =?us-ascii?Q?DH9BveMhFHcJp3RFMtYQ7vzUPwR6TY0Vsm4bRClJLFspYshvIwIgklYzaIqk?=
 =?us-ascii?Q?vdACP9wHFOrW4lx/BXUIW1RJwGdTg6dgXnZ7gqZhlkNMsKvZJBB482aaAxpq?=
 =?us-ascii?Q?9j74ubIOYZs2aGUMd5/5Jpul3cTAbmoyhGZHjlf5XRIQAp+kin2fdrgLE1Wx?=
 =?us-ascii?Q?h+mc5M0zLrRi7ng3FGJ1ZOin4Fen7LuOZ9Zs9ry0TtUqbKSudgcWJEWlPGGM?=
 =?us-ascii?Q?dVV80pp0cGydkouc/WKm5UyvMHrzZa4Oi4MblH3J4kJT35FBj2Eh9I1kmQWc?=
 =?us-ascii?Q?hUwIZbJZ9swc9hvya1KFeZ0Id1tpvGt1Y6RuLfaDQpgtkOZvNjQhrJXUhd4m?=
 =?us-ascii?Q?JbqDGrjFizIJGE471a2vQbH4d72qzd8TBZomx2uBTkY8kBka6SlHvdZIIDkb?=
 =?us-ascii?Q?c2gbEHcLtyaxeb5UtcdIo+fu8R/qmGXqe4dykoyMt4aaOyr83ioWlg1tnILI?=
 =?us-ascii?Q?/IVMeOuZl9cAoFxSQX/2HIwki5DhIJre+HFX9BAYWJSLFdQ9WRN/02NHOfFb?=
 =?us-ascii?Q?1gPsu67fua2vVEc+UpwLxMLXFCdunvYBDIzXwWPt8tn+EZBpSGm3SY650ztm?=
 =?us-ascii?Q?eOjcsNWRrkOW8HQM98JIuiNDosLgvcoeB6mfccuybHlnoxvA/hetGtmYqIjq?=
 =?us-ascii?Q?wCW7j8RiS+txXTA/h4O90nVPxsBhmI0ZMBlhK6VpZR38iWOMmKlQMRRoZ/Xv?=
 =?us-ascii?Q?BdhKGK3oONZ+4oofJ2uEDh8cG4yqK114QEKGLXZgTefUM7rFBqiPTATp31cQ?=
 =?us-ascii?Q?ATOFrli0SfbFsUi2ZvdiQC9lYZns/TO+p9wUJ4XyHrYLhcTejpcGl2vSI6Ti?=
 =?us-ascii?Q?dx87XlSpRw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 24bc909c-43ab-4753-f22b-08df5b9d0e54
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 17:50:21.9385
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: x5s2i37MC83SOO/69C3nwYSgG7gMHhiR39FLOtY3Y/VcMB+rcBeRLp26O5uteRWcQ+rLLnDRA4hzER0+MQ22Lg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR12MB9813

Hi Usama,

On Wed, Dec 16, 2026 at 06:17:24AM -0800, Usama Arif wrote:
> Since commit 61ea17a63719 ("sched/fair: Add SIS_UTIL support to
> select_idle_capacity()"), select_idle_capacity() returns without
> scanning when sd->shared->nr_idle_scan is 0. SIS_UTIL sets it to 0 once
> the average utilization of the domain reaches ~85%, whatever the size
> of the domain.
> 
> NVIDIA Grace (72 Neoverse V2 cores, one LLC, no SMT) takes this path:
> its CPUs do not all report the same capacity, so the MC domain is
> flagged SD_ASYM_CPUCAPACITY_FULL. A production workload runs
> these machines at a per-CPU utilization of ~870 (~930 with util_est),
> so nr_idle_scan stays at 0. Only 7% of wakeups land on an idle CPU
> (69% on 6.16) and p50 request latency nearly doubles. Disabling
> SIS_UTIL at runtime brings most of it back within minutes.

I think there's another factor contributing to this. With a utilization
of ~870-930, the tasks don't pass util_fits_cpu() on any CPU (the ~20%
fits_capacity() margin fails even at 1024), so asym_fits_cpu() is false
for target, prev and recent_used_cpu, even when they're idle. Every
wakeup then falls through to select_idle_capacity(), where the SIS_UTIL
cutoff returns -1 and the task ends up on target, which is likely busy.

I found this issue on Vera, where the CPPC capacities differ by less
than 3%. I just posted a patch that treats a CPU as a fit for idle
selection when no CPU the task is allowed to run on is
capacity_greater() than it:

https://lore.kernel.org/r/20261216174419.2427463-1-arighi@nvidia.com

It doesn't help when target, prev and recent_used_cpu are all busy,
which is what your patch addresses, so the two look complementary.

Could you give it a try on Grace, both alone and on top of your patch
(I'll do the same on my side as well)? It'd be interesting to see how
much of the idle-hit rate it brings back.

Thanks,
-Andrea
