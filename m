Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796680241;
	b=jrxctvVDLrr9WO8syFmXGOehV3zp70IQFyRs2ykZAqKN3M0pja/iZmBoq36vyliF0UVo
	 f3p/DaBVUVciPjUZ02ilAhrdxkpw7AOBQa5i9nSheWAo/9lNG87A+l0FibaBvcl0CcPI0
	 /yEAKmWMIkOG4S+ZpHIgytZhZi+EZZrwOp/ACDzebDtmPxjCzPLpipQvqJ6VljzUHcS3u
	 PPi2mcYi12shQjHBamFI5J7pspYmb/nHyueGP0fmfY+aSN+kS3tPq7QS8YVbqSFt5q0CG
	 mBtX+W1ZWdQ6wJPwYILWnYz6F5refQPuv/qPXfCIPrJmA9S70RnP+ZMLImHRwDMlfng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680241;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:X-Mailer:Message-ID:In-Reply-To:References:Content-Type:
	 X-MS-Reactions:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=yqfYXysOfCEXBS8aWWQJFiW2/lwhAm5vyK15tobuVhM=;
	b=TKA1Nakdn/KbIZh1qBw9DOPnYq7yIjLY1q73uarEoqEacmHPzz1YD5XtVH6JHCrxGqTP
	 7sWJgwLo6iiqc/spmTmmuSatzEB7DEO4AhtXPu+IVbwubS/k8zsz5ZKQBY28HVjDmrgFM
	 GmfIRs7MFjpR6ZdG6UmIJI9WcD9yQkaXwQ1cSolRSSD/6gTHaTYsZ/CszcmRtoTgGXie1
	 bpyM0G1XhE5A0YekRoPPZTV8YQofXBMBW1WCT4ZKZKo2ZX+LTt3GN9naPJCA3l0e4g6tD
	 IJXBVkZTCtqVI+zt9+bMkvw4nAY4eSXVJEzxlegW01O+FAy/7E4PG13rkhSbs74nrUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qqmv+vY7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.66
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013066.outbound.protection.outlook.com [40.107.201.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B81E0606A31C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:50:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B81E0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qqmv+vY7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zQuaNsvP5EuJBkmvDO7qlTncCyC6meKbm4l+dOIDb8G/bnGtCelzkq7wvD78EY+uiY4pUUFhVm8CmpZjFM7BcYNPqijVkGfNybUCDTLbX/YY+KsppJPD3U1/Kxwug8cspIhmol21mrdP8MDF2ER8p62mjdO+E3ggZ/z6/qoaz7DKXf3e4XMosiUR6YuU/HlK1Pp974zN1zh0mgeYFuiNOcZlWLqUlwf5Zci1lqoWz2FpFFtDWh9WcgeYhVIOg4rxBppL2cGsf0vI0vb+1t+IzOX93lWGVZgvT1ZE4+dVKDlXfztJZUw+RfFhCcu5/zJsoIAZOmXf9YCS8BLCauh8qA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yqfYXysOfCEXBS8aWWQJFiW2/lwhAm5vyK15tobuVhM=;
 b=NsuACZtxfSTTe+KKlgLvDiiSewA7+xfeclV7lr1AyZpbWdDY3DJsKO9e6UMBAWHrcfuKIuxZuZcxs4xMXIvGepa/wFkkbcvNQa7ewor6j/jzB+uwoE6MPtSo/+3oOyrmhOpF5+pZ+loHeW86JJi7rOMnssCqFpqkmC8cACLiHwrKagTL4N8giDcbkgVIsueblIopQF7TqUaLdO0EKmJb0FMkeXUX9Atn8xdpNBh3g1ZP9efjYfDv0FkeleYMm1aHzpoCnwBn/z4zW7zIolXlCTd10U8kqUZDECm+pA3hpTDEsp7yxxHitpbOuXXb/IT3NdSWZD00bnT7Jo4Qw3qqag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yqfYXysOfCEXBS8aWWQJFiW2/lwhAm5vyK15tobuVhM=;
 b=qqmv+vY7pxet4U82OjR1PWeHzXjhs0ekV7d1saxMU6Of67iswTtHv7C0Kw6+WTYoNNkezjh4vrz+F87eFKLAGUPdLMnllebfGwb6Ft8I2AIDiHvsOCtFk5ENCKU9dUBZ+V6EBvFOZH2kAifjX5orgiKfGe4Qx3Oi1/WA8XJKLSMuodh9cbfQrDNiy898F/u74H+4bdtU4ZDA5wsD/ke/P7Efm3sZu5OSydb9YuB2wr0Lc6JUta3vASl2M2Iyrvh3bEO/y2v0ohLAP1yNlXWJC+pxfbDUVDGzzffpVE1hJhv55B9Q9IVsvSlpDNN8Xb5e/C95op5yUyZnk2raPhsp2A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SA1PR12MB5657.namprd12.prod.outlook.com (2603:10b6:806:234::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 21:50:31 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 21:50:31 +0000
From: Zi Yan <ziy@nvidia.com>
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Dev Jain <dev.jain@arm.com>, Rik van Riel <riel@surriel.com>,
 Qi Wu <shijing.wuqi@linux.alibaba.com>, Harry Yoo <harry@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Mel Gorman <mgorman@techsingularity.net>,
 David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH 3/4] mm: page_alloc: move change_pageblock_range() up
Date: Mon, 07 Dec 2026 16:50:29 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <538D4F6C-F31E-4D2E-B85C-091C6E0E4F22@nvidia.com>
In-Reply-To: <20261207182441.2810512-4-kas@kernel.org>
References: <20261207182441.2810512-1-kas@kernel.org>
 <20261207182441.2810512-4-kas@kernel.org>
Content-Type: text/plain
X-MS-Reactions: disallow
X-ClientProxiedBy: MN2PR15CA0085.namprd15.prod.outlook.com
 (2603:10b6:208:1b4::38) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SA1PR12MB5657:EE_
X-MS-Office365-Filtering-Correlation-Id: 73b2e807-ce5d-4664-f2bf-08df54ac1d50
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|18002099003|22082099003|10067099003|56012099006|261021123027099003|261102123227099003|261021121427099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	qdlpohtYCU/6pLfhAxwjv8cE/Z7tn/gci8qxewSgpw2zL7Qp8HCFZiADb6/+AGbjGfBDUAI/jvp6o49AK5XZHwhiCsNMB7BJQIaNmy8c1M9nqQfzU5wKZXY2qICLqaVsX/+mDQeruRt1vTVUvS8ettm5cNHFWkuwKvkiVRo+vhSCFsebQv3HcuJyTZQUarTKzoA5rD9T3M1JwXPgGpwz3Ib3j1gkFeSk+eJjpYEELaIo6ACsmR1bIKU7HlxGQbKw9kZVHZ6HACWnDl9gpE6nzp9vyv48uvZoL1UZa8jRsIh8QtKGx+auPldOgNGSLAEMAwaiHn5NnTOoHBWDHBXU0sTalNzkQQ3UWtPCNNfhpeVCzliLAa1OGeqaoYrAQRA4MGOW5tOK35xeHs2o7N0OpShAxnA4fvlEaQTe9o9JH8r8FdHLuH3NjGY/VyfNISrfFqmaqFjjtIavGujAq0jvx1RDGPw8wC5TpHenQBftdVxXYYzq/JSzwQ6QUNFhhrbmk3HMyOMZd6q5B3GdzqrGDCXc4aPrY83+JgZ3zykOKD9hzCbqz0HQNqyFRiUOEBXRdYJ+PsMb/9UEs2O1n4CmQ0LIJI/ZE83mBlCVkpZZA6H1mHvUJ6pdTXSymvTI6Z2vQI521UfNnWplWwnglb2wQ4FSxKkaaIwAvWqoeJH1zkk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(18002099003)(22082099003)(10067099003)(56012099006)(261021123027099003)(261102123227099003)(261021121427099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?1Ekp0NKX8mwrXVhCOQT7E458S6EqYbHp895SAGrtUUG9CDpYGUweSBRXMU3V?=
 =?us-ascii?Q?6XEHNHH/EiuzYV9UaSRMcupQoKQBAsCo0CsJjObY0gB5OMw9l3jtyN2AMJD/?=
 =?us-ascii?Q?7Ll6HigyMGo5aMIq/UhJ8/lGpXFZ/8E2J5/qwKlRrl89NQHTl6ksfVTN8vUF?=
 =?us-ascii?Q?DlaI4pjNyylzJYlUt7oWniIYLpgfE2Uc24IH1ckWoQRrtI8BjMtJ7Mc9e/VM?=
 =?us-ascii?Q?gFLBKFDzTTNtGp+QZoGp/LGqm1I+WbNhpfpEzqbsM6p7p/bJtIcbDIJk8aTn?=
 =?us-ascii?Q?lzb8mnPpW5bdSpjVv+ZcX5LS8hqSaVtNYeM1DfiyiN1sozrkyJlWhsk85qwu?=
 =?us-ascii?Q?Wawt1uMZ5jzSzGoz/G95WALeG1ZDOJ22k/to7yLW/q+XbLM/2dwlFrlh06Yt?=
 =?us-ascii?Q?fmPaEdLOrMUQMuZj+xSm/mXLzCfPa1z1wy7763FvngFfNXRMozWVLsdMXxv4?=
 =?us-ascii?Q?EPwBIl5uIK6r+Q2Ew8Beoz2Wl+Db77q7B1DZMKxWJHNAzzsjPJ5CJKey/JGX?=
 =?us-ascii?Q?gdD+tVmvtbsCcdSmrasIzMZ1i31+2aisWQ9ANJAJSQ/gUhUCtM9pd4/CFOLa?=
 =?us-ascii?Q?tSLpny44ma2BOag2XaaiJUI/cIHHg8X0wFCMc6/e4Fyb9Uy6mtqJEJQoz6cd?=
 =?us-ascii?Q?3i9AbUfpz8vi6TTpzk4qyFnJRyTjgkxU+wxDq/2Rnkj8EvUxujeQBRe0b6VB?=
 =?us-ascii?Q?yD1UsmTZGxo+vDeFbmaPMMjuuHgQtiEokQztXUfPsP7Xrqs9aahjn4VdQaqn?=
 =?us-ascii?Q?uwqI1kxNh4IULSUAHOmXXs0cIam61wBXKmZ9LjLZHAgFI6EXARPQ3mV5vu2V?=
 =?us-ascii?Q?RspsF+cltFjSdj/7f4xVbqdDS6y3LW9dc1YQroINJ9iEHXzxRD7BaotombIy?=
 =?us-ascii?Q?FChOeakgL7uP3QInjK9BtWGtPF/Yg005o2kjpoAWoiTpN8Btn4fgoT4vAvuC?=
 =?us-ascii?Q?1GHQqc8O1Bcqayo6xzIZW9JhTpyX/IQHL2cmxzsXMhZXShDqHOu9tJuBGDjP?=
 =?us-ascii?Q?iGR8UrCocC9PnX/WvSnTf/z7Yy5+4Ng/0V0tD1SNsj59jx1JO+WSskhlydjc?=
 =?us-ascii?Q?ZtENa+qst4aY4naic2UlnVZE2e6fYOwTkkpGBNrEV4AwixkAVStQ2wOdNtQq?=
 =?us-ascii?Q?AoQdKDwc5v0HG93lh+5pcLIT0OVKGA/lkmlvVNrKRVghSCHjgo3iePbJmEx1?=
 =?us-ascii?Q?Rw4EAeGYziJdunSnishsq/kvZKYFdRp2a9lUH/EqpvpPsnAE8DDfgrKHbyIB?=
 =?us-ascii?Q?SXUywtEL2wSzR+x7sM+qpJm3r840sJvsQxLZ5Lwg5YR+Ew53e2Ipav2OwKVU?=
 =?us-ascii?Q?0fARR/lq5gNg3dtPbTeNInU03VW01fwfMuFnP23556aMabspNHBMHtjYSLaM?=
 =?us-ascii?Q?OoHhmHCAP81ZffWgSsg/TOcJPwdyfhzMATF9goPtGPnLi5Pw0tGi3Dpwh2c+?=
 =?us-ascii?Q?ZbMeVqpOtfQMoPu2qshPnufpRmsku7T+CPObvOT9JnCjrZ4QRGlrODnBwEa3?=
 =?us-ascii?Q?YVIufVTWC0SJDPurJy072f8jU2V1Y6iwUf2KQUMxfB8mW4YV/z5vNkdyy3i0?=
 =?us-ascii?Q?LTpRCj9GDFRzXKSREZ3lnhOR4WCzeu7HhW0dC2iRRPXgLmOYDt28eR1c+P/c?=
 =?us-ascii?Q?W0SrOFgvd52OjzU84B2raO2OaMvfkx16OIuvsDrW6/e9vJoHkEcplUHSmqGc?=
 =?us-ascii?Q?nXe1/ssRzrbUy4fTP6euzbe61mYlOr///uRbNdb1/ALYX+iZMpdln4+/5gmm?=
 =?us-ascii?Q?rUpvO5pEbg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 73b2e807-ce5d-4664-f2bf-08df54ac1d50
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 21:50:31.4089
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xlVm+9ud1G5HKzNRpbQtRyPh0SeCZ/ofgM6/ib4U0lQbjxCzzDxcGJZDiD/ACTcH
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB5657

On 7 Dec 2026, at 13:24, Kiryl Shutsemau (Meta) wrote:

> Move change_pageblock_range() next to set_pageblock_migratetype(), above
> compaction_capture().  No functional change.
>
> Preparation for converting a whole block taken by compaction_capture().
>
> Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
> ---
>  mm/page_alloc.c | 22 +++++++++++-----------
>  1 file changed, 11 insertions(+), 11 deletions(-)
>

Reviewed-by: Zi Yan <ziy@nvidia.com>

Best Regards,
Yan, Zi
