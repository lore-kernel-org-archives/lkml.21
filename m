Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797289178;
	b=BHdQa68eYsALqBMm+iCG29rQz298wH+OkU7VYZmWoUaYrFHHZfMPZmF2bLoeY7hvYqvG
	 LHV8z9emvfFgFMayZvMFIz2L2yF0PIu1BIxAu4W9Noldr3AcbDDOuF7EyXif631vVMyxP
	 TfN9S22nGwro22rN2AcBveQKjjHw9/STrlhvPDTfAb7255ifqkugpQX9JafTBQxm3+KG0
	 GNtv6AM0h2fpMdl4M7/Jcs7yu3c2BlTqwBiB8XVG/TwVKpCZKnnAXiMRYP9Q23jW2SpKH
	 zEYZCwY0wW27p4WqEoyLNvkXIrXmreeka2uBW6lZcK6XrFjSFH7ypo5+I4S4xfuVBiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289178;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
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
	bh=T7LzNMqh59jH+J+2268xF15mnI1wnPSD12NNkOLz+2U=;
	b=ysfIWLHjW1u8hW77p/L4+gUn4sBRAzCDk/Y0SGSctgK786n3CSihdXDWLZgR6sTDjq2Q
	 omssUpmABVNq5uZEGWUDimOy5UloDJgFOZzvWybnJgEgrgVYUTYSlwpWwSEH/DyOWAzRU
	 DGZN6AW4NUoAZlM6XHuJiIgOECqM37rgTC0J24HA4J3dyyEHbwst4jhw/jkS2uZA02CYv
	 KKeVwpLU6tzHLSX4r86s9H57zYy3JI1DBoYAVcX8NapDIeejyoKyq7N+fR5lmRsgZr15n
	 s9EgfbYJQMELDNRD/3L0L4B9toij77lV6EYus+DZqjHRRHMgNYLDqpXhN9IiV5qGYiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HoZmvvug;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.12
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012012.outbound.protection.outlook.com [52.101.48.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F0A9606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:59:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F0A9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HoZmvvug
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DLwd0NmETryJM+YiVOoD8vFgFrabht/gRkNIbKzgS28UMTS9zvihqxv+ZSBZ9J5uLw4Y7l5VKwPfeFR7R3l04RVoMHp9PP6lLbfCpjzMZHMoD8qSi4Vz1FSe7tDZYHTUh26HRWVBhELo3s6ykyRjiPny6eqadfX5V63VGxEmR/fUn/TommLTgZ4kpGidfI0TUePVJ31CF1Q7erkZcWdERIh2JtMwnDEae3isDf3XO6wMThy5U1zrrv6P45P/hH/+9idU1L7K7qoX6Mradi3tJ5MYasb2FGBX+Or1yYnLakWpNOstmhEW3pphnzZAl3XVxhbtZS+ktTe4Z5ks7ZTHtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T7LzNMqh59jH+J+2268xF15mnI1wnPSD12NNkOLz+2U=;
 b=LflmgMF+JKbNKaza7XJwIzTRvUqwI6ZkncJL6s+yY1QWQN3ovf2ax2LWwaLGElHwtyHTZaJ3dGhxd5KsMs/0AyNi9BkBycrOQolTWtB9BxffYTE9GrrQsEt3oQdcs3dXaBolbeXqsCVoQsYyzmFo4fv9DTO4aLAxc65KIWKn36L3i/qEeNWzBOw2AAASB0Tq2R/gvZ9auPrA8YPe3ANAUimThpCfvELSzpk7XMZnmJKU29e0dgNE89LLGaoIKiZvEDChKxa0SDCfxd27NNOr97ov9bCslZj3aIjyaRNhtkaNWMorQVv4zlYKF22fcbWlA6ElZaTFR5yc3IZL6K3lXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T7LzNMqh59jH+J+2268xF15mnI1wnPSD12NNkOLz+2U=;
 b=HoZmvvug363I9Vh/i3j20Q9VwY0n4sOOTV9RGLi2p7BYCLqeD+U+qed90SjeYlzIyR1KLjI8c6MO7k9YmNvl49tmvREmxPnotB+59HVUDzCf3/HXBwbfmckua0p39wxA803SDAScNNABESqlJ/bUSrprjS4iB5SVttD2clUbxe4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SN7PR12MB8131.namprd12.prod.outlook.com (2603:10b6:806:32d::12)
 by MW4PR12MB7166.namprd12.prod.outlook.com (2603:10b6:303:224::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 22:59:32 +0000
Received: from SN7PR12MB8131.namprd12.prod.outlook.com
 ([fe80::c2dd:62c5:67fe:aa46]) by SN7PR12MB8131.namprd12.prod.outlook.com
 ([fe80::c2dd:62c5:67fe:aa46%6]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 22:59:32 +0000
Message-ID: <b1ae93d9-b293-4413-9cd0-dfb909900901@amd.com>
Date: Mon, 14 Dec 2026 16:59:29 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8] x86/mm/64: free the gap between BSS_MAIN and
 BSS_DECRYPTED
To: Borislav Petkov <bp@alien8.de>
Cc: Hamza Mahfooz <hamzamahfooz@linux.microsoft.com>, x86@kernel.org,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Rong Xu <xur@google.com>, linux-kernel@vger.kernel.org
References: <20261124010635.1299890-1-hamzamahfooz@linux.microsoft.com>
 <20261209204853.GCaxm-tQya4Ee5wPd5@fat_crate.local>
From: Tom Lendacky <thomas.lendacky@amd.com>
Content-Language: en-US
Autocrypt: addr=thomas.lendacky@amd.com; keydata=
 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
 WiyqywZI5g==
In-Reply-To: <20261209204853.GCaxm-tQya4Ee5wPd5@fat_crate.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH0PR04CA0060.namprd04.prod.outlook.com
 (2603:10b6:610:77::35) To SN7PR12MB8131.namprd12.prod.outlook.com
 (2603:10b6:806:32d::12)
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
X-MS-TrafficTypeDiagnostic: SN7PR12MB8131:EE_|MW4PR12MB7166:EE_
X-MS-Office365-Filtering-Correlation-Id: 2b3561c9-ebf9-4fc9-9fe4-08df5a35ea54
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|7416014|22082099003|18002099003|261028144727099003|10067099003|56012099006|261102123227099003|261026140227099003|261021121427099003|261021123027099003|261026121527099003|261022075727099003|261022115727099003|261022105027099003|261009223027099003|5023799004|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	asSDB76BaWKqkSAutaaHuoiuRJU5cB5MGDePWhGQPTGkj9SjiD6atV9NHNuTVWHrLoEzjZNGFS8w8gBZMyOmrkbKHeRgAnzJik6v3VYVnfoVljOg89iUnVU1K2xkpz8s+gaXSAwrIDS1J9VNwszWvcvGJBS7espJ+XKIe5TGSrOJOheKgdpnum8zZ6QSk/dZv6KnCLHq6w97moE2eUViCk78sczjsi9Kb1WjTl75ro8E4wK52UxKUDDTvNihKo8IjCtgb3ju7+tZl1wm5S3n+ejK9P7elztMq7kIdYN6PGdYcLLBELVycXlBlz0LTHmfvNBvD4/kj+oqEgSzZeGqZ+MTvzWfD3GGYki2omqmi5W+XpTSQTn4Ou/3AizuDMr/2762CNGbWeR7/uO6u4M88jQGicf6da8JPU3YI12BHx9yS8qaN8PUMm0KyVCbpZ9yvb0PqYS7n1q1k3pEq/vUlHwgibbtw1886ljimZIVJlTI8Xygrb8mdOS4AkGjhLiEaZzbpwgLr4NzVZIkZvUhlSttEaTy6Gp/oPzzM53kHqV2lcYytY+Vk+AKMAsLEoKQIAgJqaHAby7mnFDLGSco3dxA1x4AfLL9g5aE+hT1zTDyZ/o2xGJ7kyld3Uqtb1A4tAFIOfzOE0ZM6DNipNlQMUNmIvt8SJXjWoeDryDOBf8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN7PR12MB8131.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(7416014)(22082099003)(18002099003)(261028144727099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261021121427099003)(261021123027099003)(261026121527099003)(261022075727099003)(261022115727099003)(261022105027099003)(261009223027099003)(5023799004)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UUtBTnNHaE5Od0dRbTBQNGNjdmlPWVRrRG5nWmRuVGhRS1R5TGoxQk5SQVRG?=
 =?utf-8?B?OFc3RHZraXFXbVJOcUxsVDVKNE5jcEdMSk0raTdxRlFyVERoNStiaUhYcERK?=
 =?utf-8?B?MFNuamJxZ05MRlJBMi91dHRva1lMRTFTTmRZbGkxaWZXT2RSU2tRS081dDkx?=
 =?utf-8?B?U0lQanhqM1NGV2RiSDZmQnlVWFZnYVBHRWFhZkk4bmZjRzJxOXhkekw0SFVE?=
 =?utf-8?B?aTJmeGRyLzFTb09scmhETDJuRFhZbjdPZUJ5VHFPNE9WR0l0bUpHMGNsTG9s?=
 =?utf-8?B?ejU4S2FnaHBvZEpLMlVpVW80SlhIUTVYVFRjNm1CVHJwckdMNXBMNERTZEJQ?=
 =?utf-8?B?bXJZMk9KQVhLSmM1Nlc1SFcwU082anl3MitnT2U2Z3BKbFhyLy8waXM4R3F3?=
 =?utf-8?B?UG15QlFyaGhNU2VLYXNWbGlaSlcvRC8wMkNWRUR4OWRUU0pZWnR6VmJVNDBz?=
 =?utf-8?B?VWxHcThEZCtIY0dQbjNNVmRnb1doYVJ5eGErZGFiSnBYdmVKNEZCczZyVjZZ?=
 =?utf-8?B?V25RdUc3K3kxamtoT3hMZ0V0RXh0NDVDUUFVYUgzbDhQZmpybWZrZjBITVB1?=
 =?utf-8?B?cUVYRGpvQi8rd3V1WEIxbGJIUVRYYWE4Mngzb3I4d2FTMzRJdXBVQUQvVnR5?=
 =?utf-8?B?WDJqcUxqSncyWWFMRG00TW53S3dDQnE3QVZFT3l5RDZMUnpMWEZhQ0t4eTJ3?=
 =?utf-8?B?VkhtWThtdnkxWFg5d3JSZ0F1NTZvNk9wQSt5Y2VtOElKRkhFcFY2ZVVNazd5?=
 =?utf-8?B?WHBidWlHTkg0VmprYjV2dkFvQVE0eEpvVklUQnJzcXcwMUNocFZoY1AvNU5C?=
 =?utf-8?B?WkFnN2o4cHNvWXRTTWk5OUFKOTUzUnM4dVM4VlhGaVpFY0FUcysvajljaWt5?=
 =?utf-8?B?T1VpL0tZVHVXNS9ucDBieGZGeXQyQzNtbUJZZmdZNFNlVnRkdmY1WE4wUy9p?=
 =?utf-8?B?NHBUbjE0b3FNeUtkNzhGQUZDOXZlQ2EwQW9kUFQ0bHcrZzlOMnV4eTRDTE5I?=
 =?utf-8?B?VVZrUHd4dUNhdWZGV1BiWjAyL0xiUEd4UjVaUS95THBjMnlGd3UyanVrUnc1?=
 =?utf-8?B?YUJTQ3JnN0s1ZTU1S2M2ZDdsMnVtMHpsN0F0L3JMMDl1NGxzenc5UG9BTTYx?=
 =?utf-8?B?OUNIVUFUNzZIcGVFMEpFSTRsam04eU5HeWNxeDJRT3NRbFp3NDhFM0lOV0JI?=
 =?utf-8?B?Qm95eURBbkxIMmFYYmFRcmsvZWlxQUhqQXpnWUppMHJrcXZLbmJTOGNUeWhT?=
 =?utf-8?B?UVZ3Zk9ta3BtU2RIMWltcVV5SEtvK0hpMmxLaEw5U2VRM0drT1laWGl4STlv?=
 =?utf-8?B?RGYyeUh0dm9OOGY2cGZyWW5waWROTnArcjRYSWlvOE8zdDBFN2Yza1FMWW1W?=
 =?utf-8?B?TUZ0Ty82RExpbzFhNDg1UnY1ZUxleW4xbDhpQjVsMU5Za3N0TlNHSk9WU29m?=
 =?utf-8?B?elBEK2lXN1dtYyt4SGR5ODltbDZQMTBTblo2d2pXTG9UM1hvSzRVVDVmVTdJ?=
 =?utf-8?B?V0hsYmhxcFNPcUlOblpmR3V0L0pkRmN1eGNVVjFRQnV3RU0vbWUxRlMrbnpG?=
 =?utf-8?B?SnU4dm0vZnNSZGpnRHZ6dE5CL3dqWFJGL3VkcGI5UGRLM2xpN3Y1SFFhWDV4?=
 =?utf-8?B?TmxvdmpNNS80QmlTVGJSZGZISm5VMVU4YWdsTnMzOElBZnowMkZjS0FrNGxZ?=
 =?utf-8?B?TW44UEQ5Q2Flb2NiUWg2S3BBUU92UXI2dFdWWWd1ODlEazRVWG5jMVF4d1JZ?=
 =?utf-8?B?ZGZLYlA3dG0wb1ljd3hUdkpHNmt2bTdjT3E1VVg0MmtyNFN0ZGJ0R2ZqNkdJ?=
 =?utf-8?B?ZzE2M1lWdkRJR3NKM2VEUVpWbmJvTmNPTlZmTGtDUXh5bGkrY1dlUFNpelBV?=
 =?utf-8?B?d0FSQ3dKTWJpdkh1ZUhwbG54YnNNRDF3bjM3K00wdFB4VUZRemJveldRU3hs?=
 =?utf-8?B?OGRYVHEwSlVndzNVa0xzZUZTVnpqdHp6a0lTWDBudTYwMldXSVM3SVZ0SlVN?=
 =?utf-8?B?ZEVLdXJjamZERGRvcDdLSEY3QzFUUTNmMHhuMXY5SS9GMUJ6OElhZHRrYjlw?=
 =?utf-8?B?dy9xYTFuNWczOXFmaXZRL09vSjhMZXR1ZklKT3hMNWtTQkFWYzUyUTRzZ2Fw?=
 =?utf-8?B?dDF3Wmx6SjBsV3Y3WFpUT0tHTDRza2VJVFFtU2tkYnFGZDcxRDBkNHFSVXNk?=
 =?utf-8?B?cW5USGY4Y3hhVWVkSUw0TW1jL3VJbFlUTnlJcTJoQVlFODQvTG85bjBGY3hx?=
 =?utf-8?B?ZloybVB5RDRZMHBpTXZqaHFFSEp4RGREUklvVnJkVENhejJtMEp4VmNBRzNx?=
 =?utf-8?Q?X0S3xhLREqOKSLgQYd?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2b3561c9-ebf9-4fc9-9fe4-08df5a35ea54
X-MS-Exchange-CrossTenant-AuthSource: SN7PR12MB8131.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 22:59:32.3211
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: r3Y+lgkcI9Ss/HhINKk+9kZpgLmG1MfCng2+SstANb0PbNIkd2bQgBwZn4elB/mhIgi07kfiPa5W9K7nUqkO6Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7166

On 12/9/26 14:48, Borislav Petkov wrote:
> Hey Tom,
> 
> On Mon, Nov 23, 2026 at 08:06:35PM -0500, Hamza Mahfooz wrote:
>> With CONFIG_AMD_MEM_ENCRYPT=y, BSS_DECRYPTED puts .bss..decrypted on its
>> own 2M-aligned range at the end of .bss. When SME or SEV is active,
>> sme_postprocess_startup() clears the encryption mask for the whole range
> 
> isn't your SME "cleanup" removing all that code along with the BSS_DECRYPTED
> gunk? :)

No, the BSS_DECRYPTED section is used by SEV guests not the hypervisor.

Thanks,
Tom

> 
> Leaving in the rest below for reference:
> 
>> in the early page tables, one 2M page at a time.
>> mem_encrypt_free_decrypted_mem() later frees the part of the range that
>> isn't used, re-encrypting it first if needed.
>>
>> However, nothing frees the padding that the 2M alignment inserts
>> between the end of BSS_MAIN and __start_bss_decrypted. Kernels that
>> support AMD memory encryption, e.g. distribution kernels or paravisor
>> kernels running inside confidential VMs, still waste anywhere between 0
>> and 2M - 4K on every boot, on any CPU, depending on where BSS_MAIN
>> happens to end. e.g., built with GCC 16.2:
>>
>>   .config                             _end - _text  padding
>>   x86_64_defconfig + AMD_MEM_ENCRYPT         44.2M     616K
>>   Arch Linux 7.3.5-arch1-1                   60.2M    1160K
>>   OpenHCL paravisor, x64 CVM                 12.1M     196K
>>
>> Mark the start of the padding with a new __start_bss_decrypted_gap
>> symbol, it ends at __start_bss_decrypted. The start can't be derived
>> from the existing symbols, as nothing marks the end of BSS_MAIN.
>>
>> Free the padding at the beginning of mem_encrypt_free_decrypted_mem(),
>> which runs on every CONFIG_AMD_MEM_ENCRYPT=y kernel, whether memory
>> encryption is active or not. The padding lies outside of the range that
>> sme_postprocess_startup() maps decrypted, so unlike the unused part of
>> .bss..decrypted, it doesn't need to be re-encrypted.
>>
>> Signed-off-by: Hamza Mahfooz <hamzamahfooz@linux.microsoft.com>
>> ---
>> v8:
>>  - Go back to freeing the gap from mem_encrypt_free_decrypted_mem(),
>>    like v5 did. It is called on every CONFIG_AMD_MEM_ENCRYPT=y kernel,
>>    so there is no need for an #ifdef or for a !CONFIG_AMD_MEM_ENCRYPT
>>    variant of BSS_DECRYPTED, and only one new symbol is needed. (Boris)
>>  - Free the gap before re-encrypting the unused part of
>>    .bss..decrypted, so that a set_memory_encrypted() failure can't leak
>>    it. (Sashiko)
>>  - Explain the problem in the changelog, add measurements and move the
>>    testing notes to the appropriate location. (Boris)
>>
>> Testing: x86_64_defconfig + AMD_MEM_ENCRYPT + kmemleak +
>> debug_pagealloc, booted in QEMU/KVM with pti=on, pti=off and pti=on
>> debug_pagealloc=on, and in QEMU/TCG emulating an Intel Skylake CPU, where
>> PTI is enabled by default. Each boot ran two kmemleak scans without splats,
>> and the W+X check passed:
>>
>>   Freeing unused kernel image (bss_decrypted gap) memory: 1948K
>>   Freeing unused decrypted memory: 2036K
>>
>> Also, tested on a CoCo VM running on an AMD EPYC 7763v which generated
>> the following print:
>>
>>   Freeing unused kernel image (bss_decrypted gap) memory: 184K
>> ---
>>  arch/x86/include/asm/mem_encrypt.h | 3 ++-
>>  arch/x86/kernel/vmlinux.lds.S      | 2 ++
>>  arch/x86/mm/mem_encrypt_amd.c      | 6 ++++++
>>  3 files changed, 10 insertions(+), 1 deletion(-)
>>
>> diff --git a/arch/x86/include/asm/mem_encrypt.h b/arch/x86/include/asm/mem_encrypt.h
>> index ea6494628cb0..c9722be2808f 100644
>> --- a/arch/x86/include/asm/mem_encrypt.h
>> +++ b/arch/x86/include/asm/mem_encrypt.h
>> @@ -112,7 +112,8 @@ void add_encrypt_protection_map(void);
>>  #define __sme_pa(x)		(__pa(x) | sme_me_mask)
>>  #define __sme_pa_nodebug(x)	(__pa_nodebug(x) | sme_me_mask)
>>  
>> -extern char __start_bss_decrypted[], __end_bss_decrypted[], __start_bss_decrypted_unused[];
>> +extern char __start_bss_decrypted_gap[], __start_bss_decrypted[],
>> +	__end_bss_decrypted[], __start_bss_decrypted_unused[];
>>  
>>  #endif	/* __ASSEMBLER__ */
>>  
>> diff --git a/arch/x86/kernel/vmlinux.lds.S b/arch/x86/kernel/vmlinux.lds.S
>> index 2438b89a4620..fae895638d06 100644
>> --- a/arch/x86/kernel/vmlinux.lds.S
>> +++ b/arch/x86/kernel/vmlinux.lds.S
>> @@ -94,6 +94,8 @@ const_cpu_current_top_of_stack = cpu_current_top_of_stack;
>>   * decrypted to avoid exposing more than we wish.
>>   */
>>  #define BSS_DECRYPTED						\
>> +	. = ALIGN(PAGE_SIZE);					\
>> +	__start_bss_decrypted_gap = .;				\
>>  	. = ALIGN(PMD_SIZE);					\
>>  	__start_bss_decrypted = .;				\
>>  	__pi___start_bss_decrypted = .;				\
>> diff --git a/arch/x86/mm/mem_encrypt_amd.c b/arch/x86/mm/mem_encrypt_amd.c
>> index 2f8c32173972..357e4389a5e4 100644
>> --- a/arch/x86/mm/mem_encrypt_amd.c
>> +++ b/arch/x86/mm/mem_encrypt_amd.c
>> @@ -545,6 +545,12 @@ void __init mem_encrypt_free_decrypted_mem(void)
>>  	unsigned long vaddr, vaddr_end, npages;
>>  	int r;
>>  
>> +	vaddr = (unsigned long)__start_bss_decrypted_gap;
>> +	vaddr_end = (unsigned long)__start_bss_decrypted;
>> +
>> +	free_init_pages("unused kernel image (bss_decrypted gap)",
>> +			vaddr, vaddr_end);
>> +
>>  	vaddr = (unsigned long)__start_bss_decrypted_unused;
>>  	vaddr_end = (unsigned long)__end_bss_decrypted;
>>  	npages = (vaddr_end - vaddr) >> PAGE_SHIFT;
>> -- 
>> 2.56.1
>>
> 

