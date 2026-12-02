Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796252867;
	b=m84PEYCY6TITedDi/MxvcadmntTmnOMnwM1uu/6PNzXoopgVERQJ/kaoAbaAvPErQnXS
	 b1GB+ey46a0Mhp4SQQr6LIDtoVHEdUyLcL+Ah+w9ooa5ak+GLhxRHAomRraPmhP5iQwDF
	 H1F2IL2EWe68cAaCZqOBImhh/vqOIGd18s/qLxutwwpEwRxpM8Y/xSg9L8BZkZhSmvFQl
	 qmQBOpmpaGRcYDsYfkciQHV1al1AdPkyOlak70wh6ToiSRQu+IEgchY8ZB4LCAkTESe1x
	 5WrsOTTP/qr0ApyW4sFJaJaX55ZpBO/IGmVpHNK8DE5/tz7xntqR/ukraSiaqnynTQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252867;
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
	bh=PziWccd9zRq0USOpslCEDsRsABKDGiM6YrzhoZ4/9qM=;
	b=UchFk/HqU9eSGxZ7MV6sGzQFs2Vnj/VhcEMfVOlKa6qaqST46hl0yLPfKA8oj/G5dEcW
	 EQJrgTvUMeOAMam+9qg54yOcW4RVPdsmuvZ98rmQcHhqwGslHdumz0Wv7puBzUD27g+ZF
	 x58tLh+YHJJ0unUqDjbtde9yc5jM/NjFC4Z6ybNWHwZBovWBoQp2NMTrhcfdKaGcIlANY
	 zvoDIIRmY6Iyzj7L2e/Zu1CDbt9ML1GvuvX0Ka8j/hMV6B+iecdk2z1laOUlW36Qj7sk8
	 FBQo8qTMpkvDYmuvJW/zhsY8cy+ehTBpfJOq29x7I4qbUjFW52PkHyMRIhv/5mKcD+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=e8ttHVe4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.16
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011016.outbound.protection.outlook.com [40.93.194.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61D0F606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 23:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61D0F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=e8ttHVe4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w+5VXnI1F/6YiWtXej5mIzEiyG9FbZSIZ+VEM938Ji4WLB8fKt0WicPbrc/+MSyN6mN48+NaP0k4EXgNiym75Xaj7/AwwSppDCqogjvjMUvlWtqPN2u9IcisIxrQVdIirOd9vEc/XyeBrNO1ra79pOKTxMln0ZvZ9cmE5JimOPRvNrYM9mbYI3+soForgDf+xAsHb3kfXJeF1EpBkUKE8bdz5I7rvF3p++65aa4xoRnhYKHgmB6F11eU8lVwcS5zjKb6LPvGsJCGOUkVaQznboZZw6MVFvldWjasDexG//yElnChokQeczAPJ7rH+cqW/gP3DvG8oLQDfzn/xxs6mQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PziWccd9zRq0USOpslCEDsRsABKDGiM6YrzhoZ4/9qM=;
 b=MtDoeCpuLYCJybZRgvPFJKW3DI7zxzDZMLnZrc2/Vdt9lF0ihzh3V/nHhRvyrUksqV8mFRPBCZ5ZT93QsqWOoVSHwnBkYetLi0MmmKF/Gc0tp9WeuPsF8vq2RW63V8Odulb/lUGwavnRDq80A1n9+vGwRb+Cpe6GDA2av9sR5L0FrB/BaFnh0VkcsxQCpU8IV+mC/lzJVbQ/LAM9z00BE25O8VE30ydmFIPZ7/dxIgJOD47Z7lURs+FTGa7VAq9z7LG2hghyNptcy+lQVITJjMCezFT7n6Y4hOnkHLgSLiZ0WoCdok8VZzg+wmX4bhzBB+BU9Zr52y72RA8p0ZIWlg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PziWccd9zRq0USOpslCEDsRsABKDGiM6YrzhoZ4/9qM=;
 b=e8ttHVe4EbCLID8Iu4u+UsABMHRUvosHJzIV2FrPHu1r/rLFKTZc52dMvAE9xqbsgMifZDjdr9dBQySVcNTlWOBlzaLebFJZNlvCiCNLFyfKJCjXA+VtjAYcCo7W0Y8nQv8dsV6V6wbJ/QLMyavuzw7aeVWpwO9MQ+17Q0P9QlKn48Nas7EWTUJPBSLlt2KwjWRyBBlKgXzU/YTuWta/nGEcKsnf0kdnC+/d/m11UefkQnB4xhrtT3G5f1T1zTPjCcEDSV0DlVx9tnvepMIfCGVt0YvYIpKeSwPZRVQtwyQhWUErpWwuw4CxjT9yg+7qkY8OgPy5lge9rLj+wAtVPA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by IA4PR12MB132465.namprd12.prod.outlook.com
 (2603:10b6:207:129::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 23:07:43 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 23:07:43 +0000
Date: Thu, 3 Dec 2026 10:07:39 +1100
From: Alistair Popple <apopple@nvidia.com>
To: Andrey Mokrushin <a.mokrushin@ideco.ru>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, lvc-project@linuxtesting.org
Subject: Re: [PATCH] lib/test_hmm: don't allocate device memory chunks under
 mmap_lock
Message-ID: <axCkSIvcBFd9qMoy@nvdebian.thelocal>
References: <20261202061535.38176-1-a.mokrushin@ideco.ru>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202061535.38176-1-a.mokrushin@ideco.ru>
X-ClientProxiedBy: SY5P282CA0006.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:208::11) To SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14)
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
X-MS-TrafficTypeDiagnostic: SA3PR12MB598757:EE_|IA4PR12MB132465:EE_
X-MS-Office365-Filtering-Correlation-Id: 57320845-ed23-4f78-6784-08df50c9126b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|5023799004|11063799006|261009223027099003|22082099003|18002099003|56012099006|10067099003|261021121427099003|261102123227099003|261022105027099003|261028144727099003|261026121527099003|261021123027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	HyV7HxqnTSLESyClNoA1AFl22/8cJLKtZ1waWys1wNwyMexFdctGBRLcNmnmA7SGzKAAvKzOtxbzbY3IJJM72e2xoQgld/pYH2hMUgWs/00plRMbq17k0cWlegrnC+vqWzE++/5FKYCIFK9kJUw7giJXsZGeUdC2LGT+U/1VH0VWUOPVG8vgM8pP5z6aKlbsA7zFM6FmYRYqwE4umUyUNpM1u7N2FpRRHf7Fv/F4PmquhIqMaj4e6RgdKwS7eZkfFvNWswvpDwZHBeGBDv+Xpi3G2OFvuniko3its6s9Og7JWS6pH6l5CEwO9HHcwRq9viaIvNdQZYl+B3yU7Cs94b1p5u/yzp2ZTu7EZ9zkqMYWVge5raxvsMWWkEYrEPH0yegRoclbBVIJKIVnB29UIHzpZZw9K7ATwByw4AbThIVOnWEIW2wgUNEevQ7IPdIT3dhSVL7XD8wqwwgKMjeZmLKK0uPCCUGGLSrXZxcy8ZbwPQjLaUMCe9/hlIp6sSU7cVsdTLtKU6BADbNaEALZpQZ/1EJ5GVCl1zd8Mj7O1fGdh6D5yc8rPI48Stq5/v4EHsLWVmcMW2qyNxVNyE7X0Ujbkb2frsAo+e2pxUROxN+ouXNjYPGA6BQOkhclpx8BAhpyfX9z9wKgmvU0BVzydzknEDjQEZVYEjBAxi1C+/s=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(5023799004)(11063799006)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261021121427099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261021123027099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?bfp8N8HU+w7PN1ht8COYr5gM/PIFskv77QrDK9x/axxqw7u63CFXKNT7xK6d?=
 =?us-ascii?Q?G/3Ekw9iPMFEPalMVeIJLQLBsRfmffLUvU3siQmM0/V4yAfxs0KzyDwu3e6H?=
 =?us-ascii?Q?totelT+y4f3FEpJjtjjGVuVYT0VTFKvA94bteHZwOjdqvwzfP+TqLsUqTxSs?=
 =?us-ascii?Q?P7kq/BfpjN6VNPrszNKY4m4BSwFDq6j52Gx86Ki8B1Cf33oWriMyL06tjM9J?=
 =?us-ascii?Q?v4UhBmvpKnlHJ+gUtRn572YNqNDiJGEV6cw9fjjfXm39RKcuOuXHzZRbZc5G?=
 =?us-ascii?Q?GS/hyc089x3v/bRJgMUzWry+0MTGzxrLHgycbGZ/XQG6Re4m2ck0vL0M4rmY?=
 =?us-ascii?Q?tA0aNs+1LWaBx0n+XxIEriBpy6bBu1/EcTROUxroeafeHi2Be59ky0jIZoQL?=
 =?us-ascii?Q?7G7KsqRGKJhKiuJ1oTAmIc3n4WNlzuWD1Ivf6SPskBRZMkGFl+XXT9GnRxtz?=
 =?us-ascii?Q?LvbE/UMqnR2Whq1i7AhvDz+OXomePGEOD2mIa0Q/BTxb9pVKEJ74XI0MXX5S?=
 =?us-ascii?Q?8wQp1J+HchuJK3+x89AVgA/tVML5F2Juo+QHVbrWR9hMur5cQBQmzXeLt1X6?=
 =?us-ascii?Q?pDL4KVz4vKfPa4DFqmezcSKMsUgCUuYWRob+Ytas/ZagGolcJFQ+InCqHeQN?=
 =?us-ascii?Q?4oa8Ow3a8Nvli/5QFXGDztjUfy5JK/J21tQ++i7uw7jEnGUYVvoP5hlL0oHf?=
 =?us-ascii?Q?LEjVZFZO+WUUYToay8JxcICoFbEUg/TgUg5RbN0j2GqcZ0K7tHCdfunJgv+b?=
 =?us-ascii?Q?wYx9/wlgUKysIEBQgiGAxMOwPPMaQgLkvvqImhq1FVLVFq2M00CGIPhVuyj7?=
 =?us-ascii?Q?I62pR9Whisrr7xLmJBlg7L0g563/QYTKWL8Vqk3oU8u4GGw5s60KEdMrFJaJ?=
 =?us-ascii?Q?y2ptAiQzYzy2VB/k7U8iUPFyIu3mm+sYJ0ke3ANzUE8UEQEqNL5Y4OPqcnGC?=
 =?us-ascii?Q?l0NhSvswMZ6Jhr6/DKaevUEm0DrPcOmoQd4z6ft5JZa1OevaW3TCQEgW/rt/?=
 =?us-ascii?Q?1ERRUQvNorro+racNtqmXePPnjAJ08mJigk5BWjzlPR92BekgVfUBXjrTpAU?=
 =?us-ascii?Q?cKQ+2pkDsoDCzPMziNbldxR0c52wUxkAO0AJvVa78KjRiIN0G4erDNDfFHw/?=
 =?us-ascii?Q?uAPEtEIFDrkMoADjlZFUUcBsswHHlFuim/zRSTbWtVir0Akt8wTAmURFz378?=
 =?us-ascii?Q?thJxINB6BNwWTTKO4u6cKYnOqCmLXr7l9znOB/uU1rKO2uEHFtsCNO80iRt0?=
 =?us-ascii?Q?Mi5GdqxuW5H/s3wOCgE/wAyglUMSgIfK6WJe0JLdMbyd5K8gh2X1zUu8zv9x?=
 =?us-ascii?Q?LRoz69JKRabmvqmjgn9mKRayLycnmyC6Q7pDvaP2pw92O4WnnAeUNrFGe2Nf?=
 =?us-ascii?Q?/qT/Bp0yXP50FqcgydngCUaAzgWgIcY0ru1xKCYvNWNd3wx81i8ttTthbpj9?=
 =?us-ascii?Q?6pLY736gA8k03jlsDz6IiPADZEjKWQpvauOhp5bT7CXCQcut7yVBZjFe5zZl?=
 =?us-ascii?Q?zCbDpxwCG5vnuNtn6MyfDFgh0AHOyXxVoRAxVeKi0sjyDC7/yzGoXoC0jevw?=
 =?us-ascii?Q?OhrrKX4RKvzvaQAMfr/wyCpqBibWc4unrIie4Fu0Gv0H0tnP0dsgF/T9xE4y?=
 =?us-ascii?Q?+ZmEskGheIhnNdwnFJIkUVQSeYnejPps3uV6gS6NUeWaui+hd12ShWtF950p?=
 =?us-ascii?Q?eduHr5xsBsWwoK5f+3krkcLaoF/LQka5ToYk43hW6cTrL9PETLqTrKMcPiED?=
 =?us-ascii?Q?khya2fGOQA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 57320845-ed23-4f78-6784-08df50c9126b
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 23:07:43.8449
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VRpUR73J6hwWtpBYFnSb9ZkSz4IGh/D+kY8/zKcT5rHM+uPEhg2+0lnbLUsSRzqNUS+5C6AmmpGsBMfJDMkd/A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB132465

On 2026-12-02 at 17:15 +1100, Andrey Mokrushin <a.mokrushin@ideco.ru> wrote...
> dmirror_migrate_to_device() holds mmap_read_lock() of the mirrored mm
> and, when the device runs out of free pages, dmirror_devmem_alloc_page()
> allocates a new chunk with memremap_pages(), which takes
> cpu_hotplug_lock via mem_hotplug_begin(). This nests cpu_hotplug_lock
> inside mmap_lock, while cpuset nests mmap_lock inside cpu_hotplug_lock
> and cpuset_mutex (cgroup_attach_lock() -> cpuset_attach() ->
> mpol_rebind_mm(), also cpuset_handle_hotplug() -> mpol_rebind_mm()).
> Lockdep reports it while running hmm-tests after a task has been moved
> into a cpuset with a different set of memory nodes:
> 
>   WARNING: possible circular locking dependency detected
>   hmm-tests is trying to acquire lock:
>    (&mdevice->devmem_lock), at: dmirror_allocate_chunk+0xc7/0x520 [test_hmm]
>   but task is already holding lock:
>    (&mm->mmap_lock), at: mmap_read_lock+0x36/0xc0 [test_hmm]
> 
>   Chain exists of:
>     &mdevice->devmem_lock --> cpuset_mutex --> &mm->mmap_lock
> 
> The deadlock is real if a CPU hotplug writer is waiting on
> cpu_hotplug_lock at the same time.
> 
> Don't allocate chunks from dmirror_devmem_alloc_page(). Report an empty
> free list to dmirror_migrate_to_device() instead, which allocates the
> missing chunk after dropping mmap_lock and retries the current range.
> Pages that were already migrated are skipped on the retry, as they are
> no longer system memory. When a huge page has to be split into base
> pages, do it only if enough base pages are free, so the split is not
> left half done.
> 
> Found by Linux Verification Center (linuxtesting.org).
> 
> Fixes: b2ef9f5a5cb3 ("mm/hmm/test: add selftest driver for HMM")
> Signed-off-by: Andrey Mokrushin <a.mokrushin@ideco.ru>
> ---
> The analysis of the lockdep report, the fix and the changelog were drafted
> with an AI coding assistant (Claude Code); it was also used to run the
> tests below. I reviewed the change, checked the results and take
> responsibility for the patch.

It will take me a while to review the fix but the deadlock sounds plausible.
From memory Nouveau also copied a similar pattern from here, have you (or your
agent) looked at that to see if it suffers the same issue?

Thanks.

 - Alistair

> Tested on mm-unstable 890dc639d8a in QEMU with 2 NUMA nodes and lockdep:
> cpuset.mems of a cgroup holding a task is changed, then hmm-tests is run.
>   without the patch: the circular locking report above, 2 of 2 runs;
>   with the patch: no lockdep reports, 2 of 2 runs.
> hmm-tests results are the same with and without the patch:
> 39 passed, 0 failed, 39 skipped.
> 
>  lib/test_hmm.c | 118 ++++++++++++++++++++++++++++++++++++-------------
>  1 file changed, 87 insertions(+), 31 deletions(-)
> 
> diff --git a/lib/test_hmm.c b/lib/test_hmm.c
> index 893caab93ba..8d9f51443d2 100644
> --- a/lib/test_hmm.c
> +++ b/lib/test_hmm.c
> @@ -661,7 +661,7 @@ static int dmirror_write(struct dmirror *dmirror, struct hmm_dmirror_cmd *cmd)
>  }
>  
>  static int dmirror_allocate_chunk(struct dmirror_device *mdevice,
> -				  struct page **ppage, bool is_large)
> +				  bool is_large)
>  {
>  	struct dmirror_chunk *devmem;
>  	struct resource *res = NULL;
> @@ -757,29 +757,9 @@ static int dmirror_allocate_chunk(struct dmirror_device *mdevice,
>  		pfn++;
>  	}
>  
> -	ret = 0;
> -	if (ppage) {
> -		if (is_large) {
> -			if (!mdevice->free_folios) {
> -				ret = -ENOMEM;
> -				goto err_unlock;
> -			}
> -			*ppage = folio_page(mdevice->free_folios, 0);
> -			mdevice->free_folios = (*ppage)->zone_device_data;
> -			mdevice->calloc += HPAGE_PMD_NR;
> -		} else if (mdevice->free_pages) {
> -			*ppage = mdevice->free_pages;
> -			mdevice->free_pages = (*ppage)->zone_device_data;
> -			mdevice->calloc++;
> -		} else {
> -			ret = -ENOMEM;
> -			goto err_unlock;
> -		}
> -	}
> -err_unlock:
>  	spin_unlock(&mdevice->lock);
>  
> -	return ret;
> +	return 0;
>  
>  err_release:
>  	mutex_unlock(&mdevice->devmem_lock);
> @@ -792,8 +772,42 @@ static int dmirror_allocate_chunk(struct dmirror_device *mdevice,
>  	return ret;
>  }
>  
> +#define DMIRROR_NEED_PAGES	BIT(0)
> +#define DMIRROR_NEED_FOLIOS	BIT(1)
> +
> +static int dmirror_allocate_chunks(struct dmirror_device *mdevice,
> +				   unsigned int need)
> +{
> +	int ret = 0;
> +
> +	if (need & DMIRROR_NEED_PAGES)
> +		ret = dmirror_allocate_chunk(mdevice, false);
> +	if (!ret && (need & DMIRROR_NEED_FOLIOS))
> +		ret = dmirror_allocate_chunk(mdevice, true);
> +	return ret;
> +}
> +
> +static bool dmirror_has_free_pages(struct dmirror_device *mdevice,
> +				   unsigned long nr)
> +{
> +	struct page *page;
> +
> +	spin_lock(&mdevice->lock);
> +	for (page = mdevice->free_pages; page && nr; page = page->zone_device_data)
> +		nr--;
> +	spin_unlock(&mdevice->lock);
> +	return !nr;
> +}
> +
> +/*
> + * Called with the mmap_lock of the mirrored mm held, so it must not allocate
> + * a new chunk: memremap_pages() takes cpu_hotplug_lock, which nests outside
> + * of mmap_lock (e.g. cpuset_attach() -> mpol_rebind_mm()). If the free list
> + * is empty, *empty is set and the caller allocates a chunk after dropping
> + * mmap_lock.
> + */
>  static struct page *dmirror_devmem_alloc_page(struct dmirror *dmirror,
> -					      bool is_large)
> +					      bool is_large, bool *empty)
>  {
>  	struct page *dpage = NULL;
>  	struct page *rpage = NULL;
> @@ -825,8 +839,8 @@ static struct page *dmirror_devmem_alloc_page(struct dmirror *dmirror,
>  		spin_unlock(&mdevice->lock);
>  	} else {
>  		spin_unlock(&mdevice->lock);
> -		if (dmirror_allocate_chunk(mdevice, &dpage, is_large))
> -			goto error;
> +		*empty = true;
> +		goto error;
>  	}
>  
>  	if (rpage && order)
> @@ -845,7 +859,8 @@ static struct page *dmirror_devmem_alloc_page(struct dmirror *dmirror,
>  }
>  
>  static void dmirror_migrate_alloc_and_copy(struct migrate_vma *args,
> -					   struct dmirror *dmirror)
> +					   struct dmirror *dmirror,
> +					   unsigned int *need_chunk)
>  {
>  	const unsigned long *src = args->src;
>  	unsigned long *dst = args->dst;
> @@ -858,6 +873,7 @@ static void dmirror_migrate_alloc_and_copy(struct migrate_vma *args,
>  		bool is_large = *src & MIGRATE_PFN_COMPOUND;
>  		int write = (*src & MIGRATE_PFN_WRITE) ? MIGRATE_PFN_WRITE : 0;
>  		unsigned long nr = 1;
> +		bool fail_alloc = false;
>  
>  		if (!(*src & MIGRATE_PFN_MIGRATE))
>  			goto next;
> @@ -874,9 +890,20 @@ static void dmirror_migrate_alloc_and_copy(struct migrate_vma *args,
>  
>  		if (dmirror->flags & HMM_DMIRROR_FLAG_FAIL_ALLOC) {
>  			dmirror->flags &= ~HMM_DMIRROR_FLAG_FAIL_ALLOC;
> +			fail_alloc = true;
>  			dpage = NULL;
> -		} else
> -			dpage = dmirror_devmem_alloc_page(dmirror, is_large);
> +		} else {
> +			bool empty = false;
> +
> +			dpage = dmirror_devmem_alloc_page(dmirror, is_large,
> +							  &empty);
> +			if (empty) {
> +				/* Retried after a new chunk is allocated */
> +				*need_chunk |= is_large ? DMIRROR_NEED_FOLIOS :
> +							  DMIRROR_NEED_PAGES;
> +				goto next;
> +			}
> +		}
>  
>  		if (!dpage) {
>  			struct folio *folio;
> @@ -894,8 +921,22 @@ static void dmirror_migrate_alloc_and_copy(struct migrate_vma *args,
>  				nr = folio_nr_pages(folio);
>  			}
>  
> +			/* Split into base pages only if all of them are free */
> +			if (!dmirror_has_free_pages(dmirror->mdevice, nr)) {
> +				*need_chunk |= DMIRROR_NEED_PAGES;
> +				if (fail_alloc)
> +					dmirror->flags |= HMM_DMIRROR_FLAG_FAIL_ALLOC;
> +				goto next;
> +			}
> +
>  			for (i = 0; i < nr && addr < args->end; i++) {
> -				dpage = dmirror_devmem_alloc_page(dmirror, false);
> +				bool empty = false;
> +
> +				dpage = dmirror_devmem_alloc_page(dmirror, false,
> +								  &empty);
> +				/* Only if another thread raced for the pages */
> +				if (!dpage)
> +					break;
>  				rpage = BACKING_PAGE(dpage);
>  				rpage->zone_device_data = dmirror;
>  
> @@ -1307,6 +1348,7 @@ static int dmirror_migrate_to_device(struct dmirror *dmirror,
>  	int ret;
>  	unsigned long *src_pfns = NULL;
>  	unsigned long *dst_pfns = NULL;
> +	unsigned int need_chunk;
>  
>  	start = cmd->addr;
>  	end = start + size;
> @@ -1347,10 +1389,24 @@ static int dmirror_migrate_to_device(struct dmirror *dmirror,
>  			goto out;
>  
>  		pr_debug("Migrating from sys mem to device mem\n");
> -		dmirror_migrate_alloc_and_copy(&args, dmirror);
> +		need_chunk = 0;
> +		dmirror_migrate_alloc_and_copy(&args, dmirror, &need_chunk);
>  		migrate_vma_pages(&args);
>  		dmirror_migrate_finalize_and_map(&args, dmirror);
>  		migrate_vma_finalize(&args);
> +
> +		/*
> +		 * Out of free device pages: allocate a chunk without holding
> +		 * mmap_lock and retry the rest of this range.
> +		 */
> +		if (need_chunk) {
> +			mmap_read_unlock(mm);
> +			if (dmirror_allocate_chunks(dmirror->mdevice, need_chunk))
> +				need_chunk = 0;
> +			mmap_read_lock(mm);
> +			if (need_chunk)
> +				next = addr;
> +		}
>  	}
>  	mmap_read_unlock(mm);
>  	mmput(mm);
> @@ -1891,7 +1947,7 @@ static int dmirror_device_init(struct dmirror_device *mdevice, int id)
>  		goto put_device;
>  
>  	/* Build a list of free ZONE_DEVICE struct pages */
> -	ret = dmirror_allocate_chunk(mdevice, NULL, false);
> +	ret = dmirror_allocate_chunk(mdevice, false);
>  	if (ret)
>  		goto put_device;
>  
> -- 
> 2.43.0
> 
> 
> 
