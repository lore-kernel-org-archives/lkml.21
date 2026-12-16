Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797451851;
	b=Ahw/5Yz1zRsLFSlP0CCghTMLh5L9wm9YaJJJ9pB5IzS6Gn0UQFx0XPzWOAgTo6LgpBXb
	 MTYBhBoRwG5Zaf8NevoEgeMCj/rAAFmVOrvxe9PhtldjuJx0pgwvT8tPuUGcRa1C3cmcw
	 ilhn6r0W6EvnEXJe68ggU/y3O+NAvCibnpxH06ADtL3L88Xg6RPcYWalQloSeNl7oX87B
	 kvo++Dwm+jZuN1yX9v3dT0toH27OdSIlQIXmbdAwREKZ+Fes1ygWVGzg5zKTCjJ4LW7Eq
	 FqT/FkresH+ng+R5NSfZhCF0vA3gVFzsINqTtambczMfwUeJsLX3vCjRgw9+ximYtmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451851;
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
	bh=wNTCBjVTLTCgENrAC1m6bS4IbYmtDXyREA0ck8GsuaQ=;
	b=1kkTeDqlH3izMJmyEjJTs7Btq97hz5F/QQCtymqxP/ByQcpjD7+EIcSOoNr5vxNUpKlQ
	 MTj2j1is7JENIg7NOdzG8fYmSpHYgVvy3gLDd68P4VvKxwquLSPihE/kEL8om/kEmJ/+4
	 Q0sI+92gwrUu1yqi3tGYE0JG80fE+qTl5DfFxKpOX6GQ9x547sDARoeWG/FBwhZES3bZD
	 VqCdsUVovB4fFni/XMcGbjcSvZKauYqFfAen58AoeZtqUArXA/VJcFUrTFPyGdLjgBC7e
	 3HnFAquvr5KCWqLRO5o0cefeFSw/aJ8A3+25atIatUbq/X2HpyHUkIAec1HK+xjmnzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gFLAzHhk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.10
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012010.outbound.protection.outlook.com [52.101.43.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA0EA606A339
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:10:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA0EA606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gFLAzHhk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bru5sogmjXfOQxJqBS61SQtlEqi+WBIU2x+oIDxgmh8DaSrP0PHluLtP1BIwmF2tEvqMYH45lIQvpcPripe2/4B4c6gb9w41crjdiiOPB1cgWMVj1JniQF8qoh548Qekhhw3gmgwLtW4/x9SBG8vHKefyAvnD+8IPT1koSnlc8gNJtrcctGKtC56VLqjYTsopEbibxtL7+zaGSc/kAbt/zvOWWslgs1PCE2zE5emITbDl/2b3UR+LYgLAJDtrraOK6P6p66qjsgi2VR4PKk6aY5GGFGrs7JjuKwRJ/1gWVSPkUw01GQzDtiNt53ors6WXPYaI5V9vlcws20NfcDFmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wNTCBjVTLTCgENrAC1m6bS4IbYmtDXyREA0ck8GsuaQ=;
 b=MymGrpy23CSf/F4h6+ybPRA5CAcTTKb22cWkZ/9iw2m/m3DYe5ltEaEHnbZ345SYwO1Q5gOxX0XaM2yKaF6nnrVlJHas19LemLAKoG54t8md8nTqjcL8vo3W2sgsnFdbvem7GD648RlKNY6j5kVcSawEPLA6o0dg4nGZDjEg92mXsOB7s95NSakeumDgcV+AQpMo7fyVJaWJ51+x9tADi3xS32/c/21C1yMxEXDvhGuzss70uqrHIJjuocMzG1xQPmJDxKt0/5GhShK3mbPNbwVP0awR4Mum2AKrpb0Jj8VXeCrKRjFtBnhw51cxoVI9Tuk8okyOY1cXJIiC4I+ZFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wNTCBjVTLTCgENrAC1m6bS4IbYmtDXyREA0ck8GsuaQ=;
 b=gFLAzHhkJXSl+X1AjFUEWOUVOZyJft1wHoup+WCvi/FS5FvzMNfFlXNE0286143lkzaqHbptZyBHqjA63/GIuoacqoG7gArmiCTm8z2xWMPcl8DmZ9GAqbHSSyljy35DbbezsiAT5nca2fGrGmzI00Cczhn+NkTAsNjAurJ/cz6lCGiZVeUEFVS9gkIzdDhiY41tHtRl3uqUaUCrEmstg0fSS4zQfpaMLmLGTyYXJa41y3l6jbymVvXOFRgQKTe5ibKKlC9zqjVKs6BGtxWgsgsZ4pjn7J7G5B8GxQwBsmEu6dNRtva1GOdVuotcBsN+/o6Zzn6fASUhJ+iqhCmx4Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by CH3PR12MB9022.namprd12.prod.outlook.com (2603:10b6:610:171::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 20:10:42 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 20:10:42 +0000
Date: Wed, 16 Dec 2026 21:10:31 +0100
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
Message-ID: <ayLwN8V3T_Ifk8vg@gpd4>
References: <20261216141724.1653121-1-usama.arif@linux.dev>
 <ayLPWU6u75qIfimV@gpd4>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayLPWU6u75qIfimV@gpd4>
X-ClientProxiedBy: MI3PEPF00008BFF.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::46a) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|CH3PR12MB9022:EE_
X-MS-Office365-Filtering-Correlation-Id: 4ae3582f-05bd-4c40-5593-08df5bb0a903
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|366016|23010399003|1800799024|376014|56012099006|4143699003|5023799004|11063799006|261009223027099003|13003099007|18002099003|22082099003|261026140227099003|261022105027099003|261026121527099003|261028144727099003|261102123227099003|261022075727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	QKOwkHktHK9UpidrbMOAX0HVE3uilJQt4bXG2P/auYNxAMhgfzPX7MFLuYh3IvsQJmUrDeTy/3IEbGAdr3+G08ogD0C9qWMbfMeFdBU3HPn3zVz3PKkPCzp/DASXsVo659JaEV8Szl739QjpYE4eiKuTCy/6a9i2w7MtpSBydRqgkTU7D1NpMWqfyaAoDw4YagOl6U8mlHoO9BXkp2kGwsGVfPcASmEY4ckopVMSclOxVeN5K+aRcAct0nW2M/KvcHaR+aNKNSnBzd4Q1JY+eYjUeoiFyfG2W4YxF0RFFs5JZKlz+jjUG/kEh0CesLE0bHVEyLRZcpXZvF0ko6i5WdphuGo39CWfULEXB/7lACxxkInCoil6J/YSHMLE9N7KUs/feRCy8aWf70j0eJM7cb6KnIyLhkpF7WPUSt42nHO2vE3z322ndonyy6KrMM4ebIvdGFMWPtsl9enynPDIav9smHA+y2MVFdY/Ulhl10e01AecRrRnUhb0zLy3SOhhiX6bdiat88h1vyQiCd/n3LhDdPM5JFJC24aGlUnMJ2lZG1LYPqon4heYE2kZ+zlXqPlP9JtmTFg5hxEpCS2jQ/qV2XhAoaxcE+kra4BLOYQpxwSW5Oiv+rojVZwZBaMlIwv0gffqQN8IpeTsNsrTaifEkOoQ/zkTmc90HLgwGzU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(366016)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(5023799004)(11063799006)(261009223027099003)(13003099007)(18002099003)(22082099003)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261102123227099003)(261022075727099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?1XsX3BVpdJ0/BzVR1ljhgKZg1vgODVySgrxH36tS7G+KqP93TB6+b/E8FUBw?=
 =?us-ascii?Q?QrRb6Tg3+KLRa3MxhGLDsZINj/PwuZvx0hXmnPJvu33tPws6+ZUzw5GC70zN?=
 =?us-ascii?Q?fN90ZhEgxHPs0uLpK7SR6QijoTNBfSokqm3NOTbgkpYip8v8LqtjDADh0wEy?=
 =?us-ascii?Q?dJSiUVNl41gQbLeb0rDsWa1pFFwTWgPoOKrHnyYlVlgCbMNhiux2Gb0CnsWt?=
 =?us-ascii?Q?l/Ditc0pEIdx198VOFLKAJSuN7+mzqjxK9tjVLnwFCoWG7dsq60LEfcYV+x9?=
 =?us-ascii?Q?HT5C1lFkWMKJBkrkbf+xTZowiSNyTzc9eF486jDOm+7ZBpyVXv+0fNWhEv7s?=
 =?us-ascii?Q?wKq+5ldm+C05ylVgI8qh+qS9B9R/vdXvacwRDxjclMd6Z743cl+pgDSEwr2I?=
 =?us-ascii?Q?qaxpOTapFr91jEfEvPne1HjDOkrO9jOUuV/6pEe3zyWJBvpsMxkiJRXfVsen?=
 =?us-ascii?Q?SFcQWUXx6wGv1t7XSQWNG2is693Wmo3P23qroVxZKJDZl2Gpz1kZVXtg6xAp?=
 =?us-ascii?Q?RrpgB4dMqqjtvpXVAf2k85q+ll4ipqcO13cTxIi8eggQoBopciAVIB6VYy4B?=
 =?us-ascii?Q?e9+pW3WOjpAXeONnYHUGNkW8YSr8lWccOYuAtAIHb/i4GKayCkpAFMHzDOSt?=
 =?us-ascii?Q?pN34vnMyuMXBBlPIppQY/DMwHqQKDAbLhlNKH9tE1PitUg211zEimWUIzCLP?=
 =?us-ascii?Q?1oVEs+x8WGS6t1EtdgSVFE30MUxxATgRchrT4JCBkov5U68JA+RnLklpYKKo?=
 =?us-ascii?Q?GEpKSjh94UO3E6BrpHitAA4RmUE+G7eLmypayaXHmFhhRS3NQ0XXMR++k1ye?=
 =?us-ascii?Q?kF0GS30YCR5ncg0+8xncER29Of83gDOwXatD/zqcnLyoN4TyKyyUWr7Ky5Jr?=
 =?us-ascii?Q?GLDmzd6jX7IA+z1eUwEMVKPl4gbjk9k+F5arSBiukgOCGjnhjUOxRWinCKtA?=
 =?us-ascii?Q?ixGFqvNOSwhHtSyBV1F0zQ1AEndB4EdHnA93iixkD3vYgqk5y6gvxsKSqIoo?=
 =?us-ascii?Q?mlal7Y4g2U6MkEO4ogsQ862Psg0jhtz2cZl5sS0eiDTYRzpHpRNwnzPUeQak?=
 =?us-ascii?Q?mcilHyoyYLYAh4a1p+VrzjXVSHIeVW3522SK7JTHpSJpeY1di0umRyyY4BE0?=
 =?us-ascii?Q?LNwGyaoWp5F8LUu+iiqXQzGKl3h+AlkCKlXmGuzNwZkIh1xEVorv8vwmZHZQ?=
 =?us-ascii?Q?L5xdivgOm3NPl1yokRHLryCmWAxpXm3kP/d2ydmkREdkos5ltvxzWVTdyIFl?=
 =?us-ascii?Q?yrAdp7e/zMJY+vDyr8yBOetRXBn7IjVe4uEf/GEeLbk9oIAYcf86oC7D01Ux?=
 =?us-ascii?Q?YjrZPuz7qa86NjCfhg8L59rFjyYRXrBDakpPGLmoeGhXh9jkdMgc6EcygIhG?=
 =?us-ascii?Q?ZkRDQsOCdHvh3nGZXr8yy8rScQEgnjHADqmltnE1ozN1Klrb5IpptLILxV67?=
 =?us-ascii?Q?+Da4WTjQ4Q6AvC4UNQOLIIA0NQx60f2rkKRIgUYntw3rogelJkJGfYzadCtB?=
 =?us-ascii?Q?JDSnEQMgvoNmjs58G+JmyCOeZ1VylsZ0ZlDwt8mSqagpcAkeq0y6KKA3okSd?=
 =?us-ascii?Q?r/kPO0eKcUQRqC9aP2PVf+vRmvg9h6I6HLLb8IgMLswIacNb72vdtN7GVRZp?=
 =?us-ascii?Q?92y8gnDCNlybKY4aCma1lHZoeBx5PLumSGSz2OZ97ji3O1xGr4X+yu0oKEaX?=
 =?us-ascii?Q?kPWwVS87qFB8VyUWnNlJpRlkaljfu3BrTfmeH2uFKOjEe0wDG2vbpmcNHDmq?=
 =?us-ascii?Q?snfQQbPSmw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ae3582f-05bd-4c40-5593-08df5bb0a903
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 20:10:41.9642
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IibW5zIyB5pkEesJI/hprgsyiKyiPaES2pprhautsUHFyvnbVh4dkUZr7yX9TrEoOliHHLfoUizS489x3UnbYw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9022

On Wed, Dec 16, 2026 at 06:50:22PM +0100, Andrea Righi wrote:
> Hi Usama,
> 
> On Wed, Dec 16, 2026 at 06:17:24AM -0800, Usama Arif wrote:
> > Since commit 61ea17a63719 ("sched/fair: Add SIS_UTIL support to
> > select_idle_capacity()"), select_idle_capacity() returns without
> > scanning when sd->shared->nr_idle_scan is 0. SIS_UTIL sets it to 0 once
> > the average utilization of the domain reaches ~85%, whatever the size
> > of the domain.
> > 
> > NVIDIA Grace (72 Neoverse V2 cores, one LLC, no SMT) takes this path:
> > its CPUs do not all report the same capacity, so the MC domain is
> > flagged SD_ASYM_CPUCAPACITY_FULL. A production workload runs
> > these machines at a per-CPU utilization of ~870 (~930 with util_est),
> > so nr_idle_scan stays at 0. Only 7% of wakeups land on an idle CPU
> > (69% on 6.16) and p50 request latency nearly doubles. Disabling
> > SIS_UTIL at runtime brings most of it back within minutes.
> 
> I think there's another factor contributing to this. With a utilization
> of ~870-930, the tasks don't pass util_fits_cpu() on any CPU (the ~20%
> fits_capacity() margin fails even at 1024), so asym_fits_cpu() is false
> for target, prev and recent_used_cpu, even when they're idle. Every
> wakeup then falls through to select_idle_capacity(), where the SIS_UTIL
> cutoff returns -1 and the task ends up on target, which is likely busy.
> 
> I found this issue on Vera, where the CPPC capacities differ by less
> than 3%. I just posted a patch that treats a CPU as a fit for idle
> selection when no CPU the task is allowed to run on is
> capacity_greater() than it:
> 
> https://lore.kernel.org/r/20261216174419.2427463-1-arighi@nvidia.com
> 
> It doesn't help when target, prev and recent_used_cpu are all busy,
> which is what your patch addresses, so the two look complementary.
> 
> Could you give it a try on Grace, both alone and on top of your patch
> (I'll do the same on my side as well)? It'd be interesting to see how
> much of the idle-hit rate it brings back.

Some numbers from a Grace-like setup on Vera: SMT disabled and only one
socket online, so a single 88-CPU LLC, no SMT, CPPC capacities between
999 and 1010, MC domain flagged SD_ASYM_CPUCAPACITY_FULL.

schbench -m 4, 8 runs per kernel, idle hits = woken tasks that ran on
an idle CPU:

                                base  fit-margin  idle-hint   both
 -t 16 (71% busy) wake p99 (us)  127           6        126      6
 -t 20 (89% busy) wake p99 (us)    6           6        128      6
 -t 22 (98% busy) wake p99 (us)   12           9        521     11
                  idle hits (%)   47          47         74     76
                  req p99 (us) 12824       12700      12712  12460
                  rps           7133        7146       7139   7156

 base:          v7.4-rc7
 fit-margin:    base + "sched/fair: Ignore marginal capacity gaps in
                asym idle selection" [1]
 idle-hint:     base + "sched/fair: Use the idle hint to bypass SIS_UTIL
                on !SMT asym systems"
 both:          base + both patches

With schbench I don't see the 7% idle-hit rate you see on Grace, and
fit-margin alone doesn't change it. idle-hint brings the idle hits back
at high load, but without fit-margin the scans it re-enables walk the
whole domain (no CPU passes util_fits_cpu(), so there's no early
return) and wakeup latency gets worse. With both applied, all metrics
improve.

I also see a ~2% slowdown with idle-hint on hackbench -g 8 (pipe),
2.20s -> 2.25s, probably from updating the idle hint on idle entry.

So the two still look complementary to me, but numbers from your
production workload would be really useful.

[1] https://lore.kernel.org/r/20261216174419.2427463-1-arighi@nvidia.com

Thanks,
-Andrea
