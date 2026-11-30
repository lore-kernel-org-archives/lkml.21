Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796046928;
	b=S35Xb8zks4rF3ZYS1SObRF3+Zm8i54/MvsuJIRB8gSpkjGHxrtduOg1w6+ifEYnjehzw
	 XrBtSrSANCSUvKSmZ0RwqHuxu/S59eelIqmgUxcTAwgkIpzww2ELSa8wwnSxD41bBwEzb
	 rJCSmHDQzEpjeKD9KMb70+XnG2ZygfdP3yMTJ+euMvYu8YEEiZdZmBNW1QEz5jXTQlHEG
	 U4vu5uAiWa/MMyCvhrF4MHzVS2WUChdwuAdNi+NRcEnYBWbmxKcYegfwrphMbsG4rrj0I
	 j4awFOVxHUfcv/3VjsI4F0a4HmiNa95+KrtjfgcO/ZO1BunFH4ak+bAdzdAF52EE81Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046928;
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
	bh=aomPOMzvPYEBeN1+OInMek8bLgYEkaSAf4y5xMKBmZM=;
	b=W+LCb9KxXwupdzDAaIA2CjVY72cuK/01fijmCU92TLn6NpkKsGPpiXOGjlVvI8h0GyM9
	 yEASVPzqW2PNqsPhwrw5DYokV4K+LmlB75I7tTijIoeEby1AkoU8X0eJW1izYnrtRnq3N
	 C4cTFWzoyuOo5UUL/lT592pX+HIdwDLDvEdes09SMumj/h9fTVexRIrYmIKrhKhXPFSY5
	 ayWcPVfkpE9mjloZg5ABUECBy4avzk0cNj9yCOKdgD+KTeCKBOH3XJH4l3jcl53cQYEqM
	 9KFwNBLMf+AoVgLnxT81slpr0jzsQjZq+N9Pjp2TicyAI5z8y8oWdeQemYPeGWmpdeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=UTQ5q+s4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.39
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013039.outbound.protection.outlook.com [40.93.196.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9623F606A327;
	Mon, 30 Nov 2026 13:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9623F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=UTQ5q+s4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lU6+BBX6KxwGdhX80WqSDAc8P9T4t6DhqgN42agp+cG0ZyiVcnHwNGQCWFbBOG78Dzv9gD/OqHwuvYVG24q5B7jQMIMRtpWG/9VxQ/p2mxLdm8k1M0ssE985Xb6sUXL4uyiQXSG4FX/yzYQLvS1cmc2sMtYMyMAwzU/a1fyZmsaa0iChIcVkFQPGMw/zOfzLf5jnHJt2Sro50HD6MlwVrwYKwKrpeJPCs2v33A582VqMF2Qk3q9+yzgfwRK4WUagzCvm3WaXmhNNgd3xTZsqMW3MMTxZ3kfKJirC269aulAdVaFYNFhU6Ug5mOM1y5e6prsjTL8uh1OAbsMCCNPWYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aomPOMzvPYEBeN1+OInMek8bLgYEkaSAf4y5xMKBmZM=;
 b=L0goeVUtXEC+QzNdecA/ChRTn9kAAtvLKu+26YD48f2otK8jA4XmlF659HlLf/RwfImH3Pmclv9AI5+S4hX/Z/vxRUIGGjcimESoC9ehzZi2Otq3lqVpQN2USlovzm3C5vdYQea+URWhSJZaOOOowqHnHEdSNwmHFQu61djtkjuSQ3I0QZbUCkbSDh2DffB6YbSW2FbZ1Wici3wSWqCCwJu7HX5b3XRlwA3K/kYVxMgNNqRjLRELIflq+cDN3pOXnnhI0Car8/qed8JSMlHfakqwxZ2gdXm9e4xJYJrhWMUr6ZbyKWVFHAUKkDegSLhNuFRFBm0IwrUaQSIsLodwGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aomPOMzvPYEBeN1+OInMek8bLgYEkaSAf4y5xMKBmZM=;
 b=UTQ5q+s4qpYhq01HoXop2xePF63lu2QF7usvqZy1F5dMaj1ce49Qsf0iq1ul4pHSQ/MiUSD/oymCDIK0NeYt/SXjNonA46kqq4BniugyUvjjNCcIQrWHmjIel+u7s5/CqwHRF2b82lomTVIEWyGItnmtZP0tKO/7HwT/5bL+jbs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY1PR12MB9697.namprd12.prod.outlook.com (2603:10b6:930:107::6)
 by BN5PR12MB9463.namprd12.prod.outlook.com (2603:10b6:408:2a9::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 13:55:25 +0000
Received: from CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d]) by CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 13:55:25 +0000
Message-ID: <6d666ef6-0b69-4dec-870a-a23840f34a00@amd.com>
Date: Mon, 30 Nov 2026 19:25:17 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] EDAC/versalnet: Fix device-name use-after-free on removal
To: shyckless@gmail.com, tony.luck@intel.com, bp@alien8.de,
 shubhrajyoti.datta@amd.com
Cc: linux-edac@vger.kernel.org, linux-kernel@vger.kernel.org,
 radhey.shyam.pandey@amd.com
References: <20261118-edac-versalnet-v1-1-cee5b2d3cb25@gmail.com>
Content-Language: en-US
From: "Pandey, Radhey Shyam" <radheys@amd.com>
In-Reply-To: <20261118-edac-versalnet-v1-1-cee5b2d3cb25@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN5PR01CA0012.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:261::17) To CY1PR12MB9697.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY1PR12MB9697:EE_|BN5PR12MB9463:EE_
X-MS-Office365-Filtering-Correlation-Id: c4f2b8f1-510a-47d5-5d26-08df4ee9952e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|6133799003|18002099003|22082099003|10067099003|11063799006|56012099006|261102123227099003|261028144727099003|261021121427099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261021123027099003|261022113327099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	yG1EEb10ggnRJ3wfkddwiUw7PEvSVcelIbc9bBA1EJM0N5fbGPCoBVkrdV8GNqQ41RBTeJ1lwxRO8PcQ4HMo10hvN3dcSFdvzcp9c7HPrVnjcL42A1KKVojTwWISxeWk4GcRwoj+HZsJ1+seutubOT3Zr+s9u+lbxc/QymEDSRfag7wiCnlx//+eyY6UDJqYFo7NEo73GBgLIhipGpCke+5eASTiHb4AriCArNaWMiyWMiC+SzeO7CH4ZKDbkU1YAbLq5BtorhqCmAWR4KGKRn33+mKmr0sMHbGd5jH25KdLAJ4Q275K/siwLPVCoBn0wiVIgDVbd/K9BOu9UM79aYuqtC2scj4XAMNvGI8NO/iZaAtUHPCKTmKY4lQjeENGPbTIvNGDUi097rZlaGtWZksNbeGUdOlH6YiabHrE0QXH2fOFoOsRPR1EF2HfOgdrPBO89iOIu5mQ3zFCnyv5HdQ8yggW+2DbX1BakXwnHIWPZwjRl6XK6lvrKMTMw9i1lvC8Vk7WSsKTW4pkFHYIWibu++VbBcls3wDu8GCinxh8qJd7CNSvjzTbN69a6YB205sbOrR+xp4JrKh8m0BAbpLzI1P56rjnUiN3gbp65MnBLsaWpOYzRaqlelVOu9bn
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY1PR12MB9697.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(6133799003)(18002099003)(22082099003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261022113327099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?V1ZuOXJzb0drbHdrMHhUSzVnQmNxMUZMNGJ6djFqSUQrY3IwUlo3dkxWaDhQ?=
 =?utf-8?B?K3J5eENNeWRuRXVzN01wVnJoem5UTW1qQnlVWHM5ajVJdjZYOGtwNUYrQnVF?=
 =?utf-8?B?cDFyZldUMkQ4SVBYVUppRStCYlZvMXNzVkU5dHJYZkJUcWIyQlhqUEdlVVNp?=
 =?utf-8?B?V2xtWUZ6UTVycCtyUFYvSlF4ekY5THNtM0UrYmV4OUoySHZYUC8yQmJyeUxh?=
 =?utf-8?B?SUhBd2ZTem1MeDRTYkVlandNNmtQY1ZqSWozaXNpY0tFWHNNQzQ4dW1FZjRD?=
 =?utf-8?B?YWRVUWpabjZXSElwbndTdmd2cis3dzlNbElLTnlFdkpRZVFYdGgvOG9oN1VG?=
 =?utf-8?B?OHprZ0xQaFhSdUZQN0lDQjQrN0lFVnBzNkZnTi9saGI5dGNEN1FBMXRpM3Nk?=
 =?utf-8?B?Tk9uY3d4aHZ1czZqM2hISlF0Wkg3and3MnJRekU3TlFWcVNUc2o0OXR4T2hK?=
 =?utf-8?B?S01sQkYyck9icHBOb3M0QVk4NTZaRnRYZk1GTXE5RE8xUksxTmMvZHdua1d2?=
 =?utf-8?B?Z0x1OS9Ka3lIZTRkQmpUUDJsVDJjS3JRMzFNZkhFcVFRUGpTY0M4ZXpOUDlR?=
 =?utf-8?B?SG85bCtFL1VsSmFTeW5JMW9GZ2FuNDhSMlJJTnFUT1ZJcGtIUHQrVUE0NjhU?=
 =?utf-8?B?K2p5dnJVY3BPUi9JZnNHTldzTk5wOUFScnhJTTNnZzI1NTBNSlp1MXRuakRo?=
 =?utf-8?B?S0M4aVNHUFFWZUljTTRXSjZlbldKWDV4cnBtbERWQlZ2NVkvUnVYeHdpendN?=
 =?utf-8?B?b3ZQd2wxelBQQlFMeVdva2wwUkhwMENkRTE4QTBldEFycjJXUmxYUnNjWTcy?=
 =?utf-8?B?LzRxbCt6TkZJUHM2RXAzTjBIY28xSWxRMWYrdkI1bEErYVRHWTExMzl5cG9Y?=
 =?utf-8?B?NFJteHZaMjFGTU1mSXR3SWVhcG1IWHJuSGNNOTFkM25IM3BWWXNEWTZIeGV2?=
 =?utf-8?B?c3kxQmNHU1BjbmtWdWJsVU1TWk9aSEs0TVpPWENVVVlKakJTWHplelR3cmlC?=
 =?utf-8?B?OEl1Z2tVN1hxY3pudVNrbllEUnZLQmxjQitsbktxWGxOMGEwRkZpWDJJUkkz?=
 =?utf-8?B?Wi9uSXNqMXNFRWwyTWc3VTl0ZzdJeDhGNlJ3MnowdEpJZS9DbStWY3UrU244?=
 =?utf-8?B?c2N1dzN6TnViRzlMdTZSY3NIRy9TSkJoeDV6bW5mYUpsTW1FYzBUTEtQM0RT?=
 =?utf-8?B?dXBWWmczZGNLQnk4VlduZGZ4bm9PempRdlV2SFdxU0EvN3dwdjFHTWxQZ2o2?=
 =?utf-8?B?QnFybExIYWh6SEhtMlJVa0p3aGxLWUJRTkZ0VlZyTjhZVnVVL0hqRzZhSjdC?=
 =?utf-8?B?cDZUYlRmVDUwU1BueDNRQjJQM1VqU3JtS1J0YUdDMTVIQTJqbGdaSVhUZmFV?=
 =?utf-8?B?dFBaR1l0L3l6KzNyS29MRWd5ZWtiRmJsL3BmVnJUQURVRk9vZWlqVVZCck9M?=
 =?utf-8?B?SWV3RW9tQ0VxNWpXdHBhNmVTNGM1d2lqcExGMm9NMVM1eDBHK1RDY0tjTy9i?=
 =?utf-8?B?bWU2dmxUclNEc3k0alBKRWl4elRIVTdIWTFpc3hYWHZvOGdZNTFUOUZQaUM3?=
 =?utf-8?B?T1RKWXZtanVGdGFPamlIQnhtVWxzcWcxNnpTNDNxVDErQ3VqcEt4L2R2QzJw?=
 =?utf-8?B?WnlHeFpUU09mZDlUT0g3SkNPR2s0cnpaa2w5OGh0RnNyUk5qRjFTQ0piREtG?=
 =?utf-8?B?a2VLMm1tbnptckFERmZUVFJldkl3ZmgzQkdTYU9rZGV6VUVRWnhqUW9GN25B?=
 =?utf-8?B?eTNvNmdsUXptNDVEdGcyZEpCOWloZSt1ZVVaWkxzM2lVRHNNWnpXVWlDSjU4?=
 =?utf-8?B?TlVvdTZsMVNXQ1RYVldyYmx3T3RIRDVKL3dUdU9aS29Tc0FjOGJsd2dnNmtF?=
 =?utf-8?B?NUhsMlNHNGJhZEhVQm90N1JyZHJ5M3pEdEdxN1dkY3l3MWVxZ2xhRFNGcWU4?=
 =?utf-8?B?OS9sRTRpVDJHdElYZjRvR1Jra3hBdGRDN2pLZDJ1T29TbjgyYlk4UzR1c2xu?=
 =?utf-8?B?bzUvYkN6T0R1ekhZRzlOVWh4MzBUVnUzYU95TzBGVkZXMVB1eElPQ3Jlb3Z1?=
 =?utf-8?B?aWtRcjNma2t2LzBFZU92VzBkd3pZL0NURHM2cFBnenQrUStTaURoYUcyRW9X?=
 =?utf-8?B?SUNtRWtSdEVSNzZMUzNHaml5dHRoanJBbHlzTC9tRXVZRFhqbVVOakJlTmxZ?=
 =?utf-8?B?ZlU4MnFpUUhkMERyc2xhcllHUWtxOEM1QURYQjNUV2MvL1pIR3JyWEFRQmN6?=
 =?utf-8?B?Z3NjRW5FNERudTZGMVpJVWExV2Y4VGxUUm40US9NV2xqT1lxVFY4Y0tGak5V?=
 =?utf-8?Q?8qDDHLw5OVKdG9ZP/z?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c4f2b8f1-510a-47d5-5d26-08df4ee9952e
X-MS-Exchange-CrossTenant-AuthSource: CY1PR12MB9697.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:55:25.0898
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tXEZWwzoC0Ue/aRr0Cqbpik96V6c3YYeuI5IhXLE2pvXsJWU7tfC0JEJW/nT8nEf
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN5PR12MB9463

On 11/18/2026 7:00 PM, Suyuan Wang via B4 Relay wrote:
> From: Suyuan Wang <stevewong@hust.edu.cn>
> 
> mc_init() stores a pointer to the backing device's name in mci->dev_name
> without copying the string:
> 
> 	mci->dev_name = dev_name(dev);
> 
> remove_one_mc() then unregisters that device before calling
> edac_mc_del_mc():
> 
> 	device_unregister(mci->pdev);
> 	edac_mc_del_mc(mci->pdev);
> 
> device_unregister() can drop the last reference, and kobject_cleanup()
> frees the device's name along with the device. edac_mc_del_mc() then
> logs the controller removal through edac_dev_name(mci), i.e.
> mci->dev_name, reading the freed name string.
> 
> Call edac_mc_del_mc() before device_unregister(), so the device and its
> name stay alive until EDAC has logged and removed the controller.
> 
> Found with a static analysis tool and checked by hand.
> 
> Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
> Link: https://lore.kernel.org/linux-edac/20260724171945.2812749-9-shubhrajyoti.datta@amd.com/
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>

Thanks for the patch. This is already handled in series[1] and applied
to edac-urgent branch.

[1]: 
https://lore.kernel.org/all/20261118142213.100581-1-shubhrajyoti.datta@amd.com

> ---
> We found this independently and later found the earlier patch linked
> above, which fixes the same bug as part of a larger series; this is a
> standalone two-line version. The bad ordering predates the refactor in
> 62a9fc50e8d9 -- it was already in the original driver, in both the normal
> remove path and the init-failure rollback path.
> 
> The change only reorders two cleanup calls. Checked by inspection; I
> couldn't build it here (it needs an arm64 Zynq config and my arm64 cross
> toolchain fails at an unrelated vdso step), and I don't have the hardware.
> ---
>   drivers/edac/versalnet_edac.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
> index d59ba3904cda..075b0105c427 100644
> --- a/drivers/edac/versalnet_edac.c
> +++ b/drivers/edac/versalnet_edac.c
> @@ -767,8 +767,8 @@ static void remove_one_mc(struct mc_priv *priv, int i)
>   	struct mem_ctl_info *mci;
>   
>   	mci = priv->mci[i];
> -	device_unregister(mci->pdev);
>   	edac_mc_del_mc(mci->pdev);
> +	device_unregister(mci->pdev);
>   	edac_mc_free(mci);
>   }
>   

