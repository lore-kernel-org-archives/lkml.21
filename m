Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796390066;
	b=4nh5s35qWaz4fo/51EfMBOI8C3XZusssnngf0yYjgpXXBUp18oOtsJ5u53XGNslJdFSg
	 jfX0ewzf/BOb+Qb/2kEGv/iYUfZiy/phobVc9lxvNnTN2WtX0PEdzD7tvpKlCp/V9ibXd
	 DeGr9o9vtjmZJCW03SQNwfD9/4FX5LdRpT5OiYHJVEIIyPgoV6a2cNJoTME/BJloKQ2c6
	 L0dBcT/1H1U3HleHtt4Oo+zBj/BMC0GgBZ1X1RjZk+MN3fxjfLG6nZ9AYhFu4ZSLeYVmT
	 bTPoohACPNKQ6CXdVnwlJnwAE8sHlzxgiMRSwLWYg78Cfu7IQwVzchK8J/MieTJTFbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390066;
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
	bh=kptLLmM7/FMnaOBYzoZWhj+kxSbi89rAsHK74vkHNq8=;
	b=UPYR5s8UVmCHEoNl+GZPVAQT+NypMHZWZuAKaQvwojtg/GAALSG191UGtNcpy3ZWb5BL
	 m44zJ+xxg3JWyw8OcTH0xk0zDMyNhhNWJA8OMgdAaFv82VcTA+X1BnkJ34hlx5onhcI6V
	 FllcXPrlRjVtmSDKOxLg6oG8FXufBH90QWP9NY3B+rKt+kBlu9T4FzSyrUTHOnOGIo8de
	 5KFSd1TYqDP2gDPKLkp+5FT/3mlNUam7DDzvBEL3qmweE3O00f7Pg3GK5zJqCsEL+sGYM
	 s8xCZ8zVTP9Wduj66+L6aS+ifijcweL8oW6RJLBmK1jdm73dm2GrhY6N0gFsBHpKuFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QQmFwr6k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.68
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012068.outbound.protection.outlook.com [40.107.209.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A3CF606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 13:14:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A3CF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QQmFwr6k
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uLq/gPTVt4RH4Na7e55fCtggMyN0fsS0RFK9EaMmJoMhYqoAlKRiJtZpSEhiZKl0UJl8rzlwjFmybs92BPtEnfdF5S4uwUtdwJALtWdSJVxxvvCEoj1XMGtjxzaHVlxYVUulTvqQ6lgXxORE/EpU9Zws4C3hk/s8YMSUT6tjhjecCPgbBE0mQUS5TIuyOhc5qs+aBly3ye9vDEKnNZTCagV8bzlbhqpgFbPawhup024NqRxf2OjyaPKlG+tiiX/gsOriNtOxmOXEP0xBMl7NSrakQRnmxBeMS/qbm3gRazBPQZLZxzjNmzo7c0DR3lb7I4R9g0bC6xde0AxxQTVx4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kptLLmM7/FMnaOBYzoZWhj+kxSbi89rAsHK74vkHNq8=;
 b=BSCOxZknMkP5tEqanOaOCPpNZRmbYe7snlhD9xPrZUUH3q2LGOge7n4+cr8pYGMmyW6jXV0qaaEt/877KEOcoYCUlp6EIypzZKrFgkw7jOAKz/eiS6j1cpkUc/Jaa4aCpyFpDGdwh+TzTDJZ8y7j4TDHsIVCAO6iEfPCgQMB/eW36tUHEh6/aJXCvJOkQO/eHExcUUjF9vj4ClOT/+FCApYIuX12g6ltq2HJFagkhmYbn+j8Yvg5l9HqFM/bEeycHuAgjV9HyAlr5c6SA+rLiWJ4wNBJ6dbjMOtGVfZgxQ4lPhxiotlbiSYUf4FTkBYCkuYEnQQufmWAPcaiDCT1ew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kptLLmM7/FMnaOBYzoZWhj+kxSbi89rAsHK74vkHNq8=;
 b=QQmFwr6kT1fDif7Ks73tgjFBDP5Ee6upKGhwRpTUgzUITKW9K3bAMnO9/mPfr9gxAlK5ChQNoJQMCmCm7MCfytkO9wGJbts5Ozl002JV6jGkQG/eMNizK2FJRASK2iOCeR/ljpCOwSw1T15qgfNWcsh+dcd6NCnlYmEM+R2wJvM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from IA3SPR01MB72172.namprd12.prod.outlook.com
 (2603:10b6:208:715::11) by CY1PR12MB9582.namprd12.prod.outlook.com
 (2603:10b6:930:fe::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 13:14:20 +0000
Received: from IA3SPR01MB72172.namprd12.prod.outlook.com
 ([fe80::9da8:db43:9b9c:5aab]) by IA3SPR01MB72172.namprd12.prod.outlook.com
 ([fe80::9da8:db43:9b9c:5aab%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 13:14:20 +0000
Message-ID: <764ca500-d9d9-45d7-98da-f3d751a523e4@amd.com>
Date: Fri, 4 Dec 2026 14:14:16 +0100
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
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0063.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ce::10) To IA3SPR01MB72172.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA3SPR01MB72172:EE_|CY1PR12MB9582:EE_
X-MS-Office365-Filtering-Correlation-Id: 6eb9949b-7bb4-49c7-a938-08df520881e6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022075727099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261021121427099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	rbJE1brWl9aBp6pQDfB1lx7rbL4mJQnLgJnjOV50DqdUYDOHHuJhbsEsPEJWaEmztIV8AdYKztelz7ZA6jSYEZF/SIrpkmfHgBI5YZz64+MCYsPwnR2mc/rcRo/ES+9/qfRGflQPCnDOrn2xFSi5jAnMO7K3wbaQEeiNMIpVDG0dpIsp7NtTDZb6YVOW292+9W6lfhd9dZHYzoxAadnSEWqZh/pAY9EVLd6um7Wba9QtEKf8GVrGcn800kzhDH0MoJ62QLNoyvzoI+Y1xWMpT7Aj5Dt4Cj4wwg3tOLq2dUEhGGm6pt8nzPOIZMix0PhybNAxoRcRfZw0w/k1feqAEa98xwgvHNZkG4aiaxosJoK0yqrm7fe8Pae2oHwvgZdluHVTif9i6lZgfb6w41ECDnxZg+O/bPMSABNYudLMrpLV3ahU4Y10VOkwg2BInS/+1P5M12BG1wTBCUPz7bYWuO+iPT/ff+rAcMaSC7c+e7nLSdjldwehZKNpnuOT8F6OhTaMDBatkAP66MC0ll/3yDYWyNsKkSMpQCv6RXbDOdmbK1IAZppuEyyIoEdGkRv61VmPRtby9QdEcteGWgipRApKj498J0QWx0o7Sf40ZxxeyMP7qAZQgvXXpHbtheWZv1pQTHS0rN8y7h4nsCD4xb4buZjdJvJ5bLR09H7KQvc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3SPR01MB72172.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021121427099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bXlFV09XVlYvU0p0TVpTdHF4ZjJoM0RvU2lVMzl2aW14d2RRclVaVDU2YzdJ?=
 =?utf-8?B?SFBjUkdHMlc1TGlkUlJkaFV1SjNkdk9yVSs3dFlmWVdveWMvMk9EVWdGVjBQ?=
 =?utf-8?B?MmJFS1dneWtydzc2bzZUZzdCOEM1cnFIbG1NRUF4dEhJTytoQkRBV2VLTkdw?=
 =?utf-8?B?VHZwR28zR0RGblFFVERBaHRXait4MUJySmczb2FUaEoyZE81aVNSeVZORzFO?=
 =?utf-8?B?c1ZaNW5FWXorSDNrOEdiT25pdklWQ2FHaFNOdnltNTFkNFpGZ3pqYjNUL3h0?=
 =?utf-8?B?UU0waVJtUVVST01xazNyK29OelA0VWVhWDNkZkNzekg3MURRa3pRVklvV2o2?=
 =?utf-8?B?Q3BNQUFFVHdtdGxteURNTUN4ZklPYkt5M0xsOVBCaG8vZFcyUGFaUXhMblpM?=
 =?utf-8?B?dFduZEZ1Sis1RkljWUZqQTEvZGEwdzRpWmJEQ0NVc1ZEMFdIRFJySGNaSy9W?=
 =?utf-8?B?MXgvaTg2WkhuSk9iM0s4YXFzV1lmRkhuK3NLeUhsYTVTVnZaT2JuNlF2STZG?=
 =?utf-8?B?UjJKN2hpR3F6ZExvTmpUNXFFMFEyb1VabjNkemMySUQvcHRKZ21Ja2VrZFJJ?=
 =?utf-8?B?TmdXalhCdEZTYVpodG5PNnZPZW1VYXRmbjdXYVZJN0FhR1ErYjhzUHpPcDRx?=
 =?utf-8?B?dG5QZk1FTmJ6cUREU21oQ1IxNThNQ21sRjMxUGdnem8zZGRydWc0VWFDeHM3?=
 =?utf-8?B?MWtpUmRvdi9GMWJsUER2RW4yQW04T2lpVnlHRWd0aEZHK1lKNllkTkNEWUVt?=
 =?utf-8?B?QlA1c3JELzMwZkJiQk51SnlnT2ZMRTJ5STJycnJnVWNWcytyeWRBUTg2cTJP?=
 =?utf-8?B?Y1o2dGRqTk4vY3RKTThmWklWUkNHYnlSaXFaemVTLytOc09rUG1MZjJMOFlj?=
 =?utf-8?B?RURRbzF3Q0cyK2NPeG55SnVUSmJjYUhQdnVBekFUZXpMazg1enN4d0szKzkx?=
 =?utf-8?B?Zzc3SGNXbGh0V2dLL3V3b2lyQ1p6YUVYR2xDS2U2aDFqR1JMR0U2cVFyb0tJ?=
 =?utf-8?B?c0V4WkRXeEgwSmxTK0NXMzJwOHA3WE5leVcwdTNNSG1FQ0FCbDNEOFdNNmJW?=
 =?utf-8?B?VzNsdE9nMlFzVXdDM1dTMzhRQzJwQ25wU2pmYU5neWZSaC94amUzQmpOdmdt?=
 =?utf-8?B?c00rWlgyN2J1cGRweTc1aVVJbVdHUFVkYnRDQmtPNjdFSVdkcjFIbXFCcjBl?=
 =?utf-8?B?VkhIdDBzWG9JMVlRUC92bVNzcEpwS2xVdlZKV0VCcU1ucHdZV0JPUlZEZXkw?=
 =?utf-8?B?NGlNYXFJNWl1WDBLSTRmZ2RkaUJQMnpLVXhHQVpYUGwvWTgrMmJVdTVlUndV?=
 =?utf-8?B?ZGQvSXhyOWVTUGdtdXN6RUNkTHFEaGFLZEdic3NoMVIzNXFabWtrNVhVZGl3?=
 =?utf-8?B?SjkrVThVdCtFcUw4N3kyS2Y2NkduTEtJeGJVTWpXR0FTYnZNb1ZYcDh4d21U?=
 =?utf-8?B?YzhUMjM4YU05WUl3ZmcwelZPZWY4Y3I2OENXc3pZbGk2bUJJdnhuVG1NZElv?=
 =?utf-8?B?UjJvMjZ4NnViT2RUSUJMaU85QXJSWkJiRnFScVlVNXQ4c2x5aTRLYnkvR3lo?=
 =?utf-8?B?Rzgxdjg2RjVWOHM1alpVSXRvenRNbmlibm0vNWg1L0ZrWVNWUjA4ZlUwdnc3?=
 =?utf-8?B?VG8wSkpHMUZXQzNwb3hIUk9KSlJLbnFISU52eTI0Sy84MnVoejREa2FDcjcy?=
 =?utf-8?B?bzlRcmp4aWhhdFd6M0tnNUJ0Z05mS2psNHZvMmhVOE85eGZFZDZ0NjVEUVFK?=
 =?utf-8?B?a1NaL2pZMlNQeFFCa1BoQTBPVkdOYzU4NlFGWWxIZ05BTjExdUlUZGZPY0hu?=
 =?utf-8?B?eWJRdFU1cGN5cDN0clJ1aE5xK0xybXJmRFVxanJ0U0svTEpzTlFkMXVhY3Fu?=
 =?utf-8?B?elh6dGU2NURYY0JxRS9lT3NiQUZIdGE4S0tPdU1jMGpjdzRHcGlpc3N3QXZB?=
 =?utf-8?B?c3ZTQ0hYdC9jY3ZVeWVSNEJKSFpINU9CTUdudHkyczVrQ1Y2UUw1dk8vakZv?=
 =?utf-8?B?UFgzamZIc093YXJqT0JMeGxVUnVEZXdBV1ZJQ2hrenZLRmZpWjhoK3hnSGVZ?=
 =?utf-8?B?NndRSlJZUEk1MTNJZ1MybytzTVFqM21mL0RqVFlPN1JzVEsrYTk1Um1tVmZF?=
 =?utf-8?B?WVZKWVBQMHVkTGdlNTBFWUhmSVNzdllCMmVBRG0ya2F0c2JmaC9KMkswRE5p?=
 =?utf-8?B?a0tXU2NSYmM2aEduUmkwRE84aHgxYUV0RVRTc0U1bk1yVjA3ZmlvTTZRbkJX?=
 =?utf-8?B?ZWZUVWM1eUt0N2lQUTJjTDZmdDdheXdkS1plUmZZZkVkZDIwalZvbGlIRTln?=
 =?utf-8?Q?RJL+JBgDEna8HYt5IR?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6eb9949b-7bb4-49c7-a938-08df520881e6
X-MS-Exchange-CrossTenant-AuthSource: IA3SPR01MB72172.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:14:20.3202
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TXK4/zicJu4T/P6xFSndlTe7rlzVWxAqmsq3nCOTLP0aefBXx1l9LTzwpF0fGIst749s9YhVSCqJHwuH4F/+rw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY1PR12MB9582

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

You are right about the numbers. I rechecked my data and found that I 
used 'maxcpus=255' in QEMU for both runs (-smp 4 and -smp 64), so the 
number of 'possible CPUs' was the same in each case. So, the noticeable 
change in unaccepted memory, I see with 'possible maxcpus=255'.

I will run additional tests and send more detailed numbers. Also, I am 
working on a v2.

Thanks,

Pankaj

