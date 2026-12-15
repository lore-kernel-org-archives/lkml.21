Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797361108;
	b=fDN4sWYnShVyXC7yYRKSnkxVMwEWPnOXcQlIIB0v8R6OTaO00N+LJQDP5vmtPCR0LSBi
	 Anqq3kEPDrxPvLCgBQB3f4GGR29QjkOExyaZJOPfCSipMYB1P1zx116XZcsxstk+wdbDC
	 BY0MRksdel4AAIBeAXxCHLIXB82w8W8cBlY2bg3huGrKphYpNHthIyPHKoUo2hCJZ3Tw4
	 e5/AwPaMQtiUcrGYLENh4vFYp/0gyQ6LQ7Qar07R2Bs5znzGdZWFP5MXG0ftlnamZtr1+
	 4h2YLFVgbiX6Btwfs5bidfERzffTbW/EUVqCRxcitqpfBQIygwn+WcIQbUP6S3gcCrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361108;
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
	bh=kwGaR8jIBwONoT7kH5pDecPfYFZ5mKGbvgUEn3GfCDQ=;
	b=PMJc61IbkZ8HMtdP26Y9UZqPec8a1UroeW9Dl+tnh36XUVtEMXgQS5VvIoZlxx1HrtT0
	 143ArPPPSEP87OJjEApHTeGy3jyMPZ5XGOrLpg7LZU/YWJvgLxlMevDLK5U1fr3KavoFF
	 HrXDTF4wdrQZYlbOtliZrQ1zlsH6DaalmlSEjc/T2Kzf7BKgyga09OleQ4bAmHIiuDPkS
	 TC82lMxVgKwyHeldcg8U17+Zp8T8L9B9pLfLpF76IBifBUjZ4OeSHSTwQSdfM2AXuJdJH
	 OBQwUZ1sN4jXq29JucgMGpXdGwAuOdZVryI/QlJt3lX7FYHzL5+q9RtBml1DtuWBtDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ge4pCyIu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.56
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010056.outbound.protection.outlook.com [52.101.85.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9493A606A32E
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9493A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ge4pCyIu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S8qwe8GQHSHKJ9RAhklGcSna63fAzjhroiwrietxUGj5pH+5J0EoPEhc/V/mEw5GUDaMmNyxbIY6lWF1iO3MA1ZmITLfFNkLO+90kNnj5T0X+FyLrcl460AGz5VsdhLC6aW2uRnF3/6gx8rFPJ4wyYdmm9meei0VpBRy3VpKQyBoVTa/DxfN64Lb3qGSSKoiTEgUlmC+cpJEW7iVH+GaQAuDrvAgtxzqU0XkHv/FsVwNNEIZsrOEQsTugxlAX5BmoUXU94lCS9tW1GkTkkdBOpJLHBhlUf0fcyLZOz3CWAtgvAFY+wt6xNM9KFPqzci/MQIOPVVROkB63RrgzOMhRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kwGaR8jIBwONoT7kH5pDecPfYFZ5mKGbvgUEn3GfCDQ=;
 b=lI7qagJrKnos7UqRsOfO4HZmpCD+7yd5z+q2nTNPJNrcHYjVnIeCtr6Xx5hbRnkklNiIVrH5Ni/l4CTG9GWPk6nnNvI5FUZFfVzuQn9OJKTF+9lto0vm+WqoQYIExvDN0+xWemqwv3nl2vrDWgX7eTaCW/K7HGAGkkv2MdJvsq++UaEy+/pYEnYdF7awl06m0kGszTPPpzWAux/PMD3GOBM96u5dYVy4oHkRn6roO7BPV8+f4yJNPOO5PHgT+e4Nvf3sY192baEjRPeGFx9D8cdRyuOrfERvedUSRPswx2b7MQlB6SX2UxmlIipKklSJ+jQC0wqHgY44a+NVoCkahA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kwGaR8jIBwONoT7kH5pDecPfYFZ5mKGbvgUEn3GfCDQ=;
 b=ge4pCyIujxwGcDpn7vHqEw+HUM6uLtAcjoN07jzRDqGV7PruqirZg04UykSzmzpMR75xD8ORl7mTH1gNiasZcFJjcUpFctzjoi6RgXbdZzt+xpuIYkGsRQeOc67UrbG4DC85L3sLC6SrxXEnb1HmnZO7eYWXdIMTq0SQYsx5QWLRu7AjEvMnN21/qxaDiR+XLwaeLgfEz2kDsiM5gzhzhf1g2RMPppab4hnrZB4fknZKaU3xvujCR945HBzwBIqlO4DgrrHwNhgagdCuN7g0Jouv3l7EP0Ed4y5u0qcG8an5RvGDaE7wNn+Vwm2KoJ528E7lee4JszNGohIE+ZXmLA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SN7PR12MB7180.namprd12.prod.outlook.com (2603:10b6:806:2a8::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 18:58:20 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 18:58:19 +0000
From: Zi Yan <ziy@nvidia.com>
To: Chris Mason <mason@kernel.org>
Cc: David Hildenbrand <david@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
 Kairui Song <kasong@tencent.com>, Yeoreum Yun <yeoreum.yun@arm.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>,
 Alistair Popple <apopple@nvidia.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/migrate: unqueue a freed THP before dropping it
Date: Tue, 15 Dec 2026 13:58:17 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <C1EEB0AA-4A31-45E2-87AE-8819DD5C0A3B@nvidia.com>
In-Reply-To: <20261215141331.35341-1-mason@kernel.org>
References: <20261215141331.35341-1-mason@kernel.org>
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: BL1PR13CA0364.namprd13.prod.outlook.com
 (2603:10b6:208:2c0::9) To IA0PR12MB8374.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SN7PR12MB7180:EE_
X-MS-Office365-Filtering-Correlation-Id: b32d55d9-d58c-4464-020f-08df5add6274
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|23010399003|7416014|366016|11063799006|5023799004|56012099006|22082099003|18002099003|10067099003|261021121427099003|261028144727099003|261021123027099003|261009223027099003|261026140227099003|261009221227099003|261102123227099003|261026121527099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	HHm1oRXTHmLlaGnR+k9TuOekHi2De9lPRHlGoO0PUtCAKAPNGTbT9WmLT2cwiLWZ2VHNv/B3XjUvXOhn/U7oJyG0EdgEjFDw8l7cA7ApKohbR82O93MvQn/WwUiihcBSwkOZ09LIFqm8M/j4XQRC8qndjw0p/p6wCuWX2s29SN96XYCbqUafa2Rp+3TEs9PLx4VyZ1X2uDwjx2T4cj2qDHGI2L5T5Tte6ws5n0sNbG8qjxedLRcQawfOOiSbkeB01kh7x2YEf3Hy9Ax7qOoBL8IP5EMNDSco/m3G9c32apnPwc3lN5vz5ln099frFA+pEhvCy1sNoISi/3Oidc4nL0uDU5axXChe78fAbjCThugEuAOvmRViZSL/eFwHVKkoJqeZ6eeQRmYp4VNpoY5kuacgbHF8qwyXEv8+T+Ki9QYv/UKQnwUhuSWyOc1RYCXVQsqygSoIlz2SsnipKFMo/fTduMfbkB/00dBgFCHa6W2a70BuMbp1W08vAt6DztLZK8YZb86oIgW1PEdgHYfiFCayAILYE0ppX9Hl3sDIbkl7P3lWpZyJOWUWNFlyS3RveHuoylhYjBYogkISKB0/jF+CRAbeQH4bPVXzK55GeoKrCHqoaLKAiVuoj6LVoxgr92IdTJy9D1guppGUaomPSbAU+CYhKTkjVzJsAVTaKZ0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(7416014)(366016)(11063799006)(5023799004)(56012099006)(22082099003)(18002099003)(10067099003)(261021121427099003)(261028144727099003)(261021123027099003)(261009223027099003)(261026140227099003)(261009221227099003)(261102123227099003)(261026121527099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?fkQjRH0Djfix5rO4+JOgNSWPMm38AGm6aKRy2Z79VgFfoMVTc7aDeEFXwj9p?=
 =?us-ascii?Q?KclKXk1h2um1N9aFDSWtMtkV0ov6BRBV9Mw+wf4ZUQAaiwW68SyR2C9VGI1k?=
 =?us-ascii?Q?FAXiTQqR7+QCwyrDru5rv+fZ0Sa0Hav6PA/V/hthNVuWWNnBifLmMJbul9DX?=
 =?us-ascii?Q?BKi2oewanzLzXuDO1fneMelySD5sVjnjW6KsrbAIgVRLntCZkdAq2meSDSbP?=
 =?us-ascii?Q?J57PmF7cWeYsdtRNGNw5yfITGdtHb1MkeS3VyevvGpsa5tYVprWXVcDIYAGV?=
 =?us-ascii?Q?vRTptpYFGWmR3IqTGtRBJ7DEJVh/a+Yh5QtP1h7jjLMiimlwINzeYo1sbOhN?=
 =?us-ascii?Q?NTmAWox6los7WAI22DJ386JlJ1QhhX4320v0tBTcUxDFcfWFZi2+N/7bcsgj?=
 =?us-ascii?Q?mxhxq/SWXS5A4N+03lcjTamCxHrrgshW51ZJR5dxkj7SOeeKV7X73UABmwP6?=
 =?us-ascii?Q?gH8cU+uL3jcEMqt5qKooJeqrLwORoxqk+TqXE0dGiA+bXtOmo4rWu/vdcuMc?=
 =?us-ascii?Q?RBeQcaVLAdEXf08rrxy41PFitR/2ufagOgVM8Tg+gaWGM+H8Ohh7FlOcmlTl?=
 =?us-ascii?Q?W8t8Y+MYUzmiTdSMv4OJkVNtJTKzcpIcqHw+HEkx/2ksOAMCtkjZ1h+Qxkj8?=
 =?us-ascii?Q?eizsmHLbbLWlMrTgsZJFWwHm9mcBofQn5ACmhiswSqOSI4uzBA79tV6uf+y/?=
 =?us-ascii?Q?i2sQ8yi0e8tAtE3NG6/Zdh2I7FgbZBzOC1DskA2lp0lRPFd2upnEVYJefmND?=
 =?us-ascii?Q?wmvQ+HnA/PIxAFpkMmcBZH2KGIFphMZS3RRxVNIdlZRlR8s1j5SbiZfguv1S?=
 =?us-ascii?Q?h7x1O3PZSroUlfDAuWGvJ53h81YtpOURxPV0mkR609d8ymIX0qUupB97u/Vq?=
 =?us-ascii?Q?UFCl57hgJaHa2eXbBDl+ev5XXp3b5sm400AWBRVONkjvANto0LppLqP+0+J1?=
 =?us-ascii?Q?iL05x2Y3yIEdhnM+K3rUOucI2jXrIXo2a/FMFeAbcWLC2GeACBmNLP/d3FPA?=
 =?us-ascii?Q?xXYwCBx20+NJSH+66OMbG2wLox7JzF/q/8zSarVd8/7Rslkr7zvX+6b2qRq9?=
 =?us-ascii?Q?W/UOEfhdf06IlNOkz3572n5ZWm08UThaj3bVd3RJWuVy9FdT1VJCb6bWhUUB?=
 =?us-ascii?Q?RQQ/jSjujRhJ/e81LYrB+bASxD3afZemHwQoYzIM0++PNkPrl5+r2mpCyjMS?=
 =?us-ascii?Q?WL3kHhouyzumJdwz/vgZlLMbzndfBx8XZil7hKoZZT7tywHYMdyUUrWBthNQ?=
 =?us-ascii?Q?m9VJB4/6PcQDA0zCSu25/MoKELUj7jDessTFvij1Mw4BQBDQzOE7W/pBBARz?=
 =?us-ascii?Q?2hV2mFVLRFmVBQzi4faSBnLkwnMucKZPOPZV9o3AVe5TavCVZILJ5yeZ7wD3?=
 =?us-ascii?Q?lOob3+LxZeN2ZMamY+8UZNO2jgqIQBq9Kk6t3mL8bnl7O5Vagg64IWSnDtr4?=
 =?us-ascii?Q?q4+JFQtjXHmBdIOVBmvEsJ64fNX8ExBXVQXqBKN2Nm5iylOyoXt6xKv+QPb7?=
 =?us-ascii?Q?0yygKyPCc1F96ZOcVkS7kjtYnr2uVtcIJO2AzVMQwEbbMCkbG2T5LemmJWZE?=
 =?us-ascii?Q?Po7ZSN5WsZJ1XskzxD7wOIXBA6XGPpQyju0nrNJTk105PyTgWNs3eSZoo4mp?=
 =?us-ascii?Q?SGjPHQmJNT66rcdwtW9Z4e0Fwk3twVCFUcVUZTO3GWE4PvpMYKYs4SshLHjP?=
 =?us-ascii?Q?Z4qUXsWg+YpqzvgvfViEBExPiLNeAgaFAbRu2DOGyL8YEIYQ?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b32d55d9-d58c-4464-020f-08df5add6274
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 18:58:19.7767
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5UJwoctSJ6WTzG3c13HgVdcjWH1PsNsNjc/uXEvflEnu+ZK/A6bRiK71kBsn1oWK
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7180

On 15 Dec 2026, at 9:50, Chris Mason wrote:

> The deferred split shrinker oopses if it races with the migration of an=

> unmapped anonymous THP.
>
> A THP stays on the deferred split queue when it's isolated, unless
> migration manages to split it. If the process races in with an unmap,
> migration sees a refcount of 1, and drops the THP without putting it
> back on the LRU. A shrinker that grabs the THP in between is left
> with the last reference, and splits the THP as if it were on the LRU:
>
>   migrate_pages_batch()         deferred_split_scan()
>     folio_ref_count() =3D=3D 1
>                                   folio_try_get()
>     list_del(&folio->lru)
>     migrate_folio_done()
>       folio_put() // 2 -> 1
>                                   split_folio()
>                                     folio_ref_freeze() // succeeds
>                                     lru_add_split_folio()
>                                       // oops on poisoned folio->lru
>
> This race was harmless until commit fea0f0ed65e8 ("mm/huge_memory: move=

> anon_vma handling into the anon split helper") allowed splitting an
> unmapped anonymous THP.
>
> The fix used here is to test a large folio's refcount by freezing it,
> and to take the folio off the deferred split queue while it is frozen.
>
> Fixes: fea0f0ed65e8 ("mm/huge_memory: move anon_vma handling into the a=
non split helper")
> Signed-off-by: Chris Mason <mason@kernel.org>
> ---
> This is an AI generated fix for a regression in v7.4-rc1.
>
> I do have a repro for this one, happy to send if needed.
>
>  mm/migrate.c | 22 +++++++++++++++++++++-
>  1 file changed, 21 insertions(+), 1 deletion(-)
>
> diff --git a/mm/migrate.c b/mm/migrate.c
> index 7841968dd1f52..7a6d2115b1c53 100644
> --- a/mm/migrate.c
> +++ b/mm/migrate.c
> @@ -1829,6 +1829,26 @@ static void migrate_folios_undo_unused(struct li=
st_head *pending_folios,
>  	list_splice(pending_folios, from);
>  }
>
> +/*
> + * Returns true if we hold the last reference to an isolated folio, an=
d may
> + * drop it without putting the folio back on the LRU.
> + *
> + * A large folio has to leave the deferred split queue for that. Other=
wise
> + * deferred_split_scan() could still take a reference, and split the f=
olio as
> + * if it were on the LRU.
> + */
> +static bool folio_unqueue_if_last_ref(struct folio *folio)
> +{
> +	if (!folio_test_large(folio))
> +		return folio_ref_count(folio) =3D=3D 1;
> +
> +	if (!folio_ref_freeze(folio, 1))
> +		return false;
> +	folio_unqueue_deferred_split(folio);
> +	folio_ref_unfreeze(folio, 1);

This freeze -> unfreeze -> folio_put() sequence still allows
speculative-gets after unfreeze, right?

> +	return true;
> +}
> +
>  /*
>   * migrate_pages_batch() first unmaps folios in the from list as many =
as
>   * possible, then move the unmapped folios.
> @@ -1943,7 +1963,7 @@ static int migrate_pages_batch(struct list_head *=
from,
>  			 * was freed from under us, so just drop our reference.
>  			 */
>  			if (likely(!page_has_movable_ops(&folio->page)) &&
> -			    folio_ref_count(folio) =3D=3D 1) {
> +			    folio_unqueue_if_last_ref(folio)) {

Is it better to freeze here and use __folio_put() on the frozen folio
directly? And we will need to handle MR_MEMORY_FAILURE differently.

>  				folio_clear_active(folio);
>  				folio_clear_unevictable(folio);
>  				list_del(&folio->lru);
>
> base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a


Best Regards,
Yan, Zi
