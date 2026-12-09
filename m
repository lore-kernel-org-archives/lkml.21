Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796826519;
	b=eDyRhPWQiZgN3Unvr8E1gqZmLgZWStbTqFO7u8UwDuVPZCOFIBgrfMfm7167BikZvuVh
	 CwF8QnTN5RMv0jLeYr1KBwBXG7Qjhacb7YMGilkHsNeE596bTKTfYeqdtgr090S/se+Gv
	 s6F6b/Z3aDhHymAX4v+79DdCcF8Oqbd3QfbUCliKM5iEkyIBfWqVZioaz5eDq8SsfVfiu
	 5xardmT7bMlBLJQiUzUPcl6VM/Nk2Akp+HlN6w471Q4gGyx5FgMV8aPdyAsGgnEIUc/Ja
	 gBlZhusrXWdLoWwMfzONazATo7pR3rM7mJdfNYgxCjbrINOQiVS5ynBcJYxmlNlPcMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826519;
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
	bh=QOBMFENw/U5Ef9tLMk4yDgf1EGFVQ94f9unalP3rU2o=;
	b=iG+xjyIerd2qZhl2JsORiUg3o7jCABa1TGixHDMlqBuIm92hVutUPFBWZr+p4TvGsO6q
	 C6DkoAuy3PYNCE+1XzSskMwqNj49toXDUKlnl+/3j0HdfR2VRmt8f2FDo1e7RqOxV8uGT
	 igLrOGVYAM1WH5J++VmCegTpCrNUyjLwNrYMZDyrPAngRVF2zXeVI1zWDErtmg82eKblE
	 tReeee0WgcF7rxa+m68uDHNusL1wFnmidIV6LlTK/S1uDXsX1wmKobWL3HtrfwCe1PQcn
	 vjvGguGrHUW9PXsgmV1zPKZ9qEAhUnzhPfy/hM0v9lPeVtrYnaYofje2F9LL4R8EQrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=j99uq9IQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.66
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011066.outbound.protection.outlook.com [40.93.194.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65074606A31D;
	Wed,  9 Dec 2026 14:28:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65074606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=j99uq9IQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uDwirbSxcf9Fz0dHpmcVw0u7nN/tJr4uA+wuPJGLpBs6+ncVy0V+S1CcFC3bJcurMZGimwNlWEHKDvvxTy84vFoVjjTyhi/Vuw1wWZxOka+S65OMPaYND/knD2U5spVHQeC+KAL3qy6p41qQ4LxnG5lwy0WJqfbdl+ZtWZPmQD/xJ4LewDqUmcSzrpbDDjnCtvmvhud72ZOZzOWbHJ/Kp37p2n8I7/2qna3jAicDIxuktSc6KRAlhfcGDumelQxdbbIGerfRCA2NWL7N9u2X2PUQKWrJOwcGtH2uM9qfwhghbGgIcCRbZt0x3eL/4b+rqDOcNiZEfajs1pIU/yUs5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QOBMFENw/U5Ef9tLMk4yDgf1EGFVQ94f9unalP3rU2o=;
 b=LOEFObtrUyvBfQdYe43CoeyB2qCHE8pmFRRIB3ATNCowOFkgcvyrNqd6EE4QAZBUD3pz5Z6fJYfoN8WiRO2Aad2JnM0rWb0ii9F5l7Q2QQSmYFF3Ab/D6eVawZ0M2qjq+XhVcMf0CaEF/e08sUW/XSIpsyt9L9+V0W/g59dA/9Sbqb7WUGOKFhE+0vSjL7W1QYT4JTDLOJqHvEzAjKuhGgOnrEKSBxF/SA3v7YMMgpNAWhh8NVSRzx1SBLCF1/k8bolVHmSwfh3lsJ0QTCDZBTtXJqfOAEogWyre1iddfaTcCLoF8pKbLZrIYcweS257b3+xmK1zBzo9X2mVPHldhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QOBMFENw/U5Ef9tLMk4yDgf1EGFVQ94f9unalP3rU2o=;
 b=j99uq9IQ7ClUjFA54U5++4Gf48aCC7OM+E6XGVON51hFnXyq4vUnj2bjP2wxDtzm721lhvy+kG6AK3pgH07TsQ1bhTBYAFEWKFIBGbd3s0+vpeytaRHgvlgPf4+Fp57ds630pyDMolWeBL3ga/BLPOZxX1OFa3ZzgZM5TQlCiWc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY1PR12MB9697.namprd12.prod.outlook.com (2603:10b6:930:107::6)
 by CY5PR12MB6177.namprd12.prod.outlook.com (2603:10b6:930:26::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 14:28:31 +0000
Received: from CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d]) by CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 14:28:30 +0000
Message-ID: <8332d837-fa11-4a8a-8487-8ab2fc1d291d@amd.com>
Date: Wed, 9 Dec 2026 19:58:23 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/7] EDAC/versalnet: Make get_ddr_config() return
 errors
To: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
 linux-kernel@vger.kernel.org, linux-edac@vger.kernel.org
Cc: git@amd.com, shubhrajyoti.datta@gmail.com,
 Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
 Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>,
 haydenrinn@microsoft.com
References: <20261208124624.460000-1-shubhrajyoti.datta@amd.com>
 <20261208124624.460000-4-shubhrajyoti.datta@amd.com>
Content-Language: en-US
From: "Pandey, Radhey Shyam" <radheys@amd.com>
In-Reply-To: <20261208124624.460000-4-shubhrajyoti.datta@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN0PR01CA0013.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:4f::18) To CY1PR12MB9697.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY1PR12MB9697:EE_|CY5PR12MB6177:EE_
X-MS-Office365-Filtering-Correlation-Id: adba6d2c-8faa-4a8c-a2c3-08df5600b271
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|261022105027099003|261021133027099003|10067099003|261021123027099003|261028144727099003|56012099006|261102123227099003|261021135927099003|261009223027099003|261026130827099003|261021130227099003|261026140227099003|261026135527099003|261022113327099003|261026121527099003|261022075727099003|261022115727099003|261021121427099003|18002099003|22082099003|4143699003|11063799006|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info:
	KeZM/FHM+zRiuP9cegxEATF0JNpXaoQzt/vnoZjqA0wDK1hkucS7gJEur1kJrdZI2CSSnoGYP/f0dXxzzzySl59dxExs2Hf0z2XyqEdYRPwqjcpRqQ674/Z7hxjeZauJaoFVeI/TdlRAHG7B9Nhi8t5yh+uZxEbF7fK2uA44aALVleZIoEeYLfARcrAh2LHM4zG/x8UuRgdUsQifD//vp9fVQHVgjvjnNtKgwr7cgzTThkhhCN1jZszoX/z+eXdEb4j1AjSs9xVsvPG2VAtR/2nQ0oXHYB3rV8yxmTL7jAd+Gl3fzOKQZa/7JgHloV2EoLfRkGmT+47EjxJ2Ojz+P1c/A2lrwu4omkhra0VOwt7wW417UwVk3wofKLbazRl75Fhy81kJ4u/aKJ9eLkKmVAU+69RsA8RK5in/byEP0TB5KKOhxc4eJ4PuUkV9MQq7jgcYLtsojx1Vpi9Qj5NLMK82Y2ROtDcTruUqLaXswTRRbTyiaIO5/jMGiPlzEPRSp5tJo+kHJuBb9MdyHGaI+zH9L7sljqp861fSDcQk7lid58TFUD3IMUSCnbl4wcobnzMROFBDBagMdPhYq5piuLPFKQmySrDl0OYQyj5j/bojyxuuuqptdM2Li+QUmXyC0yeLpxuAE6pufIHcbXZjfJkRAQQH6/CRS/kKX7uuom0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY1PR12MB9697.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(261022105027099003)(261021133027099003)(10067099003)(261021123027099003)(261028144727099003)(56012099006)(261102123227099003)(261021135927099003)(261009223027099003)(261026130827099003)(261021130227099003)(261026140227099003)(261026135527099003)(261022113327099003)(261026121527099003)(261022075727099003)(261022115727099003)(261021121427099003)(18002099003)(22082099003)(4143699003)(11063799006)(5023799004)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aEcvSEZuVUEyNGFTdHM2V1NmRkowb3lQak1CdGhhUGlkS3FnYURzSFJEOTdo?=
 =?utf-8?B?ZzIrUndBaVJMYUJsYnFvRktFbC83a1pNTGp5WUVkYjhmdy92MGtxTXUvc3RT?=
 =?utf-8?B?aFlmdGdGWWMxYWN6a05tREE4WjZFdmEyaXpucWRvV1oyRFR3U2VSdlJFYllL?=
 =?utf-8?B?c3JidGZpNDllMkphdC85VkdXaGlFelNoUE1nZml5SHpub0Y3WVA2bVEwYW0r?=
 =?utf-8?B?OC85S2IycFlYdWJxcERvdEh2OTNMMWtVcGY2S1hDVFFCdzd5MitBMTJ4SkVJ?=
 =?utf-8?B?aElkWWZBaTEvNEZ1eHptTUFYTlNEK0tobFk4cm00eHU0NllyN0lqenBxc3Rl?=
 =?utf-8?B?R1FwNWlSZlVYZG80TVVDUnhsSnFacklnOTNXdkcrSVlFb0F6L1UvMTI5aGdT?=
 =?utf-8?B?Ky9IdW01ZTUwRW5qQTl5a09vazdDQ25QTVZUdkRmVEkwNElEVTRhK3czUVJP?=
 =?utf-8?B?SW50bVZjcWVvYng0cGJtUVNRWUwrRVpySW1aVFBhZWNuSG0vN0hvQXBLbFdt?=
 =?utf-8?B?d1VwMEQzZldiaWUvbjVOOTIrcCtmUC9MVXRNS25Ua3JrVzB2dDQrU0g2L1RD?=
 =?utf-8?B?NHRUVTQrSi9UbjJnYk1UL0R2VVdHWkgyWTdramVYWnBlNW42dzkyOHBVVS9z?=
 =?utf-8?B?VjZBZ005NDNzckczQUdPOEZ0bW1yWEZpVVZISU1NME16NFRVcEpETnU1Ri9P?=
 =?utf-8?B?RlZSWE1PYnhLWFhsRWUzQzhYLzd0bVV3dC8rRHdmOWRSV3hhTDRZMHZ1b0NB?=
 =?utf-8?B?SCtMem1UTlgya1VFSTBBQ2JrVDNPRjdtaXp4aktiMjRmSDhHYm9SU1VzWXgr?=
 =?utf-8?B?VTV1TGtHNUVkbUtWVUVoWjFSL0c2WkU4bDN4dGRYVysxZnhQbUpMdjVXMkwx?=
 =?utf-8?B?Kyt2dE0zMjN4dU13aGhxQzN4WDkzN0c2RkFhMWJYcVJNMGxXY1VWK3kxUFBU?=
 =?utf-8?B?dXl1RWl1VHdDQ3dzWHlQYjYvTDcwd1Y0RS8zdEdJZWlBdHNveWMxM2s2cG50?=
 =?utf-8?B?Y2x4SitGUHBra0lCU0VYTEJ4bVJxcVVockh5ajFnOUtKNVdVeitWR0RmNmVB?=
 =?utf-8?B?U2RIRWF2OTdoeXc4SzhTc2l0TG9RV2VLbysrMWV6RWJVQVZwU0J1WllQMUpU?=
 =?utf-8?B?R000bWtWaDVpOUIxTTRtdjVod2RMZVdXVjBiZzZldUkrc2JSRmIxN1I3OXp4?=
 =?utf-8?B?bjdrRVVPZTVSUGk2dDI2dkhreHM0dVFVTjNzaWhaeUNZZ2p2Nm9PT2ZEU0xJ?=
 =?utf-8?B?dXBMYTZhUmJXeHhURnNQalFpSWdBK3RGbG4reGd1THBrZyt6YW56NHNicFZq?=
 =?utf-8?B?TFg2TW1jbEthQUZuWGdqTUtLblZVQlRNNVluNXVabmpPQk10Y296SjEybS8v?=
 =?utf-8?B?aHE4TWNvSk5mdm9JdmU4cktNcjhTSHZPTHdYbjFST2RYbUIwOVVnNDdMeDZB?=
 =?utf-8?B?YmdYdzR2NVpuNWc2SEEvT3hXZFNqVTNUdkUyYWNkWWtudDlTYTBPRkgwTkJ2?=
 =?utf-8?B?OW95cnpRaE8rMGdmUG80NlVqWVN4cW1NT2J2eCtyaDFmWmhCR3ZMV3JJY2pD?=
 =?utf-8?B?Z3BVYm1WTE9QWm1wWCtncURaUmRvenlpTDFHa05pUkVLa09NVkRrd01zV1hH?=
 =?utf-8?B?UWRpTTZnMkd1Sk4zUHh2aytnY1JtM0RVVFBJUVBjdUtzdkF5YkFCNjJ1OC9V?=
 =?utf-8?B?ckJUZkpwaUVVUWlaU0pPelowY2Yrdy9Ya3hNaWNGWUFjTjQwazJKMVNSYzli?=
 =?utf-8?B?UFR4WS9jM2w1ZzF3ZExpam9aUTJrVnVtUit5RmQ2UzFLME1oQlNHZGlEcmQ3?=
 =?utf-8?B?N2kzcDh3STUzV2Q0MjRxSERRNXFicHFydzYrWWd2dEtoZmJnWG9LL2s0cnpQ?=
 =?utf-8?B?bUdHQmQ4U29HYzN4OXIrNUJ5STRtcG90Q1VuUkxtSzlGYlhlMTRINFVSKzJ3?=
 =?utf-8?B?MmhSNDIxSkdXdHJlNlAzMHBhUlJVR2VPRTFCbXQ2eStHY1pNUlFOaWRrejRu?=
 =?utf-8?B?NU9nZDQ1M0xxWDREUkZmUlVWb29KTkJyNXZFRWhibzZWcGRsWjYwOG1TQ05R?=
 =?utf-8?B?KzVPS2lsYU10N1F2UHVmUmpCMG56RE9OczBYMUJsMkx6WTUyNjdmbmVJYWNG?=
 =?utf-8?B?WVdMenJZcW1vL3pldE1mMkc5TFA4OVhTSHNiNUpIL25Sc3JaWFhuTlJpNHZZ?=
 =?utf-8?B?dkl4cVhpNTZmKyswcHZxelkwM1ZOb2djOWs2a0ZqWnplcWhrcForaTFVd2NH?=
 =?utf-8?B?UWtGQlBoLzI3VjNpK1hSU2JXUXBlUFBUdTY2MmtHS2VSM25aMHkrSHNYYU1p?=
 =?utf-8?Q?XBVm8ubitLrN1mKqO2?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: adba6d2c-8faa-4a8c-a2c3-08df5600b271
X-MS-Exchange-CrossTenant-AuthSource: CY1PR12MB9697.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 14:28:30.8238
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5gG1XXmUxijfDp4ARtR8mjCxJ3uP9u3wMGc/vIokpohNqMrMihhowyY7/UfXNTwW
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6177

On 12/8/2026 6:15 PM, Shubhrajyoti Datta wrote:
> get_ddr_config() invokes cdx_mcdi_rpc() but ignores its return value,
> and proceeds even if the cdx_mcdi_rpc() returned errors. Also it
> copies the data out of the response buffer without checking that
> the firmware actually returned that much data.
> 
> Make get_ddr_config() return an int: propagate cdx_mcdi_rpc()'s


int: ? Nit - avoid too much implementation specific description
and describe it in plain english.

> return code on failure, and return -EIO if the response is shorter
> than expected. Update mc_probe() to check the return value and bail
> out through the existing error path on failure.
> 
> Now if the mcdi rpc fails the failure is propagated to the probe.
> 
> Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
> Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
> ---
> 
> Changes in v4:
> Reordered from 5/7 to 3/7
> 
> Changes in v3:
> use sizeof outbuf
> 
> Changes in v2:
> New patch added to bailout if the cdx_mcdi_rpc fails.
> 
>   drivers/edac/versalnet_edac.c | 24 ++++++++++++++++++------
>   1 file changed, 18 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
> index 6ead249025b3..1b95b3448f48 100644
> --- a/drivers/edac/versalnet_edac.c
> +++ b/drivers/edac/versalnet_edac.c
> @@ -541,7 +541,7 @@ static const struct cdx_mcdi_ops mcdi_ops = {
>   	.mcdi_request = mcdi_request,
>   };
>   
> -static void get_ddr_config(u32 index, u32 *buffer, struct cdx_mcdi *amd_mcdi)
> +static int get_ddr_config(u32 index, u32 *buffer, struct cdx_mcdi *amd_mcdi)
>   {
>   	size_t outlen;
>   	int ret;
> @@ -553,9 +553,15 @@ static void get_ddr_config(u32 index, u32 *buffer, struct cdx_mcdi *amd_mcdi)
>   
>   	ret = cdx_mcdi_rpc(amd_mcdi, MC_CMD_EDAC_GET_DDR_CONFIG, inbuf, sizeof(inbuf),
>   			   outbuf, sizeof(outbuf), &outlen);
> -	if (!ret)
> -		memcpy(buffer, MCDI_PTR(outbuf, GET_DDR_CONFIG),
> -		       (ADEC_NUM * 4));
> +	if (ret)
> +		return ret;
> +
> +	if (outlen < sizeof(outbuf))
> +		return -EIO;
> +
> +	memcpy(buffer, MCDI_PTR(outbuf, GET_DDR_CONFIG), (ADEC_NUM * 4));
> +
> +	return 0;
>   }
>   
>   static int setup_mcdi(struct mc_priv *mc_priv)
> @@ -577,8 +583,14 @@ static int setup_mcdi(struct mc_priv *mc_priv)
>   	amd_mcdi->ept = mc_priv->ept;
>   	mc_priv->mcdi = amd_mcdi;
>   
> -	for (i = 0; i < NUM_CONTROLLERS; i++)
> -		get_ddr_config(i, &mc_priv->adec[ADEC_NUM * i], amd_mcdi);
> +	for (i = 0; i < NUM_CONTROLLERS; i++) {
> +		ret = get_ddr_config(i, &mc_priv->adec[ADEC_NUM * i], mc_priv->mcdi);
> +		if (ret) {
> +			kfree(amd_mcdi);
> +			mc_priv->mcdi = NULL;
> +			return ret;
> +		}
> +	}

1. resource leak on the new error path. setup_mcdi() does 
kfree(amd_mcdi) without cdx_mcdi_finish() when get_ddr_config() fails.

2. Series ordering- The num_ctrl count assumes an absent controller 
reads back as DEV_UNKNOWN. If the MCDI RPC fails, get_ddr_config() 
leaves adec zeroed, and zero decodes as XDDR5_BUS_WIDTH_64, so every 
controller is counted as present with zeroed geometry. Propagating the 
error first makes num_ctrl trustworthy.

>   
>   	return 0;
>   }

