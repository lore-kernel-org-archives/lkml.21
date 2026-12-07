Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796677596;
	b=e5fC7KXv4ji4FH9bRxDEMdgywpCL2o1A3GlYXRV3c6BEBMXMhE6ko7krr8iBr757iVb9
	 +8avA1hsyf7PMLYuJGGY9M4jrYhj9Shmpqh1jP/O/5fP4RbiC4a9LY74C+iPD1RGviUy+
	 wCY10ti+tEWvbNaHywQsF/E/NnBYCtSiMFzxEhyzGlNlFyXNTUNd7EtSsgBw8QELExTBU
	 +SvWVqKPEnfE8l4+5SDFcfciuDw2HLbkmmhgunB9015sqRBJkHnKgAbOnrcaW7NKtLcBn
	 0bYCHXKAdwfoBMSERY+rsNkgGVLZ/R2hRURv+zlix6aiSs5TMeGIC8y2hSA74hYRkiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677596;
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
	bh=m6j2F2d5WSeill9Z2+1VzxRBoACn6j5bCtCOgA8KUJE=;
	b=Z1Jt46CDTQu87fJ+9LIFurj8N2QLaOe+gPgcFhIzh5WtafNSgU/UWWk86FhxTEt++Nf9
	 FPxhNIv74YM9O+qio7lzhQqi82panmohSqA0UuNChZUEVzsqkyWj9BHaxZIDJtDP+sblj
	 3UTaQJg0vR/TXZ3T7SGtNTbLAKjDMpg65lvhhyIuZPtFvy7CJyRJwaICZCqQ4bGcRQlBx
	 ydx8gUlMVlmKNXomJ3RHZA4ue7XL6fgRm50c9/ZMlbcLrfO+Kv3QOkW8bMreNhynfsm78
	 i/eGj4G2C1CbyVRBuv53WGB4Htve+qwJ7OMtDgYah41H/0iYImel+GQrMcUSGsg6q2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=M6yqq3zo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.13
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010013.outbound.protection.outlook.com [52.101.85.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A6D8606A31C;
	Mon,  7 Dec 2026 21:06:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A6D8606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=M6yqq3zo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JiIBCdBke6UJpHCMgpqrFVwiyAEqGHrsPOcRCrfnhoGHhw8QMm6YtP+pxgsytDbVgb/lmu9YfvgLYqvFyK3KaN2cgeOf8sWmpb5unvFi8ZPhjIX/4/9Xj95ScpzuonA/96Z0I9WNK0ncoa5zyTEie3xXe8+wPZfHgH2jHaCilQVTe/3MxJWj8sZgNbkS4halFt11O/g9M7Qe9d2K5f0mUWxB6ZmXfjh93N4zSeeiLtYdztpEJ50kibmSdwCbOzsAIlwHpAwz03eWmi9bPxAox6TAleio+0r3X/PFVZZOwnGi/wX8F8uTJEANqQQbV/hDpBLFOXCbm+C9ekOplW6gBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m6j2F2d5WSeill9Z2+1VzxRBoACn6j5bCtCOgA8KUJE=;
 b=JU6yf2TIOKJGy6zJ3vCLITYfEcYET8NIdk3WM166w160G/rccl5UGvSGaWDZUi4wmNvsGTSEwIYYLthI70O8DbVrqwz2u01LncebyDIyjOmSfv3lklQDD6/+QT+u+5Bs52pkCtW1Yq/+aeho0ZSTkjuktflQ90UP1i3YYxugrJuwPGFeWjwEV5/GfxNPOqWCfZhc1KSQ9gndDS0ra3nUZ4xdLPovlkJKC8O8C4exrmj8fhAtkf4BqPVQinhM1gJt7FIz4JVsogCuThdUH/wH/pM/UKIsaQG86IEzsHGGrqJWSqf5jC3+PJfV5UisKuHx6Xhg70Rprq6S3CllJ22gpg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m6j2F2d5WSeill9Z2+1VzxRBoACn6j5bCtCOgA8KUJE=;
 b=M6yqq3zoWqeihJ1gAZgf4yhy3ZyHl7P5xig6zgUOmeetpqjWHY5ySVkH1PkirN+kXtSHBxNw4mKGskEtmDSM+TOtYhBQ/gg3gQpV+nN9wy1opmg4vqNfnsZM7+jxqz+pN/6kc4VfOjelZnvegSX+aO2JHcH9IJ8qrw+wAsg6vQQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5326.namprd12.prod.outlook.com (2603:10b6:5:39a::16)
 by SA3PR12MB9158.namprd12.prod.outlook.com (2603:10b6:806:380::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 21:06:19 +0000
Received: from DM4PR12MB5326.namprd12.prod.outlook.com
 ([fe80::cb64:d14d:7f37:b883]) by DM4PR12MB5326.namprd12.prod.outlook.com
 ([fe80::cb64:d14d:7f37:b883%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 21:06:16 +0000
Message-ID: <c06959f7-cb89-41a4-9f90-4c0e64a0539f@amd.com>
Date: Mon, 7 Dec 2026 15:06:13 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 13/19] x86,fs/resctrl: Add CPU hotplug support for
 kernel mode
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
 <a46c34d2cb1cf11daaece5ef49f7e7936082d026.1794437052.git.babu.moger@amd.com>
 <79684ccf-9b77-4c2c-8f86-0fee306a8745@amd.com>
 <24dc23f5-7116-4dd8-9761-a8fee40215be@intel.com>
Content-Language: en-US
From: Babu Moger <babu.moger@amd.com>
In-Reply-To: <24dc23f5-7116-4dd8-9761-a8fee40215be@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CH5P222CA0019.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:610:1ee::20) To DM4PR12MB5326.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5326:EE_|SA3PR12MB9158:EE_
X-MS-Office365-Filtering-Correlation-Id: 77611f56-7634-417c-22d0-08df54a5ee61
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|23010399003|1800799024|10067099003|260925021311599003|260925021911599003|260925022911599003|56012099006|261022105027099003|261022075727099003|261021121427099003|261009223027099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|18002099003|22082099003|11063799006|4143699003|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info:
	+CnKnbpCBZd+FIS5JmHh9osbi/dDpeD3ntjQVRfWnKDyFvUqef58IPAoxN66QyBX7ve/LyIDNKIRvSgIHPTjrxw5wz7hcpNM6QmahT3yFktEzhq1X2LcJvNx+qUwr5vr9yNfsVKElgut3aKLltkIq01io+40FNTbLBEjg/0/JFvwPmHYMJ4JAkYVOtdNOFkg0jBwhUXYYccBJPWjzaQdzc5fRIiukEGVfkmBPAvPldExAKSg0TMaeh4c4CVpVIHOmTTb6TmanMSNP1YTRTqiPVZF28yN+2QsHd0lUcFOHD9kT4uKeqGC72PvhOPEuEKhKdNNAD+vSM4PligWer1hQ0AgAqpQD3GkNG8uEYpcvvzKgTnoHWa1+F6La9ed6ZmckNRt8Mv9Km/F9nfFXR1iowtXsoltJsHGYbTyIK5SRtfCd033UW0GIgnP36r2sSNaKgJa04kilx7dfcN1t8yq46IDA3mTdWHzMRkEWFtzp5fVappXb/saaA5pksJOHPtfNC00ehHjHAiLEiKMkR0CBAvJ46eME5pjhO4k8TPfW9Eaa135yGRJ+gEd7y91TrcAwK7lXRjLqhioxdYzB9rrFh3+znk4lFSJIwHP8gPXEbQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5326.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(1800799024)(10067099003)(260925021311599003)(260925021911599003)(260925022911599003)(56012099006)(261022105027099003)(261022075727099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(18002099003)(22082099003)(11063799006)(4143699003)(5023799004)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bnhQdFdaUi9iNklYbHEwalU2SVBBVWN0ZWYrZ0hYb1RzUndOSTVwUmRsdDRp?=
 =?utf-8?B?ZnErMjJMakhkaGRZU2F1WVNHWmsrM3ZGRDJrSGpKVjhtaVB3UTRVTi84MjRk?=
 =?utf-8?B?Ly9ZaDJ5RHRBMHBSNUhWTlQzZkNMc21qN2tuQkNHQ201WjlndHc0ZGdJUGhF?=
 =?utf-8?B?RnFaMVJWQ2pRaW80UStqaHNpSk1ZTGdRUjVycThpZTNPSlVCaU95bWI3WUdB?=
 =?utf-8?B?QWdmZ05SVEt3b2JJTG8zZnlSb2ZocEdMV3djeXozaHlzV2V0V09lV3RzUWlr?=
 =?utf-8?B?QmZMOU4rT1Y1RHNNQkpTZldXQnZQdS9OM0luQ2NwNUFYVGRkV2MzWWdwV3dE?=
 =?utf-8?B?WDczckRNSTBsNTUyVVhiQWVqWEszS3VZMnE1T29rYmhnSTVXTGIzbDZRSENv?=
 =?utf-8?B?Rzc1cnI2U0liTkU3dlZmblZtaWgybTVVazNzYmNmRUdXNUFVV0dtVmp5WEpU?=
 =?utf-8?B?Y0h3Z3VRcU1EWE50VWxzbzVLZnliYU01RElwVW5acGFBaVl6aDlLb3lzRU5n?=
 =?utf-8?B?YjFHcUhwQVhVblFyRVE4eEcyMUdvYUhkWG1CR2k5eUJRM0NsUzNTejNqeE9L?=
 =?utf-8?B?TWlNSjVPSkpRL3B3amg1alJkbkNLTzVkbXMvL0ZqNGRiTzZ2allmVWlTRjBy?=
 =?utf-8?B?bU50Y1VVM2pJZ3Q3OEpJdXFxQjR3Q2ZFd3hUUGUvSzRNL2xrTzR1WWtXVldr?=
 =?utf-8?B?V0xIdVUxb0lTOWxqZHVQK3R6TGluSWF5ZE1mVVZWc3RLcWJKSHY1RFQvZFVL?=
 =?utf-8?B?TnVTaVlUak12VldMMWdNOEFNeDN2MWltemNTRHdRR3BmaDZDSUE1NnBaTjhk?=
 =?utf-8?B?d1dJaXNXVmFXazUrOUxJemkvMXNaeW9RWU5SdHd1dHQrblBheHRwOUl3OXlO?=
 =?utf-8?B?NGV0YUpmMkdETStiOThQM05ucUo2azlDSndjSzE4dDU2K3V5R2JSUk1nVWNE?=
 =?utf-8?B?dWlEQmRORkV3S0NZMjV4bmJpM25jNXhDUytDbm4zZXR4NWF6TzVNb1NyaHFz?=
 =?utf-8?B?Y3V0bS8yeGR3UGxJenBxVGhwZTdaQzlXbHdjVUVLT3diYUV3d0tXa2N0eEdj?=
 =?utf-8?B?VnpUUHk2elNqdHplUEkyUy96aGJPOERiVzllL0g4VWx1WVpPbURoQkN2eUFz?=
 =?utf-8?B?NVZqZGVQTFZvZzIxZDNIRm5mNmZxNzZCbWN4RW1RcDNMQzRNT3F1RUs4eWRy?=
 =?utf-8?B?aVBaVk0vSlB5NFBTYlhyVG5tQ2w5MjBJVkx6MEJ2TXNkU0IyZFE4Z1k4dDRn?=
 =?utf-8?B?NEJiTHRVRExrWDdtdWxEOEREaDlqM3M1STd3amUySG91aWNsUFVIZlN0QkNW?=
 =?utf-8?B?cGxYa3BUTTNKaUZ5MW5xKzB0NlpkMTlnOVNDMUNJZGw5OWJ6NVE2QjVSMXh5?=
 =?utf-8?B?WW1VeWZwcGZ4cjE1QzlqcGxOb0d0ZGtHbXhrb29vRnE1U2sycXNzRWcwUU03?=
 =?utf-8?B?WktMT2tkd2VISnR6Q2pWSTRWOHhkZG8xOElmS2xOWTIxY1JGKzNVbTgva2pa?=
 =?utf-8?B?ZXVlNkxVbk1KNWpwU3ZyR0Vsbk5TK1VXYUxNYjdPb0RTbGxDU3pCdEQxKzIr?=
 =?utf-8?B?V2l2eXk4bFJxS1NZVEI1QitLb3lCcWFUalBIazB1NytwZXZKVUV3ejFiNHJt?=
 =?utf-8?B?SjZwTXk2WVlpWUpVYkhydFVGbTF1SDRPYitNbFdOc1NvdWlHWjg3SS81emZ5?=
 =?utf-8?B?aGpJUDdVNmZLYXY5S2Z0SGJyS1d2blI1OGErK1BvamcyK2YzcldYZzRYYXFz?=
 =?utf-8?B?bTdvRGx3dUJWZ2tISmkySCtIUWtLUEl6bVByanQ1Snk5QldaOXI5UnJBT3Uw?=
 =?utf-8?B?dm50YXphZ1Q5R0haRWxtMFFqOGt0eEM4eTRYWXlKUkJpUktWQi9uSkhEY2ti?=
 =?utf-8?B?Ull6SERnSC9xMmZrZnRZWENlQVdwUnBkTFNEaERkMUFNTGEvdUVydXUzVzVz?=
 =?utf-8?B?Y3FFM0NMREMxeTRWTHlETlp4aW53TzVzSElsOEpSUWJkVVVKVC9Rd2dScjdw?=
 =?utf-8?B?ckR3ZXduSkYwVTM3TTE5dndncFY4Qm9GRi9jb1dSZGtlOVdSNzEzTUlUVmlT?=
 =?utf-8?B?UTFRQjVraVJXZ2pVSXBIcU1MbGtsTjIvLzFqOTAzdGFWRDhFTUxqTEJkTG8w?=
 =?utf-8?B?YWU5SFkvcVoyZit3RmRTOG15eG5acWRuWW1ZM29CN2p3TUw4WjRZQUFYanFx?=
 =?utf-8?B?VzViMVNUdDdQRmVoTmV1eklITTRHSFAxZktvMlVyTWNRSnJHbXgyY3Racit4?=
 =?utf-8?B?dnUyNklncWlHMkREV014NEJuNmt5aXkzaENLZzF1RjdpQzJsNlJqdVBkL3g1?=
 =?utf-8?Q?eph/tTDy5gzvqeubwr?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 77611f56-7634-417c-22d0-08df54a5ee61
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5326.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 21:06:15.7549
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WcXkHpSgjIzrvHeRED6m9u6/XEWeXGvgZjJltcnXYcH8Sfl8S7yt1PCASq5iXlyI
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB9158

Hi Reinette,

On 12/1/26 23:02, Reinette Chatre wrote:
> Hi Babu,
> 
> On 11/16/26 12:08 PM, Babu Moger wrote:
>> On 11/11/26 16:44, Babu Moger wrote:
> ...
>>> diff --git a/arch/x86/kernel/cpu/resctrl/core.c
>> b/arch/x86/kernel/cpu/resctrl/core.c
>>> index fc59d66f77de1..33965b760aed0 100644
>>> --- a/arch/x86/kernel/cpu/resctrl/core.c
>>> +++ b/arch/x86/kernel/cpu/resctrl/core.c
>>> @@ -735,6 +735,9 @@ static void clear_closid_rmid(int cpu)
>>>       state->cur_closid = RESCTRL_RESERVED_CLOSID;
>>>       state->cur_rmid = RESCTRL_RESERVED_RMID;
>>>       wrmsrq(MSR_IA32_PQR_ASSOC, val.q);
>>> +
>>> +    if (boot_cpu_has(X86_FEATURE_PLZA))
>>> +        wrmsrq(MSR_IA32_PQR_PLZA_ASSOC, 0);
>>>   }
>>
>> Does zeroing MSR_IA32_PQR_PLZA_ASSOC in clear_closid_rmid() clobber the
>> domain's active PLZA configuration during CPU hotplug?
>>
>> When a CPU goes offline while RESCTRL_GLOBAL_ENABLE_PER_CPU is active,
>> resctrl_arch_offline_cpu() first runs resctrl_offline_cpu() ->
>> resctrl_kmode_global_offline_cpu(), which clears plza_en while preserving rmid, rmid_en, closid, and closid_en in MSR_IA32_PQR_PLZA_ASSOC (or leaves the MSR untouched if the CPU was not in kmode_cpu_mask). Immediately afterward, resctrl_arch_offline_cpu() calls clear_closid_rmid() and writes 0 to MSR_IA32_PQR_PLZA_ASSOC:
>>
>> arch/x86/kernel/cpu/resctrl/core.c:resctrl_arch_offline_cpu() {
>>      ...
>>      resctrl_offline_cpu(cpu);
>>
>>      mutex_lock(&domain_list_lock);
>>      for_each_capable_rdt_resource(r)
>>          domain_remove_cpu(cpu, r);
>>      mutex_unlock(&domain_list_lock);
>>
>>      clear_closid_rmid(cpu);
>>      ...
>> }
>>
>> That overwrites the MSR value just programmed by
>> resctrl_kmode_global_offline_cpu() and zeroes rmid, rmid_en, closid, and
>> closid_en on the offlined CPU while other CPUs in the same QoS domain
>> still have the active kernel mode configuration programmed, violating the hardware requirement documented for union msr_pqr_plza_assoc that all fields except plza_en must
> 
> I do not believe any implementation can ensure that offline CPUs have the same
> configuration as online CPUs.

Yes. Agreed.

> 
> be programmed identically across every CPU in a QoS domain. During CPU online, resctrl_arch_online_cpu() likewise calls clear_closid_rmid() after domain_add_cpu() and before resctrl_online_cpu() takes rdtgroup_mutex to program the active configuration.
>> =======================================================================
>>
>> Yes. This is an issue. We cannot write 0 to MSR_IA32_PQR_PLZA_ASSOC in hotplug handler.
>>
>> Couple of options:
>>
>> 1. Introduce the reboot notifier for resctrl and clear MSR_IA32_PQR_PLZA_ASSOC. Reboot notifier is called during kexec reboot.
> 
> Shouldn't new kernel anyway run all the CPU online handlers that should reconfigure the
> kernel mode?
> 
>>
>> or
>>
>> 2. Just clear the PLZA_EN bit in clear_closid_rmid().
>>     if (boot_cpu_has(X86_FEATURE_PLZA))
>>         msr_clear_bit(MSR_IA32_PQR_PLZA_ASSOC, PLZA_EN);
> 
> This still leaves all the old fields in place, no?
> 
> I am considering the following scenario:
> - User activates global_enable_per_cpu with group A and then switches to inherit_user.
> - Every online CPU still holds A's CLOSID/RMID in PLZA_ASSOC (plza_en = 0).
> - Nothing records that system is still configured with A's properties.
> - A CPU that comes online later gets 0 from clear_closid_rmid(), and resctrl_kmode_global_online_cpu()
>    returns early because the mode is inactive. That CPU now differs from all the others, permanently.
> - A can later be removed and its CLOSID/RMID reused, while the PLZA_ASSOC still hold them.
> 
> I think a problem is that rdtgroup_kmode_global_deactivate() deactivates the kernel mode
> using the now-unused resource group's properties as values and then restores the driver
> state to defaults. After this, what is programmed on hardware and what is stored in resctrl
> disagrees.

Ack.

> 
> I believe the rule should be "every online CPU holds the current configuration, and only plza_en
> differs per CPU". To accomplish this I think the deactivate path needs to change to reset
> to defaults and to program the defaults to *all* online CPUs, not just those associated with
> the kernel mode. To accomplish this I think there is a need for a new "reset" helper that
> can be done without a new arch helper and can look something like:
> 
> 
> 	static void resctrl_reset_kmode_global(const struct cpumask *mask)
> 	{
> 		resctrl_arch_configure_kmode_global(mask, RESCTRL_RESERVED_CLOSID, false,
>                  				    RESCTRL_RESERVED_RMID, false, false);
> 	}
> 
> Above helper can be called on all online CPUs when kernel mode is deactivated, and per-CPU
> on the CPU going offline.

Yes. That should work.


> 
> The kexec scenarios are not quite clear to me and it will be helpful if the changelog
> can elaborate what is required here. If, for example, a PLZA enabled kernel boots first
> and is used, follows by a PLZA disabled kernel, the second kernel will not set
> RESCTRL_GLOBAL_ENABLE_PER_CPU. In this case there may be a need for the arch driver to
> do some reset, which is why I *guess* this patch uses boot_cpu_has(). If this is the
> case there really needs to be more descriptions and comments to explain, perhaps even as
> a separate commit?

Yes, I will do a separate patch to reset the register. Resetting 
MSR_AMD64_PQR_PLZA_ASSOC to its default state (all zeros, which is 
equivalent to resctrl_reset_kmode_global()) should also resolve the 
issue reported by Sashiko. Thanks for the suggestion,

https://sashiko.dev/#/patchset/cover.1794437052.git.babu.moger%40amd.com?part=13

Thanks
Babu

