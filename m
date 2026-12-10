Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796902577;
	b=sS6k4nxhNpkDZFw0spXoDbAcgUPyOJHRV49qTniXYSwDVwC5U1jyWjS+DKMS7Ay5YlRg
	 hgWqFbt+4ypRdktrE/7AucgJRO8MXCbGupb/Nr30et0Li8Xc7StW7reDAeglZJCqO7ES8
	 9ulgb/j4phzxku48oFG1qSUgQ7POjvKu8AUa29GSfr9MxK3JHUKTfHQRyZUBwhqosgnJZ
	 o1xvoFL4hsNqAOAtv3PTQY+SgV7r+4alXyc42D9eJuP/9tejUXcZ0AeD1QdiWNQdL6dKU
	 B4E4PbmQmNfRw/h8VxA/Qg5y7Z9EvoskjLh4TGcgq2R8NydaNa9y6XJZbi7musiek7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902577;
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
	bh=maLP2+Mbw8mavzJsIVwH+kAveM4hJ0OJgoDDRxod+vw=;
	b=oDKdbTSi2vJAqIxx4syUBX0w5JJ2wkJ0mqs9TPGbUGmDe97S4aqUXf+bmOz6F4P7JXYw
	 r0mKrZvtBpcJ4fIiEMnKw+D31o4gThJMLDaxY7f068/dUKSH6x2Duohog+iLXp3zA9wul
	 fqZlmUuM/gEvX+5eEgWFyFAt+LRCgWE2ss8u6G0q9hJy9xdruOb6UQCyUn6jIBwx56cju
	 1XBcwK0VtrU7gVTuM0Q7AxmXVvBwE2VRhbodXiW0paU2OvyX5Whf1yK+SZeuOSCaB/u/S
	 cgmEct0lru8QPIzr3z9E0Gru4tg9fhgVtHuIeTcstiusDLX8sady1FpnZ9h1QupWkPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=euNivfH8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.60
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011060.outbound.protection.outlook.com [52.101.57.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 541DE606A31A;
	Thu, 10 Dec 2026 11:36:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 541DE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=euNivfH8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aTzgK85becJf/nDnLU7+O7XD8UFkm2mxViYUOjhy7E9qJCTYorb2PYvSId5RSvjqfwRMj8afKf0NPlclgVlJWYHeQE6prddxfwzqE+2P1oAnIBlQskrli9OYF9ZRqEMqQd/L2sOyYnFfZcGHGKpJ5rWCh65baWNPZk/Drq3Ah2WULFu/L0gYhVMTOptfwheP7soAUsNbEZRDqKbxEskY1KFX36cwS/oRZPLHgHvf0cOUImiblX0pyw8dEahSdEz5NROF9NvtRrWdEP6IE18SpJB1angxgz6Pa6J5P2EJ+z8MXHRkMLLry3B53XjUMEZdIL1hm0HyFliOTh0wuq6z0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=maLP2+Mbw8mavzJsIVwH+kAveM4hJ0OJgoDDRxod+vw=;
 b=OTIGvHsMoZsryTJo5Rtdn4OfBNX5+WBSVqitZGUNe5nPENzfZb1DH66RqN4AogYfvvsDzJNnR+Q1gtuQzjMmbgj9UWVP0eoudqbylRnGMRl9ysiumKeFffqNPvE03WoUGhKDYOHdJjec/uQFwcf+JX3TN1SddHOcJEga6njBQQDJPAO27UOyGQ/o1a/e3eCmmgExmND0S9i0uW+fg+tAvi+XLcIjulkR5qbqEkYUrCUnSlrdWH2TpiukmlcqhuC5eLwwETM8Ds5WZmmzwS/CfIWmRIOO3mafuevG3paZGI42ByUzENks+Gceaf7sGkJe7rhfTgOwmsnGH9DYO4e8uA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=maLP2+Mbw8mavzJsIVwH+kAveM4hJ0OJgoDDRxod+vw=;
 b=euNivfH86u4ieyCwMBzMLDPgV63oiBHt47+mczDvJ/C9jUscGFt54CusjefUE57iwRPhAMSolUxCS2Bn90NguThzWWobW7WOoA0c5cCMEw/D5QSeQOV2pPiJ7CSyC/G2m7CIhOgwbetuG6kxNt0kuYCNaWt2GjQ0jy5KqsmFxTI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY1PR12MB9697.namprd12.prod.outlook.com (2603:10b6:930:107::6)
 by BL4PR12MB9534.namprd12.prod.outlook.com (2603:10b6:208:58f::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 11:36:10 +0000
Received: from CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d]) by CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 11:36:10 +0000
Message-ID: <5136458a-1599-45ad-8b30-0a47e6c53b41@amd.com>
Date: Thu, 10 Dec 2026 17:06:02 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 4/7] EDAC/versalnet: Add bounds validation in
 rpmsg_cb()
To: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
 linux-kernel@vger.kernel.org, linux-edac@vger.kernel.org
Cc: git@amd.com, shubhrajyoti.datta@gmail.com,
 Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
 Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>,
 haydenrinn@microsoft.com
References: <20261208124624.460000-1-shubhrajyoti.datta@amd.com>
 <20261208124624.460000-5-shubhrajyoti.datta@amd.com>
Content-Language: en-US
From: "Pandey, Radhey Shyam" <radheys@amd.com>
In-Reply-To: <20261208124624.460000-5-shubhrajyoti.datta@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0057.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:ac::15) To CY1PR12MB9697.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY1PR12MB9697:EE_|BL4PR12MB9534:EE_
X-MS-Office365-Filtering-Correlation-Id: 2fb7545f-1130-44b2-42ae-08df56b1c944
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|4143699003|11063799006|56012099006|5023799004|18002099003|22082099003|261021135927099003|261028144727099003|261022113327099003|10067099003|261102123227099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261022075727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	lA2sVp6oClCJHHi4vLEmpFm0AWtm4V9fcnvQiXMOuD0vDc4Fn7GHVyzmqCeuiVwbuGSGgfwxNFsdUmJaPjhCFX4QIVRYNsRPY6TK7PlUWOC5NouGeJHdzv4hcdBnx3A0hOkEKMY8diPEE/Lui6lAZW7HyHi2UYsuLFU+7drEaTg4K8kbUmE37tmihVvOC18rBX5C8/hLzkRTzOapC41CqSdAUjmVKu93pt1WGbAc8afJG9egeDPNWIvaGM1u5rxhu/8zsVTk6Fbdeocf74KqWP6p0ehXvcRpl4mUMcp0eCR3LwxXz4Ka+KoLcMoJDsxbGAinKwVltb9aKqXeIKS2q7TG4aw721idvVii25ekb9E3J8I71AK8KnD5riphCUVJ79cfFXjlCOs3TLP5hTes6L/IMew8sdTk1k8aTrS/C1ZjIGPJsqtSd67dyGmAJcQ9YmODpEg/JIi2v2maw47uj/3q/NC7+8I9kXp+TgaEwlBMe8SSjWkYVMekhLLv5r1uKvG/iYM1kMbb4UU86B7k2psA6lRFXgo7ihRwxtn651BaVXqFSNbLNKUNf8rb8rmiNH/BsaS2/Nksy+uAlusuDyy5ODUjhHnMF+HseUKZMjB8WxPLS0vdRqSMglv4t4noChN5T1BCVWZkOb+hXSxuf0QlDN8b31YObaq51Be5XuE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY1PR12MB9697.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(4143699003)(11063799006)(56012099006)(5023799004)(18002099003)(22082099003)(261021135927099003)(261028144727099003)(261022113327099003)(10067099003)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022075727099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cFpCeE5Ld2ljU0I4LzhFZ1RMQVphbzlFMnZPdHhybDd0L3pXRGhlclRaWjlR?=
 =?utf-8?B?MG94YWZSWmpHT1YvVThMOWl3R056bzE3T09RbWZSNENMN0U1SWR5MVBaTCsw?=
 =?utf-8?B?Q1o4bEZxZzUrVS9jYWNmYkdaWU0yS2MvZDRaN0xjQk01UTZKSVVHSWloUkFt?=
 =?utf-8?B?OFUzWjM3OS95cWl3N0NHQ0lFa04xR3JhRDh4R2wxY2trMDM1UThpQTJhTmp0?=
 =?utf-8?B?dlFuOEx1K3BKR2lXNWNoaGgzTE51b2NjMEV4c0ZmYVpPeUJOV2Rra2NLSGhs?=
 =?utf-8?B?SHphd29SbjFlNmZCbVRFUGd0azJ4NEsxQWNxTlBrVEphUTc5VmNhbzFoaHVo?=
 =?utf-8?B?ZkNtMTMxcmlzUVh1NG1nYVRrMDZCY0ZEcTg1U3VOZ1A3K1R1cy9YNjE2MW13?=
 =?utf-8?B?RFpyL1plQkFyNG01WnNGRVpVMDBqZVFpZkh2OHRTenNudkZOYkI2Vm9HVlcx?=
 =?utf-8?B?NGlWNnV2RnFyc3JueWQ2RTJDV2l4dlR6S25HV1JvdmFlU2RVdjJ1Y1A4c0tT?=
 =?utf-8?B?Vk85ZG9YQWVRa3R6REovUzRwQXZ0KzlvOUplWEFkU1FjczVocXhaVUw1UUNr?=
 =?utf-8?B?NXF3eksvdGs3RjNac2k0R3MrRzg2QVQ5Q0lGakl1bno5enhvUEJKMXNGUVNF?=
 =?utf-8?B?RWVjdXNiQTM0TVg0dlBrekJuZ0FWVnBkdnlRMTBrNjd5a1p3N1Irb0d3NCt2?=
 =?utf-8?B?NVh4R3YyMlZSTStYRzF2ZFF0a01OQnpaQ3ZtaWpGcFZ1ZTI0cXlyVjVsYzZG?=
 =?utf-8?B?MWhYQjNBSU1RbzlTdVg4N3hkcExGbUlnMEtYVVlVclhUclVxaHFFa245TXZT?=
 =?utf-8?B?aU1yTXhkTmViQnJ3SDhWWDZzSlBieTZYYUUxa3I2WmgxSVR1NlNsQTA0RWRz?=
 =?utf-8?B?dVhEeVI1MFJhS2RjQ29IdkJuTkdBUVZ6eXhZNFI1VEsrMEc5dHlZQUxrS28z?=
 =?utf-8?B?YWV4dXhmd0JPUlRIRnRiYk1TemlIQTJXOHNEa2hMSGp5d1BReTlnM2pmb0xi?=
 =?utf-8?B?Q2hLbC8rZDFGNWo5SlZNb240UElJVVdySWY5akY1Z3U5S0lUc1NrQVB2bzZj?=
 =?utf-8?B?ZnhwRU53dE1YbkJOUGJ2cTkwS1VmZExjcjk4UWFTRXdJb3Q4dDdobHc4YnI5?=
 =?utf-8?B?ejBqMDBFK2svZElkRWc3bDhxT3RCRWJvWTI5WWZyWFZVWk1ZVE94UCttQ3pU?=
 =?utf-8?B?MTRmbmlxbGxmRkhnbUgyWWtzaEVrL1NHQUV1RnFTSm9CU1ZKeDNoWjhycHZB?=
 =?utf-8?B?RzIwS25HNldDWmpGQnBvVEFjVjAyeFdjeC9BbHNoekpUSmUzMkg2R2JLZGZS?=
 =?utf-8?B?Tkd2cjBSRDA1NVZtL0JEcXB3bERJRGlFUVBLNW94b1psWCt5MEgra3BQWjI4?=
 =?utf-8?B?MGN0ZThSajdicnZ1N0wxWi83ekxBWDVGOVd4ZHRCVkQrc2l5ZXVUVDJ6R3dv?=
 =?utf-8?B?alNFUzhVUG04TURZQk1veHRiNFQ2T1V1MUgrRFBjLzJNSnp3M3NrZGpyZXBQ?=
 =?utf-8?B?bjFEby9FdUljdmFic2dGTUs0VWdReUdyM1dNbjIvazZwbFNRekoyTHlYazVu?=
 =?utf-8?B?Ky9OOGF0dWRyTE1Iak96S2JmTE1JdUY0K0NVR3dnQ1JKRWcrTllMZUh0dkYz?=
 =?utf-8?B?Y1pWSEE3c0pQcDNFYlowMzNkMnZZYmFLck9DLys5N2l1YTNocVpqUVljNS9E?=
 =?utf-8?B?UUZJbFRkY2ZCVXF5WkhKa0ViT3RVR09Zdng1NXF5ZEpoMzM2bGhkY3VYbCtl?=
 =?utf-8?B?OWM4VnBmZUNPbnpKa3BmSTIvSThJZVdYYmFLbFFUZGxpTHRHY3hIWFVwODNP?=
 =?utf-8?B?TGdsYXM4ckw0Mi9sNlNNUC8yemQwUlNoZUt0RWx5aTNVZWJZbFZHZE0vclBn?=
 =?utf-8?B?dWFzK1NuQVJqYWRxWlRxaXR2d2k0YjBqbVFjcjVqdXEzSzFRMlh2UzZKT20w?=
 =?utf-8?B?cXY3SWt3Ymtxa3ViMkE1N1JtbDh3ZzZmSDFjZEFsbXJXNklNNkUxc1FmZ0sx?=
 =?utf-8?B?TjdndzRHZTJreDNwQk43Rm9RWkEvRUJXV3BwbjM0Q2FQWUcwWUdnTHJsdkpW?=
 =?utf-8?B?dWVaNGJDNnNZT09CZGlTTDVEcnVocWJweTFXUnR2czJudmNDenBhUDhyRDhD?=
 =?utf-8?B?cGt5cUlIdUw1cTVISHFwS0NOTk5Zamo0Wlk1NVpja0NvemN6YnVrVU55RWR2?=
 =?utf-8?B?K1lrU2VuR3NOam8xa0d5WDdYL053ZzJKdVdDVW5ET0hkYnJnQzRFOHo0YUo5?=
 =?utf-8?B?UDhseEJRM0l6dmtKbW9STzFZMnE5RDFpaGJvbTFlVGZLemhyZ3FIUHZ5ekpV?=
 =?utf-8?B?L1A5allMdk9iTktHc1RZK0cyTG0wT0w1eDlSQlBPZmVScTlwVUlFQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2fb7545f-1130-44b2-42ae-08df56b1c944
X-MS-Exchange-CrossTenant-AuthSource: CY1PR12MB9697.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 11:36:09.8990
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zleeJFVwlsQTzznVGm77dVJsoRoFClmyEjtDQDjQrB1xEHozv14z0b/NSNi10UoN
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL4PR12MB9534

On 12/8/2026 6:15 PM, Shubhrajyoti Datta wrote:
> Add bounds checks on the firmware-supplied offset, length and
> total length before rpmsg_cb() uses them to index mc_priv->regs[]. It also
> requires the offset to match the data accumulated so far in a split
> message, and discards the whole message when validation fails.
> 
> Reject messages shorter than the fixed-size header fields
> (ERROR_LEVEL, ERROR_ID, TOTAL_ERR_LENGTH, MSG_ERR_OFFSET,
> MSG_ERR_LENGTH) before any of them are read.
> 
> Reject messages shorter than cdx_dword size and check for the
> minimum size for DDR errors.
> 
> Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
> Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
> ---
> 
> Changes in v4:
> Reorder to 4/7.
> Check the received length against the RPMsg buffer (header and payload).
> Check offset + length against total.
> Treat offset 0 as the start of a new message and reset part_len, so
> one lost fragment does not cause the next valid message to be dropped.
> Check total for the CE/UE error IDs and add MC5_ERR_ID_CE/UE defines.
> 
> Changes in v3:
> If it is a split message then discard both the messages
> 
> Changes in v2:
> Sashiko comment
> "This is a pre-existing issue, but are offset and length validated before
> being used as indices?"
> 
>   drivers/edac/versalnet_edac.c | 60 +++++++++++++++++++++++++++++++++--
>   1 file changed, 58 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
> index 1b95b3448f48..a988c4294b01 100644
> --- a/drivers/edac/versalnet_edac.c
> +++ b/drivers/edac/versalnet_edac.c
> @@ -64,6 +64,8 @@
>   #define NUM_CONTROLLERS			8
>   #define REGS_PER_CONTROLLER		19
>   #define ADEC_NUM			19
> +#define MC5_ERR_ID_CE			18
> +#define MC5_ERR_ID_UE			19
>   #define BUFFER_SZ			80
>   
>   #define XDDR5_BUS_WIDTH_64		0
> @@ -599,6 +601,49 @@ static const guid_t amd_versalnet_guid = GUID_INIT(0x82678888, 0xa556, 0x44f2,
>   						 0xb8, 0xb4, 0x45, 0x56, 0x2e,
>   						 0x8c, 0x5b, 0xec);
>   
> +static bool msg_is_valid(struct rpmsg_device *rpdev, struct mc_priv *mc_priv,
> +			 const u32 *result, int len)
> +{
> +	u32 total, length, offset, error_id, expected;
> +
> +	if (len < ERROR_DATA * sizeof(u32)) {
> +		dev_warn_ratelimited(&rpdev->dev,
> +				     "Rejecting message shorter than header: %d bytes\n",
> +				     len);
> +		return false;
> +	}
> +
> +	total    = result[TOTAL_ERR_LENGTH];
> +	length   = result[MSG_ERR_LENGTH];
> +	offset   = result[MSG_ERR_OFFSET];
> +	error_id = result[ERROR_ID];
> +
> +	if (!offset)
> +		mc_priv->part_len = 0;
> +
> +	if (length > REG_MAX || offset > REG_MAX - length ||
> +	    offset + length > total || total > REG_MAX ||
> +	    offset != mc_priv->part_len ||
> +	    len < (ERROR_DATA + length) * sizeof(u32)) {
> +		dev_warn_ratelimited(&rpdev->dev,
> +				     "Rejecting message: offset %u length %u total %u len %d\n",
> +				     offset, length, total, len);
> +		return false;
> +	}
> +
> +	if (error_id == MC5_ERR_ID_CE || error_id == MC5_ERR_ID_UE) {
> +		expected = mc_priv->num_ctrl * REGS_PER_CONTROLLER;
> +		if (total < expected) {
> +			dev_warn_ratelimited(&rpdev->dev,
> +					     "Rejecting short report for error ID %u: %u registers, expected %u\n",
> +					     error_id, total, expected);
> +			return false;
> +		}
> +	}
> +
> +	return true;
> +}
> +
>   static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
>   		    int len, void *priv, u32 src)
>   {
> @@ -617,11 +662,22 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
>   		return 0;
>   	}
>   


len is int and is compared against ERROR_DATA * sizeof(u32), which is 
size_t, so a negative len would promote and pass. Though unlikely from 
rpmsg.

> +	if (len < sizeof(struct cdx_dword)) {
> +		dev_warn_ratelimited(&rpdev->dev,
> +				     "Message too short (%d bytes)\n", len);
> +		return -EINVAL;
> +	}
> +
>   	if (*(u8 *)data == MCDI_RESPONSE) {
>   		cdx_mcdi_process_cmd(mc_priv->mcdi, (struct cdx_dword *)data, len);
>   		return 0;
>   	}
>   
> +	if (!msg_is_valid(rpdev, mc_priv, result, len)) {
> +		mc_priv->part_len = 0;
> +		return -EINVAL;
> +	}
> +

The new paths return -EINVAL, but the existing early returns in this 
function return 0. virtio_rpmsg_bus ignores the value entirely, so 
-EINVAL buys nothing. Better to align with existing.


Rest looks fine to me.

>   	sec_sev = result[ERROR_LEVEL];
>   	error_id = result[ERROR_ID];
>   	length = result[MSG_ERR_LENGTH];
> @@ -662,7 +718,7 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
>   	case 16:	err_str = "HNICX Correctable error"; break;
>   	case 17:	err_str = "HNICX Non-Correctable error"; break;
>   
> -	case 18:
> +	case MC5_ERR_ID_CE:
>   		p = &mc_priv->stat;
>   		memset(p, 0, sizeof(struct ecc_status));
>   		p->error_type = MC5_ERR_TYPE_CE;
> @@ -673,7 +729,7 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
>   			}
>   		}
>   		return 0;
> -	case 19:
> +	case MC5_ERR_ID_UE:
>   		p = &mc_priv->stat;
>   		memset(p, 0, sizeof(struct ecc_status));
>   		p->error_type = MC5_ERR_TYPE_UE;

