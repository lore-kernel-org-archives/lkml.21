Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796990665;
	b=feayOo7Rtf5Y/bAvPmiRmUHUM0EOwftlbr/VtS+nbK/0LIV8ECOTGV08j4983C6E48na
	 iYlRhYLxrzvTRpciEbsdhaN+8OSUZ04lCjYHdMpHR1zxr1tOKVs+nvPNb4OnYlHUsUbdM
	 sjg0OMK+oAHzR2BG2F5ZEJ+9KNiCl5FSnzzzzqfhXkiAr0j6AdA3dImEg7qYQK/o6o3l6
	 FESzkqed8wkeTKkT9pcZrCepz3M/cOFVZfq40x6vOeKBBK1bw/P6HlP0v+x7drNDIrKEG
	 3OGZt/ufMONQ0WMGrzhsJScsmwVLm6hQIMeMzLaaoYcTRQRjbWMFVNknGCwOM4rXkKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990665;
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
	bh=pPz2vWbUvZOBHvh+7IeQkR1O2TmPcX74blLaBm03slw=;
	b=Q9iPm4RYoRHNflm2wyEwqewujyYo7Vwabqno7zhSa5LZK1TZhF5guZRwu80W9Uu9hMfZ
	 c/i2LnLzFrwb2sXt/VonMFocz51FYm/1mq436p19AVz40cehhJTQeLTdJnPsSn8yLHwPl
	 l3/RIW4WIhSy/k6K2mYaqbFYyZntfbyUqrZoJoionAl+HUhNk/f8D53KFtKV3pMi76+V+
	 Zt0Tzk0+cB56rDGv8E94Qx7Pak9DUA80K1jwCQZGRIzZl4NxT8VjI4ckrb5dTSpTwGS7X
	 VMxFbcp0eAT6GTvptH5gAE3RjA5xpmBkgiv4+6qRUpqtAcjLheHCBTjHGDt8lsEjGRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="Mke/oe2l";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.7
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013007.outbound.protection.outlook.com [40.107.201.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD561606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:04:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD561606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Mke/oe2l
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=peXupPDbASRpCpKthAa+tPnPNFx/XJ7FhR7NX3nFGKzYIPg8dNX5jNxCyT23c0DGo0CFQgifSpeRdgpfkZiQ+u0oV0IFZo+aamX9Cl58y6t9fkNCnyjLQ0D7+QHNMmfH95dq5DE5AA9mzXUzSBaUgMmPkkYcjjav7VfQjgXV04W5lM/vgiqixTwrJEegWsKtEYTKhebBaOKI7/tEkd5YTBr5pwb3g0FJCvXwgf0aAhSPWLcy29Bmgs0bviibePj189y1zjPHhd9nYu1hdWlZHEp7o3VQq4/3cpwLFEn+hWFEBkNMGsooNqgSLKrYLoANregnw5UEaR1ogVbJrIpeKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pPz2vWbUvZOBHvh+7IeQkR1O2TmPcX74blLaBm03slw=;
 b=OWwPLSRBcbqJ5HKyfjA/6x63408RSruIC0AvOr9lk/0J83c3l+p8KeeH8hGT5LtZ/eyzpAOoDYgYaj14Zw18Yhpdx4RFD5h1sviOTmVJGrfhW1nMEoH3W34ujeySNm1VEC3/3DApBjsMXLBQs95E/ulnRBcdVtLH+ECCyjLADvoX0EDc1Uk83embsYhjZHlLMJQWTj2sCODsR6AR+/K5hLYIIAmlP0sD00RYIhiDm52vIO2nu+uukHjvbqel/Chw9yJcqCfcuJhZlqXu3sTBt85komjvYOdK4Sj4vjNpEFMr83IHhauKAX5npHUKGVRNirZOTq3cICc/KOAOfIY/CA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pPz2vWbUvZOBHvh+7IeQkR1O2TmPcX74blLaBm03slw=;
 b=Mke/oe2lZN5qTojIQqRuVHoulyaJxYKPFChLGgMIVNWgPJayI7FRma/JwfsgbDHUg5JWQWUiIunxWSs0OgcxDPH2W30TiqWDcWeohWVIJMVAfwnIsqyHjOjOaKGYe2TDmh8O/x9T6iaiM7JxPVhrnTi5ShH0ENkJ9QN6T6zGuIU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from IA3SPR01MB72172.namprd12.prod.outlook.com
 (2603:10b6:208:715::11) by DS0PR12MB445413.namprd12.prod.outlook.com
 (2603:10b6:8:3de::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 12:04:22 +0000
Received: from IA3SPR01MB72172.namprd12.prod.outlook.com
 ([fe80::9da8:db43:9b9c:5aab]) by IA3SPR01MB72172.namprd12.prod.outlook.com
 ([fe80::9da8:db43:9b9c:5aab%3]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 12:04:22 +0000
Message-ID: <af173a80-4717-440c-8cad-2383e3639f4c@amd.com>
Date: Fri, 11 Dec 2026 13:04:17 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] mm/page_alloc: fix lazy memory acceptance before
 watermarks are set
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Tom Lendacky <thomas.lendacky@amd.com>, Farrah Chen <farrah.chen@intel.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 pankaj.gupta.linux@gmail.com
References: <20261130172641.237214-1-pankaj.gupta@amd.com>
 <axIk68m_nFeAKFij@shutemov.name>
Content-Language: en-US
From: "Gupta, Pankaj" <pankaj.gupta@amd.com>
In-Reply-To: <axIk68m_nFeAKFij@shutemov.name>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR2P281CA0019.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:14::6) To IA3SPR01MB72172.namprd12.prod.outlook.com
 (2603:10b6:208:715::11)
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
X-MS-TrafficTypeDiagnostic: IA3SPR01MB72172:EE_|DS0PR12MB445413:EE_
X-MS-Office365-Filtering-Correlation-Id: 43113e0e-43e1-43c5-a7e6-08df577ee47f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|22082099003|261026140227099003|260925022911599003|260925021911599003|260925021311599003|261022105027099003|10067099003|261021121427099003|261102123227099003|261009223027099003|261022075727099003|261028144727099003|261026121527099003|18002099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	kGIM1SEk+Va2kE109qExBZrr3AzshCRM7mnKnL/1BSVW0X2CcNFl3YDslCkRZGT9OeS6VzoDkEpelokjFMAN9OpYr2sgi3QeSRLSLxj2PjNxSLmVNzWwqKKBanfU9HsG7HRxwct4Us+ZKNo6p88ESq6Uh3rQP7pRF8M4bQ4n7GWoeSw0Onhl/dJ9yzBNUXy/9ek0EUnRck3oMZuY5USx+aMVPCs6tZHfclXJ+LSk/mXMO+MlnblfFbAA56hq/wg5drzDzrd7nCIDzjcsQ2aMCTVzJhnkfBVW16e1N12RopYD+ufeY7RDQLdcg1zSnjmYS5GSgTLPYRCWQ5pxuTtbC6Dtit8kG0y4fJNSSyUaL4Xj4+LPwvNeggow6Q+24B/ELztpa79KKSt8idkmKvVJ3WIprPAdzdy8kEtjlBLRuHKBz53VZ7c4UVdx4wrtP1tUR3IXmspdREY6HqvhcofPf8LC/cIsrT/eGkt1kZLYhPLP868oEmqquoiEeJjAOBu85aZe+qq3UU6C7oIgp2JYQ6wT1s130oUWCNtbOXD0bNPMcRGy+8Rrdgg4VBwpfs7a5NK2zHOsCyEV6B7hW+l8kO20LEO65aIcwgqwgRvik2Oql+zLlQJLP/FYVypMc0sqBcnrIkqhjxverFgMb173L810AT+ZnGM8FPKdvxNDItM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3SPR01MB72172.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(22082099003)(261026140227099003)(260925022911599003)(260925021911599003)(260925021311599003)(261022105027099003)(10067099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022075727099003)(261028144727099003)(261026121527099003)(18002099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?b0RFV1REZXIydDJUMUlDcUp1emVrc0swMWdGbGZ0c2JwQzFNemtEWWRIOWtU?=
 =?utf-8?B?dmRxWmkzK1JjWEdRdFlPNDdEVGFYb1NSMGhmYlpVbUFFdmphekNNYUFJK1g2?=
 =?utf-8?B?TWJKMEVDTzNKM0o0K2I2bktzQUdMWjJ3R2I3L3c5R09LVWduSExsWUIxSmoz?=
 =?utf-8?B?TG1DWU52bW9qUlhlZkNXdklybUhWM21QNWUxTFRpUDZQdkFYTVcvbmRMNCs5?=
 =?utf-8?B?ek1sSXNUTGcyNWhzUk5qUmkzVi9WNWNISDIwYWhZL1FocDdrT21wMjF1d1Qy?=
 =?utf-8?B?T1F4UnZNd2QxZ3Nha3c3NDVpYlh4dXJjaHY4eUVIeFlZVjlWdzY4OWpxemZH?=
 =?utf-8?B?bmdDUnpzZDhDK0JjQ3FMUHdwemkrUTgxMkJJVG8ram5SdWM1L2thREx1bUxJ?=
 =?utf-8?B?TXdpYzZDcFFJUzZwdzlFYWJvRnN6NE8xL0JRVmwxSVlUUWFiYnFFWFo2Q2Z3?=
 =?utf-8?B?VkFabFJwZXh6VjJSSFEyYWMzd1g5VWxzTU1ZaDZ5cTF2ZzJ1R3c3MnI0RWhp?=
 =?utf-8?B?TjRjZmhRU1dSWmpId2lIdUxSTUJvM0VsNHJWZytncFZjWHMvQXpXQWVYOTZx?=
 =?utf-8?B?YVExZUxaTjVkZ1ovcDZ1bkZxYWY3YnZFUmlkbTQ0UWdyQ1hWdHU2OTBlTDFN?=
 =?utf-8?B?TVdSV3h4Y3pDUE9BRlJjODlNTWxMcWhYUlZGMS8waGJmdmlseTRQdnp3M3dv?=
 =?utf-8?B?UE93YzBWMnlEWkJBT2gvWGpjRTJvUFNKSk1NclN6SHg2MEVmMWdRb3BHdFEx?=
 =?utf-8?B?cHY0Z0owaWViU1NmVUFZV3JmaGFMbXhTYndOcGRySHRidktTRTNlcXVHd3Bi?=
 =?utf-8?B?R2NadDMyenBuZmxTUVBVOVpwY2tFSS9QbTdNM2JtdnF2dWcxZ21vZytmNWV1?=
 =?utf-8?B?YUx4MDBqaldIcFdLUjFYd3NBZ2l3WEhCRTR1RHZqQ1gwQTNkM0lMQ1JYUHh2?=
 =?utf-8?B?QW1JYndwNVJuZ1lpY2thRUxCSTRvZE9oMElPMnRyR1NmaTFrSjUwTWM1SFRL?=
 =?utf-8?B?NXJxcUFMcFRhbDhQMDBnQU5iMkZkNVllQlNTcll4emxtdCtuQjVDcFQ1b05q?=
 =?utf-8?B?RmdFK3NEcXk1RW5RcTEzeXhBTWhPVWh6L3Rxalk5SFJzUlVDc3QzUHArVmdn?=
 =?utf-8?B?QWF3TmpwY1hlRjRXMUJSemZLTm9rei9NQmFxSFZrY2Q0d1htL3Q2UDNKcHJv?=
 =?utf-8?B?bUFCRlRCOWFRbjY0UXpJWFRvV25iVXIvRGs2MHBEVkFIb0x1OUpwSld4eDEy?=
 =?utf-8?B?UW9lUFdxeTQ0U3FzZXpacDIzVTA4NTNoc3BHQkYyYm5qdjlIbVBTVFBkZVN4?=
 =?utf-8?B?cG1ZalA3L2NQRlJ3cTJXK3JYSGM2N3F6UzYrbmpscU5QSmdUcnhDVWJabUd1?=
 =?utf-8?B?ZXRpaFBsSzUzUjBOdmV5RG52TlQ3cW5IZm1UYWRIM3V2VkFEdlBpMHFabVVp?=
 =?utf-8?B?Uy9UOVBiVHpnWnFmWlNVNVVobkhPQVB0SEtqNm1WN3EveHJHbGhLdi9yQ2ZS?=
 =?utf-8?B?WkFDMjlpenMzSjJWZHFtSUw4RTNESHU2Wk5URHBzcS8xdnU1MjE0RzJyQUNw?=
 =?utf-8?B?Z1ZZdWRMT1dtdGZldFJycGdNTmJjdGxNLzliN2YyVXlvcjFTUjNLQkUzT2JE?=
 =?utf-8?B?SlRQSFBRU1dyYW13Z1RucmZpVmZRMmVwcnRzaXR3UkFtajFJMDNERkZ2WTBU?=
 =?utf-8?B?RDFIYjhXM1VQT09BOGlnL092dDdHdzBNWkpHZTlZOGpza3RpZlJJcG51NDFl?=
 =?utf-8?B?ZVRBcDdUemhxQWlVZnZ0aktXTEpoU0xPTmYrdXJhQThDUFB0UXI1bHFVU083?=
 =?utf-8?B?NENoQldWVGdiNVp1RWhpSWEyR2RFM0ZPSXJiQUxLd3ZPdlVjNmtueDBLbXhh?=
 =?utf-8?B?N05KR09nc3NvUGt4RUU2VjViejhIbGNtbEFyZEZ4b0s4dURoU1lLWmlXWDdk?=
 =?utf-8?B?L0dEbXhudU5pZTF3RU44NXp2VTdDK1YxZEZMNUdiaXB4WDhGNW50Q2VzRm9p?=
 =?utf-8?B?TnFDc2gzRDA4UG1xTzRaM3JOWkNYY09LemxNN240enNwQWJaWjdhUFMvRHZu?=
 =?utf-8?B?NXJqSnpQaG9FQ1ZWL2gzQms1SlF2Ui9ob3pCS0dGbUVxeW94QlFNSjFyVnA5?=
 =?utf-8?B?d2pOM2xiM1BsQmxUNVlMM2pPeW5pcm1mS3U1RDZyeVNpb0dxSnhIWjlBTCtN?=
 =?utf-8?B?alpyT0JITGJ2VU0veUhQdjlMSGRYbUdEdnhoellQMmduQmUvZFhXSHpTb24r?=
 =?utf-8?B?NjlnUG5iTDNMWjdSUGlmbUNmbG9zOTBrbUlzNzhqNEY0RkMyV3NmeFRoR256?=
 =?utf-8?Q?i6iJ27Xe7NLfX5GWRI?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 43113e0e-43e1-43c5-a7e6-08df577ee47f
X-MS-Exchange-CrossTenant-AuthSource: IA3SPR01MB72172.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:04:22.1882
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OPBRPjTFVjxkhiQxDShoG3HU6lYMdYsA9+yU9Zvd/TteC8eqG05SrqLAFLEONsvLJiRpqp1zhLfQx372uuigwA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB445413

Hi Kiryl,

>> Lazy memory acceptance should accept memory only when it is needed.
>> Since commit 800f1059c99e ("mm/page_alloc: fix memory accept before
>> watermarks gets initialized"), one MAX_PAGE_ORDER page is accepted on
>> every page allocation until the zone watermarks are set. On a 19 GiB
>> SEV-SNP guest this accepts about ~14 GiB during boot and hence reduce the
>> boot time.
>>
>> Patch 1 renames cond_accept_memory() to accept_memory_to_wmark().
>>
>> Patch 2 accepts memory before the watermarks are set only when an
>> allocation cannot be satisfied.
>>
>> SEV-SNP guest with 19 GiB of memory, memory left unaccepted after boot,
>> before and after this change:
>>
>>               before      after
>>    4 vCPUs    3.1 GiB     14.7 GiB
>>   64 vCPUs    2.8 GiB     13.9 GiB
>>
>> This also reduces the boot time of the guest.
> Numbers looks iffy to me.
>
> The table puts the difference at 11.6 GiB with 4 vCPUs. At 4 MiB per
> allocation, that is about 3000 page allocations before
> init_per_zone_wmark_min(). Where do they come from?

I counted page allocations and accepts until init_per_zone_wmark_min()
with a debug patch. SEV-SNP guest, 19 GiB, -smp 4, without and with the 
series:

                                       maxcpus=4 maxcpus=255
                                        before   after     before    after
  CONFIG_DEFERRED_STRUCT_PAGE_INIT not set:
   page allocations                           771        765        
  3475     3487
   pages accepted (4 MiB)                    769        5              
3473     12
   nr_unaccepted, Normal (MiB)            13968    17024     3076     16920


CONFIG_DEFERRED_STRUCT_PAGE_INIT=y:
   page allocations                           771        795        
  3471       3475
   pages accepted (4 miB)                     268        4              
597         11
   nr_unaccepted, Normal (MiB)            15968    17028     14580    16924

> I traced kmem:mm_page_alloc from boot on a KVM guest. I see a few hundred
> page allocations before init_per_zone_wmark_min() with 4 vCPUs and about
> 1,500 with 64. With deferred struct page init, most of ZONE_NORMAL only
> reaches the unaccepted list in page_alloc_init_late(), and after that
> there are 72 allocations with 4 vCPUs and 592 with 64. That is 0.3 GiB
> and 2.3 GiB at most.

You are right the deferred struct page init reduces the impact.

My v1 numbers were with CONFIG_DEFERRED_STRUCT_PAGE_INIT not set.
With it enabled, 1 GB (maxcpus=4) and 2.3 GiB (maxcpus=255) are accepted 
before the
watermarks are set, and the kernel part of boot (systemd-analyze) goes
from 2.9 s to 2.3 s and from 4.2 s to 2.5 s with the series applied.

> The number of early allocations also grows several times from 4 to 64
> vCPUs, but your numbers barely move.
Both rows had 255 possible CPUs, as mentioned in my previous mail.
>
> Could you show where the memory gets accepted? nr_unaccepted at the point
> init_per_zone_wmark_min() runs, on both kernels, would tell how much of
> the difference comes from this path.

That is the "nr_unaccepted, Normal" row in the table above. I will send 
v2 with these numbers.

Thanks,

Pankaj

