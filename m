Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797503320;
	b=KJq164iPXIXEt2tCX+vVOfvAmXvXZreamuSjZ8D1LvArfzYRStlnXUltxYi4qVDWZh0d
	 70ZiJ5ViUGweZwK7ilEoA4JVbjoIRolp/VxW2XsFwpPajEmS+7k56UA7lZ+XP9JzrJz55
	 14bFPtvLekT/qH0/jDuGDgmdTbL/jgpPLZ5DYwZ1EUHn6pOVd1uNL4fYu1eT4Q5y43zJu
	 dnXSrz/tgUYK414iQBokmUXOzM8HTAWHIvM9LYJsCG8eHyY5yOHC5cRiU6V4IomhU4WwS
	 eqADzD4afUEN7mJ6zv7/KjXzA/jt4B6ZIKzxBYAMj8ZoW2WCzWoN4uzpkexAHVy3I+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503320;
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
	bh=C4ARX7ey2QXMSnX9bEv/gSI2UtP+5orU7DfMc1MeFfk=;
	b=Jh80sK/BVIQq3Ig0DOu/tXQ8yoxXfsi5tEma82cNu2uiHTNi22hkVo57oQCgT7PC+pyw
	 cnqhbALDHaS7pfUaLp/RL0wUlfcxbXqBEA/ti+pY/L0g0LW5y6gLalGR+PTipCgKzYMw7
	 NHe5dp3P6tEl6R/2gUDcJYSO/MrfGGL9X0PfsmA/l3RXT2AHXK2czDY/74r/kLGyXdZny
	 IHlieEBDaAYzydgqoV2d0tgv5qqlefVQbjOvXC2gem8Jbr/GtnMtfaY5cFCNxrRV2Tzdi
	 n085bnIpUm3aoCy2TwEpMMjhKdsm2ddLTD8h/rTh7+bSPrpdjE3fgLmrtxdduoHL87w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=i9OlD67o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.36
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013036.outbound.protection.outlook.com [40.93.196.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45D83606A31D;
	Thu, 17 Dec 2026 10:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45D83606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=i9OlD67o
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ysaQfFYzrDK23/4xHrg7aliGxCHVMBdJRAd0WPal//fEGOCJs9kIfnKbp7SgYfAD0suN/7cdnqrjiYEPdUbsz+ILjOTAf+uTciH6oeytKBbHlryXHIDluDQbYTYK1HF49IHANpqkrhiwsIFutn+wrZjiFZ+VNP9GRY6lC80b/HO4FCrcjAdzyZ3qHaYsY7LyaIesjJdIqdY2zQtXbEi8QDbbbPrMSpWV1/KA320ACVD07Xgd4tIT6/zJmvAiWhX1kD3i8FYoDk6I970DGsdeHmtBkHgEp+u5nu8nkPLVWGc6EnfVOQDV3xnR81mZOm8hngNRSenJ/M7ZiYI9xHyOZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C4ARX7ey2QXMSnX9bEv/gSI2UtP+5orU7DfMc1MeFfk=;
 b=AwbVfWpqbQw1VjcUQ6gz5VQfi905omr/S0ueV7GDdq75LBYEwze7PHVSqwapSQYhnVOVAPT3B4Axop2D5J1tlR5HRI8DRTIVtMwrT8N7FBstt+7Jg7EaAPRQBo/VQdcYBNuOYn4D5SD/MWXjB6lBt82dkX6bzRLh0LU2fUyVvZPgEg7l3xOKaw/kwbkQxMSbBxPBiQKoBgSIUf2KysNL+Xje4X+n1OQTkpqHIkWnozomLdZDNmJE+e0OKIsyeNtPLrsiYWhcbrX1xE6Ld2C6JqVYu7I01rS/zX9hLiUvZk22Vw3x2amzY4+2LbQq0TbK3zE7ExVvHOUEbNAsAFsiuw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C4ARX7ey2QXMSnX9bEv/gSI2UtP+5orU7DfMc1MeFfk=;
 b=i9OlD67oMKgoDWfFRLBWRn83Nbx6KJGRef48qZN6iJRkyITIXzH5KXIfG8bbWvP+yl2eTG4QJpOrv2x0DKX4ddNs8060eF4t7KvA2wluiVN0v0G6MBpQIFa6c8+DaEbqDGg59z2/Gi0Sw/SnEYfy4NAm4TuziB6PLm0P/fzdZzM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY1PR12MB9697.namprd12.prod.outlook.com (2603:10b6:930:107::6)
 by LV1PR12MB094641.namprd12.prod.outlook.com (2603:10b6:408:505::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 10:28:38 +0000
Received: from CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d]) by CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d%6]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 10:28:37 +0000
Message-ID: <16fdb93f-6a4d-48ee-b926-ef8209b9f90f@amd.com>
Date: Thu, 17 Dec 2026 15:58:29 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v3] net: macb: check pdev->dev for wakeup around PHY
 PM
To: =?UTF-8?Q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>,
 chan luna <NicoleBarnes6102@outlook.com>,
 "conor.dooley@microchip.com" <conor.dooley@microchip.com>,
 "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>
Cc: "radhey.shyam.pandey@amd.com" <radhey.shyam.pandey@amd.com>,
 "nb@tipi-net.de" <nb@tipi-net.de>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 Harini Katakam <harini.katakam@amd.com>, vineeth.karumanchi@amd.com
References: <DM5PR20MB2134C50276AD43E743322607D25E2@DM5PR20MB2134.namprd20.prod.outlook.com>
 <DNMXGHDSKDX3.16GV9XMZXAPUG@bootlin.com>
Content-Language: en-US
From: "Pandey, Radhey Shyam" <radheys@amd.com>
In-Reply-To: <DNMXGHDSKDX3.16GV9XMZXAPUG@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0224.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b4::16) To CY1PR12MB9697.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY1PR12MB9697:EE_|LV1PR12MB094641:EE_
X-MS-Office365-Filtering-Correlation-Id: a314108c-0606-4dba-fdaa-08df5c2882cb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|4143699003|56012099006|11063799006|5023799004|6133799003|22082099003|18002099003|261028144727099003|261021121427099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261021135927099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	54wp58Z0y04qCawZyv4oYc5Han8Nq8Zfs8Kc23xkLEGXNoZqhq+zTPP9PJ+/IoeVJx/sXKNQX7b2KGXHIstfMY/0WUJZwyF/pn41cmHuDM/wV2az3zG+rVNA5KlxFv81KVilqcW3k33ahAcoj0iajJAQWFCNgiLYK7+S0k9A63rS7MSqxQYTsJn8ick2M92dWjcO7IHGLX3dwBtOaRb7agGsPwNYTeP2fpB9U+3yFDy5+aWeA2QDQOId+c822JbWUZSEOmU86GpAzLGEoQ6Q6oAlg9VllGEBjX6nlYpVNbp9KOcoQGaAUflDrTFnaYeaS/S2/hbKb1qUUO5FKw1qh9AMhyNL+REx05TD7xDDVYNr8GSa3Hn3zWaWYgQcLcOYMIDqr+NbdkUl2mB2g+hjJiSdT0+4mITUU4vPmAgoJtZy7ImoNSRFfnE3LaASuiLNpMQ9gZK85+NM/864Vl8+KyNupqdqNgB+9Lxm3aPTcPxpaCkU59/MbuNrUVardUZHXgYfgrPiRo9QZZ0K8PxIJOCWtBSJsldhy3shg5UuE68MSLlEngbpm95R88JYeBj0oJHhRuChas87yp40i3JC/RlJuYxxw1UinI1EZ58XfB9atXlV5QGclE150Nc4eLxB9ZrE84QwavhGRF84fltWc3k2xuMUPfUYXWCYBTBjBFo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY1PR12MB9697.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(4143699003)(56012099006)(11063799006)(5023799004)(6133799003)(22082099003)(18002099003)(261028144727099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261021135927099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TVVJRkEvdktWdnpKS093cUVreWJaM2s4SWRINjJDdFF2VEpHU1Zja2hzdTZH?=
 =?utf-8?B?a0Z6QytOTVg3V3FVWnVPTGk1SmpKNFVSNVF3TEV3WFg5NnJNYjBIb1IzcnNt?=
 =?utf-8?B?OW5hRlA1NzNUYnpJM3MxVWhNMytaYzdKaDhUVGVXRjdkWlZmOG5LY0wzVHlG?=
 =?utf-8?B?U0xCalovYzJjK0NPSTlIOVZmTG42VURSbHdBbkF2UXgyZTQ0ai9abnlFcm9i?=
 =?utf-8?B?NlNuSlY5YWhOYWtlYnNnM0kxUW4xUzdTUEVoclNvajZRN0gvTllkcVk3RHJS?=
 =?utf-8?B?eVUyTXBsYzlVUVJyQ0lEa3ZCRVhBUXdmWmdYMWRSS2xYVE5EaGl1NzlwYU1Z?=
 =?utf-8?B?blRLWFlWdmg2blpjWWd4UlJhNUYvVG1TTzE3L1NISGhtakw4ZEt4YVdmb3FL?=
 =?utf-8?B?Wm51Mjh6M1l1LzJXZjhJZjVCSjBJdDlvNDUyRk5MdmhPSUoreklNd25vTGs3?=
 =?utf-8?B?Qjg0Mk5ENWxPeXhpM1F2VmtONjNuMHAxbXRRdHp3bTQ2RzAvSXBnck1VdTdl?=
 =?utf-8?B?YzQ4ZTNFcytuK1RIa0QyNFh2alpld3U4aHJqUWR1QXNSSkdHL0hadUdsRzhD?=
 =?utf-8?B?cTFVNDNMMTN0RjdMZnFTQUdIZlVYU0ZsS2crNk1qNFpFQ1lGM3ZLdzlRcWRH?=
 =?utf-8?B?NFZhT29jVm5kRCtQcExEWUxjcitXSC9YaXQvQnB6OXpITEFSbGtxK1BPR0pZ?=
 =?utf-8?B?VVdCMlBjd3FoWmhHTEtDTUI1QVpzNUdoUmRCYTVDTWRlalRrbHRNUFdqZ1JM?=
 =?utf-8?B?ZW1Ja3B1Vk82VDhzWjZCbDdLOXBTNGdpYTNkc0ZSbXl3aDB6clUrUlFvOXRJ?=
 =?utf-8?B?MHRUWjFnQTdrUjFrNTdBUWVGQ2U4RTFoTUJENnlJRUllSm1aZ3ZWVVJaS3F0?=
 =?utf-8?B?QkRabkV1bkR0bzZrRmV0bFpPTGJ0YU5NTnR5aDVqeVczLzFicUcxb20xVG94?=
 =?utf-8?B?VjBFNFpKbzJpZi9kVm55M0NtKzlzdUlQb2hub1h0d1ErOFREanQ2U2Vka0dz?=
 =?utf-8?B?WHpHQzJwYWY0RStSNnFXTmxpSktoNFkyL2E1WDhqMyt4SGxkWXp1ODBMWVBX?=
 =?utf-8?B?a00xaytIcGhUbWdnQjBzRkJoeVJrZFFISGNEOFE0NGpmalVQbGgza0VYOXNW?=
 =?utf-8?B?TUwrTjdhaHFxRjVxUlQwdnNRTWdxOGsrZS9NbW4rdFpqc1M5NmNicC9DM0Ur?=
 =?utf-8?B?U09ZaXdwMXhkMmkyeVgyTjU5cUx0VUVudENqeExxejFMOTFRS1RoOTc3QTg0?=
 =?utf-8?B?bzJBWVZpV3dSWFp3bVgzRWtTeGlOZTVtL3VCdzZKQk9mUmhJd3NXU28vbXF0?=
 =?utf-8?B?RDJVVmdMVEdDbDlCajNETy90cVdYYzlvSmU3bFg1T2taQVBVbW5kUGc0R0JS?=
 =?utf-8?B?cDRLQmZmZHU5dkJMMlVqRDJNcHV6WXNaaHdTWm9pb21zLzd1S0dPOUFMRXBp?=
 =?utf-8?B?bEZxWkpqdU43b0FkbXNvY244UW9mcHNBZE1MZGtNQ2FhS3NxZG5tOERkbUFZ?=
 =?utf-8?B?aEltdy9VTTFmMTg5U2hDWXBhbTNxNEdlRW5tQjhEREFQL011UWxCY1R2VjFy?=
 =?utf-8?B?RnB1UlY5ZVQxbEE5MzVwQmZ5MlBRcjc5U1ZKK05FcWk4dVdodEZWUElEQXJa?=
 =?utf-8?B?K0Z6K3ZPTGFKRk45Qm5uYTVvVms2MkR1ejQvUTBDUDl2NHBITnJlVEFHanEy?=
 =?utf-8?B?RmhKUFFjN1dadnZpNXFzMHJMWkVDVG1lWndjYnFiM09wcXM1amU0SmhzYW1j?=
 =?utf-8?B?OThwSFNuZjZJUVJUQnpyTjhOc2lZd1FFSWdJTFdOWUc1N2svY3VGc2t3L0RK?=
 =?utf-8?B?VWJxRTBwZTdpZmh4OG9HRUpLWWRKQzhkWjRKMVJBblFqcDlOZXBPQk90RENL?=
 =?utf-8?B?WmF0b3FtSmZSMnhNRzRTUEZBRUhoNVNIZEhIdmJVZnYyOVZhY3B0cTE4V295?=
 =?utf-8?B?bnBHZlhXcGlnOUhtNUJzMjFxbkVjd1AyRkVpVWlONVc3SUZGMXAxdmg2Wmhm?=
 =?utf-8?B?R3ZFcmpST01NOEpyWm16dnRhTnpsRnl0UVpDY01Yai9pRTl0WUEyYTY0bFRN?=
 =?utf-8?B?azVSWkJFYUZjNGJLb3lNNEtxNTQzWEpWdFQ3MU1hRTNlR3FHbHVCK1A2bzRw?=
 =?utf-8?B?R1JLWHpPT09tVGFxcDhqTVNYMWJPNmsxL3RvUjFQb2RzN1ZrdWR6dWYxYmN2?=
 =?utf-8?B?bUptU2wweDNqaHhac09aWVpKM2NqZTRQVnV3NVpQODJ5SnBvb0xtNSt2U2o3?=
 =?utf-8?B?ZnF1NjF4Q0liTkVKRGU1SUdnSHVvQUFhSjUwcVp4QUczMFYybHlKejU1Rkdk?=
 =?utf-8?Q?YbGxiUWyTCqYInVhxZ?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a314108c-0606-4dba-fdaa-08df5c2882cb
X-MS-Exchange-CrossTenant-AuthSource: CY1PR12MB9697.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 10:28:37.6327
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VcZw+S9WE9WfZ7cG20OMDL2lSj8mcRDLyLvgxQ9q1F/8LZxJBf6yYz0KxcHPAOvo
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB094641

On 12/17/2026 3:45 PM, Théo Lebrun wrote:
> Hello chan luna,
> 
> On Wed Dec 16, 2026 at 2:17 PM CET, chan luna wrote:
>> From: luna chan <nicolebarnes6102@outlook.com>
>>
>> macb_probe() and macb_set_wol() keep Wake-on-LAN state on &bp->pdev->dev,
>> but the phy_exit() and phy_init() guards in macb_suspend() and
>> macb_resume() check &bp->netdev->dev, which is never wakeup-capable.
> 
> Agreed.
> 
>> Because device_may_wakeup(&bp->netdev->dev) always returns false, both
>> guards always evaluate to true and a WoL suspend calls phy_exit() while
>> the MAC is armed for wakeup. On ZynqMP SGMII this drops the PS-GTR lane
>> refclk, and on resume phy_init() logs "phy_power_on was called before
>> phy_init" and reprograms the lane PLL.
> 
> I dislike this paragraph for its assertions about what happens on a
> given platform. It makes it sound as if you tested, especially the
> quoted log line.
> 
> Also why talk only about ZynqMP? The code you are changing is used by
> all platforms with a MACB/GEM IP.
> 
>> Check device_may_wakeup(dev), like the other PM checks in these
>> functions. Keep running phy_exit() and phy_init() when !netif_running()
>> since macb_suspend() returns early without arming WoL when the interface
>> is down.
> 
> OK so for now we talked about going from:
> 
>     device_may_wakeup(&bp->netdev->dev)
> 
> To:
> 
>     device_may_wakeup(&bp->pdev->dev)
> 
> That I understand.
> 
> But why change the phy_exit/init() when the interface is down?
> That change isn't justified.
> 
> I don't say it is wrong, but it sounds unrelated and needs to be heavily
> justified. Most importantly, it must be done with hardware to test with.
> 
>> Found by code inspection; compile-tested for 64-bit RISC-V with W=1,
>> not tested on ZynqMP hardware.
>>
>> Fixes: 6c461e394d11 ("net: macb: In ZynqMP resume always configure PS GTR for non-wakeup source")
>> Fixes: f22bd29ba19a ("net: macb: Fix ZynqMP SGMII non-wakeup source resume failure")
>> Signed-off-by: luna chan <nicolebarnes6102@outlook.com>
>> ---
>> Changes in v3:
>> - Keep calling phy_exit() and phy_init() when !netif_running(netdev), as
>>    macb_suspend() does not arm WoL for a down interface.
>> - Update author and Signed-off-by name and note discovery method.
>>
>> Changes in v2:
>> - Fix inverted condition wording in the commit description.
>> - Request hardware WoL testing on ZynqMP / Microchip platforms.
>>
>> Radhey, Conor, Theo: if you have access to ZynqMP or Microchip hardware
>> with WoL, a Tested-by on WoL suspend/resume would be appreciated.
> 
> Just to clarify: I have somewhat of a feeling of aversion when reviewing
> this patch. It probably read through with my review above, sorry about
> that.
> 
> I'd be happy to help someone working through some suspend issues trying
> to fix their hardware; but here what we are doing are guesses on the
> right approach.

Hi Théo and chan luna,

I have CCed Harini/Vineeth to assist on review/tested-by tag.

Thanks,
Radhey
