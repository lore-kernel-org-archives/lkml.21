Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796665775;
	b=pYX7eFTZkXPuRbIRO0RepIexZB3YOriP3e8WiHFmsmXgJjsXzQCJbW63kDU8s0K5w2dv
	 CgILtt7xGPcVEadciemfYn8bTHkbqj7SjiTwQBz5XrV+iL2S4Q6ikCqNyCTXkX3gQgNBk
	 yeWszGQrC4do/FLU/vB+ztcUJWTLtnBvWG5A3UcXZOvnMH3A7MOxsaqjZsviMzKs8Yhjq
	 OmPbWyjZxUi8h8VLTl6aIC5Co/p3BWho7pGtJJV0b2b7JJnX0HEW+RPHwkI6gboLcHKt8
	 YTMi4TuLdrCQ0Uwouc0IWiOVi9haAzBNFLtVYAu/uPrSP5eQApRSMLojra41hzW2i5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665775;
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
	bh=+Ep4v4akFJ03Km7KdkndZA5v7wUeLTOueLMer6bTKz4=;
	b=1jm5Ah6X4PjWqt6aa4soxd9XdkZ/8+lYOgLQvKWdVoXv+YfnChpPht3er1f7tbVG3QMb
	 Wc9yenrcbWs/kTkUHY3L+7x13bRAV0wew9gfCRg0Wk/O64FEVVlI7bCnq5F9pKkIlV5H/
	 RWvf4LrJAreqkgGmse9K79siMShwi0XuL2mSEedBcOKmD/3Z30pPU4UnNa73fRJwr8oRj
	 6An6MjISXboGSYItD3+iV5iKS3CbeoSVuBeqvXknhoFQMTW+32bxaiisqWtWb/gTV4NYF
	 tZDw0T4/LaiwpX8Gxje+4McVs1o72EXfyBcziAlrNVU621F9AFQgJm08TUXEb1cthRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=B4Gzu7XT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.50
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011050.outbound.protection.outlook.com [40.93.194.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21C84606A31D;
	Mon,  7 Dec 2026 17:49:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21C84606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=B4Gzu7XT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ko42J3qOIoSl8LxFEsjOhV+BtHi/ql45A6OuZ0Qn2fgsuQmd5WfIJjdlkwycyRh+InwBmL+tognSQyb6CzCSQdpYTNdwUrNfq/vaczU1w1DlqmL344ZOBd4y/pjH6gwfNcqnO+TrM9S87tqq08HmFYIrnFz4m3DfJ1sf47hllcHDNGLqx11R759ytynXx6p+d5VUhu051SZAr3ikh+A1mDYT7ZnhYbpHTNuqCJc7RMEmPhABYI+4eehrXdF0toblUNFwbDe6ow3X9cC19CSlkeBNQLNZLHQGG7YuN3CAIh0PbV67BeBHeXgH3ticGqRpfRa1XmhXrlAYODyxco91aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+Ep4v4akFJ03Km7KdkndZA5v7wUeLTOueLMer6bTKz4=;
 b=rLEFxFToPbgJ1Wg8wrHPDAA+jtCiPEyGHCG7cGwaYF5Bq5jnvfURJF3zfqvGFYLdHTtG5IND9EjwolwOqyeZ+wYls9pze6oeIgE2Ft73FWSu73C5KyRUivjKJWNGt9yzJxUpR/FbtF8lnXekW2VA4Cgd1rUHqzANkEk5iMpShvU20sX4dvID4XuewWWR3n7+RApGTRy8yXR74SygWJoPuAofpidkEmH8iOA6LdpQ9ELrMGCYwGNkVvYblRHCyPSuSLgKtpcSZFcALwSYQDVP0dhwpw8585HN7XkucQyd5b1jf49T+fPaC8BeA9jDlUj989zjA0glzqVF4RbWl0xBjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+Ep4v4akFJ03Km7KdkndZA5v7wUeLTOueLMer6bTKz4=;
 b=B4Gzu7XTTziJZ4+L6tH6d8RbIs9KlIODtGnrb5DP1gzQOr2yK21wMW0h00D39XO0bXlP57rd+lBDqiVuUBbu+SZSvkwx0kV8FrzIZNWoKgnSEUCqlHpkbax938ZNjTEY2aWsuJjCB2gxsf8IdKiXpcGEPDQNttQHOzBStGzO2/Q=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5326.namprd12.prod.outlook.com (2603:10b6:5:39a::16)
 by CH3PR12MB8756.namprd12.prod.outlook.com (2603:10b6:610:17f::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Mon, 7 Dec
 2026 17:49:00 +0000
Received: from DM4PR12MB5326.namprd12.prod.outlook.com
 ([fe80::cb64:d14d:7f37:b883]) by DM4PR12MB5326.namprd12.prod.outlook.com
 ([fe80::cb64:d14d:7f37:b883%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 17:49:00 +0000
Message-ID: <afc1985e-c061-4b74-868f-13325ff61e28@amd.com>
Date: Mon, 7 Dec 2026 11:48:57 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 12/19] fs/resctrl: Introduce kmode_cpus/kmode_cpus_list
 per rdtgroup
To: Reinette Chatre <reinette.chatre@intel.com>, tony.luck@intel.com,
 ben.horgan@arm.com, Dave.Martin@arm.com, james.morse@arm.com, bp@alien8.de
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
 <918bff3f72298c9f0925831498237b6ee975a71d.1794437052.git.babu.moger@amd.com>
 <5182827e-28e9-4241-a96f-eb42175ec6d3@intel.com>
Content-Language: en-US
From: Babu Moger <babu.moger@amd.com>
In-Reply-To: <5182827e-28e9-4241-a96f-eb42175ec6d3@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH0PR03CA0207.namprd03.prod.outlook.com
 (2603:10b6:610:e4::32) To DM4PR12MB5326.namprd12.prod.outlook.com
 (2603:10b6:5:39a::16)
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5326:EE_|CH3PR12MB8756:EE_
X-MS-Office365-Filtering-Correlation-Id: 167277cc-7ee8-489c-a36c-08df548a602b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|7416014|366016|4143699003|18002099003|22082099003|3023799007|11063799006|56012099006|10067099003|261022105027099003|261026140227099003|261022075727099003|261021121427099003|261028144727099003|261009223027099003|261102123227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	+HSbHIH6ZhbpRYwceKHRBh4pD2H8sSDCFtaCOZltPoYi2pGFud2ZSlEsJBeLaN9fr9HRGkHpPPtrGi6Q16PK52jx+8c6TdQgP0/TKpdcHRjVILxM6/WQhv0zjKQj1cZtifzLWS2lI+IGoDKfOAIWeQSguo4Y3R0qlM2Uf6k4803Z05V6+AMOKka2M7rRltuab+bG6svZc/gthvQ37DSDCdXs7fHqetpcOsRF9Uq9o11NFKgj576dkSPGMHJHDKIeveZNh2kON2adhfJtxphY84gfxf6ePr5rAHHAiA0opsieVOU9f3jxz+KxBvRo1wy/RWD4a50y7JS8O0lXHcb3ygO9nu/0kXVVtnswna2MOCeptpr0KblKuKjQNwaj1aoFS9TSkfovrrjQEo4HveVAhoaI2ht419IN9bNgLafb1lh707M6lt8VCxhS0MGLkSJeO7aRzeEu1g5TDCJxZjqn8HNmT7Gfsrk1MxTEH192NYCxpLHhaYTu0lmPdK+YpLUvg72EJwt41QLEJaCOQzFEN7sPRhRFbKvdhQiNUKLkUnB8U3Xfgtrx1lCRmr/0j4/nqouei8ZxrKfkQVaQRYL1REE88eBClR2Kgi7o2oSJ3zKTVBUeWJinmUW6I/CbVEWl
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5326.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(7416014)(366016)(4143699003)(18002099003)(22082099003)(3023799007)(11063799006)(56012099006)(10067099003)(261022105027099003)(261026140227099003)(261022075727099003)(261021121427099003)(261028144727099003)(261009223027099003)(261102123227099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MjBQZW1uVHNOQmo3NzdxRmZEVG1YVk9FRE9XV05ndWlIWGRmSVFERkRlbkdV?=
 =?utf-8?B?b3VEaXNuK21EZUQ2cDhZbmpNV2dOMFFzNWk1c1NJTmR6eHo2akZVWFpQUU5z?=
 =?utf-8?B?OWFMOFNKZzVGRUtSZyswVVlMZlc1Y25KbFpSa1BjRFBOLzJMdmJYM0k1eGd1?=
 =?utf-8?B?Z3NmaERVczJSbmVnRm5ENUVaMkZCK2d6enY5a245WjM4amhKRXVGZGFZeDVN?=
 =?utf-8?B?dnQzTG9lMklKbkZxc2VwclhybzBDZUJiQmFzOTFIQmFYMlUrT2IyejF0RCsx?=
 =?utf-8?B?bFFydFdHUHZzVGNwUFNGZzdFVVAvQWFhejBBR3lvdTZENnZ2eHBNTEpoN2NU?=
 =?utf-8?B?ZG9xYkk0ekNlZllBZWtVNnpLQWQwZzZVZTBudWJsWk16ckhFTitHOWxkbjkr?=
 =?utf-8?B?cUttWUdGWGo5TDBXQXNWVGxQVGh0RVQ5LzR0SWh6ZkROS2dvNStNVXUzeUFG?=
 =?utf-8?B?RWJuQkhVYThWZG9oamtFQUI1UjNRNW5rVDVLNjlKNHVDMnJSU2lpbHdKUXkr?=
 =?utf-8?B?eGZSb0NQOElSeVJ0Mm55MGlHQXFGemxMekltN3BMOXVLTjNzMUc0RFdWalRl?=
 =?utf-8?B?am1BdmNYUjI0KzhGTzdWNU1VemYwVTR3Tkxab3YxY1NRRUN6QllReUIrakxQ?=
 =?utf-8?B?SGh6bVpPSldKUnhFOFZrOE9FdzdoWk93UGY0d3c4T25DTVZKWG1iZHRQRGtz?=
 =?utf-8?B?eDlwZmRLWDRQWnNWeFBDN0VtQUdZSGhhdEdOd1REbnFoYnlOSE9SU09pVXc5?=
 =?utf-8?B?ZElzaHcvMmE5WTBFZGw5a0xRNFdiRCtpTXJqTTArL005SVkrZURaN2NaTUVX?=
 =?utf-8?B?SmRkVUw0TjdJQXhSR004WlF3NDJNdFpYaDRMRVJXV2Y2cExvMWZrY0NFaHJo?=
 =?utf-8?B?M3dEYkxnNXFFLzVia0lyV0dYYS9pZDUzYmtkN0dLUGUybVQ2a0NQb1dpYU5i?=
 =?utf-8?B?MlpWT0lGU25tWGt2WGtBbHVWNVBzVXJRc3NzaGNpcWVvK2tRYVlHdjlGV2dR?=
 =?utf-8?B?Y3ZYSXRFbHZ3WjJEQSs4Y203U1lYazFQMURsY3gxNys4RmJSZVBHRlN3Zjl0?=
 =?utf-8?B?Z3QwOUZnM3gzcWQ4K25OUUg5Yzg0VDIzSmxkN0JIQkdvcXhhYWk3KzRBWWpH?=
 =?utf-8?B?K2xnVFl1ekIrS1llMnlSd0dLanlJbGxWZ2N2R3ROZlNHSkRnRFBua1p1a0Vs?=
 =?utf-8?B?ZDY0OEpjZ2o0eThUMzJoRElwMUoxc3ZNVEkzSno2eWJ0bXdpK3ZhYVhPdkY4?=
 =?utf-8?B?VGFKMTlKUU55ei81am14T1V1dWNwK3VGY1RVclVhdmx6S1E5Qi9adnRFZzVp?=
 =?utf-8?B?ZHhZTy9IWk5YN3VqT0NPRlAwY24rWElITUxHWmRyc3oza2RHSmZGQUpjeGs0?=
 =?utf-8?B?cmMybC92cnQvSDR4OUNPKzFmSXpMZXB6Q3pnbTNXbGx2NHlwZTlVLzlKSDVp?=
 =?utf-8?B?Z3hRWHNjVVZ5YkJ2dTlGZ3hOMVhKWkFBakhGdis4cERZMXgyVStFb2c1ZUlN?=
 =?utf-8?B?RU9rc2xZNmNLY3YzU0dPb2htdUVYdEZOSE1vVWZ0a2R0NnY2c3pFYXlBUnVS?=
 =?utf-8?B?QXhMR2FQUWF2ZEFEaEhlNldvbVlhUmJINkZsK29VQStWNENKUmRXSng3K0tR?=
 =?utf-8?B?YWJiblRlL3QxWUdxeUZ4RjRYU1doVjkzdzZscTVVQVZZRUJnRGFSOXV1VzF5?=
 =?utf-8?B?TWs1QktHZEhBQU1oNktJa1FhWVN1blNRWEVpanE4NjVQMElxUlRKQTNEeHhB?=
 =?utf-8?B?MWVPcm13aUwyQkJpMlp0MjIyMU9YRFQvOXorYlE5aEJ4TDAxWXV3dE0zckN5?=
 =?utf-8?B?VHFqTitvVzBBbmpiV2I3MDEvOXFnSHJIMmU2a0JheG5pNk15S25sN1ZETERM?=
 =?utf-8?B?UnJDVWVJNFdzOHkyUGpzeGhiSnA4anZVNWZtcmtXR0hTSjczNWwzc09KQm1r?=
 =?utf-8?B?N3VuTUVmVS9CM1VBQ2dQSlhlRnFjeE9IZUdybHJ0MW1xaEJPL3lhZlQ2ODRa?=
 =?utf-8?B?SEJPeWUwU01NTlFDTjRnQU9FUEVKTytNbG5xeXhEUEtQdVF3a2lYdnpaNEpw?=
 =?utf-8?B?aTRuNVNTenhUVWFkMkVMT2E0Q2VsYjdGVXhvMlNQNUNYVUxiT3VCTU43cXY5?=
 =?utf-8?B?ZnpxL1RnekNwL0NpQkNMWmtadnU3QTA4YVE5NENDRzAvaTVtUnBKc1RVR2NT?=
 =?utf-8?B?ZURMK3hyWnd6ci9zaEwzVWdpbjVIQi9OZFk5aFBwS1dURWhtOUwvY3FUczJx?=
 =?utf-8?B?bW4vcDZyQXNuT0tSVWtPckwvbzh5TnRkdml4WEpFcUpXUHIxTXYxWE9jM291?=
 =?utf-8?Q?n1+eRAuWOGjR9usyVS?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 167277cc-7ee8-489c-a36c-08df548a602b
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5326.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 17:49:00.7069
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LVs0yZixlVFqm/IRxgKSi0Cn6rUrLr19ryVYnP26gvBKenTntIYbM5CYFGdE2Gtl
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8756

Hi Reinette,


On 12/1/26 23:00, Reinette Chatre wrote:
> Hi Babu,
> 
> On 11/11/26 2:44 PM, Babu Moger wrote:
>> The RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode allows CPUs to use different
>> CLOSID and/or RMID associations when transitioning from user mode to kernel
> 
> (same comments as before)

Ack,
> 
>> mode. When active, it is enabled or disabled on a per-CPU basis through a
>> backing resource group.
>>
>> Add kmode_cpus and kmode_cpus_list to display the CPUs in a resource group
>> backing the active kernel mode.
> 
> This does not sound right. Without this feature each resource group could
> have CPUs assigned via the cpus/cpus_list files. "the CPUs in a
> resource group" reads as though it refers to these CPUs?
> 
How about?

"fs/resctrl: Introduce kmode_cpus/kmode_cpus_list per rdtgroup

The RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode is enabled per CPU. All 
kernel  work on the CPUs where it is enabled runs with the CLOSID and/or 
RMID of a  single resource group. The mode is enabled on all online CPUs 
by default.

Add kmode_cpus and kmode_cpus_list to the resource group backing the 
active kernel mode to display the CPUs on which the mode is enabled.

Only one resource group backs the mode at a time, so keep the CPU mask 
in struct resctrl_kmode_cfg instead of in every struct rdtgroup.

Signed-off-by: Babu Moger <babu.moger@amd.com>"



>>
>> Signed-off-by: Babu Moger <babu.moger@amd.com>
>> ---
> 
> ...
> 
>> ---
>>   fs/resctrl/internal.h |  3 +++
>>   fs/resctrl/rdtgroup.c | 43 +++++++++++++++++++++++++++++++++++++++++++
>>   2 files changed, 46 insertions(+)
>>
>> diff --git a/fs/resctrl/internal.h b/fs/resctrl/internal.h
>> index 909511e985a1..a473b408dd9d 100644
>> --- a/fs/resctrl/internal.h
>> +++ b/fs/resctrl/internal.h
>> @@ -216,6 +216,8 @@ struct mongroup {
>>    * @mon:			mongroup related data
>>    * @mode:			mode of resource group
>>    * @mba_mbps_event:		input monitoring event id when mba_sc is enabled
>> + * @kmode_cpu_mask:		list CPUs in the group when backing the active
>> + *				RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode
> 
> This sounds a bit awkward. There is already a rdtgroup::cpu_mask and above
> as it is worded creates confusion between these two masks. Although, as noted in
> patch #6 this member can just move to struct resctrl_kmode_cfg.

Yes. Removed from here.

> 
>>    * @plr:			pseudo-locked region
>>    */
>>   struct rdtgroup {
>> @@ -229,6 +231,7 @@ struct rdtgroup {
>>   	struct mongroup			mon;
>>   	enum rdtgrp_mode		mode;
>>   	enum resctrl_event_id		mba_mbps_event;
>> +	struct cpumask			kmode_cpu_mask;
>>   	struct pseudo_lock_region	*plr;
>>   };
>>   

Removed this as well.

>> diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
>> index 9235f094245c..16f68f4317ef 100644
>> --- a/fs/resctrl/rdtgroup.c
>> +++ b/fs/resctrl/rdtgroup.c
>> @@ -390,6 +390,32 @@ static int rdtgroup_cpus_show(struct kernfs_open_file *of,
>>   	return ret;
>>   }
>>   
>> +/*
>> + * Display CPU mask of the kernel mode backing the resource group.
> 
> This does not sound right. How about:
> 	Display the CPUs on which the RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode
> 	is enabled.

Sure.

> 
>> + * Supports both "kmode_cpus" (bitmap format) and "kmode_cpus_list"
>> + * (range list format); the output format is selected accordingly.
>> + *
>> + * Returns -ENOENT on error.
> 
> Please be consistent with existing code. For example,
> 	Return: 0 on success, or -ENOENT if the group was removed or does not
> 	back the active RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode.
> 

Sure.

>> + */
>> +static int rdtgroup_kmode_cpus_show(struct kernfs_open_file *of,
>> +				    struct seq_file *s, void *v)
>> +{
>> +	struct rdtgroup *rdtgrp;
>> +	int ret = 0;
>> +
>> +	rdtgrp = rdtgroup_kn_lock_live(of->kn);
>> +
>> +	/* Verify the group is the active kernel mode backing group */
> 
> This comment does not address the request to document the synchronization
> issue mentioned in
> 	https://lore.kernel.org/lkml/0096fb82-4104-429a-bd69-7f733624c664@intel.com/
> 
> 
> 	/*
> 	 * Hiding the file does not wait for a reader blocked on
> 	 * rdtgroup_mutex. By the time the mutex is acquired, the kernel
> 	 * mode may have been deactivated or moved to a different group.
> 	 */
> 

Added the comment now.

> This also does not address the consistency issue raised during v6 discussion:
> 	https://lore.kernel.org/lkml/f7a56c83-b732-4959-9f31-6273d25963d1@intel.com/
> you fixed rdtgroup_kmode_global_deactivate() in this version but the same issue appears
> in multiple places in this series (rdtgroup_has_kmode_global(), rdtgroup_rename()),
> including below where resctrl_kmode_cfg::rdtgrp is used as synonym for
> "RESCTRL_GLOBAL_ENABLE_PER_CPU is enabled".

My bad. Ack.

> 
> Since this check is needed multiple places, perhaps a helper is needed? How about
> something like;
> 
> 	static bool rdtgroup_backs_kmode_global(struct rdtgroup *rdtgrp)
> 	{
> 		return resctrl_kmode.active == RESCTRL_GLOBAL_ENABLE_PER_CPU &&
> 			resctrl_kmode.rdtgrp == rdtgrp;
> 	}

Yes. Added this helper now. Thanks

> 
>> +	if (!rdtgrp || rdtgrp != resctrl_kmode.rdtgrp)
> 
> rdtgroup_kn_lock_live() returns NULL on failure and before it does so it
> prints an error to last_cmd_status. There is no error that accompanies the
> "rdtgrp != resctrl_kmode.rdtgrp" check so if that causes the file read to
> fail the read will return ENOENT but last_cmd_status will return "ok".

Yes. Got it. Fixed it now.

Thanks
Babu
