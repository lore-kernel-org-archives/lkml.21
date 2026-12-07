Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796674225;
	b=a7rY9Lu24k8ebUdqCyVqJxHdoXh0KnKdHZx3S7Ep1tl5+s/Uq/bfMA+SKprpT+vkPk66
	 b/8X8mTj5gbRhWC817znKea1rUD+UlXw/LSrbYwG3w1OIGijoOmNptpfhCpuI9iSoB1LV
	 YInXpXmpEYq6q8ZTaLQOykLQwnwl1gTBxK+K5Bzm8V21uglgE33Tc1Q3KuKWWcnj4ZA8j
	 dTPEa0f1CG3zqst9y5pTSWd3iQlS0jF0THuG9rxqClL0qwqoWfKz4xwEVC4W6q7ormXZW
	 cHqa37ACso4N/zeVZc6sQWSKFE+X8LY6eBMWnkuoRllSb9cp3se46OvvyljSP4Sj/dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674225;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:X-Mailer:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-MS-Reactions:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=oPBX14hYJjZNgHjhuK6O7CvWFFXxWumptr3aw4mO7Xw=;
	b=0T9Bl42+YpA4fhCOBupheXZRbKYiMU+4+x/eS0T4O4vgkRNeFZsHAxWg4vot395b4A9K
	 PTumXdcJEFGgBUoHoqLL+67Z7yYKf8csduS/23H8gp5Unf0Aa8BKhax5LTJYMbiv7+npB
	 /NktxrKW/hsJCk4y8wHIO/sU4XM0oTwUXVaLofD4uECPGM561d0wvHb2FQ6+KX5mRieDT
	 SGmoqOF+PQVLl1BLABqOaLbS/VVD7g/f/i2r16hQO5WxxnwydYvzGdv8jl1Do9mGiwZz2
	 XhJyczWGuT6ktO9w6TSadYxhFE81jkjfwsaPX7imAAc+JgE6wF+2dHTZuFZnZ8W/ISg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PMdMwzj+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.36
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010036.outbound.protection.outlook.com [52.101.85.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF2C0606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:10:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF2C0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PMdMwzj+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vR+xymfjTReHazHmIjCv28idyV8/30X2KAh5V/G3F1H7Ou013JdlqHPrHVaT4dZxkEZQUtzcMsfMORRGxhCkrSIuBZoiIqWeD/a/8Lrmodhb0Cu8ZkKE9hOiN+TgflnefemhgkChdBgMAqExqc+gxF/QhXVXoia/pJEJSqGYS7HrlN8bAfKzptMu9QxDJtHqSkWBLy8P28U+5gXUzbS1Liqjd4ChwVRXqDmjiEkbgxMqCIJk+sOcN3kp3F90A2uGfm6ZUNk+mjxp/rxewYJxPq2lPcC+mofMpT+XSkWbPwp82G5s7q6j+OImahTmLmJ8jUcfe0xxRF0pTxbwVuf8Hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oPBX14hYJjZNgHjhuK6O7CvWFFXxWumptr3aw4mO7Xw=;
 b=oqWNbBHR6MUcxvizEMLoU3Uwaw16nJp19I7JKN+GwqHUYrBDM5SRCGvFp5/Q9nMNwZaOa36tq9FaJg+JN+DIZCqiyp+2g0ubQyQHVwlrbLGfbib6ZP3tz9yofa5lAgFCk1DeUQMUFtOrABJ+PNjTJQXbzLi6dtPSA7k7bpfawpe512NzyypWObk8FypaViT9K/8CsJXNMWKi5lQNc2/6P7I9uI8nkn77Bnoj6t5wORvXq2bVjqpvJNOPoFpZ47ld4w+JVHVwrvnyQL48TbzfnN4P0wUaN+rKLmoXWVOqgviQzfeNPmzs8EEVT1gQ1bTkqHJJ52ciqrc0GrvuQxJexw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oPBX14hYJjZNgHjhuK6O7CvWFFXxWumptr3aw4mO7Xw=;
 b=PMdMwzj+0EGvww0qR1Vipntlv00N53iTXerBUk5Douq+1lr8mbNLvVMNY57xlo5VLf5lWY6MKGSW+pOh7IkmOfsd6Iinl2mxcuCM0WCDs1deUs2vNQvWHT1bkTovXb94P+TK2OMESz1AI2v/09TEYgZqaoydLCkLvRwaJzD6usFObfmsOnfj0h4rDSNKgdM8PZfhEAe/CTofjCy7Hm13SrLAsZn5zfElW4L+pD2Ym4tMNypj6gcTiyI+5lGHkBrJj0cvd1krfl6Lhv11LYlHKDUY6cdK7LinLYOvqnoBj+ioGMZldFaKQ2taCVzYNjIR6o5BHC956tmQi4OZ7ph6kA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by DS5PR12MB106944.namprd12.prod.outlook.com (2603:10b6:8:47c::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 20:10:15 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 20:10:15 +0000
From: Zi Yan <ziy@nvidia.com>
To: "Liam R. Howlett" <liam@infradead.org>
Cc: David Hildenbrand <david@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Kiryl Shutsemau <kas@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>,
 Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>,
 Kyle Zeng <kylebot@openai.com>, Andrew Morton <akpm@linux-foundation.org>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH v2 8/9] mm/rmap: re-enable discarding lazyfree THPs at PMD
 level
Date: Mon, 07 Dec 2026 15:10:13 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <BDDECC2C-B5E2-468E-93DC-C5C5040BB1B1@nvidia.com>
In-Reply-To: <6wujuk2xzxfjguvf2bzgro5ueq5an2ygxnzptymwwb5mdnjt54@xq5xdocvqmqd>
References: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
 <20261203-anon_vma_uaf_fix-v2-8-3d4c746e8839@nvidia.com>
 <6wujuk2xzxfjguvf2bzgro5ueq5an2ygxnzptymwwb5mdnjt54@xq5xdocvqmqd>
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: BN0PR04CA0077.namprd04.prod.outlook.com
 (2603:10b6:408:ea::22) To IA0PR12MB8374.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DS5PR12MB106944:EE_
X-MS-Office365-Filtering-Correlation-Id: 6f38ba5d-be05-4996-2e53-08df549e1b9a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|23010399003|366016|376014|1800799024|4143699003|11063799006|261009223027099003|18002099003|22082099003|56012099006|261026121527099003|261026140227099003|261022075727099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	xCPy34e4xmAISjmahd0366heCYTWFDa/5oHHw4r8kApbQJxLOle/LF/wlT2KwgIOGDUDgzVUIU/wzuoaymK/k31KfTSY8c8u8lL00gXU4Pr+xf2LL0M1xA2ECv3z5vWoWUUtSQqqan/rFkTt4M3Z+EPJPqUl2Q/De+WVkRPvIh6yr5YmNEDmWOZPMAsLGEWvPa78GIrORtnDtp2zoa+eX1yUEwqLsRQAaDXNUQsoxfBuzIjGhqSJdkOa2RxaEAVSg9R5qYsuEBEZmRx+I9Sj0p0vfrHik80zzKN1jUT18F9FbmvX6SrQytXaBA+YbMYhlG0TyMCI/dax/FdNNlNHhqO5zukIsmOSzMxuXMg7LcjDT9WZmLS32IZIia4DcORit6arhvgzcZmot0xuF7L5T61GSlxcyuEI2yjnxoPwrTTJwDAF8OmXvvySGhuM7nl2W5P3n/s+MW7+PbaanFedGoVUdingBB0Ri54pOL0vgtc9o/W60kaJGOyDFfFvqjjMBm2PyzwKarVV0p6myevM8xE53AT9Osi/473GQJTZ5rM8mlXYDHjhXvZ+LkGsd6fyfwPzSDDW+lVOtvVhZ08tGDmpkJoMLC6ziToapLvGmfDn/4dgnjkQwHkclfVAt8iBkH9k0gGCWSOHLQpttuLLFyiPajKaTyxE1oO04Gt6pgw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(366016)(376014)(1800799024)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261026121527099003)(261026140227099003)(261022075727099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?VuYWIGRDzBkFjuVLt5xsVg2yE8GfkOeF7alv5qAIhp5+TBjpnFT88R12oBJb?=
 =?us-ascii?Q?MFR482rwEDEH1kr94zHeNpJGLx/pmPyhGVJSkfYXBDKorgb30hBSXv0T9r68?=
 =?us-ascii?Q?QM1LHWwX2zcNea9lYSXDHfzwMvVfoCGD+HmLMgOPu/f7RdHyaHgyS36a/4Ys?=
 =?us-ascii?Q?oGL4124V1yBsbAAdvNB7eHldUMLJ8b0n/oOlAgyARK65kQQtySboe1TIZo8O?=
 =?us-ascii?Q?VC4kZmwf3vU6SPdtE7+k1CLmQbb0FNvM/WxNkNzKkLvTy1CNw3NTK69WdYTy?=
 =?us-ascii?Q?lpoTEpByYFbz9sz+45PjdV2P/UpuHWvPGwteFJH1wpf8R0iiUa9AeyKRXZei?=
 =?us-ascii?Q?gLK9Lfj4Sq8WuKHUbPjVCQ8CTYF2bVe8xfGsJz5uA0JajT4n6ToVrmTYg9r4?=
 =?us-ascii?Q?bsSgRK8dum0zKJOGWIHYMcIP1ffs3G8gwmNjtMeXJeTjsRmrz3kaPemgmuzx?=
 =?us-ascii?Q?32QN3qFu7vdz7t0ItOYsQC6UaxqNjbAEhJF1sxBZXwpvpm9+1TSYmH5JBF9R?=
 =?us-ascii?Q?BuHOGTDaFUwGzOZ4+SUgLgIKwhsw8MiX+9JJ39Dt4sJO7r6zy9mdI0GXvNYl?=
 =?us-ascii?Q?QZ8p1VbyMUF33mmetm2cYH/VvtD1+dUzB+VkvsG8+MZ3saa0zehyWp1i1Vun?=
 =?us-ascii?Q?3jghLMtW7L+kz5X25aZ0I2g01kCfD3uWyIjZyZxI4JDZoOqrWEhf70+ZxWAD?=
 =?us-ascii?Q?d2eYng50uPDaAfKBLuF2W4yy/KgO+92C+qM4iUkfocrq/UhSPiZn0KwjoPoq?=
 =?us-ascii?Q?rfLJkT9giDwOxlcYVSBbZdZBP6OEgTfgFyOMICSXbEdtAc0558Ad8wZSUE4n?=
 =?us-ascii?Q?BiFUwX16OW18bj1PEA1Mt9i5+etrhDun6n/2RH1SlrtUcIM9jkGnJtZlbmHJ?=
 =?us-ascii?Q?kbIhMf4gjgqEqzExUk4tiSKiCj+NUHIws+KOg/k6YIv963rjlfQ+/JMfRkHM?=
 =?us-ascii?Q?1eKjJtNoSHGehMlrRAgFdkqsaHXh9p8rOTWr8SUXUo1lpwFIiLsZcBI8p3xq?=
 =?us-ascii?Q?Mz/kHJVE/BZuEqV1CNE10ViQ9Gnul3838ZVzpklq7eRO82LK6P70Iyj5S9sk?=
 =?us-ascii?Q?8C4lxgY992fIZB43bAf5GePhRUAVqH+UKBr4WJ4tyKF8o52oBrPR5F8bWJp1?=
 =?us-ascii?Q?i7SS6Kr18uozmrr7UEXpNaToM7YgFLecByH0ic3fM2ES9nGE6xMmOp8kwZUe?=
 =?us-ascii?Q?jozHFIHlLD/094PBvm1kNkOVqudiSdHOVBPuFaehcVSCb/giE7z6qVOomODX?=
 =?us-ascii?Q?/otM45tpApdPU48PBVpqPMaRtvnm8hB93pQKyJPg3Q58gcbwz0fXh47tgf/5?=
 =?us-ascii?Q?iy9V43aSxRz8rME+laHhA1TsMGWpOWUOvwtbz4lnUQQlZsoQvyJb9ahj53Vn?=
 =?us-ascii?Q?syJXS+HSZxF+pSWHI04OQxTYq02c4f+aHFzNtxG1xUHU/kRoJm7w6Z9gWAu2?=
 =?us-ascii?Q?NV5jXMGjm+XBHRmRBNsSS7lLFS9/GyUNn+S27bA6SYY+N/KT2VqMIVZPezbw?=
 =?us-ascii?Q?aRB6a5UnN/0ZQB4VIUQoUsC10/Vb5ieux5B1U+TNHcxSEk9ebTh2rs1hcJkV?=
 =?us-ascii?Q?1HADoDj/D2OTsOSfVoJn5GGRl5XndwoSNsk4cGGhvlWLXVovIWoQjrZl30lK?=
 =?us-ascii?Q?KifQdiIEgotHoH4OGBMsJ9PSffnd9uE7H9hwAFRBAigTVES7LcV3Yu5eglJh?=
 =?us-ascii?Q?7AqBXxeH3Y/Ydpzy/+N2j72lsMWRW7yw23ixnXr7WJGxohbi?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f38ba5d-be05-4996-2e53-08df549e1b9a
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 20:10:15.5687
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PcblTtnffHFTrjf15V0ax/dg7iOZ4z7D+73ubTSiV3GyGF9XaZ7fVEBCY423dIai
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PR12MB106944

On 3 Dec 2026, at 23:37, Liam R. Howlett wrote:

> On 26/12/03 11:17PM, Zi Yan wrote:
>> The patch "mm/rmap: don't discard lazyfree THPs at PMD level" disabled=

>
> Nit, the hash for the disabling patch would be useful here.

Will add it.

>
>> the PMD-level discard, because it cleared the PMD before checking whet=
her
>> the folio could be discarded, and munmap() or mremap() could skip that=

>> transiently none PMD.
>>
>> __discard_anon_folio_pmd_locked() now keeps the PMD invalidated, not
>> cleared, until the discard is committed, GUP-fast no longer follows an=

>> invalidated PMD on any architecture, powerpc page table check no longe=
r
>> counts an invalidated PMD as mapped, and sparc64 keeps thp_pte_count
>> balanced when an invalidated PMD is set again or cleared. Discard lazy=
free
>> THPs at PMD level again.
>>
>> Also call update_hiwater_rss() before unmap_huge_pmd_locked(), as the
>> PTE path does before lowering RSS. The PMD path has skipped it since t=
he
>> PMD-level discard was added in commit 735ecdfaf4e8 ("mm/vmscan: avoid
>> split lazyfree THP during shrink_folio_list()"), so a discard could lo=
wer
>> RSS without recording the high watermark first, and VmHWM could be
>> under-reported.
>>
>> Reported-by: Sashiko <sashiko-bot@kernel.org>
>> Closes: https://sashiko.dev/#/patchset/20261015-anon_vma_uaf_fix-v1-0-=
7b977303b42b%40nvidia.com?part=3D7
>> Signed-off-by: Zi Yan <ziy@nvidia.com>
>> To: Andrew Morton <akpm@linux-foundation.org>
>> To: David Hildenbrand <david@kernel.org>
>> To: Lorenzo Stoakes <ljs@kernel.org>
>> Cc: Rik van Riel <riel@surriel.com>
>> Cc: "Liam R. Howlett" <liam@infradead.org>
>> Cc: Vlastimil Babka <vbabka@kernel.org>
>> Cc: Harry Yoo <harry@kernel.org>
>> Cc: Jann Horn <jannh@google.com>
>> Cc: Lance Yang <lance.yang@linux.dev>
>> Cc: Kyle Zeng <kylebot@openai.com>
>> Cc: linux-mm@kvack.org
>> Cc: linux-kernel@vger.kernel.org
>
>
> Acked-by: Liam R. Howlett (Google) <liam@infradead.org>

Thanks.



Best Regards,
Yan, Zi
