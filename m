Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796997958;
	b=r1f1J3eBS7j1LFwT6dlyHJ8heBu/RnSuCGYiXOjiU7g4F5jtXLySp/FtOYjJpn9BHRrh
	 AYd9S2X0ryQot/CceJBCpDbOlL5/8rtKWCJIhdn2DCB5DdmXF+GM2TGh5qAG+lW8hLj29
	 693I94k414K6VI0IG7ij7qYz5qIwXfxXbuPV6r2ilu341ZhRu2iS9NwIM55D222UxPXdz
	 /PY8w8Ar4oFgBkYMyNuf8T4YCun4DKkyMSOt4Wdi4arfoU0MrOsgkPzen2GDIjl0hjhFm
	 OIbM13HZipceqgJBEsZWKEakcBZgFTFEf+gZcXhTagEQ9HoFH6msVFrs46QTgXfxrFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997958;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=yR2d02RY5d+RPZGw1gN1qzNI+mlmlXwzVgm7WR8dxBQ=;
	b=my3Ya/1tqE9G/XgSKZm2qEKr8Ma82vK4+89mr+gfQpeLTv1MBZ4pxKMmYKVNRY2598jB
	 0/CJzkbw1MAB/OXcM/3FC/Qh316JeSMMbm+BMKLWmiAT1VtFvccSBhzxhYmQZn773lOJ4
	 cti39RE+l0KDib3Aw/LYvdzkoOmXq6ca1DwMqyR7WbvTImr3OEpxFaJ04mH1WYeL3R9Ys
	 9yqqMU7xwAm/UKJUQk4hcVT1l7KpWMbsUA5xH/eJKBQaRHxAFePUONLwhXkkV954HXcqm
	 ds3O2nqZg469W0IEsECqqLW9N1aXEREYDke+g7fx+GGaNfEgnMa3fZuYIXT/VU7I/LQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=I7K6rf3E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.43
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010043.outbound.protection.outlook.com [52.101.46.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84247606A681;
	Fri, 11 Dec 2026 14:05:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84247606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=I7K6rf3E
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W/ot/cq/YpKwZw3BUF5JONs9DqSFCCWTO0D2ZOd32iRXQmu26ITWiszItKUHD39wl6TFblTrf/s6FJ+O5yzMePn5o/UKVLWTFEPqek2UCW9XDys/OTWfQJavpGV2L5FJ16Iu5ae1GipofT2ixjtvB5VxKcQiEH8ffMkVnP+5bqjsPSyFptGJ3a2LD+3usUi/G/m3l/HBAQ79BQ3VtDg2kE4//OC15ZkHZZWUNxtGchKZoqEYbB6RDhzWunF1Tk65m3Rt5xJ/SR7hXW/sJRzcPK5mJMq/hu9qWcWi8Fc3adgJc/cXR6CLJ2S+qBjkbe3Ici78n++0AYGC/Q/ByLzhfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yR2d02RY5d+RPZGw1gN1qzNI+mlmlXwzVgm7WR8dxBQ=;
 b=S4dRwinacbOxwvN/AVoukHwAjX4EOA8LnmmcKtZazU64BrT1j3XrPAjcrDEqmuDsxYYwvnIvud4BmWkCTfofd12FqKINmiGnvNOrmAi6Z4omL7o5hbgq5tJ/bRL0+x1h52APa9Ra2tpMetwuHh8qM2qM3t6xDPtqcJ8YN/dSw6/cq/NgHNkXXGOo+Iyb0ytRVJizr7oGIFt1TjiKHOm7PYpN9GlkcK8z58rjlhjkyHhAHWcTv5OiZCkTvL2t2j/ToQ45dwQzNLNxA7ZupbqVM3le5hOw12caMkK05/mTE21YABEX6IQjitszafIYn/FtGF6k334QbB36YUtPNkcB5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yR2d02RY5d+RPZGw1gN1qzNI+mlmlXwzVgm7WR8dxBQ=;
 b=I7K6rf3E5B0VNTI2kfd4SRHcMtb7DKpsysnpFwsMTZm+woGRNA9RZHvT1IijoFsMFRPyUG5upsgtgNqNUr+yOkjtoVo8jRO/bAAcJO/L1Ll1F8a+XphHakWFoiI7yqPQskA1xJaOxyhDBIqup8eU1F2TtnLZr4POLCkaS8TGPTE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY1PR12MB9697.namprd12.prod.outlook.com (2603:10b6:930:107::6)
 by LV2PR12MB5775.namprd12.prod.outlook.com (2603:10b6:408:179::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 14:05:47 +0000
Received: from CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d]) by CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d%4]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 14:05:47 +0000
Message-ID: <821661af-8d38-4897-888e-6e7fddc49ea8@amd.com>
Date: Fri, 11 Dec 2026 19:35:39 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 3/7] EDAC/versalnet: Fix NULL pointer dereference in
 mc_remove()
To: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
 linux-edac@vger.kernel.org
Cc: git@amd.com, haydenrinn@microsoft.com, shubhrajyoti.datta@gmail.com,
 michal.simek@amd.com, Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
 Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
References: <20261211120936.1762656-1-shubhrajyoti.datta@amd.com>
 <20261211120936.1762656-4-shubhrajyoti.datta@amd.com>
Content-Language: en-US
From: "Pandey, Radhey Shyam" <radheys@amd.com>
In-Reply-To: <20261211120936.1762656-4-shubhrajyoti.datta@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN3PR01CA0076.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:9a::11) To CY1PR12MB9697.namprd12.prod.outlook.com
 (2603:10b6:930:107::6)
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
X-MS-TrafficTypeDiagnostic: CY1PR12MB9697:EE_|LV2PR12MB5775:EE_
X-MS-Office365-Filtering-Correlation-Id: cc632269-d88a-4915-212e-08df578fdaa7
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|10067099003|261022113327099003|56012099006|261021123027099003|261022075727099003|261009223027099003|261022105027099003|261028144727099003|261026140227099003|261102123227099003|261026121527099003|261021121427099003|18002099003|22082099003|11063799006|5023799004|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	/rJHI5CK55YauoKlLAWhITHh/LI0BjQon7GySxHq+2vU5oEzMYhpmcjkN6xGrRJxflqPRl5lcvoytrkP+RfXjX7wFUmt/0WUgsDHrKqV2bQjALrIvfsvZlTYVuAWgmToEtQN/aTUAMhz0q9hngP4ziB5AllwoyMWVk6SF8LdYTtL4VHzZ+/m/LXgcvr7Qd5jG03A9juui38mMypxy8f4qcTDb+Hpg9x8W3QqggfA7HejUNiDx5LjpnT9YOSDHy+lnqkboTattpBkSPuKD7edaMmeDQnRZXk3Zk12fRyFRceCY3idXPZjkR6B6/KrhYGpXy3kBslfgRetOa6Rayj0lZe/FGDtDFt9IGiYsgo1U+S9chlGQMPrVhhCFSv249xZQue2uOec5rObLk+MoZFdb0RODfU9O+zavItA3YQ4siFZAhgzGwK+cVlK2RyAqfRu9nUfLoJ49uqKaQK4Z5mZBosdyLKpxRlq3lPbN3fM9+r8IMQCEbHt2vhjwwyEamIhBHtfRAvfEKr8StiS3BLQSAPv4/OfRQCpyF1M/RC2wtTz3HxDB2XcGDxeanCLes2NUWgQevFtT7WRd9J5nxzL5HGBcYCL76nJo8XBsXZNrxlUgm7iyML2gDRxth9c9Xf6
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY1PR12MB9697.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(10067099003)(261022113327099003)(56012099006)(261021123027099003)(261022075727099003)(261009223027099003)(261022105027099003)(261028144727099003)(261026140227099003)(261102123227099003)(261026121527099003)(261021121427099003)(18002099003)(22082099003)(11063799006)(5023799004)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OWtYakhESVlMd0RReDNVK0djenR2cGpCbXFGOXdya1ZtQ2FrKy8wNEttZ1FO?=
 =?utf-8?B?d2Q1Qit5L2Z0YzM4RzhmV1pQQjF4NitRVEg1d0FRSkpCRFlGMnV6YTBSZ0xU?=
 =?utf-8?B?U3VzVkhOSGZjd3k0dWtzV3NHb1NoVzBWZ2NUWWs4Yi9IM1QwN2R5UzVLN2Nm?=
 =?utf-8?B?clJKVmNpWThIMXJiNVM5NDZaQ0JPc21wbksveHVNcjRuOFg0Yy9xclUrUXhM?=
 =?utf-8?B?Sk9oSlIwZElPdkgwVjdrZlZOSlRTeTdNc2VCN2E5TiswYTlLQ05jYVpJZ2hZ?=
 =?utf-8?B?K2QwNEUrc2FSN2hmUHRzdGpWaisxTWpuaWpoWWVvMXVwTXQ3aW41N09yTTQ1?=
 =?utf-8?B?dEwrYVJkcm5TVDl5bVVqMEhOZy9CYnc0aEZuYUZsZ3k0djNMK3BmTzBmTXdX?=
 =?utf-8?B?aXQvRmx2MndKRVpwTW43dVNvaUwxMDJ2QmNBb2xlN1pzRm1iL045bVBFVDIx?=
 =?utf-8?B?bW1ncHREYzE0WFdjK29qcEdmeFpLQ2J6T29FM1Z6M2VXbUhTVkp1OWRRNzg4?=
 =?utf-8?B?T0hHOG5vZkEwTzJwckFzZnNJbTJzdmladjFXbnh5TXJEdmphRnlUQjQzdCt4?=
 =?utf-8?B?cW1lRHFqVGhQNk4vQzNWUHVXZEErS1gwajRucVpUTG9KN0dZbWJDaXgvcFE1?=
 =?utf-8?B?NStWT3VxeXpuNTBBM2Q3NmRZQTNXZjhtOWFIZ1lKbmE5Rmo0SnBKbzJXelF2?=
 =?utf-8?B?VGQwRVRGalluWXRZM0xFR3B2Z09saWZxcmRnNlNsZWgwS2tKcDB5TTM4eEsv?=
 =?utf-8?B?a0pyTTN1N1RxSFZjWTNjeTZVZkd4TUZsSlF0eWxaNFFPUm05U3BwRUlpVDkv?=
 =?utf-8?B?YU41RmMxY012TkZFNTgvdjZGeERVeWI4Si9XdytDWmE4WVVhd2pnYzFJS1lr?=
 =?utf-8?B?RDNSNkx0NnJpR3l5NUdsazFqdkNLdmFUZ3pBM3pmZ2o0NXdNVEdnemZIdC8y?=
 =?utf-8?B?RDNqOG1vQVBDSndyVWpMbmx2dVF4N2JqR1BlNzJHb2VRRms1eWp4akdHeFRm?=
 =?utf-8?B?OFUzMzgra2ZhMXJNR01uSjNRdE5EZkFXT1Vwb3dEdmxJK2JxYjIxZGdhTDJO?=
 =?utf-8?B?MXUvQXpBS2gxdHNyeUQyT0RGK3MyQlVnMm40NzZtR2dnZHYzVDhOWmxLL2o1?=
 =?utf-8?B?VU82c3htc2VZK3IvK2gwZTRybGZJSHlFdURDQW4zTWVkeVZFczlPV3JXUlFH?=
 =?utf-8?B?Y0svYnFqZDRKaDZKWUtNS1ZJTTJJTStYamM0RzByR29CNGo1MllJV1c4WnJX?=
 =?utf-8?B?MXJCZ0tZVVAyOExXWkhBSUMyK25QbWNoc0o0K2VqYktEaUxrL1FOQzUxZndP?=
 =?utf-8?B?WWRhQm1xQjZLT2tHK1FNckJ3V0g2MTFKU0hBNHFpZ0hHcmdLRlNCOHpoRnhL?=
 =?utf-8?B?Yi9HdDFkbGUzM0cvc2NvU0FqRWZMTDVJNndpNHB2Sm81NUpIQ1kyTlo0OXFU?=
 =?utf-8?B?L3RxK2pscmxwZ1dkanNzTGlBL0NpVkJpWDNtcU1HUGNDWjNYQmNIL2VMQVBM?=
 =?utf-8?B?NVlLSHZGb1BIWjMzZjFJcVltR3cvdXI1SXE1YzdPYU1icldRQTBxZW9TZXNV?=
 =?utf-8?B?ejNaaklrZ0kyM1hVTFNjbkdnRElqMVB1cVJ6WjVyaytpMk1pNmRVdklUd3Fl?=
 =?utf-8?B?NXM4NGMwMUh3Q3NnTUhwdDIrK0c2ME9QelZ0QkMzNGIwZlJwaDV2b0wvdWM5?=
 =?utf-8?B?K3FlTWZSNnFxaGhIb0xSM3dpb2Nla25ubnprdTBTTUlJUTA2K1AxVTBQVDdO?=
 =?utf-8?B?VC9rOW9qMS9OeC91cGw0ZGd0bE5KTW9aNmtpak03dGJrVjNYZ0FObUNCMC93?=
 =?utf-8?B?WHVjR0lINGNYejNqaTlacTJsWmxWNVh3L1A3NE1WSWZxRE1sb25IUmpaRTZx?=
 =?utf-8?B?RmRJTnRad0hERTJ5UXdya3liTVpsMEpiYko2SVl6NXhRYXdjY3lHa083eEtT?=
 =?utf-8?B?b3NNVmI5NXRTbVNEQWxzZm1SOG9RV2Y1VVZBRVN6OVdvM0xTVE9jNkFTYUJP?=
 =?utf-8?B?VHBZOTBtdkVrT1FZWnhPUDVxWlgyUHlNaEpiRTY5MDR4bklHK1V6YjRFaGRE?=
 =?utf-8?B?TE1zaDlFd2IrUy96VXpHMFRNZ3dVVTY4dG5GTVR2Y2xKMWkyQXcycTNmLzEr?=
 =?utf-8?B?SXM3MDlRcVhjNGNjcnVaUi9NYS9pUm1GNmp2bDJ4cFVVYStCdXl6SGczaXR4?=
 =?utf-8?B?RVhwYWlXVlNGSEIxT0ptNFV2aFhORkZFcU81RGZYbTRzZFdlbDF4UlRtSXZp?=
 =?utf-8?B?Sy9OaUpTcmN0RG5zU3F2ankyN2VocmJzQldYK1Y2bTQ4dkdiN1QvYU96aVh1?=
 =?utf-8?B?cytPbmZISys4U1h6ZndEZmVYYzRZeFM2Ni9PSjUxRzBYQUJiTCs2Zz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cc632269-d88a-4915-212e-08df578fdaa7
X-MS-Exchange-CrossTenant-AuthSource: CY1PR12MB9697.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 14:05:47.1939
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /epWxqwOqRQOtK5Ewlhir4JVAQu+5MymSKXnm4bgqyYQOZTcEQf7g1LsTadLFECe
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB5775

On 12/11/2026 5:38 PM, Shubhrajyoti Datta wrote:
> The number of enabled DDR controllers varies per platform, and the driver
> registers EDAC instances only for those that are present. Teardown assumes
> all of them were registered, so unbinding the driver on a platform with
> fewer controllers dereferences a NULL pointer.
> Detect the number of enabled controllers during probe and use that count
> consistently for registration, teardown and error reporting.
> Enabled controllers are contiguous, and probe fails with -ENODEV when the
> platform reports none.
> Also remove a comment about finding and registering the first enabled
> device as it does not describe the current code.
> 
> Fixes the below crash
> 
> Call trace:
>    mc_remove+0x34/0xa0
>    platform_remove+0x28/0x68
>    device_remove+0x48/0x7c
>    device_release_driver_internal+0x1c8/0x220
>    device_driver_detach+0x18/0x3c
>    unbind_store+0xb0/0xbc
>    drv_attr_store+0x24/0x38
>    sysfs_kf_write+0x44/0x54
>    kernfs_fop_write_iter+0x11c/0x1e4
>    vfs_write+0x188/0x2c4
>    ksys_write+0x68/0x104
>    __arm64_sys_write+0x18/0x24
>    invoke_syscall.constprop.0+0x4c/0x114
>    el0_svc_common.constprop.0+0x38/0xd8
>    do_el0_svc+0x1c/0x28
>    el0_svc+0x24/0x60
>    el0t_64_sync_handler+0x120/0x12c
>    el0t_64_sync+0x174/0x178
> 
> Cc: stable@vger.kernel.org
> Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
> Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>

Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Thanks!

> ---
> 
> Changes in v5:
> Exit the loop at the first occurance of the disabled controller
> Rename the variable dt to dtype
> Sashiko warns about the
> "Would CE and UE reports from an enabled controller with a higher index
> be silently dropped?"
> This is a false as Vivado ensures the contiguous enabled controllers
> 
> Changes in v4:
> Remove a comment as we are not registering only one controller
> Update the commit message
> Reorder to 2/7 from 6/7 as it is a standalone fix.
> 
> Changes in v3:
> Update the commit message
> update the numctrl check
> implement get_dtype
> 
> Changes in v2:
> Adding the device tree parameter was suggested in the review in v1
> https://lore.kernel.org/all/34ffba5a-8e9a-49b9-9e36-c31d0e4369f8@amd.com/
> 
>   drivers/edac/versalnet_edac.c | 70 +++++++++++++++++++++++------------
>   1 file changed, 47 insertions(+), 23 deletions(-)
> 
> diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
> index 73feb7b061aa..19a7163e6eba 100644
> --- a/drivers/edac/versalnet_edac.c
> +++ b/drivers/edac/versalnet_edac.c
> @@ -138,6 +138,7 @@ struct ecc_status {
>    * struct mc_priv - DDR memory controller private instance data.
>    * @message:		Buffer for framing the event specific info.
>    * @stat:		ECC status information.
> + * @num_ctrl:		Number of DDR memory controllers.
>    * @error_id:		The error id.
>    * @error_level:	The error level.
>    * @dwidth:		Width of data bus excluding ECC bits.
> @@ -151,6 +152,7 @@ struct ecc_status {
>   struct mc_priv {
>   	char message[256];
>   	struct ecc_status stat;
> +	u32 num_ctrl;
>   	u32 error_id;
>   	u32 error_level;
>   	u32 dwidth;
> @@ -435,7 +437,7 @@ static void handle_error(struct mc_priv  *priv, struct ecc_status *stat,
>   	phys_addr_t pfn;
>   	int err;
>   
> -	if (WARN_ON_ONCE(ctl_num >= NUM_CONTROLLERS))
> +	if (WARN_ON_ONCE(ctl_num >= priv->num_ctrl))
>   		return;
>   
>   	mci = priv->mci[ctl_num];
> @@ -665,7 +667,7 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
>   		p = &mc_priv->stat;
>   		memset(p, 0, sizeof(struct ecc_status));
>   		p->error_type = MC5_ERR_TYPE_CE;
> -		for (i = 0 ; i < NUM_CONTROLLERS; i++) {
> +		for (i = 0 ; i < mc_priv->num_ctrl; i++) {
>   			if (get_ddr_info(&mc_priv->regs[i * REGS_PER_CONTROLLER], mc_priv)) {
>   				adec_data = mc_priv->adec + ADEC_NUM * i;
>   				handle_error(mc_priv, &mc_priv->stat, i, adec_data);
> @@ -676,7 +678,7 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
>   		p = &mc_priv->stat;
>   		memset(p, 0, sizeof(struct ecc_status));
>   		p->error_type = MC5_ERR_TYPE_UE;
> -		for (i = 0 ; i < NUM_CONTROLLERS; i++) {
> +		for (i = 0 ; i < mc_priv->num_ctrl; i++) {
>   			if (get_ddr_info(&mc_priv->regs[i * REGS_PER_CONTROLLER], mc_priv)) {
>   				adec_data = mc_priv->adec + ADEC_NUM * i;
>   				handle_error(mc_priv, &mc_priv->stat, i, adec_data);
> @@ -794,38 +796,46 @@ static void remove_one_mc(struct mc_priv *priv, int i)
>   	device_unregister(dev);
>   }
>   
> -static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i)
> +static enum dev_type get_dtype(struct mc_priv *priv, int i)
>   {
> -	u32 num_chans, rank, dwidth, config;
> -	struct edac_mc_layer layers[2];
> -	struct mem_ctl_info *mci;
> -	struct device *dev;
> -	enum dev_type dt;
> -	int rc;
> +	enum dev_type dtype;
> +	u32 dwidth, config;
>   
>   	config = priv->adec[CONF + i * ADEC_NUM];
> -	num_chans = FIELD_GET(MC5_NUM_CHANS_MASK, config);
> -	rank = 1 << FIELD_GET(MC5_RANK_MASK, config);
>   	dwidth = FIELD_GET(MC5_BUS_WIDTH_MASK, config);
>   
>   	switch (dwidth) {
>   	case XDDR5_BUS_WIDTH_16:
> -		dt = DEV_X16;
> +		dtype = DEV_X16;
>   		break;
>   	case XDDR5_BUS_WIDTH_32:
> -		dt = DEV_X32;
> +		dtype = DEV_X32;
>   		break;
>   	case XDDR5_BUS_WIDTH_64:
> -		dt = DEV_X64;
> +		dtype = DEV_X64;
>   		break;
>   	default:
> -		dt = DEV_UNKNOWN;
> +		dtype = DEV_UNKNOWN;
>   	}
>   
> -	if (dt == DEV_UNKNOWN)
> -		return 0;
> +	return dtype;
> +}
> +
> +static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i)
> +{
> +	struct edac_mc_layer layers[2];
> +	u32 num_chans, rank, config;
> +	struct mem_ctl_info *mci;
> +	enum dev_type dtype;
> +	struct device *dev;
> +	int rc;
> +
> +	config = priv->adec[CONF + i * ADEC_NUM];
> +	num_chans = FIELD_GET(MC5_NUM_CHANS_MASK, config);
> +	rank = 1 << FIELD_GET(MC5_RANK_MASK, config);
> +
> +	dtype = get_dtype(priv, i);
>   
> -	/* Find the first enabled device and register that one. */
>   	layers[0].type = EDAC_MC_LAYER_CHIP_SELECT;
>   	layers[0].size = rank;
>   	layers[0].is_virt_csrow = true;
> @@ -866,7 +876,7 @@ static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i
>   	}
>   
>   	priv->mci[i] = mci;
> -	priv->dwidth = dt;
> +	priv->dwidth = dtype;
>   
>   	platform_set_drvdata(pdev, priv);
>   
> @@ -886,7 +896,7 @@ static int init_versalnet(struct mc_priv *priv, struct platform_device *pdev)
>   {
>   	int rc, i;
>   
> -	for (i = 0; i < NUM_CONTROLLERS; i++) {
> +	for (i = 0; i < priv->num_ctrl; i++) {
>   		rc = init_one_mc(priv, pdev, i);
>   		if (rc) {
>   			while (i--)
> @@ -900,15 +910,16 @@ static int init_versalnet(struct mc_priv *priv, struct platform_device *pdev)
>   
>   static void remove_versalnet(struct mc_priv *priv)
>   {
> -	for (int i = 0; i < NUM_CONTROLLERS; i++)
> +	for (int i = 0; i < priv->num_ctrl; i++)
>   		remove_one_mc(priv, i);
>   }
>   
>   static int mc_probe(struct platform_device *pdev)
>   {
>   	struct mc_priv *priv;
> +	enum dev_type dtype;
>   	struct rproc *rp;
> -	int rc;
> +	int rc, i;
>   
>   	struct device_node *r5_core_node __free(device_node) =
>   		of_parse_phandle(pdev->dev.of_node, "amd,rproc", 0);
> @@ -947,6 +958,19 @@ static int mc_probe(struct platform_device *pdev)
>   
>   	priv->mcdi->r5_rproc = rp;
>   
> +	for (i = 0; i < NUM_CONTROLLERS; i++) {
> +		dtype = get_dtype(priv, i);
> +		if (dtype == DEV_UNKNOWN)
> +			break;
> +		priv->num_ctrl++;
> +	}
> +
> +	if (!priv->num_ctrl) {
> +		dev_err(&pdev->dev, "No DDR controllers enabled\n");
> +		rc = -ENODEV;
> +		goto err_init;
> +	}
> +
>   	rc = init_versalnet(priv, pdev);
>   	if (rc)
>   		goto err_init;

