Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796902869;
	b=gSt/8qeT+YOGEvRNV1TQxkRcPiNsjRElwJGnNETWlLJ1YZxTcymYqrbEAKjnfdvzyp7p
	 w36ItOE1oZhZ/stDQ9vA2Llo/Prv1GY+3oHjwLC8MQX8W0qPi+W4zz7kIMGVB+7e2Io+U
	 eVJ7NUjeMBOJiagMDo+ZDbD8j7EIvX25CbRobgdYtA22zsqixEI0Lxztx9a8LtYyRtEQG
	 Yy/u2xwiHCRinjgl8ljMnVjvzAAaPJd62c3UOKuvr58C80wCTL7oNKiaO3W6cJfK2lUs0
	 2Eekqdo59xH34f4TWHKHj0XHut8SNyVuaZ8LDz54kSh1qGTNQjklw0VlCUHJ8qEKXqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902869;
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
	bh=/B0cmISMizRjIBHdyJO4m645u8zfWOi9mdlfMOrSfCc=;
	b=uz0sMISdHz5UYeKCBNZbOViGXMueRo1TuKmcAywyMA4l/HYevLkJh81DJ8GP3SJ/1+IZ
	 GitoO/zs/Asqs44hcBfy7JyIHk7lYbXcHzXmiV+beDiKTd5Yt8P03S3X8WMYSDcOBPzQO
	 eZj1w8ODEyTwBMRQoNeZi6AbLmLmMBmF7gp6XKEkX85qImHtWP5dCOBIdehfqKEmEymCF
	 Rfq7gNmMQu0xm+ZrPj8VYmvPetuDL62R007MyrwFy0nkSObM3TbfzIfIO2bbaQC+AaaIj
	 02RY4D5YbPqxOApHEZ8/fQVaU87j9TyR0y0hNkx5XytArrX+LA9K9l0YP54JcSF5skw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZAwg0bwi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.31
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010031.outbound.protection.outlook.com [52.101.56.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25072606A31A;
	Thu, 10 Dec 2026 11:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25072606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ZAwg0bwi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nYEDEGhvjXXg4UHPIfOPCJzmhA2KDlsJCGr4wC92qr0ov91PaFcrFvgnmM7gkOpKu0zL/zZWVGxjf/qay7e6XXeKee73fdJEc7gzEPmtVYuocyjist65LOQFVa9WxwSBRjGkR6bAwwgra6YaVy0yLysUXt2ft13JIHSzYYdsgpSaU0jUd1P6PcjAMwUshWOvFMUmMDNIv0/NAC4h/meLKAeLep2RAYtYy8tGlfHNHl2rtvARP/XsE0WbEWFMJxrPSJD/fYKMVr8VrkXM/UdMQcH+kxImXNuaMDVZrOmpbs57CMEiAScXtanYEnJHc6V/eg9yQfxH2ufz5p2+YrofVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/B0cmISMizRjIBHdyJO4m645u8zfWOi9mdlfMOrSfCc=;
 b=tt3e1Q6x5hmVIFQTy9pBWplYAT6Y8IkqAL5ZueGqYXUhJToqla09gFUJ62Ta5Xw9BwPnfBobpd54ekIg/7H8dv+iiqkUfG/wrt2Ot9rfgCXN02XSO8mrp3LTUochcXN8VjsJx4CSvjgsYVtUYAXBvpkSvL5aAHdk2fXfeMTsBdIQjr5xYEdcHKgdn40jUy49Q0YrEZuim8/nmXQzCDuJ+C13Pc3CAwr2IRgc0UuUEuzn3pnS62gNpcPyXzVn6V0kK6fTX7Nl3xXmdfnIonIlT1xfeJ3Rtt5QWVzCYor1kk5+kudnkADQZzdC3BDEahFU4f30kK+F0gtwDe6wFA2KUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/B0cmISMizRjIBHdyJO4m645u8zfWOi9mdlfMOrSfCc=;
 b=ZAwg0bwi/gdhPAnyeiozFTwroS8gixcg4B3Y+tBdDBJt5vAGCHqryS0tFVFjDPRGgrYrSF8Xo7IBmFon2LHAkzwPBmWK1vEHyPJbGVW6oXhcrr/lbNG43M1lrGMTrD4vPBVOo16K39aM2jNrOb0UlhwoTOfqXGE3m46Mg1sFJFI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY1PR12MB9697.namprd12.prod.outlook.com (2603:10b6:930:107::6)
 by SA1PR12MB7149.namprd12.prod.outlook.com (2603:10b6:806:29c::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 11:41:03 +0000
Received: from CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d]) by CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 11:41:03 +0000
Message-ID: <93580e94-5549-4220-a23d-77f2c13edb7b@amd.com>
Date: Thu, 10 Dec 2026 17:10:56 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 5/7] EDAC/versalnet: Make dwidth per-controller
To: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
 linux-kernel@vger.kernel.org, linux-edac@vger.kernel.org
Cc: git@amd.com, shubhrajyoti.datta@gmail.com,
 Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
 Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>,
 haydenrinn@microsoft.com
References: <20261208124624.460000-1-shubhrajyoti.datta@amd.com>
 <20261208124624.460000-6-shubhrajyoti.datta@amd.com>
Content-Language: en-US
From: "Pandey, Radhey Shyam" <radheys@amd.com>
In-Reply-To: <20261208124624.460000-6-shubhrajyoti.datta@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0060.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:ac::14) To CY1PR12MB9697.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY1PR12MB9697:EE_|SA1PR12MB7149:EE_
X-MS-Office365-Filtering-Correlation-Id: bc252cdc-f28a-48d3-2cce-08df56b2780e
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|4143699003|11063799006|22082099003|18002099003|56012099006|261026121527099003|261028144727099003|10067099003|261026140227099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	BUJeQcjGFyBikblducQIrfPgkTmSUpygeAlLVpf8Ho5BexYXg6sUiLlwKm13/MoC4u1c9dX9QKyFXkWQRUIKYT2AQCKDLoCaMI+4WSe+hv/a8UKWulr+I/yp6br1PGf0yWf5JVkAcGZXHzn2uOUlRH/8CHLYQES64nanIRrPnTmlCMf5COTadelFd5k4XnJKEivELZzjx0xcCGMl2JdQUxBcDJZyj1+AqhrVdb92noSv9iH4CJbFto58M0GyQHKmSKpKkmrxoll2aKM7+JMtOmO6ow2WKwaDaB8CHZG1tL5sOR1Yamv2K6YT9hg1b9vg+SyJobAA0MCPrdYL4zMmFhIX3u/gGrEOp6pVdSlc5u1CUIWZUfkrqhyerAwvYhHTTC9v1YYX+R7XF4bnlFajqMTCCER4+1Go3pTCzlc1iOKglhOtEh9MIII4UQdgZGSjuiQ/ouVQXvrO1qT+4GPRCr8ljYVxeEJgTIh17tmfk2GeOZCN4ib+xOslY/3dyEOz4E3ZqwwNkdD88UVyPQotN6wAcfiyK9ZW4xjcKVOVOvRGHgoPL1BsC8pOvrVL4WMsF4Rj1z3Wftf+6nTVKmb6nNJp5v28t54coC72FrMAuzc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY1PR12MB9697.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(22082099003)(18002099003)(56012099006)(261026121527099003)(261028144727099003)(10067099003)(261026140227099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aWxsNTdCMEFtSm80UzJSV0R4SWlnQzNSMFV0MFdLTHhhZzMyTlhYNjNNRU5Y?=
 =?utf-8?B?R3NxRUFtelNIVmQyMi8wTGowV1hMTkplN3JEQU5wdUdhcUhMTFJ4RWxkV2Zv?=
 =?utf-8?B?WTZFM2lqTTdENk1EVWFtS1orYXhhcnlmeHRoN0o5V2tsSVR1TXhySVlNVXRx?=
 =?utf-8?B?MlRNdWxjdTVpM1NiMzQ0SXp4ZEhhbm1seGYxQ3ZPNEJJWkpnK1dnckJ5a3FT?=
 =?utf-8?B?S00xbHFzRUVHS0lsRjNDQXR3MkRYQ3JaVzlOcGoxTVQvYjUzYUxGU0plMDJ2?=
 =?utf-8?B?T0NvZ1prQzFuajhXajVZMlp3QUdNdDlTRTVLdmJhQUNTUnZZWGdYdkJvMmo5?=
 =?utf-8?B?QzVyRThEaEVXclJWbkd6TlRlOGM1VjZGTVpMTDdCbW9uZlNmVzRuUkNnSHIy?=
 =?utf-8?B?bEJVbERxNEFPbEQyRGw0NVVMOXd0SEVSNGY0dTdKaDQ4YjBma0NvWkVZenNE?=
 =?utf-8?B?UVBFN3o5MkYxcVNIbXFiQlBaSCtzVWJTcEVyTlhPVnh4endIaGFjdW5PQVNj?=
 =?utf-8?B?SnV2UExVRXVWMXllK3hxK0ZUOXhTYTJodlVCdG4yR1oyRkJZclVDNHVsVnU0?=
 =?utf-8?B?OWhCd0VtY1F0OUU0ZWlRNDJ4eFZDZnpjM2JLSFRRVFBReGpQNWd0b2hPS1lh?=
 =?utf-8?B?S0hDbmtUUXRZQi9peVArNW5Td25jM0U3cmdpUUxMcmI4cDNKek5PQWZEcjJl?=
 =?utf-8?B?WklxSHovdXlBNXZhRlJLWGRFTVpNL1Fzb011djZHVXNFRDNEb2pUcmFLTFl6?=
 =?utf-8?B?OXR5TlVFQmRFWFFCUkVGZVljcXNtc1ZUVXdDZmhuYTZudXZUVDJVSUl5bktv?=
 =?utf-8?B?WkFNSWdQazlLNTZ1NVFuZkg0MzZOVXhad1dKMnJkZGkwcWNWeDA3UVhwdmpv?=
 =?utf-8?B?K3dSamFjVHVSSTVlQmo0T25BSGsxNFdxUXpKaDc4Yy9hY2tCTlcyKzFQTWJo?=
 =?utf-8?B?NmFkNkdkaEhvbFRIWEFFckIxUmx2VXVHVTdWdUIrK0JzSElMczMrSXVwZmFL?=
 =?utf-8?B?NUVIbm5YWTlsU3djQ1FKWUszMkRlR0hYYVhyYjJ5RjZ6QjhYK0hSSWk5MlJa?=
 =?utf-8?B?Z213bStEZDg3eUYrNUx3QUc0djdBOXF0ZnNmYzJuTmpkZ3Vta3A2eUdqRHE3?=
 =?utf-8?B?T0lDbzRNbnJBTjhNWTBQemQvdzc0ektHL3pqZUU3eEFyNzJnZE5neFJsTStN?=
 =?utf-8?B?TjMwcG9sTHlZdzFwU0p2US9NYnNSL1ZNV0VtUW9aMXdnRlRvMHZuVmRnMFIv?=
 =?utf-8?B?dGNVSkVmMy8wblJYVmZYT1ltem9IRkozY3g2WVVLM0RmeTZhWUJRODZFa0lq?=
 =?utf-8?B?bEE2aE0wMVFrVHJwS1RWODBUUWdvMlNTQWVEN20xYzBaRVlCMUtlV1hXSWNE?=
 =?utf-8?B?eUpwQU9MVS8vK3JFT3BqTDR4SFZZV3RhRTVKeGJMcXRscFpUL3BVc0pWVG4y?=
 =?utf-8?B?TVhXWTBOejhFR1RFK1FBZHJEN0c5SE1ZQjNJUks3elZPTVpsQXdLV0hiM1Fu?=
 =?utf-8?B?ejRTTkh4TU5DUmQzOXVqT2F2UnlnaXRVbzc5bnhMMjZwbkZHZTNHYk9tYUxU?=
 =?utf-8?B?Qnp2VDZ1NU1UdndBejM3Mk5QWVZ1ZkprcXVJQkMvY3p3NWJKRG9oZnc3T1RS?=
 =?utf-8?B?d21ETUlqV2Vib200WG81dWtnWWMzc1R5ZHRFVkdxdTlSLzlIRWtVNDFHWkM2?=
 =?utf-8?B?VkNZSWliaFNEdDRjU3dub0s1M0podTl5YkttWmhaZy9IUEs1WXE0TEc1Rlhz?=
 =?utf-8?B?MmZBQ3l0WHBWWTE2S3plY2JwRXFLTHh2cXcwMWlEWERJY1FyeEMxUEtxNUpE?=
 =?utf-8?B?b3c1c2tmc2Rsamx6QTU0cG5ZMXdIZ0ZJUHMrSXlDRklvc3lieXFoa3U3dHlE?=
 =?utf-8?B?YlpwQ216MVgvbEtFRW0yWVR3WXN2VGorS1NCRFFyclQ1aUxGWnVEaUM3U245?=
 =?utf-8?B?Qko0OHYxazh1V05OcTkxS0ZGVzV4VitFZTRLSjB1UjZaTE9HV044WUEyQ2cz?=
 =?utf-8?B?Tk5WRHBxVS9RN2NMc0VqSXc1K3h5M0JweEdOREpTc2JCQzZzb3I1S2FhRXZ0?=
 =?utf-8?B?WFVzRE1ZemU3VFMrcDJQSm1NNEEzQlRESmVEdHlseW8xdW9ZeGVZb0VpSGx0?=
 =?utf-8?B?dlBaekRkU1dOcFR4Qy9HSVZYZzN4S3R1QVJkQWZWSHplMzNDRW5MMXZwMmh1?=
 =?utf-8?B?bFJsNnd5Yi82VnBZRUc0dXozN1cybThSRlBhVGlwVy9mZnd4dW9aTTVtNmhQ?=
 =?utf-8?B?T3hVTVZvT1dlVWFYd2RSM25ON1NqVzIzQURmbTl1ZUNHeHkybmM0MlNUVDk4?=
 =?utf-8?B?MTNoU3AwOXh6YVJUR29BVVdwYk9xczBjZENKV1NrSDFTclE2N0RKdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bc252cdc-f28a-48d3-2cce-08df56b2780e
X-MS-Exchange-CrossTenant-AuthSource: CY1PR12MB9697.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 11:41:03.1867
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: N3KdwqiDXwq+LacMXSOmBLba07dPb2nznff5gsrteWbqsQJ+TWmjanj0KY4Mua71
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7149

On 12/8/2026 6:15 PM, Shubhrajyoti Datta wrote:
> Currently dwidth is a single scalar in mc_priv, so each call to
> init_one_mc() overwrites the previous controller's value.
> 
> Fix this by converting dwidth to a per-controller array and passing
> the device type directly to mc_init() from the detected dtype.
> This also updates the DIMM device type reported in EDAC.
> 
> Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
> Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>

Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Thanks!

> ---
> 
> Changes in v4:
> Update the @dwidth kerneldoc.
> Reordered the patch
> 
> Changes in v3:
> Updated th description to dtype
> Update the memory allocation in edac_mc_alloc
> 
> Changes in v2:
> https://sashiko.dev/#/patchset/20260724171945.2812749-1-shubhrajyoti.datta%40amd.com
> New patch to fix shashiko review comment "this is a pre-existing
> issue, but is the per-controller width overwriting the shared
> state for all controllers?".
> 
>   drivers/edac/versalnet_edac.c | 18 +++++++++---------
>   1 file changed, 9 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
> index a988c4294b01..d11bb91e9b87 100644
> --- a/drivers/edac/versalnet_edac.c
> +++ b/drivers/edac/versalnet_edac.c
> @@ -143,7 +143,7 @@ struct ecc_status {
>    * @num_ctrl:		Number of DDR memory controllers.
>    * @error_id:		The error id.
>    * @error_level:	The error level.
> - * @dwidth:		Width of data bus excluding ECC bits.
> + * @dwidth:		Per-controller data bus width excluding ECC bits.
>    * @part_len:		The support of the message received.
>    * @regs:		The registers sent on the rpmsg.
>    * @adec:		Address decode registers.
> @@ -157,7 +157,7 @@ struct mc_priv {
>   	u32 num_ctrl;
>   	u32 error_id;
>   	u32 error_level;
> -	u32 dwidth;
> +	enum dev_type dwidth[NUM_CONTROLLERS];
>   	u32 part_len;
>   	u32 regs[REG_MAX];
>   	u32 adec[ADEC_MAX];
> @@ -403,7 +403,7 @@ static unsigned long convert_to_physical(struct mc_priv *priv,
>   	else
>   		ilc_base_ctrl_add = ilcmem_base - low_mem_offset;
>   
> -	if (priv->dwidth == DEV_X16) {
> +	if (priv->dwidth[controller] == DEV_X16) {
>   		blk = err_addr / MC5_X16_SIZE;
>   		rsh_req_addr = (blk << 8) + ilc_base_ctrl_add;
>   		err_addr = rsh_req_addr * interleave * 2;
> @@ -477,9 +477,9 @@ static void handle_error(struct mc_priv  *priv, struct ecc_status *stat,
>   	}
>   }
>   
> -static void mc_init(struct mem_ctl_info *mci, struct device *dev)
> +static void mc_init(struct mem_ctl_info *mci, struct device *dev,
> +		    enum dev_type dtype)
>   {
> -	struct mc_priv *priv = mci->pvt_info;
>   	struct csrow_info *csi;
>   	struct dimm_info *dimm;
>   	u32 row;
> @@ -505,7 +505,7 @@ static void mc_init(struct mem_ctl_info *mci, struct device *dev)
>   			dimm->edac_mode = EDAC_SECDED;
>   			dimm->mtype = MEM_DDR5;
>   			dimm->grain = MC5_ERR_GRAIN;
> -			dimm->dtype = priv->dwidth;
> +			dimm->dtype = dtype;
>   		}
>   	}
>   }
> @@ -914,7 +914,7 @@ static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i
>   	if (rc)
>   		goto err_put_dev;
>   
> -	mci = edac_mc_alloc(i, ARRAY_SIZE(layers), layers, sizeof(struct mc_priv));
> +	mci = edac_mc_alloc(i, ARRAY_SIZE(layers), layers, 0);
>   	if (!mci) {
>   		edac_printk(KERN_ERR, EDAC_MC, "Failed memory allocation for MC%d\n", i);
>   		rc = -ENOMEM;
> @@ -922,7 +922,7 @@ static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i
>   	}
>   
>   	mci->pdev = dev;
> -	mc_init(mci, dev);
> +	mc_init(mci, dev, dt);
>   
>   	rc = edac_mc_add_mc(mci);
>   	if (rc) {
> @@ -931,7 +931,7 @@ static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i
>   	}
>   
>   	priv->mci[i] = mci;
> -	priv->dwidth = dt;
> +	priv->dwidth[i] = dt;
>   
>   	platform_set_drvdata(pdev, priv);
>   

