Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.193.115
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798504368;
	b=s9aM1xoZvljPh/+E82xbAg9SJRi60lwtTZ8p3gQaEPHBR7QAesozvHa2gjkWcv06YBuv
	 7RfRXtOmKrLYB+irAj+aE9H4ynHURm7DaWtjg2RWnrWoMxO4Wv8VuW9+nZJ/953ErxPwz
	 KVpZpEf9qiu8svswzO417CHxu9IAnBNuMzvUI35ddl/EXERm2Ml9ZEqeXe/iHeeH9gClR
	 WXF9COB+RVD/JuT8jAyMZvc5H3CgRqpgUd+PUu9FE0wrBpZMOruNsnxZ1K+VrrABOzQUI
	 6Q7G9CD9lHrcUQ9T+/ss3PUHQyKrFq4yqG6KlgTEorkzW4q6Ll+HHgEI338QDeNSSRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798504368;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=9mAJNyLJbG5mNH+M3blSH4qJ+0c102t048bgy9ldPSA=;
	b=u2A0h3hXLSN68fW9av8VMr0KYNDAk8vlthun8SxyJe7HkXNpsahylLjf3qRG1196YyOE
	 o5n2HeHKZak5JiWApuZ2qiWpD5XxGOUK+IzGgouOxUSCkjAfeVX1PZny9q+aADadueW74
	 QjlX3LC34wj/s/5hDNZ/wgqhYPl8ZVV6mupNFbG86OrDOXgH1TZAm14wkkuuesGG03Be/
	 5ifthA2D7eqeauLaEW3pTpTaABif+95/aAASU17hTAcFKT4um8ieU3BgeQoLD/nNAdqt5
	 AUucZpNC69ExnqCjNNWL6Xlrr4HFfJa8rdJOMfxSc33mVqxwjoK0Wj4th3PuyRt4iMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=e2nAh4tU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.193.115
Received: from YT6PR01CU002.outbound.protection.outlook.com (mail-canadacentralazon11022115.outbound.protection.outlook.com [40.107.193.115])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BC36606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 00:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BC36606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=e2nAh4tU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SXWcP7Y+AWABw69sXQ2vDehvKNcoJyf6/yg1gfzhYTHRixhZn+tWwECBSEYTQChn95OlYaKm9AiNytD3+Q0SXIQtzXqGI8nXIO61DqqMZDgneoyGQKbVx6iQR1IBOKfM4sr6NfmPaaGhyCHc0mcaYYfhpiXKEeWfv1IOuoMi1QkL15IcmybkkRW1wjoF94oo2PzD83XFA1joRg4nhhpQt0SKMtBK9w9eT986+1GRnQfKIWWeEpyQFukVzDoRxPaIRbEtdhOICzPqf1N7hCybmF+iVg/FT/N2vi6qcMvtRDrsD3O0Y8SCmDZodEm/yQVIbKcNnA3CVXQ20DYhnSG41Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9mAJNyLJbG5mNH+M3blSH4qJ+0c102t048bgy9ldPSA=;
 b=Ou6QSBLXcJFztQOSdHMaJvvJ1DFY6nD0G6EXZPtz/TB0uv76qMJ5j5+zIy0QHu/Lv2i3cYB85T720tGWGjg1sd/Z7kJP8DFNiJZiHgwgH5Mf7P4NMqM6tmk5uW8aZZb6SgsDr7fhiw9XU72r6E135J2JMTaEmcz4OijusJ7XGohxcohp7/sNAF22ZX5yunamfdBf2gKlmS4RLky5w3siup5SWlQfpwNPpmsT/BuqxI5u/vHNKh830AkNXjSzr9uZ/s3MEkgEj37X4097t50Q3zZy7ZpYm4twczg45P3HaTpd9KDrz207SqMKhP+R2SeeKBpNE2T3LBo68P4PPv5S3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9mAJNyLJbG5mNH+M3blSH4qJ+0c102t048bgy9ldPSA=;
 b=e2nAh4tU36SBbxMZwK8NihrNmeU4GjYcAGsfOUBXRdu1Xx394RJIboZj8sawhot4mAPvdoRuug9AfYFBzqVmWbpFhg3yQJmksSUW5HFotbcfw9DnJ1TRr0UVC2q7DfUxSBiHdQsOA0Zr0R25uMarYbSfwbN0gFSwQFh8nXvUurjCzO/StKdIHCe3n/lgu61lIc4L97afFxD31hWJMR8Zk4x3K6hXf4wMRXn2tqcFNUb8DHUdOIEFPds+c2dTCIGu2dbAevH/hGCWMKtkDi6ZvxV65Yi5VuNhbyUn05cX8fy8/ha4z9zSJc61Lyb4akEAwPFOScHTKNBcdCG0jqfbSQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YT3PR01MB8611.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:78::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 00:32:42 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 00:32:42 +0000
Message-ID: <ba39db82-258d-4257-b37a-90ea96b21909@efficios.com>
Date: Mon, 28 Dec 2026 19:32:38 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [patch v2 2/2] mm: slab_kunit: add synthetic benchmark for the
 slab allocator
To: David Rientjes <rientjes@google.com>,
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, Christoph Lameter <cl@gentwo.org>,
 Sarthak Sharma <sarthak.sharma@arm.com>, Johannes Weiner
 <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>,
 Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261129212551.1812084-1-rientjes@google.com>
 <20261129212551.1812084-3-rientjes@google.com>
 <b53b0914-5c9a-4876-8a65-05f7c9436b7d@kernel.org>
 <668aaa27-b0e1-1787-bc78-c3faa65fcce1@google.com>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <668aaa27-b0e1-1787-bc78-c3faa65fcce1@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YQZPR01CA0017.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:85::13) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10)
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
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YT3PR01MB8611:EE_
X-MS-Office365-Filtering-Correlation-Id: 2b905ac1-2982-405a-d790-08df65433fe5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|261223233116899003|366016|23010399003|1800799024|56012099006|4143699003|18002099003|22082099003|261022075727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	BX5SCRx5/VsYMoO37wzh6YW/dpwXRZ+28MVI4/S+8A0fu4BAzk9gheW+7t+EtR2XAA4p/6jEKNJOc9JKji6LesKEQa2n1p9ecsD8AVzfiNjbXLihIM90nG1giIrGxFRiGDMlGLJVVDKROMe9dyc2cOokIsLsoX+B7eM4KDvNIrwDx+A/BD3AbLg2k/2QoGEdxFPPPHXRjcxF4iYf3vcjUFdbo8b0I7F1BcgE3hpV8uoIOk+OUbeQd9q2ca2Kkeb36poJOGlAwrQfJ6Bq+LB+CxQoTGtPwF83c5FHpmqxWL3KfE4upJAo9M3iXEjl/KDjaJj/paqilbjpWYCq7mpuOvGuJuuRtZudN+uOetaFOOV6uVhRhu8ySut0KPOprMwYdtgrV8yscyeDn0ZIV8je/rwfEgWXMA5r1MfPjZ7L/jEyNyxfZTYhh4U8ygSnlU7b0QSpQHp9QpFOCmsD0IOCX/e4VHKkLTwe+ypLRB4uKLElk8TZHso3ri4OPh42NRbyvwSVq5snBszm4LfUx51q0xwyxplhMqzkfgbCVhe958YOekYQeeG9DLCVIyCUMsS1GZMRZHNZUJcDcZ4yTakzzUCWiQPK7uOdi/iAAWp8y7U=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(261223233116899003)(366016)(23010399003)(1800799024)(56012099006)(4143699003)(18002099003)(22082099003)(261022075727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Nm9CemNZVmtNOTQyL1RDNmg5a3NiNkU4Zmt4N0hmVnRWZUxwUUZwV3JMaHoy?=
 =?utf-8?B?NncrQ1E0Ri9XSmgvbjlaQVYzVS8rMXczbE9kR05ycW1OMkxoZGErVmEycDBQ?=
 =?utf-8?B?MGxvcmhqWHJWakNFL0NVc0oremdXb3AxYXU4MWVsZHBGTllzOGo4SEZlSnA3?=
 =?utf-8?B?a2hsK1dteGJYRmJiQzZ3UGdRVlVGdlZ5Zzh6RXhFT1lFcnIvVmg4WUYzUHMw?=
 =?utf-8?B?SHlWdHBsUEp6cS9uUkI2ZVRSZVlidklmWjJqZ2VBWTR1MmI0enBPaHhoRTYr?=
 =?utf-8?B?Vkd6aU5mdDRRVkVDUTN2S0tEclZpRmxBR3Rid2FSZDFISVNsYWpzeHYvdEdl?=
 =?utf-8?B?MEhMNG53NzQwLzlLUTZGWmw3THZQay95TUxvT1Z6OE9ZZjBob3FYSlRPemRE?=
 =?utf-8?B?YUhWS2pOS3hQbk0wVnJSdk9GK3p3aG16TVBIN3p5Q3l2eEZmb3NFMVlpZ1Ra?=
 =?utf-8?B?TEYvSWJJSWZPMEFtVWxPTytkaDAyVXpoKzc3QkZLWHdXUjdZeko4dmZFUVZ1?=
 =?utf-8?B?Zmh1OWRubnp1ZGtWdWcvbUtiNlZ2VWtXcXNKR1kwSDNoZFY3RkFrNTZBa2tG?=
 =?utf-8?B?ZmZMK29SQUIwU2xaa3E2Vm9vcGNKS05TMzhRNHcvblpVcW1PTDQ1b3NOMU9S?=
 =?utf-8?B?cGNvZU5pR0pnd2lObzdRUTlQb3pwc2U0NlVwa0RidmpPaTJEUnp6blR1eU5I?=
 =?utf-8?B?Vmc3cVFrVndJVDhUeDZ4bDE1RVR3NUNJN0I3ZGd5YU1DK09XL3hUUGhkc05Z?=
 =?utf-8?B?WndxYmdHaG1yTFU0OC9WdVExLzBiTndXMDNENXh2SGNhQXdUZW91S0ZhVDJs?=
 =?utf-8?B?K2dyZ1FLV2hoQUhXekcwY3hOR29ETndYenhFUEk1eWtobUVkekFhaU1oTU5Y?=
 =?utf-8?B?MVQ0TEkyZDkwY0l2cXBocmZYRXM0b0Z3VWFTUHZrZ1BqTXJGdDBXS2h3QmtE?=
 =?utf-8?B?cjN0ZHl0VXB2QS9uTnc1RVVOSlE0elBwUmptOWJIWmZPOVN3dnU2a2NKSGUw?=
 =?utf-8?B?MWV6WjRXeEw0cDNsa1ZNQWU0S1dKS0xSeTBQZ1UyNlVPTFRTbE1kZFV3RGJY?=
 =?utf-8?B?bWJoeTNDYVkzWm42aDVESEZsOTdhNzJSVXFqTHVYTWNMRFNDZS9ZZzZWOTZ2?=
 =?utf-8?B?TjJaSC9TU01DeHBqMGdKOTlRY3BDNU92VkV3Q1dxVnhLNEU0UkZqZFcyaWpq?=
 =?utf-8?B?MlduYUVzWkdnVjFTQVNPaWlmSXNBbWFkV0pQOGNRVFdvM0g0T21VQk5pUkNP?=
 =?utf-8?B?dUZyalRGOEtqTCsxaXk4ZFRzN0w5RVM3VHd4eVowQVdiaUNyK2R5TWgyOHFI?=
 =?utf-8?B?bDh0WUlja0lxaDJubTBlbDBtaUt1TEs4K0hFT3N1bkxJRzREQ0JNYWljd0Zp?=
 =?utf-8?B?M1pwTEo2d2psaStFTnBhMjV5R3AwUk5Fdis4M2VrQ2xDWjVycmtLdnBhWDF2?=
 =?utf-8?B?M3hvR3ZwVWYwWWxjaEVXbDJVbDFva09SQ2NTbU1KTXZHV3NicGZiUUhYdFFa?=
 =?utf-8?B?WHFUZ2lnQVE3eDEvSG55aEowaXlEM2pnUjZ0TDBabDZPUGpoSWtkakFXRklS?=
 =?utf-8?B?RjNNNEZJeFdGbW9PN2JNejNtS2lGYkhxSzlXMEx1akRTY3ZhNE1xYlkyWGdw?=
 =?utf-8?B?dEpvME0wQ1JqUU9YMWlsUDJPWDhpZHhrUTczQ2lZc29WK3RZcFNYU0x5Nzd3?=
 =?utf-8?B?bzB6SlB1dVNaR1ptbTF6TEpMTWlzWWVPMWxCaFcxRGdTbDFmWlVmbnR6YzJt?=
 =?utf-8?B?TEhLRjJWY3JaOU1QbTN5SXRuMDJEV2VacGptbGVKdDNocjRRS0ZJdnM4ckZF?=
 =?utf-8?B?d095M1BsRE9KcnFYR2Y1dWgvNlJLcTMreUQ1UCtaRGp3V1k2WjdNV1BwREUv?=
 =?utf-8?B?dklzaWFBbW9YeDYrYkd3TTVqVEtmcklOT09wUUxOMFZ6VEJVYXp5SWZ5YjhU?=
 =?utf-8?B?RmUzbDRsODBPRUgySkpDcS83Q3o2WG5WbkhqbFYreVg2cHhIMkxhbGRNc3Zy?=
 =?utf-8?B?ZTNHRGp5bDFmMks1ZTgzVjd2UUZjakp3U2tBc3hsWE96VU9HYldwWVJTVGRU?=
 =?utf-8?B?dThEOWpNbE84cUtDQmdrazFEeEdJZTZWbEF2Y21YOC94OGUya2ZrNjlMdDFl?=
 =?utf-8?B?WjlrbE5PanBzTFI0c082TWZrNHpscDduYkFPaVMwUVQzdnA5ZU42VDBvaTUy?=
 =?utf-8?B?WG52SnZkL3k4NHBzRnV5UVFERE1XM3R1WjQ0QTZVaEh5VkZNSHJPMXNWc1dR?=
 =?utf-8?B?ZkhGMkZja0xUaDF0RGo2RlU5Y0lsUlhuL0o4T3VFcDhxa0Q0T1hsWEdQZG03?=
 =?utf-8?B?ZWd4TEtuS2ZyVGUyRGE5Mm1yT0VVTklKVFpuU3U4K2IzLysvdWtaMkRJV1cx?=
 =?utf-8?Q?PIshWcJlFgKYOdtw=3D?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2b905ac1-2982-405a-d790-08df65433fe5
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 00:32:41.9970
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ll+HOXrta8eMS27+qD2meQJFE1a2awrvCR2WUcRTW9bS8uQPcEFgLM/8dXxdlLUDV7OfC7WF7lgA3NG+RmbCxdj1JZ7uUs0l+IP0NSEnyr0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YT3PR01MB8611

On 2026-12-05 21:06, David Rientjes wrote:
> On Wed, 2 Dec 2026, Vlastimil Babka (SUSE) wrote:
> 
>>> Signed-off-by: Christoph Lameter <cl@gentwo.org>
>>> Signed-off-by: David Rientjes <rientjes@google.com>
>>
>> In this case the co-developed-by should include Mathieu as well? And then
>> also S-o-b to be according to the rules?
>>
> 
> Good question.  Will include the co-developed-by.
> 
> Mathieu, can I add your Signed-off-by?

Sorry, I have no recollection of this code. Maybe it started
from some very old benchmark I did in the 2005-2010 era, and
evolved into this.

Either way, I don't feel any strong attachment to authorship of
that code. Feel free to add my signed-off-by if needed, or just
remove my module author line if it makes things easier.

Thanks!

Mathieu


> 
>> ...
>>
>>> +
>>> +MODULE_LICENSE("GPL");
>>> +MODULE_AUTHOR("Christoph Lameter <cl@gentwo.org>");
>>> +MODULE_AUTHOR("Mathieu Desnoyers <mathieu.desnoyers@efficios.com>");
>>
>> ^ because this
>>
>>> +MODULE_AUTHOR("David Rientjes <rientjes@google.com>");
>>> +MODULE_DESCRIPTION("KUnit benchmark test for the slab allocator");
>>
>>


-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
