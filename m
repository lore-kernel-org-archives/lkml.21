Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796679531;
	b=FL6HeyPwWH6j3S3JGj6L2KEvazPyd+Zs9AKGrrZXcbFHZzaPKBEQN0WtW5438giqdzQd
	 N52N0NrfPqSXE3J0hduBy13Uscc1+P4hq1jMmF0LgBALC3e6mD1Dh4csZyQne0nzLfG8w
	 D8rXAE+AC/ZbSq4+3SDZCxcmvRlZVdy34euCcQG/Lksw7BLNmU/eyxMSGsiCf+9OOG++6
	 0AsqBb45/Zg34GZpxrYitXBrWIVUt2vSMFxNXRfSLPaxfqj4MGzEmWxC6ic89R31JX5ZW
	 DPrvKjVSP2ZPcJTVxSWvHVeh4bj8r/1afb82lvKuV2bNshkVExPqT0fn3sb8p7QOvsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679531;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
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
	bh=QHhuf36mtEt0KRDqpH7cJNIu3bxN/KDvQHamGzH5Gdw=;
	b=2ODkg1jBpC2cRdo/MW2KWozz4h6ov3K3FOJQjozSZT6jwaxoqTCDjRAKxBEAlar+RVpF
	 iIzjn0V26GTpm2mD42fyYGMsCuBZ25tMjYX2D+5NbWmRph6FAaV+75wQrvhcdBuINODUS
	 6s7gAnf6TA3fYlYpjExMVyhHx84EZZ+eG+xuNM88vU3Ie0YmNsfzfENLEOebFcjmi5sYR
	 PX2bRMAejXVjtOYzFxfOSIA73ykHpBufBcVaifVIAiNINf6Jp2WkTzJKCE6R/EmIrf2CS
	 r1AFp8qneNp5QV5VL/N6IFfMUAENBFXhbzJ/RdGwB/MSncPWUxPLfX/vTXZFbtNqwqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="iByi/hxK";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.32
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011032.outbound.protection.outlook.com [52.101.57.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB06606A6BA
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:38:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EB06606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iByi/hxK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WnYlcIMBvkitQ9FjJnsNub+/eFE5lNG5QgQHelaBtRm/tWRCvpObDcsTIWgjrnR2vtweVsfuMumJUYelpDVU5w7xg94ch2XD/T6Tah2R5Hks7HFE5Tb9nga1EpJhgIgqU9ayMerPbvT4YaidG2AG9+2FS1gDvaURWFrPFCvl8i+llMcAl5Ddb3wknX0ofj3DpKtCLQDynyVPHh7n1qbnqAQyDvh3IbpP33CNDLeO9m2MBeUk+3muyR4JkSZRfFV0yLg0Bb/wnyXSWmkOEN1mBN1DM8aZ4HNYPcMMFZjVRzzftzFArVNmydiXVUfXOpwO7KxdNERtdoLNt9C1kIU1ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QHhuf36mtEt0KRDqpH7cJNIu3bxN/KDvQHamGzH5Gdw=;
 b=Wz4Z/5lLbcpuiv6XhJ1UNIoOiad3eS1m1eQ322TdpxJC3h7n1rXfjwP4IyzfzSdfWePtYH4tQTYONpFOEl9SB6cOBEbmqkqDfU95bKXxgvhmss6wQnxfD5xUjyjZOByASlpVaGvNScaxkfbAsOX5MUzLPmC9WG1L2sZjH25ZqEXsz5J9mPZ2/Je5cUzdQfr3jWixR2pS2todbB/IWEW/LzeDoA2uh4p42vEXqsLoriV0QkaT+BAwUfZG6s93JxCsvLpoeIdT74S74dYvjhK3In6heLd6HTNrVFa4vq7Jc1iZwaU2N/KiQDNWt2TzFCaFnXV6ZAv0NUJDiT1Y3sa7lw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QHhuf36mtEt0KRDqpH7cJNIu3bxN/KDvQHamGzH5Gdw=;
 b=iByi/hxKlj7R6E/9nyowZ6JuPlMujtHQL1Wssl3ptWCFGNxmFAm6zyfwBjqbrqg46mbhI/+5ln6EMsBtvA/n1wgH+bw43QByjpsZvaDkw7D0MAa73wn/l7HMFyBKBRI0EGysxYAj9rdTPqqlNlKLMV5bHEcmjCeKo69m6Kc3sv+1wiosfF057oz+NqC2ciJWT9hqmdvz1CXpOS6YSIMkDi4SGx69KVOqEFuulq9A2jtBb4hAXe184aaj+JGxNCcoHNlwcl9lJIBLjPQQG3H59nxDn4cH3ruuJCFFzRReA6FPC2KtvETiLiNXutx6Hh3+yRk3n9f2xdwCjGUTj09W6Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by DM4PR12MB5844.namprd12.prod.outlook.com (2603:10b6:8:67::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 7 Dec
 2026 21:38:39 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 21:38:39 +0000
From: Zi Yan <ziy@nvidia.com>
Date: Mon, 07 Dec 2026 16:38:10 -0500
Subject: [PATCH v3 09/10] userfaultfd: avoid transient none PMDs during
 UFFDIO_MOVE
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-anon_vma_uaf_fix-v3-9-1f2bc85c5583@nvidia.com>
References: <20261207-anon_vma_uaf_fix-v3-0-1f2bc85c5583@nvidia.com>
In-Reply-To: <20261207-anon_vma_uaf_fix-v3-0-1f2bc85c5583@nvidia.com>
To: David Hildenbrand <david@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
 Jann Horn <jannh@google.com>, Kyle Zeng <kylebot@openai.com>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 Zi Yan <ziy@nvidia.com>, Andrea Arcangeli <aarcange@redhat.com>, 
 Suren Baghdasaryan <surenb@google.com>, Peter Xu <peterx@redhat.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: MN0PR04CA0030.namprd04.prod.outlook.com
 (2603:10b6:208:52d::29) To IA0PR12MB8374.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DM4PR12MB5844:EE_
X-MS-Office365-Filtering-Correlation-Id: 55016f8c-faed-4425-0693-08df54aa72fb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|366016|11063799006|921020|22082099003|18002099003|56012099006|261026121527099003|261021123027099003|261102123227099003|261021135927099003|261022105027099003|261021121427099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Ot7Hjvibwj51IL7VLXSYdTNcrAtJPJRxpYx4/x/TJBv7nNHNEI5Zb5eW4IsntzVgAJFdqZbKwNAVGuj7oO7hfTInwcU36JOWkSjwyuEmOVRjcjlDbobX9xglcqUOpZw9uQseaowahKi7IvY0ADJOD2bJVf2+nhXnxQH7FkmIF/aHG43Yli0wnIIb/4itemH6Sh1kAHJA0WR8Y6tahEk88a1Dkg4qnZFfBZJk40ZXrVVUKwh3r6JgYiCOy7fsOPIaLUH4kIz1laY6UG436I+NxMBaMMFw7yMbUdPQ6JKULr7svx5MnOVtBvJAbojETlDoAmR7iJAj3j774pBLHq7Vlb0GnFGaFVl9CUHowmE0VH69wc5t8O3hI4nJyS1ailLLVaY6BwoSyOHKCRapLfl3antW5YunidwsjFP/zxM9HrCGo7znqVGXaDYtOLwOfXjZ4S0hg3ntkQ+egV8ocYWfzzF9adZlmMyb6fkMP4OIf8JSX/h478vSeYn7Vr5yS1Y+VfeDybSfTycvgfvsVIRd30Zs0Itdw5GxjeCJtyOg7SfwbAFatjWDp9uvHKgtKkxUdxXcM1Svx+Hn0J+ICkqPdKjjj2+m7xeILcUCalb7WFF4qXdq8FzWqVMW+O5ewpqL41C/QC/70PYoC5hOnbbwhC5L/bjYDTItVIOOd6WgU6TnDTOc/vqe7ek5yvE/KmQXynniMo5Q3+xZ0lVDaYlo1w==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(11063799006)(921020)(22082099003)(18002099003)(56012099006)(261026121527099003)(261021123027099003)(261102123227099003)(261021135927099003)(261022105027099003)(261021121427099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VDRyZWtOeVpKS0oyWTJ5Wlc5NWN6RGpzMDltdGVLMWd4K0pGb1ZmVE56Wnl4?=
 =?utf-8?B?OXlKM1RvNTM4SXlYU0V5N2RIKzFRNDNZbkZ1aXQ3MUpyS2wyOUpwbFhTRWU4?=
 =?utf-8?B?NGxRdzA3dUNhQ2d5TzJndlJ5ZFdiZ00xN1dkbnZGWWoxbG5xWHA3N3NPRHFE?=
 =?utf-8?B?OHV4cytJcSsrTVAwV0pTMnVPemcvNmJqWEs3YmtmbWdyL0N4MVd6bVl0YnRx?=
 =?utf-8?B?Y1dIeHlwd3lTZFAxZW5uaFVGb3RYTWtralcxMkNQVnBDUnNIRGtyeEY2UldH?=
 =?utf-8?B?VjhoTENKVkdSbTZaeS9FTkw3czVFSGxCOUFOUGFBcFlBZHdvOGFpZUdTVXN3?=
 =?utf-8?B?eitRa0llK080TUJHWUh4MkVvR1VLUUROMHVTeEZqQzc4NXpkdUFXSVcrN3M0?=
 =?utf-8?B?eGE4UWI1UCsyNEtrdVlhVjZXdDM4bkoxNDF1c01WY0trVkZNQmo0bEJJQitx?=
 =?utf-8?B?VXRNcUNZUUFSTnJURzlvb3RnRno0QzBVRjR1cUdwb1R5djU1c1E0U24vTEU3?=
 =?utf-8?B?V29YNFROcTZJR01FblNBYUtpVTlyWlVFR1U1ak1aUU9ySkhzSCtyZVZNSld4?=
 =?utf-8?B?SjFGcEZTcVZUUVdNSDJVbGJyeTE3Nml1NGJqRi9WUnA4Nys0cDM1WkRvbzZo?=
 =?utf-8?B?QWNNcmsvakJka013WkpiL1pjS2RHeWRCdVhxMG9lV1R6NU5hUndYZFBybm93?=
 =?utf-8?B?VDc5cWVmL1ZFZDNRaWdmbG9KUzkrWXR1d21pVFdKREUzWkZkNTNFZUhYSnc0?=
 =?utf-8?B?TGNIbTFraXk1Mi9Cb1RKWXFxM0ZNRnk2OTNFNGZraEEvdXdiampiUlNRWUF0?=
 =?utf-8?B?SE5zMHF1YVdxbXQ3bUxYekVDc1FRSi9KOW5tSGhlUWsyYjlUbnUvRkZEc3Ix?=
 =?utf-8?B?TWhhTWp0OUtjVldkZnFjcllJQllkdTQ0UW9NdExEc2pQS09SK0ZkYmRHRmFR?=
 =?utf-8?B?bDBSRkNlN2l5dk1RUlVFMVVQOTlpa05NNFIrdkZXeUpZWWh6eFlFY2Y4bVBz?=
 =?utf-8?B?a1dKMGZVckpoWGFGVGMwdDBnUmliQWx4N1M0SE80Z01yN2dOcGNGYnZ4M2Ju?=
 =?utf-8?B?OGhOWHA4SHZDSWd2QXp4M3c2TTV0YUhNVlNvWHZpcXVPbG1SN0hTSHp1YVZI?=
 =?utf-8?B?aEZUTjMzM08zOXk2L2dyWmVzeWNXOEQ0eU1lbTNkQVBTbTZaeDNIajN5MG85?=
 =?utf-8?B?R2UwRzJ6RCtxT3ViZzU4aVdpZUc5T1JXN1craXJYY0RZRFR3VnB5YWRSZ3Jl?=
 =?utf-8?B?b0NJdFdEZzE5K1IwTGYvTk0vZS9SNmtmalQ1aHRXTW05ZWhHSDh1UFFTaHN4?=
 =?utf-8?B?VkdQbXNQTk1NM2dudnFCYlJZZS9RZE1ocCtUb0VXNG0rWDcyKzQrcUFkS2dj?=
 =?utf-8?B?NCtuWWh3TUJjNFVGT0hISWR6YTBYdmMzV1Y2TmVCNWI1MXJHcXRCaFI2UDY2?=
 =?utf-8?B?eTMySlNCeGFYTUpVcGpKcUNaOFJkS2hWOTBjeGwxQVVxeDR6L0pVajBjK0I2?=
 =?utf-8?B?S3BGOXRqMFA0c1NFY3J1SENacWFSSjNtdXBGL0FXNjhpTVdlY2Jmekc3aFdT?=
 =?utf-8?B?U3g3Z3pxNlpqMlRsVVl5QU4vSk9wY0tTWjJSV2duTXVXK0tVcUhRVTh6MGNp?=
 =?utf-8?B?U1ZHUEczcVZHdERmcllteE51SVU2bmFPd1hEQUJJL2NWZ2hrdm95RDJydGpS?=
 =?utf-8?B?N05Da1RaaDVldG1tMDl5VVE3U09rZ2V1eW83MHZLSk5neEU3S0I2ZGovaWsy?=
 =?utf-8?B?Vjg5VTlDYVZSUVV5TFhJVUZ5eDFxeEtKS1ZBaFlHRWg2N3BtaFRxd05jMExw?=
 =?utf-8?B?dktnaFkxUHFPaXlLRmVQaVVWM2hzY1g1dkdiTEJ3TU9FMFhoeGo5SXREejM3?=
 =?utf-8?B?S3FNSVFnMGpGRHVPdndpdlZHQ1ZZYTFUR3RuRk9yOEJHMEw4b1FiVjU2MHov?=
 =?utf-8?B?YXNOeisyV1QydXpTTndkNnB5K0gwSExNcldwSUhUNnFCQVZOeWl1T0ZmVldU?=
 =?utf-8?B?MjU3V2FxVzQrNkJ6aWo4SnRaYlRuVk85RWVHazlzRHR2Q2RJZWphNTdwck5Q?=
 =?utf-8?B?Ymg0Njg0SGNZMXRvYkN2U3lmMVdPZG5FQzZCdUZTNWJveUdlekh1QW1aYmZJ?=
 =?utf-8?B?ZGptS2JBMWJsSjhpekV4NmN0UWRpWmxlSGJhQjd6Y08xM1ord0Q5R0ZuWkt5?=
 =?utf-8?B?cWNoQmJQQk41UTZLMmZ2c1N0MHFhOTZNaSt3Zm1jNk9haXQrRnhwSjVmYUlU?=
 =?utf-8?B?bEhhYTJIVnZvNjR5emFDak45Q3lUV01DaU4zbmxJZTFEbW4wb1FmQW5yZnZV?=
 =?utf-8?Q?shsf9BOmhfZwbbhdek?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 55016f8c-faed-4425-0693-08df54aa72fb
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 21:38:36.2128
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vp9KsjVKk3O00k51ksxBqqVs0gX0QElTWgM4pKsaGxV0zrphjBSFqAJtOBxt+nc3
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5844

UFFDIO_MOVE under the page table lock clears a PMD, checks if the folio is
DMA pinned, and restores it if that is the case. A concurrent zap can skip
a none PMD without taking the page table lock. Since UFFDIO_MOVE holds the
VMA or mmap read lock, those taking the read lock can race with it, e.g.,
MADV_DONTNEED. In the MADV_DONTNEED case, the affected memory can be
neither discarded nor zeroed.

Fix it by invalidating the PMD with pmdp_invalidate() instead. Also add
smp_mb() between pmdp_invalidate() and reading folio pincount to pair with
GUP-fast.

Fixes: adef440691bab ("userfaultfd: UFFDIO_MOVE uABI")
To: David Hildenbrand <david@kernel.org>
To: Zi Yan <ziy@nvidia.com>
To: Andrew Morton <akpm@linux-foundation.org>
To: Andrea Arcangeli <aarcange@redhat.com>
To: Suren Baghdasaryan <surenb@google.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Nico Pache <nico.pache@linux.dev>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: Dev Jain <dev.jain@arm.com>
Cc: Barry Song <baohua@kernel.org>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: Usama Arif <usama.arif@linux.dev>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: Peter Xu <peterx@redhat.com>
Cc: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Signed-off-by: Zi Yan <ziy@nvidia.com>
---
 mm/huge_memory.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index a4d4ac74ddee1..da406bc8c40ed 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -2993,7 +2993,21 @@ int move_pages_huge_pmd(struct mm_struct *mm, pmd_t *dst_pmd, pmd_t *src_pmd, pm
 			goto unlock_ptls;
 		}
 
-		src_pmdval = pmdp_huge_clear_flush(src_vma, src_addr, src_pmd);
+		/*
+		 * A concurrent zap skips none entries without taking the PTL,
+		 * so invalidate rather than clear. The zap then blocks on the
+		 * PTL until the move has either completed or been aborted and
+		 * the entry restored.
+		 */
+		src_pmdval = pmdp_invalidate(src_vma, src_addr, src_pmd);
+		/*
+		 * Syncing against concurrent GUP-fast, paired with
+		 * try_grab_folio_fast():
+		 * - invalidate PMD; barrier; read pincount
+		 * - inc pincount; barrier; read PMD
+		 */
+		smp_mb();
+
 		/* Folio got pinned from under us. Put it back and fail the move. */
 		if (folio_maybe_dma_pinned(src_folio)) {
 			set_pmd_at(mm, src_addr, src_pmd, src_pmdval);
@@ -3004,6 +3018,7 @@ int move_pages_huge_pmd(struct mm_struct *mm, pmd_t *dst_pmd, pmd_t *src_pmd, pm
 		folio_move_anon_rmap(src_folio, dst_vma);
 		src_folio->index = linear_anon_page_index(dst_vma, dst_addr);
 
+		pmdp_huge_get_and_clear(mm, src_addr, src_pmd);
 		_dst_pmd = folio_mk_pmd(src_folio, dst_vma->vm_page_prot);
 		/* Follow mremap() behavior and treat the entry dirty after the move */
 		_dst_pmd = pmd_mkwrite(pmd_mkdirty(_dst_pmd), dst_vma);

-- 
2.53.0

