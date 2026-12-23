Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798003746;
	b=d4M2ihRDY0sUZjeUtQlPtm/ENUXCpsVEBUQAv4NA6Xja6j2cnSLzTsxE/jnDmdZ+UMzn
	 HiU17LVDnAsEFLiYnSEi34tohEtoI7vqYI7gFOO0GkxEiWaMd3oEtH/PRLDA31gCL/exZ
	 jJmtoCv5ldGu4YMVa7unjmse7EW/53W/kgpFBvQHvTgSzM89ZMKSiSEqZBobuRmKXz/DM
	 EW+PNfhgExC2uRt0tLLNBz4FZz8Cvm3ndtsWgFK3RVrqP0yexvzTffwu7ZIeZDADWhsRE
	 ePLxGYMyVhZMVY8WoQSYBoiSnP7qYgvMsLMTx0uJKVQAtf9Ec29qTviTMGGvGVy38FA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003746;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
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
	bh=t0QuvV8L9I7wiupfCdFN61aXHPSUT93liJEdhnYj7kY=;
	b=I7cSMVcvXBOwNJP+S7A1Qbzp22Ky+Uu66W6DTEcewImAd2njbFzS9pI8OxNbZFWgZ+ZA
	 4YmHSe1EtuRWGbQimPTC8lgEyW0Ot4uDsZb0Wm85nlPueJIap+JShJO0TBlq+K4RTQ/69
	 LgLH9IsmBUoTS684b0V0aQX5DUUTSCZqwaS5Y8XxrQBWiY5scc8nFNytLFmS/3aY++iuM
	 xuXsiWBbzzKVmDA8BXFc5FAdGv0k+lMwWV0/v+oAM/TJdgCGNsNxUTGqO3PZx9D0K1fd5
	 aWustMzsfzrGCCZZM7zePOPfwjJKWvAUeol8+1+hPI6DlJNNt63SYII50rNKxOZnqOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=x3xYOWjS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.21
Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazon11011021.outbound.protection.outlook.com [52.101.62.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12ADF606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12ADF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=x3xYOWjS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IXfwGi2iKdpE+88foPs9HUb4cUdi7+vltI9aqFkT/t45VT2xWFjrM0piAE7Em+2PojRSp0IQkKFnYANFci+/a+hlOHvmng5YhDRne07yC9vEQ8hNusuMtFsh0swW2ZSoiKf8uZcfwSeanvD71VhJ9Pw107Gyh0tqm1XvjR97t6eug36CJpazP8HChiiXN1CarZDQgeimdOWVg6H6bFfYzvAzkQejB31RQlMzyyZMlG/TU/dNA3Vvxp6ynrkKMfTspEM++G9f4Lm1o/+lISEltZ7SplUbJKF3cly9ztBngRKnap2YAJ1Rn9i8K2Eda/lZixf64NQbtXEkR262mLGQ0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=t0QuvV8L9I7wiupfCdFN61aXHPSUT93liJEdhnYj7kY=;
 b=Q+zZt0P7z1gjvvulX6lbiMFojJEWB8zIC+5wARXx5uI+BAVi4klKw7nd+Q5UTh9vKTuFPSnnK8osjNll2+7bKd3JzAbB9rX3acTFuTTgyhHrsx3DdqahbSBm8BEufWlq8MdKa1tcwgi/cjhHOKE5h/z/u4Xsqujev7avJe2ftw//nvTVyttbezVOkZHs9XvWqtzbhHeiCozXluXG4vnmRX1k2x8+gfJigpnwWP0FKsfTBWAUfHoWD3zWBB4z4Nsl8TRVVAc8ttZbwrpZta5pxVuMYpGe1Jru6E7wCLM5nMM3F0AR7MD3AzD+XNC+zmJLEslY2lrc47g9xOfJgTTjeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=t0QuvV8L9I7wiupfCdFN61aXHPSUT93liJEdhnYj7kY=;
 b=x3xYOWjSkJQi65vivP7ccg8S1ldOcDi6RS1Ila2wTNJpk5YKksxWy/3XITPevXYvs4sDig1OSe9SD5svrhPlybg3tlCPpRf9+4OxI29DCalnbOqUhQqs0OW4bfjzc11QvglwELoavoZLbeevINd0B0bZjtiW5hcAVtABsoZEuNU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY1PR12MB9697.namprd12.prod.outlook.com (2603:10b6:930:107::6)
 by SJ0PR12MB6712.namprd12.prod.outlook.com (2603:10b6:a03:44e::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 05:28:44 +0000
Received: from CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d]) by CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d%6]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 05:28:44 +0000
Message-ID: <d9fa8e0d-3787-4c43-8783-e92182c605d3@amd.com>
Date: Wed, 23 Dec 2026 10:58:36 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 4/5] soc: xilinx: Fix event manager CPU hotplug state
 cleanup
To: Prasanna Kumar T S M <ptsm@linux.microsoft.com>,
 jassisinghbrar@gmail.com, michal.simek@amd.com, tanmay.shah@amd.com,
 saeed.nowshadi@amd.com, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, ssengar@linux.microsoft.com,
 tgopinath@linux.microsoft.com, srivatsa@csail.mit.edu,
 jay.buddhabhatti@amd.com, gregkh@linuxfoundation.org
References: <20261204050453.18005-1-ptsm@linux.microsoft.com>
 <20261204050453.18005-5-ptsm@linux.microsoft.com>
Content-Language: en-US
From: "Pandey, Radhey Shyam" <radheys@amd.com>
In-Reply-To: <20261204050453.18005-5-ptsm@linux.microsoft.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN2PR01CA0206.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:e9::17) To CY1PR12MB9697.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY1PR12MB9697:EE_|SJ0PR12MB6712:EE_
X-MS-Office365-Filtering-Correlation-Id: ff2a8ea7-15a3-4aa4-75a9-08df60b59ca1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|56012099006|11063799006|4143699003|261009223027099003|921020|22082099003|18002099003|261026140227099003|261026121527099003|261102123227099003|261021121427099003|261022105027099003|261028144727099003|261021123027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Pb/QcSiBDu16Cf4vt4UWxrsOFEi1NibaireJSqR4/VnVEGkMoIW4ib1vui8SUa+5KMmLuHiKD1nS/Ypg4x/BNAHAnbVccVEC1nLbuLvOe9RYJQeWnRKyp5tXopIv6mpGpoFrOVK27I64hb6gwtlevTgieX+026RCu+h5CtszkOZvV25I62wBfV0pautcKyTr/Y6w1U1VdRTPzr7duck0f3wYmP4n2X0FUHj18gxRdmF6U+p5ky4Yvy73k305YCmoh2+1GXboIOgtfXwxQXS6zaoXmwWgXKeG5sy8l9omk4i3VcLk+ryBgo8KkqVVA6EQbYVhTGZMdsfr5xqAx2iA3UuG0kuqW8/tIl2a6zuWQt3jWXSOZ17HptxLF95Euu4bRG9MzHC2ndBehhE/+DrFmVsYbA5LTkBzwhaako2qumdbEji4RHpbhklnw8x4rj6bKsQjkv4Uh35DUikCzRDR+8LnM51jAvNLHFLGe/3LHmUvct9dZaQihpfHDex4Ijn0eQ5Cv2AVCB/fQazy8WzoqIknExEn5uTAyJskt8EhqsH/CocpBDxCWIKxzgSGfQmc4uOUTQ/yTc4w2mrSwDkbmRssqDpiqEHY9XzHMsl/5NsxxefbENINGd0GR/YT9CUfVvSKzaqSxJN8Vn06zVzKpclGXpJb9ug1wVeR/w9N9e1KOYTXgnuaPdFeaAUIgBrw2WODcEzoNwkn0wS5AKCDgw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY1PR12MB9697.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(56012099006)(11063799006)(4143699003)(261009223027099003)(921020)(22082099003)(18002099003)(261026140227099003)(261026121527099003)(261102123227099003)(261021121427099003)(261022105027099003)(261028144727099003)(261021123027099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QVRvbys5ZkdldnhHdVZjODhrazlNTjkzaXZCOHI1QWxoSnBzL0ZFR3htVHZU?=
 =?utf-8?B?enREK0dxS0NzUjhsbWpVQlkyeU9ZU1VHZyszWFArdFRSWHVEaFJtUDJoKy9F?=
 =?utf-8?B?akh5UWgreHJPRFpDc3pHWG8vTDlRUDNFVHYwYmdMTW4rQ3lRRWcvbGFOaHZh?=
 =?utf-8?B?cVgxWUkxT0hUNCtwMW5lZ3h5K3dJWmNtTUxHUUZ6NHQ1eFoyUTdlZm44S0dO?=
 =?utf-8?B?Yjd3dmpRdlc3SFhYcGJYWUlSOVczdm9acmR4N2pMOW55aFVmVXY3Y3BqTUZR?=
 =?utf-8?B?SWZRejd2NVZLNjJPSjB1RG5vTDNhMVZoVGNwRURFendScGpJRHlVUW9HeG90?=
 =?utf-8?B?c0JCY2REQUNhamJkczQ1VUVHZHpxWXNMclRnWHpQanJXajNIRng4WkpHYlIv?=
 =?utf-8?B?SkpMSkY5d0hMbFpCblJOM0hTYjBCaGtlbkliR3RHV2hvZVlpZzBKbkRMNk96?=
 =?utf-8?B?ZElNTEkrcWQrM21xTjIvMEU1RUJxc2NCeDYrVTZrYlg5M1VYYUhqR2xYR3NT?=
 =?utf-8?B?YzNyNUpYWHQ0YlJFQ0w2MUJHaVNpRHZqMktDL0NGV0JWMXpqYk5iemdqYWtG?=
 =?utf-8?B?NmNFSU9LTHpNdjY2a1M4RVdnYXRPTUE2SGl6RWw4NFVwNVhMRmxtOWY2ZTRD?=
 =?utf-8?B?M1d2UE5lWDRJdTRINXZaRUNhSTBsT3JJSGV5ak11M0VJOHdGRy8wWGEwZklj?=
 =?utf-8?B?dmVLeUdveHFlMmNXMDhUZy9pQit5aUhTQXdaV24rK0k4TFZQYzB6dnVFNmdV?=
 =?utf-8?B?WUVZdnZWMzJHVWdsM014T09iY0czRGRhVElOUnhoVURmYWVBc2pRUnZWazFL?=
 =?utf-8?B?Z1UvaFlraVFNY2lvVGZOY2tXUGlLV3hXQWpnODFpbkZiVll2b1lQS2tYQ1l4?=
 =?utf-8?B?cWZRWjdXU013QUZRelBYbW9MSWFpeitPY3F1YjJVd3VLYkdIT3ByR29rZU5E?=
 =?utf-8?B?cjR0WkVzeWxMajFVeWpsc3pFTmttejRJUHdMOVFmcEFlYitWUllIV3lPYUhJ?=
 =?utf-8?B?KzNYRkY3bnF1LzM0VjYwWkZCL24rVmQyUzBFTjIrNVFIM0FiRDc3WGwrNklD?=
 =?utf-8?B?VW95Qi9mZ2FWSzRYZ1dFR2VmbTczUDg4ZkNvejBtQXZzeWlVeTFId0k2aXls?=
 =?utf-8?B?OExqc0dGZzhudkdNRmNkRndKQXJlTDBnSGtqdXhMclBJbmhTeUJqamFHOEJB?=
 =?utf-8?B?Q2J2d3hLQWE2Y3FFN25Fd0ZDUno5L3RiaFVFUGE4eld1L2FIYmJtUlIwUGRR?=
 =?utf-8?B?b0xBRUZSV2g1THpzRGMrcmRkYXlvd2g2elN4Y1lhTUtLVUZhcWtiRDg4T0RT?=
 =?utf-8?B?dENndWJ1UmF4a2V4V1dLUlZHWkxzM0hKRXl2WFpiV08zN3ZIZXdLdS9yYWh3?=
 =?utf-8?B?V09GTXVsVkdXQXhpOFBiUEtsRFd1V1d6eUkrVXl3WTBoekZLcEEvOUovWC9y?=
 =?utf-8?B?cmJYTENyWTR2Lys1T2pVWnh4bytyc1BjZTFnNzdGOWtWeFlyYlhkbG55SnYr?=
 =?utf-8?B?TjNHdXR2V0FNMEpFUDNMb1V2blpCVDhPQ01SV2dRWTh0Y3VjdjY5dlIzaytw?=
 =?utf-8?B?WVRZRFRQR2xhd3d5UHY2SFp6OTJJZG9WZnBqYnNmUEcrdzVBZFplMjEvcUM5?=
 =?utf-8?B?WlVpdW5Ga2p6ZTRMQ0ZwV01VSFB3MHpqNUp6TW8wdm80aVpCclBzT0pOTmlj?=
 =?utf-8?B?dWgvTFJYR3BPd2tYK081eVR5QkxYTDFGcVB6UEhpS0tQMmF4V2ZRVWFUSlZr?=
 =?utf-8?B?RENjR2NuaVUvUkZCb0NEbDhhbThnUlFuOUgrc2JqV080VG1rSHFtSGZmTVE0?=
 =?utf-8?B?elR5NVF2TEdMZnRhVjlsK1BBSEx4M0s2NVZHL0pkUHo3MThSM0J2TzFVVG8z?=
 =?utf-8?B?S1AzK0ZYWG1UM2hzVXhUeDhrN21aMjBsc3IvZVFVUnlhMDNPK0FaWVFVaGUv?=
 =?utf-8?B?UkJidkNRSjhmVFlMLzJiM3I4K3AwWEJmeGZXdVRiNlhvNmVyYWJXSnFXWHNi?=
 =?utf-8?B?YVNENmhvWGJSMkNUM0Jhc2Y2WFlyTTRCMHRKcTZ2M0JTeXRnTVFWQXAwTjJm?=
 =?utf-8?B?MUV3ckxELzFoa0FhM055SVo5YzFlelZmSUVDQXlyK0hnM1QxYVNOMCtyZkpD?=
 =?utf-8?B?d2xRMU5NUVliVHlBOGhTWUtraFhkbnBZVHR0R3BPczRMTXdkME1NajRkM2tV?=
 =?utf-8?B?QlQxVlB4c1kzVHhid1UrQi8ybXhlcDZXeDV4YjdvbWpaY3pycDdRVnY2L2NL?=
 =?utf-8?B?WmNsQlJma2hUUjJLMXRJaitEVUUzdi95NDZvVG9zUld5L1JyMHRhalkzcVpC?=
 =?utf-8?Q?mh0yl5FY8V12hltVvD?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ff2a8ea7-15a3-4aa4-75a9-08df60b59ca1
X-MS-Exchange-CrossTenant-AuthSource: CY1PR12MB9697.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 05:28:44.6791
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Sv2alt/SMCQWy8qSBe6j1XrM103thIFUtvU/y1E8dlNuQ8N2Ju1TO2RWpfAR+MiL
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6712

On 12/4/2026 10:34 AM, Prasanna Kumar T S M wrote:
> On driver removal, the event manager removes the CPUHP_AP_ONLINE_DYN
> CPU hotplug state instead of its actual state. This can leave the event
> manager callbacks dangling. Use the actual CPU hotplug state during
> driver removal.
> 
> Hotplug registration failures are also ignored, allowing probe to
> succeed without the callbacks needed to enable event interrupts on
> CPUs brought online later.
> 
> Fixes: c7fdb2404f66 ("drivers: soc: xilinx: add xilinx event management driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
> Reviewed-by: Jay Buddhabhatti <jay.buddhabhatti@amd.com>
> Reviewed-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>

Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Thanks!
> ---
>   drivers/soc/xilinx/xlnx_event_manager.c | 15 +++++++++++----
>   1 file changed, 11 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/soc/xilinx/xlnx_event_manager.c b/drivers/soc/xilinx/xlnx_event_manager.c
> index f733dc42b3b1..e09a315b65a6 100644
> --- a/drivers/soc/xilinx/xlnx_event_manager.c
> +++ b/drivers/soc/xilinx/xlnx_event_manager.c
> @@ -24,6 +24,7 @@ static DEFINE_PER_CPU_READ_MOSTLY(int, dummy_cpu_number);
>   
>   static int virq_sgi;
>   static int event_manager_availability = -EACCES;
> +static enum cpuhp_state hp_state;
>   
>   /* SGI number used for Event management driver */
>   #define XLNX_EVENT_SGI_NUM	(15)
> @@ -625,8 +626,6 @@ static int xlnx_event_init_sgi(struct platform_device *pdev)
>   
>   static void xlnx_event_cleanup_sgi(struct platform_device *pdev)
>   {
> -	cpuhp_remove_state(CPUHP_AP_ONLINE_DYN);
> -
>   	on_each_cpu(xlnx_disable_percpu_irq, NULL, 1);
>   
>   	irq_clear_status_flags(virq_sgi, IRQ_PER_CPU);
> @@ -660,8 +659,14 @@ static int xlnx_event_manager_probe(struct platform_device *pdev)
>   	}
>   
>   	/* Setup function for the CPU hot-plug cases */
> -	cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "soc/event:starting",
> -			  xlnx_event_cpuhp_start, xlnx_event_cpuhp_down);
> +	hp_state = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN,
> +				     "soc/event:starting",
> +				     xlnx_event_cpuhp_start,
> +				     xlnx_event_cpuhp_down);
> +	if (hp_state < 0) {
> +		xlnx_event_cleanup_sgi(pdev);
> +		return hp_state;
> +	}
>   
>   	ret = zynqmp_pm_register_sgi(sgi_num, 0);
>   	if (ret) {
> @@ -670,6 +675,7 @@ static int xlnx_event_manager_probe(struct platform_device *pdev)
>   		else
>   			dev_err(&pdev->dev, "SGI %d registration failed, err %d\n", sgi_num, ret);
>   
> +		cpuhp_remove_state(hp_state);
>   		xlnx_event_cleanup_sgi(pdev);
>   		return ret;
>   	}
> @@ -704,6 +710,7 @@ static void xlnx_event_manager_remove(struct platform_device *pdev)
>   	if (ret)
>   		dev_err(&pdev->dev, "SGI unregistration over TF-A failed with %d\n", ret);
>   
> +	cpuhp_remove_state(hp_state);
>   	xlnx_event_cleanup_sgi(pdev);
>   
>   	event_manager_availability = -EACCES;

