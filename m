Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796888613;
	b=US3dz24cCiZeSkB2cd+xK/X6eD3kckholVcq88bVyk7LzS8LnjHyWWv0dWOImIoZ6jIa
	 57DZykCy40CtbGZhcQV/6tkOIiBC5ctKVG34AI5GzodPHbm4WvX247kob2oLRVs602B9X
	 +K4vc7hxyphUAShEm0E6AFfJQPxckICL35t1Q2/aSBJdSYpCesxPSwWzlLKzVNxvIM50e
	 cK/JqK/Os/hPONwzc+A2By/r7Dcd+/yfldVEB1graRC0lgaBeE2tR4lHdzhLP/I9F3HQp
	 nDnXCghmM853uqZpHeRL6HW8j76Lr425hbdYa85OWyZmf+gZC3N8E1taIbrwEThKxKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888613;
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
	bh=f/bTib9NaERpmqJMO0aJtmndZJvw2BOWi3d1VGyd0l4=;
	b=3wDNrqnn1qwjoA6rhZzax8YqO/gURhJCqmIzwq9fqH5+MlPcX7rCEgu5MSngcZq+dN9w
	 jw18qcSheylENUkaTTry/KEizJMmdft9RSkALS2xndeW+K618rHFavlpSr9NkfFSgaFRX
	 JhGlnStnFUHD37PZ9ngN8/dIY/0r8SmjOA7v+e15yxqdvtW/zR0fuSAJJ3kBeHDsHA/om
	 3dYdvyPgcn682ay6MOYIc51yKJfmTXfnzab0SZ7dhqgDNJb8ddh6UKe+Jj6PEPqWk1nT2
	 S8Nq7p5qEZ+TwhCU22oK3lqNhGGdhwEBuQilC7txay6idnpeH3MxHfSGQp9OG13XXvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZiZpbf5B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.52
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011052.outbound.protection.outlook.com [40.93.194.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55773606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:43:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55773606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZiZpbf5B
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kf86rTSu0v4gRVxwpvKANvj8onTnYz6m8YVIeDEt+rgg5Kc/gO/Leo7EldO2dgB69fHqFa9UBlamJPaGiWGt3pQouacSiA9+by4jZ3w9SwV8Dq6MtkV5dHqYUWi/lJIyB2Sd75Bdj1hiHN9JqPQQAznrp9H4a5MAGUy5ytoUlvYlHKl3Wj3MISutdSMT6G33zN/wLj5xtkeXV4YvrhSob/VWXtNsWMt5QUPV7N9uGEeVIfVztVSYaF8BLRyDKCfxCm7+ypNKK+gU73B9dxKMWdi4AsZdfDJ9cJEJcEcG9CbUHww/zyF2mxbwAfMBM3CQPMTYIo7QHUn1Y/J8ywWlsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=f/bTib9NaERpmqJMO0aJtmndZJvw2BOWi3d1VGyd0l4=;
 b=J4WH7tZ+RxM/ProXjqRzY9lP6v4A8bQ5J1+nZU3ix59GaGnAWf+F1D9ZJM192JR2No9SkWx/+mouchH7hEORQzpR6TklYZ3cX/aasqUOSRxDqkPuWTD19VlOfgXkW9G402OCT41yxDAVG7KCnjF4AR0YgBWX81r+WJlbr1GMIMhOWywhVuoPxY9oFlMdS1oGakW3pLQTkknSuSHKXoSVsHP7EJSX3tNsCaQyPUhsz/e/T3WS5WOdaaLeFUyNQnF6wtsMe2crWNfeLKxKueqXLUW39AgL/FeFH3UKeDB2/aze4SfiRlt1SwaNXP3ExDeBF5A3Fvp181yCexAS0lETcw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=f/bTib9NaERpmqJMO0aJtmndZJvw2BOWi3d1VGyd0l4=;
 b=ZiZpbf5BiLbagt1Tr8R31WyMghSDfzZYvp1zTYTHWLSFKZTTYnLL/kkVSMu8LwfzNYczgq+hKbnYsLL7wJ1Gw0utbrZeONaEKlJ2GVB8z3AOELBLlf6f2j/XnhX7udHMqNjt9NgYfxS5IUCZydaXTa72y2CdmhluosQPmXyGda8v0xETyF5l/NABdbz/7DULCY6UK8K/5H5xMcLkXc84B0cdWJ793MKyfxnIopgXwIOOrcfLbFBilvL3rUcUfvHmsheUXxVn4B/5Acds2ZN3xD9uq6mwbAtZ30S51OpoppTsqp9yLQlhT0y/Ui5VmA0gvvv1kDmu6tHgyt13ha/gMw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by CH4PR12MB840224.namprd12.prod.outlook.com (2603:10b6:610:51a::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 07:43:29 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 07:43:28 +0000
Date: Thu, 10 Dec 2026 08:43:20 +0100
From: Andrea Righi <arighi@nvidia.com>
To: Harry Yoo <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>,
	Ying Huang <ying.huang@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
	Quan Liu <qualiu@nvidia.com>, Lee Trager <ltrager@nvidia.com>,
	Seth Forshee <sforshee@nvidia.com>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] mm/slub: Respect MPOL_BIND when taking remote partial
 slabs
Message-ID: <axpYGNoXAUwloogU@gpd4>
References: <20261119160430.1113397-1-arighi@nvidia.com>
 <awbyHcZjHYvOizeI@thinkstation>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awbyHcZjHYvOizeI@thinkstation>
X-ClientProxiedBy: MI2P293CA0013.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:290:45::8) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|CH4PR12MB840224:EE_
X-MS-Office365-Filtering-Correlation-Id: 02d60a65-bb56-4c3e-2d36-08df56914801
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|7416014|376014|1800799024|261102123227099003|261026140227099003|10067099003|261028144727099003|261009223027099003|261021121427099003|261022113327099003|261022105027099003|261026121527099003|261022075727099003|18002099003|22082099003|11063799006|56012099006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	CTGpRqX1pw30q9nsosyIe/7HGFWVITBYLcTOyxXmlFw0N7VYEQLQi2jcBr+R7cDMKyhu+Y9JxB0jR6FF4Ut8suDMm9I9AD61M3pboWYqTbI1RkEyiiqaPBPEleGos1JMn8Snxoy3c94NfF/4VG86kHVkaTLfReSdnJGGiwjhhbjxSy2NCdp0AQ0s69KYrDG6PXRBSIYZmftekoSe5RRALJg641lNZj0qjnbVDw5eFDrbAl3m+Oec2xiDL6mUBkljXmY4eP9ekntgCcC2SNWKoVNAj9wm4REQ0xxvZKuEDr01e0e3Qda6tN2yOdpyWRIAsxBjYsp+geSyMLSATZhzkgyiU+kqXctIHoIpXxjJnhPUclnsprOF8Hr8IwKWcQ6afZkIOHRGPErsri96dzGHABIjZl6lCqZmMDdpF11xKUMtbgrt0qXYSL5hUL0ozProSrac8mSUOBLChewR2fM9b/ciGaWtTsVsXWh1NWJEblRM325Y7HuIcYvWyVX8A4LsR1iTzX3JlWkJOKE2kxy8Cz6/584+R+LKYUhqhWz9eIfIuzrUV8IaTv28hvbPgja2mbivXjNnE92Q+QaS2f3G7BBcE1Zgodd4RulKck9K8QExF5hGnSuUy7w/Bt61pGedjd+fUFeJLPqCSp8Ei1bU6n3XqwRU6tHwu6BmRUBj270=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(7416014)(376014)(1800799024)(261102123227099003)(261026140227099003)(10067099003)(261028144727099003)(261009223027099003)(261021121427099003)(261022113327099003)(261022105027099003)(261026121527099003)(261022075727099003)(18002099003)(22082099003)(11063799006)(56012099006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?YEnfMO6JS+uBosGdf5LayUKM0f5RM/Yp4TxtdLtkwW0grpdfbhk7IqCWCzOp?=
 =?us-ascii?Q?J7WpxQQY83QTQs4DbJubc/FySoVbnTZyllOLzmcjsWDefqIJP4aTV8k+INE5?=
 =?us-ascii?Q?HnU8r8Ox6E5JKuJW8W/y29oiQELTXybIZUvmHYej3sCkD1aYZ5S4QKDaHbfU?=
 =?us-ascii?Q?8FpncLHst/trgY890cl3DzS2oghy0ciFdv3MC/uyabJ8ojaofb2hnHqpAafu?=
 =?us-ascii?Q?iBK3wyxGgXTDCYCGneDzMBLREbxFQxCtbX9ijHUrGNBM5nW5AMhLeO4XCsx2?=
 =?us-ascii?Q?X5bU2BLfV23zFEmjxwlWTbARcojGtgfIuvBzU6OekWLnoja8SFez4LFT/lW8?=
 =?us-ascii?Q?xR7cgR/ljfh/9bTvCOS9fsUJSoaG+33/iZro0YTgFunQx+eTb8CddcjWEi4g?=
 =?us-ascii?Q?cu9w1rMiBno0lgGXbRCuwjZ6rAOxam0le9vBi9zOsXb6I/jsawSPGRY1Ngy3?=
 =?us-ascii?Q?JXXCzPlEb/+7fTNNjLqv2ytzstMaVDUABt+55IxZs4Jsl9ex3nVePnLTBIpn?=
 =?us-ascii?Q?Yifl2KmjZ8HiBP4JJ4BmKGsDaiOQHTbJ/x2EHaAoR4/FFTu//5vA+OIuwmMK?=
 =?us-ascii?Q?j0++XtppYQEdfaYfltHqL1wQ7VyBjfToZs/8btKxEIVex4XOcTmkTTuyKQ+D?=
 =?us-ascii?Q?bSwTu4Zh0TvRmEIoZGME8KnMZc7DZZzEDuFD9iwv6cnQrhvtEEP/Oxx8rrAq?=
 =?us-ascii?Q?hL1og/GONFDwmHh23rGXnAb1xTwEkof2FAd8Z3F0+KpjGMyLTpZi/Q/rV//r?=
 =?us-ascii?Q?XEjqV8DQjS72zRkchholLHJmG7jU2dhIcCXSPkuuJhF7rfR+H3fTMCt81p7u?=
 =?us-ascii?Q?YXvemkujvImDGbxJx52yRvt+JvkKuh+g8VsX7ad/ok4ZEHjkBkTUvaezGTz1?=
 =?us-ascii?Q?AJKiqAaK/twLDDI1r9lL++m9DZ5hzo3u51QGjZJlENhZOWR18eRKRYoEFVCy?=
 =?us-ascii?Q?fu6tYntM4ubnaVN3hohbx0nPs8TUQlTkANXLdUcs0thltdZa1RVU9IxuIbOK?=
 =?us-ascii?Q?wqKNXHO6ju8Gce04si5sQfFH08x80TyrP6dqdGm70k6LyWqGqYBDwuNPM7Cp?=
 =?us-ascii?Q?2ECrcNuKVATIzOooPR/Wcu8QR1jYyFWGyOjBYCJQZovZlLjUPO/RdanCCcVF?=
 =?us-ascii?Q?7QUCDXf/5rptrdcdIr3NRazKoNZsbEPpScaTOv3mv2FDTU3NSjpcmNE6xgL5?=
 =?us-ascii?Q?He5oxcO1ES7pSK0O31RHoY6hhBlguMW9wguRM4KbeyNCqC6CHtUkHaiVdO8T?=
 =?us-ascii?Q?gvACYHXiK+ZkqlZFjdHS8MMYAaesLRkx/Oq+FbCEqq1utUmb0e8x/l+mPHXS?=
 =?us-ascii?Q?0zx5XI22HeO4cgxL1uamGAhIIKkWBUPB5XlLZWKEMZgTdUXRuxJoSCMd1MFZ?=
 =?us-ascii?Q?qyNbSEIE6kdAJ4YmxRIgWNh6QC+P4JerGfAki8NoE5xS3j5wFnhSjOYIyljt?=
 =?us-ascii?Q?3DkbpSSrEzz9ucudx2eHI5OlHZJKtssP28ztzYDisQcfVm+QcAZzAwnwhRer?=
 =?us-ascii?Q?xtKGgKbHBbsmLJP/EZ3tenTgAsC01m//IFpQxk9RvcKQ4sLlVF5gTsGBxsb9?=
 =?us-ascii?Q?rXwSJW6nHDyiSSE2ZVco3kW8YmgoqDeBNultTU1NRGoveuIgno4E9GeZ3K2o?=
 =?us-ascii?Q?nGVj/zWGa2THrqw9rUZzF7Vd3qEfyYPS51KAHDZiw+84n6clWkkuhpOO/3O8?=
 =?us-ascii?Q?bKIvLmgJdWEb8oomulULRMAIWrCFpcQGsPgGAOgjhyPWSho0DyVyqBeiJgar?=
 =?us-ascii?Q?G9G3DYoO+A=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 02d60a65-bb56-4c3e-2d36-08df56914801
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 07:43:28.9337
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: J0SDQXrQ7xD06R0j9s2SBj6GukgVRDs4z/0zIoip4XgwlpY0sb//T+1npvqSj7eK+eRUyZg33dZkEE4knxAUCA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR12MB840224

Hi Harry,

On Wed, Nov 25, 2026 at 03:08:12PM +0000, Harry Yoo wrote:
> On Thu, Nov 19, 2026 at 05:04:30PM +0100, Andrea Righi wrote:
> > When the local node has no partial slabs, get_from_any_partial() and
> > __refill_objects_any() take partial slabs from other nodes.
> 
> There's a tradeoff between memory usage and NUMA locality and the
> kernel by default favours reducing memory usage.
> 
> This could be tuned by /sys/kernel/slab/<name>/remote_node_defrag_ratio.

Agreed, and I don't want to change that default.

However, remote_node_defrag_ratio is a system-wide setting, not a
per-task one. Setting it to 0 to keep a bound workload local would also
stop every other task in the system from reusing remote partial slabs.
And it's set per cache, so we nee to know in advance which caches the
workload depends on (kmalloc-cg-1k in this case).

> 
> > The scan
> > only checks cpuset_zone_allowed(), not the task's mempolicy, so a task
> > bound to a node with MPOL_BIND can get objects from nodes outside its
> > policy, even though new slabs for it are allocated on the allowed nodes.
> >
> > slab_strict_numa doesn't help here: when the local node is in the bind
> > mask, apply_strict_numa_policy() leaves the node as NUMA_NO_NODE and the
> > allocation takes the same path.
> 
> This sounds like an issue to be fixed in slab_strict_numa?
> NUMA_NO_NODE allocations should still honour the mempolicy, no?

Yes, I think that's the gap: when the local node is in the bind mask,
apply_strict_numa_policy() leaves the node as NUMA_NO_NODE and the
allocation falls through to the unrestricted remote partial scan, so
slab_strict_numa doesn't actually keep the task's objects within its
policy.

Doing this under slab_strict_numa would make it an explicit opt-in and
avoid touching the default tradeoff at all, so I'm happy to go that way,
if we think it's reasonable.

Combined with the reordering I suggested in reply to Gregory (local
partials, then a new local slab that doesn't reclaim and is allowed to
fail, then remote partials, then a new slab with the normal fallback),
the extra footprint would be limited to tasks that opted in, and only
while the local node has free memory.

Thanks,
-Andrea
