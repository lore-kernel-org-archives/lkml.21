Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796928716;
	b=W16PZzlvFaxCaj1i3PI27LxCdZ8HKSrmF/WIvr0rtmXh/tgQyp9cfE1/tIt2+kfM7mBN
	 4GmZaOvws8BJMOkWWoZpuMos8twaC3kJTWMlsyrqM5d23xQ0rvPawNS8rVuc4fbnxPBj/
	 UVW6eIobAbwDM2nouWgvmsd3/5cmDZZ/t8upvYV4ZQ2N0bOi/Q52judsL5QsQUVoAfbLd
	 GOZrSOVxCSTIpUf+6PGDUlhs0VIukBBCDovJ1u3TP5zuKGr/41CPnuRO+NLvaD0nnC4UQ
	 XJ8+CjDnGh02KbsSDs4mvK/lZxByw/3DRyAIMSo5lKjv5RfkRQgDIipSHo0rFpb8ZiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928716;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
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
	bh=KeLAVOberaYQy8ix7R60frjEgq4QlCl2dytMRD7FKdA=;
	b=Kukf8KwIK7Ju8jFdIGaR//0W2O6cIWDmCtL5/G+oah5HhibyL0junAg065uM0jgnqDwv
	 kEPEGxsx2e2yxACDsQtnhkFSZqOwahaXzQUzfhp3NLMn6qxrAYnGf74aC17nw8IQR9fHE
	 c1YlV/j19Cj+jLtGW7CEQb/FwaGRtRVXrTlz13hVf+x4hke7s4ysn9x6unfS1CG1uF0ee
	 GVW5g/CVRBE3ga+gj32TLJ18XPqinhxyEXSNTqFhkX7DBfMJySkORVQPsKvZirIRAzkID
	 H3UrblQX86pgCSFCB3PQVwH8eaDxBh11wfzuIrUIIYvKg8nAONYguwvbX3rSEw16NYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="ztVACIW/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.56
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012056.outbound.protection.outlook.com [52.101.48.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D4A606A31A;
	Thu, 10 Dec 2026 18:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31D4A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ztVACIW/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H8i2SpwaN2E17IkWIxAMlF2hjhNwODa9yjHjlNgHgPg+ICWRceQesScw1/TVEoH3RVQpwUy8OXd9j4ZH9O2ya+sKKg6X9OMOEQPb6ySBFrYzY8kDj5fUB0Rn+L3IWgy0AUOCPB3VVYAkjW95amv7ObqHn6yP2oIIfDkFfGoxX9p6I2udgJ8tQYq+mAr7wqChdVymYze+cQl1wAzTYGI6bzcnGCVMHwQ3vZ/Tq6Yn9vJMlitKd7ZU73ZR49+UP+0e+tR1Vd+iBdThAwC3Ms5bNdEH/670vBFEBSm5UhIAXOy3N/j5+6WJ6Ynpd790H4j7/MD0NgJncZPD1GNUJkuAZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KeLAVOberaYQy8ix7R60frjEgq4QlCl2dytMRD7FKdA=;
 b=c2PSBNTuAm/ms8DIZVG4cZV0cbZxY3zhrbwwpAxFMNiFpmuLqelVZ9CouAIBC57xd2MB17cMqne82r7soFW9Rt+Va6+/Sfh8b9F7ZhsTQCsMFay2UVbM9xIji+5iFJr11V0w1a6rwzgT8/vjFzO9DvYhUtTzNYg3UFjZ+/2o+StqXkZHdQednmB8H9Xvr5FdUsTul41ObtshAFvN+QPlmdCG6/zvV/dLiQ+LfbiJalBsBTno/hQQXKfdcMz0R1LBngd82OrcMwkEpxK71AQSLtfsVLCepX4grD19MMApPMWdhqFKXn7DgXlZb9kbr9Snqg+ybu+mv68DzRi12/vLow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KeLAVOberaYQy8ix7R60frjEgq4QlCl2dytMRD7FKdA=;
 b=ztVACIW/C8z2NEM1p0T5a9/ojiYlVrt2ylSSKoL+GEPOv850gnGjXJdKVUrr+60NIJrhzFre2xzOfo6asnfH4bfnOVtk9iiiB+VQEHwCLZU/1iQVYyH8uMW/mjZwPlmN7gNPKUjgVpC89Nf08MYKcnFzTCSuMV9Bj76wbOJDxPo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5320.namprd12.prod.outlook.com (2603:10b6:208:314::17)
 by SN7PR12MB7107.namprd12.prod.outlook.com (2603:10b6:806:2a2::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 18:51:46 +0000
Received: from BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1]) by BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1%3]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 18:51:46 +0000
Message-ID: <b0c18d15-fee0-4d9b-94c7-be7c0c273677@amd.com>
Date: Thu, 10 Dec 2026 12:51:42 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 07/19] fs/resctrl: Introduce
 resctrl_set_kmode_support() to register supported modes
To: Reinette Chatre <reinette.chatre@intel.com>,
 Babu Moger <babu.moger@amd.com>, tony.luck@intel.com, ben.horgan@arm.com,
 Dave.Martin@arm.com, james.morse@arm.com, bp@alien8.de
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 x86@kernel.org, fustini@kernel.org, tglx@kernel.org, mingo@redhat.com,
 dave.hansen@linux.intel.com, hpa@zytor.com, fenghuay@nvidia.com,
 rppt@kernel.org, arnd@arndb.de, kmehltretter@gmail.com,
 dapeng1.mi@linux.intel.com, elver@google.com, enelsonmoore@gmail.com,
 jlayton@kernel.org, seanjc@google.com, ewanhai-oc@zhaoxin.com,
 binbin.wu@linux.intel.com, nikunj@amd.com, ashish.kalra@amd.com,
 peterz@infradead.org, superm1@kernel.org, thomas.lendacky@amd.com,
 prathyushi.nangia@amd.com, kim.phillips@amd.com,
 ricardo.neri-calderon@linux.intel.com, darwi@linutronix.de,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
References: <cover.1794437052.git.babu.moger@amd.com>
 <e56839aa69cb287fb92a814403ac9b88ee35c6f0.1794437052.git.babu.moger@amd.com>
 <1552a999-ed6d-459a-ada4-635dd90dfcad@intel.com>
 <57a546ec-dee0-48a0-9f9e-74bb9c8bd979@amd.com>
 <ce77939e-8606-4050-b5e5-3d00e187c327@intel.com>
Content-Language: en-US
From: "Moger, Babu" <bmoger@amd.com>
In-Reply-To: <ce77939e-8606-4050-b5e5-3d00e187c327@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SA0PR12CA0020.namprd12.prod.outlook.com
 (2603:10b6:806:6f::25) To BL1PR12MB5320.namprd12.prod.outlook.com
 (2603:10b6:208:314::17)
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5320:EE_|SN7PR12MB7107:EE_
X-MS-Office365-Filtering-Correlation-Id: 586b1cb8-7586-4b4f-f6d5-08df56eea3c0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|22082099003|18002099003|10067099003|56012099006|261026121527099003|261021121427099003|261022075727099003|261102123227099003|261009223027099003|6133799003|4143699003|5023799004|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	u2tUTGRo5/ORJLAga6nmtrLyNFtdoCg5OSMVLnwohwuetueTySWVVIAmUfZdFJrO9dS0LciW8kOdeJO3yUd2BhvB1hTQCT5I2077pNqap1DOidbRoWWlfhqwgAp/YkvXED1NBgiH51ZLl2vmopoV8FBICKd00pH0YxOpkXnz7V2cefcPF3d6pyWl/tAY0W/Qh1kUOQwT+CA2mGQupYbpJfU+zlEie+m3gWSmv3gQB9sDuIXiynF7leoG7qzksyEa/rUfE4n2GHj9m/14Tzf7EsLZs0atK8ZLYvc6shIwjLgKjeYtePMt732Z/d7ljlLbHCT2nHEtGiUxW5XF2b1LiBOE9XB4xzfBIycb4vFI3Q3tn/ogM68e4EFHoBUNyGT9uY9Yc8IvIkMoFIUCj2zedXcV6u4yHZMbNllOLafsqcQBuokBWvasRMZeRiJzORwSIBStXOxG8rVixQy0o+CUPUc7wIhSiLUqLDsZo3RFBP2kabesMy1WaqcKxFdImYY4g3dg3qPS3WGGBPjN2ANdlpMUlBBxgcXp2hicndNvMCBXGNrFQjXZENsP4ej6S3mL5D88YprbbKrgHmwoLLcGuTWqjra/TdhK+hQ2dyJEX9UxzyMKJPSSw0BvpGBlZ6EyFpjxevHoeBkzj5ljXNe8AC7wGbs7tfVGdxyaAtmRzK8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5320.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261022075727099003)(261102123227099003)(261009223027099003)(6133799003)(4143699003)(5023799004)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SGRwQkpWcHY5SXRuY3hneGlzUmZWU2Q1V2ZGL0U3VUhjUk1nTkZtUUtNZzZx?=
 =?utf-8?B?cFVsNnZQc2p6R3VDcUZRdlVmVjVzbzVSb200Tk5hb0pNV0FlMitjcTllMGFa?=
 =?utf-8?B?VjRoYmJ4SVZRRFI1ai9NeExkNnhVOFMrRzhPQ3EwUGttTzMrT09TMFVmeEZE?=
 =?utf-8?B?QnlpWmRuN3JWVWo2ckV5YWpMWlNmUTVtc3NHT2tuaFRLUjNRVHFSK1RVQm5q?=
 =?utf-8?B?OFBnT2Y1VGtJdTEzKzlycW15MjZPRmkwdHE0ZFhySmhnWVc2MEFRdjlHeWtr?=
 =?utf-8?B?aVdaQkx4OUNSVWpmdmNIeEErNFJRVG85K0haTWJjM0VEWlZWWEdlU25EOE8w?=
 =?utf-8?B?dTQwSnEwL1dyRFAwaTNyRHZMb0NSSVVWMzNKQjFZOTEvNHc2Y09hUmFKaGhK?=
 =?utf-8?B?MUxIWmZKSWRpYW9VQ1dXeTJzTFFFL0JINS9BME8vV2NOMTZGaHRhMFBpdjdQ?=
 =?utf-8?B?eHF1b0p4amFGaGxPMlJPRUNhOE9Ha0VWS0VvckdIU201YzNUYmtOWDhqQVNP?=
 =?utf-8?B?R1paMjZIbFptaFhSeCtJZGo0anRQUlI2SkRydzBCc0JXR1luS3N5bUh4RWtw?=
 =?utf-8?B?YWZpTEF3VTlPK3hDbkRuRVVkTi9SQjZkWUFwVUROUmJiNjFMSXlYQ0syS1RP?=
 =?utf-8?B?NDFYMjF4WklHdnhnRU5xNnQwM0dkbHZ4L1R0SkRVUjExQXF3UkQ1VW5QREtO?=
 =?utf-8?B?YjRjaS8xYnpEenk4WFhZUFdnUllhQzUyQXdZZ09HbHRQK3BCeGt0a1cwM2g5?=
 =?utf-8?B?YjdUaml2b2ZmYkhwcHB0dnJpcEUrVzNxR2Z6L0wwKzJ1WVZZZFIycUthM3kx?=
 =?utf-8?B?MkFxdHc4bDJrY1c1UGFxZjdab1ZzVEhYTEd1OUlDd1Vrc01sL0l5by8wWndY?=
 =?utf-8?B?R3U2a3NJMXlpTUhmSTBtVjZMaVZGQjVmRkg1c3F0SEoxSHozU3RmRERkd21O?=
 =?utf-8?B?RWxraWFRTWlWYUxnbkk2L3ZScVNidzFNaUFIUjMzNWsyVnltRlNuNHVFbmhw?=
 =?utf-8?B?WmxkSWFpdFN1aDYxRE1oV09YL201UUdVV3cxNnFVYUhNWHJrMktVendoWUJT?=
 =?utf-8?B?SnV6MnIyRnRYWGh0WnFZc2lVS09sckNCRFlESzlqTkpXaERuUEwrYzFsSVVE?=
 =?utf-8?B?d3E4OTZNSTE2YkdIZjRrVWNvQ3FqN1hHb1JYR1ZLdVMxaXlmV0hhUHhLOXpF?=
 =?utf-8?B?enFFcktpWGRudmdNT2FjUWFBMDNiV1A4OXd5NjF4OWxLM2psVHlReFkrR3Ew?=
 =?utf-8?B?U1dpL0d6TnJ1b2h5dFIxc2Z1WHRpQ3E4ZHBHT0FmRmdZNU1zbnN0bFlYU3pZ?=
 =?utf-8?B?U2ZaUjd5aGJ6aGJQQTVjRWgwSUY5ZHZzNjg3SWVFaUxZVHhDMWFsRXl1SjFh?=
 =?utf-8?B?V2pObmt4OVIzM3puaGtXTUR4VlpmaHZYMk9Na1RHNVRFTk1PNCtWbnFhM1Rm?=
 =?utf-8?B?UzI1NU1rbmZlelViMjExQ1ExaWdLdUp3M05zT1JWUnhvTnFhZWpyamgxZVBH?=
 =?utf-8?B?UzJIejZ3VDVBQXhjQmRlczFrZlQvOEJDVy94eFpReFd1Rkw4dVpiU2VHbTRa?=
 =?utf-8?B?UDY4VnFvM2lycXJkOU8vcUhMbjNNTVI5QmlmMkUweTRUMGloZ3lHVGNwMSto?=
 =?utf-8?B?YUlkK2dJSW54MWJoYUZ3RWxaT2F4VndraTlDZEdKc1dnMS85Vm8yTlh4dmRQ?=
 =?utf-8?B?cnB0QzdoOFM1Rkh3UEhDYmJwWGpiZEFHcWdnNzZOSFdlaG1MQUVqUUVsU3hQ?=
 =?utf-8?B?REdwVnpZbTFWZ0FBcFFBSFU0NXZISDJsb0Q4a211RndHRHBLK2piZ21tS3VE?=
 =?utf-8?B?VkV1VzVPRm1MeFhIajI1T0ZBZERETFp0Q2JRN1NNN282Uk4xZ2VQVkZUcG4v?=
 =?utf-8?B?OXRrVkN5VHRERWRNejMxdGdTOER1bVJtdzViNVR2eUhtN3ZpOXhyNDRXTU40?=
 =?utf-8?B?Rkw0T1ptWlZ1bW5zemQwck5kZUN6Y1Bxbk4vZ0prb0tMY1RQVit3UFM1eWJ2?=
 =?utf-8?B?aEhDcmJEaUlrMVdjTlFCRXNsczM5Qmw2QWVmR0hRdnl2aXd0L1lhcnRQL3Rr?=
 =?utf-8?B?ZG1tcWxmUFg3eGpGeTJRc0Q0TFlBK25abkFUd2lyYmZFZ1UxeStGY2dSVlN3?=
 =?utf-8?B?MmlXZWZ1M1BkNXUzOS9nYkI1TXROM1FQejJVVjNCa0h5TXprNUpGRUF2WE1Q?=
 =?utf-8?B?N0x1R2dILzFkS2FWZERnMys0dVpkbmdLZXhKQnFXcEQyTVVmVFA5S1EwVHdC?=
 =?utf-8?B?c3ZNVjBjc0hPclhLcyszblR3a2NYem9lK2pEOHpDN0N1N1J4U2NDc1g3VWs2?=
 =?utf-8?Q?S7CCXfMsAD5SxI0yoR?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 586b1cb8-7586-4b4f-f6d5-08df56eea3c0
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5320.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 18:51:46.1661
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VkdKwzKoXp7fzD8vESrYZrOAeXg0FqpMnuWseFBv9KyICJeOPSXDHcMRsqHsa6J0
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7107

Hi Reinette,

On 12/8/2026 11:28 AM, Reinette Chatre wrote:
> Hi Babu,
> 
> On 12/4/26 10:18 AM, Moger, Babu wrote:
>> Hi Reinette,
>>
>> On 12/1/2026 10:52 PM, Reinette Chatre wrote:
>>> Hi Babu,
>>>
>>> On 11/11/26 2:44 PM, Babu Moger wrote:
>>>> Architectures may support different kernel modes that need to be exposed to
>>>> user space via resctrl filesystem.
>>>>
>>>> Initialize the resctrl_kmode data structure and add
>>>
>>> Could this please motivate why it is initialized with the particular values?
>>> On its own it is a contradiction since this simultaneously state that it allows
>>> an architecture to register supported modes but then proceeds to hardcode a
>>> supported mode. Apart from the supported mode there is also the other hardcoded
>>> values without any explanation.
>>
>> How about?
>>
>> fs/resctrl: Introduce resctrl_set_kmode_support() to register supported modes
>>
>> Architectures may support different kernel modes that need to be exposed to user space via resctrl filesystem.
>>
>> Introduce the resctrl_kmode data structure that tracks the supported kernel modes and the configuration of the active mode, and add
> 
> Unless some more changes are planned I believe "Introduce the resctrl_kmode data structure.."
> is what the previous patch does?

Yes. That was previous patch.

> 
>> resctrl_set_kmode_support() to allow an architecture to register the modes it supports.
>>
>> resctrl_kmode is statically initialized with the state resctrl starts with before any architecture registers support:
> 
> Needs imperative.

ack.

> 
>>
>> - RESCTRL_INHERIT_USER, where kernel work uses the CLOSID and RMID of the user task, is how every architecture behaves without kernel mode
>> support. It is thus always supported and active until the user selects
>> another mode.
>>
>> - ctrl and mon are the defaults user space sees for the parameters of
>> RESCTRL_GLOBAL_ENABLE_PER_CPU: the CLOSID and RMID of the backing group
>> are assigned to kernel work. They only take effect once that mode is
>> selected.
> 
> Please use consistent terminology: selected -> activated.

ack.

> 
>>
>> - rdtgrp is the group that backs RESCTRL_GLOBAL_ENABLE_PER_CPU. It always points to a valid group, the default resource group until the user selects another one.
> 
> "until the user selects another one" does not match implementation (it
> reads as permanent) or terminology (select vs activate).
> 
> An example that addresses the comments, please improve:
> 
>    Architectures may support different kernel modes that need to be exposed
>    to user space via the resctrl filesystem. resctrl needs to track which
>    kernel modes are supported and the configuration of the active mode.
> 
>    Add the kernel mode configuration and resctrl_set_kmode_support() for an
>    architecture to register the kernel modes it supports. Initialize the
>    configuration to describe a system on which no kernel mode is activated:
> 
>    - Mark RESCTRL_INHERIT_USER as supported and active. Kernel work using the
>      CLOSID and RMID of the user task is how every system behaves without
>      kernel mode support. This mode needs no registration and is active
>      until user space activates another mode.
> 
>    - Set the parameters of RESCTRL_GLOBAL_ENABLE_PER_CPU to their defaults:
>      kernel work is assigned the CLOSID and RMID of the backing resource
>      group, and the backing resource group is the default resource group.
>      User space sees these values while the mode is not active, and they are
>      used if the mode is activated without new values. They take effect only
>      after an architecture registers support for the mode and user space activates
>      it. resctrl ignores the default of a parameter that the system does not
>      support.
> 

Looks good.
Thank you
Babu
