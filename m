Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796664967;
	b=tx1z0MMRKwzlGg13/aoApX2sKHmol47xbR+LoLi4KrxPQo0gaDAu6P6f1xWXDU5yjy77
	 VpxNF22dQOVG/kSnAUo3L0t1QZjT8kKpcMVu7pYDPrU86U5oUW1fT5ZTQWGbSJDbhRkrr
	 xQ9Pnn4CnZ00t0Ga3bpQDL3CmnkyM2DJHo4Kmd8ZzgOhNQNhEwWCS2ZriBfr1XUqwB+m5
	 9lGhcht66yfoA1BzEf5Iwu5B6bVpCHtfZwX3dmAQIJvKYg/1ssrCUII5K4Fru4jl9G8my
	 4XJ7UMO9KsBPFKnoXUaffdB+zZnpOBc3/O1p/A40yqo1uVY9dEOgJ+/pwuKzxnrA6Uw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664967;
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
	bh=VQnEbPyOqARDlodeHqhv65F27Fz0A9p3qo7qU8/hAyQ=;
	b=a0sWKupefISN/zwIykl0GRWA6P7HYR7VZYutnmkGvMfoU/ldduin6eQRKeGHoL5Ub7QM
	 VJxJZo4uZ7NL+9PKmj7WzUaV97DVpjua71fPDq5Znamv6KL3a1iyL9bfNIk+jAxmdmyzL
	 E9noZlqu9Rwb2SzvshbdTnpFV15ld8p+p9PBOwIWM8Fbj96eUnhfXjvcUEpItVg65k513
	 ufaLJLWKp1+Qcq5uE8u8lUW5GpdFSn02/f+bC4OOtxEGyNP75/QCzhrgErjnAzbDpa47o
	 bPmotO8kp26j/3yIJdOrXa/i+IdHVHIVpTX/5dpXSfX8PiXoDbHTmjGR1DO6LylLrBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=UuKjfMpl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.49
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012049.outbound.protection.outlook.com [40.107.200.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A70606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:36:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5A70606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=UuKjfMpl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YXAaerlrqqmfWz7S7go2dyPmRC5vlMKwqcS0WCHta9PDwprHadI3rJZBdDELSFSqjma1nR34jfDJAa2wsp2rCtO/s6E5aooeinFsKu4AOzR7yunv/5fSUeaQrZJIWWHomguADSUJw1baRCVlFyR3rZu33yNegEeGazaoTXmbm0nWe1FxqCov5473HjGppagRjo6Nmj7OPxgrRY8Uz4DDw/NHNPiw8jVt22zk2sddR1jNk9TP5bsNQVRVDReEohfGX6XEJ92Ekxq0iPjWiWBO2eMSc/XmaPJoQBkrKOwIoNaBaLqZxmTMenP0NKuAP+WkfVwrn+QRRa+pB4/+DdJ5DA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VQnEbPyOqARDlodeHqhv65F27Fz0A9p3qo7qU8/hAyQ=;
 b=KRWbOpil3gzKNoYSSfCcJOjIYLTbOfNbJ7UqW1HB+9cwyx7u62JneEvMJ+tPcJeibMKmHhh5F/Wjt8g3ph2kAT6OSHls91Fv9IZonhDnHq7dAKf1gq8aox0GmzKsxzNck35ZE641CoDATrkyjopdBmMNmJJEwSv50LvF9Zb0H79gYT83Kig3vf7Q+pxMZ5S2LQ2GakPQeVmhXYQkYxRmA4nJlsvbKfvR0R1bVql16BrKwTkEAsf/eEwbhox19bAN+SsgiVq+cNDcmB45NzwSHs7bAt6hbxBzmvv89zgDeyb3Vx5W8h1ej6DSbArPflNv7NndftnAAHqQYvMFqgMPWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VQnEbPyOqARDlodeHqhv65F27Fz0A9p3qo7qU8/hAyQ=;
 b=UuKjfMplSRO6FFsPbyFH4H7YzLwCjOQ9pPhEn5OaLSe1i7iwMGiW8dHJYSuBmwd6VU2WUh6OrgMVqAR+1gTEIwHFyMIBRh1L7oXTf1CJQ/7XPx/BFhwpghOpWZdUaeYpS0X4xso9+JJDl1ipL0lqoVwHc8yJOYGjNS6qnpFsKkt2axjYVFXrTRy5JlZ1tjGo5Z890o/mp/vP+9kjYOi26HkoNyFr06VPp1Msf9CRz/zFYeRzOQn62tt0nUlC9m6/hlzil6q2IP+4bojwt4e8pWPqj7+KlnGCfLk5fqfhNDcS6Y5xgn1wZKpaGoawyjY54kJJWcvEwST+DJWSat/tuQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by IA1PR12MB8588.namprd12.prod.outlook.com (2603:10b6:208:44f::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 17:36:00 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 17:35:59 +0000
From: Zi Yan <ziy@nvidia.com>
To: Lance Yang <lance.yang@linux.dev>
Cc: david@kernel.org, baolin.wang@linux.alibaba.com, liam@infradead.org,
 nico.pache@linux.dev, ryan.roberts@arm.com, dev.jain@arm.com,
 baohua@kernel.org, usama.arif@linux.dev, kas@kernel.org, ljs@kernel.org,
 riel@surriel.com, vbabka@kernel.org, harry@kernel.org, jannh@google.com,
 kylebot@openai.com, akpm@linux-foundation.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, aarcange@redhat.com, surenb@google.com,
 peterx@redhat.com
Subject: Re: [PATCH v2 9/9] userfaultfd: avoid transient none PMDs during
 UFFDIO_MOVE
Date: Mon, 07 Dec 2026 12:35:57 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <3A3CDDA2-E777-4A06-B9FB-0E0ABCF352B1@nvidia.com>
In-Reply-To: <20261205054521.95611-1-lance.yang@linux.dev>
References: <20261203-anon_vma_uaf_fix-v2-9-3d4c746e8839@nvidia.com>
 <20261205054521.95611-1-lance.yang@linux.dev>
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: MN2PR11CA0024.namprd11.prod.outlook.com
 (2603:10b6:208:23b::29) To IA0PR12MB8374.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|IA1PR12MB8588:EE_
X-MS-Office365-Filtering-Correlation-Id: 202c88a2-2473-4825-7b35-08df54888e78
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|366016|11063799006|4143699003|261009223027099003|18002099003|22082099003|56012099006|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	j/+EVXyKif8zMA/BvPtTcrLvA1flr2RCfpcbOPttQ6L18KBv2yEJ+p5k6REwx/aBbNaW4aQ3sEBdocj0NS5UMVfa6IM0JxknbLiujicso9RbA5gV71gQq+Mw7rGTP9aOF5h3huIRfd7QRX9wHvThpPRGL3kFBRuqYTXVaFUsoeumxM3ww7xTngDBsmdA2TPa4f44De/MyNLm3gf9gFAv0SIZPjx5MOLKOG7m1I3y5vzReKYHJ2sxyowXsRV1vaM2fEh5K3Yb6eF3btUqauHEv5Lb4n2PBS0gj12dIuluEgKrTliXmclSy/yulU3RSTRFtDf7zQ5nTct120BQDCQ/jl7iVGY9EDaDX6imA0hbY3UBzgB1ddo9Ue4QdFYAc5at8D3xiDLwdhopsAzBbUnyiZTjGBe2cPfhmJUnbl455CLcd/xS5M228fH0n7h2KdoThR4gVOu7pDa3y9miqqRfsQAw+bmHrWRa2nqnhwKvbOYOf+oci8saIgk/7IbuUz6lanhoO3gjANmsfVIv7tVHEMfgaC4hPMuIG2nygjyeKmL7vjNKOkjBf+/CFQgvf3XUBpibZYn+BZ9qbb89ItfHugpydIxXnM3Vepk5qbd9IpEb/XU/Yt9toDljpCbC82VbycLy0jnwtpY5BxZHtkdFNXbi05OzVTLymadub0D1CfE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?zjuJGRgi6gU144bntXiUIa4a/EM9mdHT3LSqnlXyA72eTvITNl1JUpIxn0bP?=
 =?us-ascii?Q?R1CxIzI7E3vdK8SyMWxoEyF/hAB9w1eDWMTh5JNgvaJJ5A7CqWJkA23yLFc3?=
 =?us-ascii?Q?UQau+ATgCPShp8LJxgVt7V4OqDmJeiWD8GlF6558U/E7jruHXa4CEBuihqu9?=
 =?us-ascii?Q?gh8/laM9OL9saV5hV0miasDjsYSyJpNo4q+SPdbk2f4KPUv8yUgih4Jq2XKS?=
 =?us-ascii?Q?n/q2TDB+XJ+t7f8ZQ3MBT7GHBHCOFRZvaNlu0atyLGHRysCv+sJvSVGNQqco?=
 =?us-ascii?Q?oiOF0bPNBTkLEtS6+NhhGxCgJTDxPwcRfKvV5ZmytnqiDUINJyrVhWO5a8iV?=
 =?us-ascii?Q?o3yRhSAKWlhxJx43L3uKHre7Dd9PWBgQL8SQQEs7VPZv+/dQAkinWDy4DnHC?=
 =?us-ascii?Q?xGBJiqIuNKFJSKN92S/fn0P8fyzOWbY26PFgIGRpcBY02rDq5V83BOEpNYKz?=
 =?us-ascii?Q?n1zQzcys605Brr4shURp+VSNFFXI8vx546XUiXXPO5Kddqizeku1BJiviDTA?=
 =?us-ascii?Q?COBx6IUJbbXMgmooYfJ5ka5E5G9dLhMxsVQGjmyE7DEg/1iWTTUAsSPHuTF+?=
 =?us-ascii?Q?0g35sQA9wnBsDYs/Uak0FfGrl/q28y4OFhdVqPMvrKvka0V9acI4Z99+14Fd?=
 =?us-ascii?Q?BwAB/eMNTfvm0ogaOaFikPMMHVPjio1dwr697KW2ouCSeUSR93ADPZsqcI2s?=
 =?us-ascii?Q?rTz+ep9byI2zfYv+lk7sfIB5i23OqdYae/f2vNe3ikHvYVeGt2vwPtAARA7E?=
 =?us-ascii?Q?rmk3rHtNWbcA/yrceVW9RbLLhYF+k82fRRcPXIqWs1syKng8w8OvNrRZed64?=
 =?us-ascii?Q?znBB8oSSvxv7VimYfiFahLCVI97Kk3yJ55qLZkbQ+lYzixRZck9C6nKAKaUN?=
 =?us-ascii?Q?F55wWYtB6nToKAs+Go/FRcFVGETOUPjr/FPVc5OCacqS9GkdUxdhU8/8kb13?=
 =?us-ascii?Q?uzvSkSqMf3IKB0jUbRkN6ET05TXovXCm1a+6uPuWrkkpuoqTw1SKKzyITN43?=
 =?us-ascii?Q?ghJs/1SjvuQFLalXzoUy01BYnCs6AsWxb/mTs5AMJZGu9fyeXKDZnllHglXF?=
 =?us-ascii?Q?5/yzxYgwUf35QsBRL1edZAgQpzGpq+xxZ/OZdG83ghrjT0MNbmF100d05Prl?=
 =?us-ascii?Q?crK02y85fZs1lB4BuXfJz7MnQl63jWoMWHKVUxlL7hg3CJ7RyJl2A82+fjru?=
 =?us-ascii?Q?S8eCynZLh8JJGat5ozTUYjV0LvaiCWKnm8BpZuOJkh8LhoCN6Ca+NMQumrWM?=
 =?us-ascii?Q?vcd+saQJJz/eDra3w1iNy0Bikjso/DDO7SQz5EqnfrEVK5cqWtcS7kS9QKf2?=
 =?us-ascii?Q?r5vCgPmOZtVIyDcORsK0pxv3j6/URPcpM5/j0poW6n5nPwpFfBV2rocusnRl?=
 =?us-ascii?Q?K0jrUVt2BD7kgYwaDm74ZREnVJQNYsrRzRERz48Fw3L0qEcWLBuSQmU+cBjV?=
 =?us-ascii?Q?KbQvolR43ejEm47EMk3ldgy526f7qHB8dQBrfCwe4b0JhqCwbyOeH1GVnzNG?=
 =?us-ascii?Q?lQGD9xt9adEptpqqRDyd4gvh2aki1UtakBWh/64S3/2E7SOyyAtQYYqtXgq3?=
 =?us-ascii?Q?6YR9Y7lDeWfgkUHG5i1+8keLELbBUPYIcny3dNiLhbM0SBGJXsrcfbw6CvtB?=
 =?us-ascii?Q?S5kOwDA5A62zYTavAac154ei7r97Wqn8CKZ1Mp27mCZMfweC3CpBrUtS8dFi?=
 =?us-ascii?Q?imp3QCmSdjD15vi12F28TD00OLhIBXnY/zphqhOwbzZ0YOsd?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 202c88a2-2473-4825-7b35-08df54888e78
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 17:35:59.4248
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: h74Psuo4rySy2WVtQgxdF9B04D3CwkuWh5zckiV3TN57bzHhN1pKCIzcTsmGqiII
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8588

On 5 Dec 2026, at 0:45, Lance Yang wrote:

> On Thu, Dec 03, 2026 at 11:17:57PM -0500, Zi Yan wrote:
> [...]
>> --- a/mm/huge_memory.c
>> +++ b/mm/huge_memory.c
>> @@ -2993,7 +2993,17 @@ int move_pages_huge_pmd(struct mm_struct *mm, p=
md_t *dst_pmd, pmd_t *src_pmd, pm
>> 			goto unlock_ptls;
>> 		}
>>
>> -		src_pmdval =3D pmdp_huge_clear_flush(src_vma, src_addr, src_pmd);
>> +		/*
>> +		 * Invalidate the PMD so that a concurrent zap does not skip it
>> +		 * in case a restore is needed afterwards.
>> +		 */
>> +		src_pmdval =3D pmdp_invalidate(src_vma, src_addr, src_pmd);
>> +		/*
>> +		 * Syncing against concurrent GUP-fast:
>> +		 * - invalidate PMD; barrier; read pincount
>> +		 * - inc pincount; barrier; read PMD
>> +		 */
>> +		smp_mb();
>
> Wait ... we didn't even have the smp_mb() against GUP-fast here before =
=2E..
> good catch fixing that too!
>
> Just thinking aloud, since we now have the same pmdp_invalidate() +
> smp_mb() dance here and elsewhere (and it's pretty easy to forget the
> barrier), wonder if it's worth wrapping that in a small helper like
> pmdp_invalidate_sync_gup() (not a blocker though) :D

I was thinking about the same during the development. Will add one
in the next version.

>
>> 		/* Folio got pinned from under us. Put it back and fail the move. */=

>> 		if (folio_maybe_dma_pinned(src_folio)) {
>> 			set_pmd_at(mm, src_addr, src_pmd, src_pmdval);
>> @@ -3004,6 +3014,7 @@ int move_pages_huge_pmd(struct mm_struct *mm, pm=
d_t *dst_pmd, pmd_t *src_pmd, pm
>> 		folio_move_anon_rmap(src_folio, dst_vma);
>> 		src_folio->index =3D linear_anon_page_index(dst_vma, dst_addr);
>>
>> +		pmdp_huge_get_and_clear(mm, src_addr, src_pmd);
>
> LGTM!
>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>

Thanks.

Best Regards,
Yan, Zi
