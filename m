Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796227425;
	b=5Jp0rwHUfVzeWhAFsdq/8rDcEG46ElW8aHfV5vBBd/tDqP4iAHscgfMe6diBxw8xzGf2
	 CNPYPbSmnYNRJTNDW4ZQ6HnCvGlDpFGAo2ya+XMUH1Boya3FLoJOX4hrOtfYlxSrIH7bN
	 HtrjA0mmBEcff3l67GyHft586rA8fzb2Dq/l9mH1wWxeOKPtz1tVzGC8nc2JlwXpiYOMd
	 Y4fDTv9qC3cQ8uPM2vgQD/GzvUE6bcRydeCdc/5qvyIZOe8lSRJyasoAm14ejbNGEQ3i+
	 7bBBDyYqYuYMv7hBOAMlb3yvs7XF8Xhtl9oaKVbk4HaULGi2ltXHKgz/GR2vqZHcHaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227425;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=47aFXBMgRaP7jFjV40aOlhqwwaKxBifiEfbS6iC6VF8=;
	b=y5z+nwG61686XjLYHTqf85dvhmTd+yhCMxjgBSSTTm/Oe1LBcpPB2yl3t4efhtGH5Oe2
	 yYcaNBXqdGsyMl8BCRYDufEQc093M2AcEZj1cFVw5y5ULutgyUowJfz/G6C6RcGxT/b/b
	 TvZnO+2W3j9oAX1W41q32WBNTLnwtVZxB18UnRsrkpLLado3TUsEgHxnllTxiP9hp5oH9
	 QitNMI6erOivFzZZnMFji4EXUhzShXgT3/0LEpOW73qrWsaIIj9LN3T1wgN0w2FjsjxrQ
	 5j/Syg74q4kQ7oQIhpgPsg/mne35A/t8d7wHmw9kF+zPwt0TPFlW1LEPgHFQTLM5DLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ENExGV1W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.67
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010067.outbound.protection.outlook.com [52.101.201.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C73F606A31A;
	Wed,  2 Dec 2026 16:03:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C73F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ENExGV1W
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fy1bYGsBWYXYtaBkbKFScTytTmbvrWeBVX/QXC2stuAZurKgksZNAJEi/WQ2dN31dVYGbBtmv79ansyy4sxTxeFXQRH24/IB5nR//rm8hxYcS7Rfv+s3Z/hlvTAqbaKH4fCbHmO0YQTSzOAj1uWZ+84yerkaWMAvSC93KnWEzZ0M6v9YcL3eRWBK4KKaWX+KOxF2yjjw9/R/kCa875oXdH5akqNk2THYpcCVy+zfhk4vSd7/kZI363vbG3m5l21BCeZrvCRqswwa8u0nYWMjrgyfjc8DUm0in0GnMLkooLrWxLK+oH/H9Jj+4+N9FnCB2X50el6CwDrYlOijI8Vspg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=47aFXBMgRaP7jFjV40aOlhqwwaKxBifiEfbS6iC6VF8=;
 b=TlDn0kyrp4iQRU8bNUPVC9856HXhH+cqQ96o7KjKwgC52qUFTL5mSIzNYBw0w4qEnBOWBnLOyhyZkpRNzS3u+rqu53RTM0TDV6gFCnyJAqZd2cl0m7Tem0v3+mWPcGjK9qpE7Df3a0pgVsfRp0OfSH+Od6odIIcvX3TyT094NtjxRee3e8r7k98GunYDheh4yyyClkJPuwyRAprzNzStj2SwgBWNa5MsdUoSa5tReD8uKmg47gWav89tUnBXxTrVFt6cGcwsB3sEhLIDNbbW2nlk1XGa3EYUepXimzJ/lKqpLhi/SjvlkVfavKhVbm/NJt4MZMs82Y7Xg184rj039w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=47aFXBMgRaP7jFjV40aOlhqwwaKxBifiEfbS6iC6VF8=;
 b=ENExGV1W3C8PkhXNU38TUrkjlnKKgGiY/bIQgqTX6ZeFyJDb+gotCLaKfKgi2tXIkBNB5JrFRSdNeTaqrNpfYkRWbfm6jcjFb/Ygnw5eAzYDh7tcY8ey5xErs/ylzLqSbAArGxzJ69iXGAg8O8JR5wLo6t4CCn9F3ndk0rq7G4o=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS5PR12MB052986.namprd12.prod.outlook.com (2603:10b6:8:47e::11)
 by CY5PR12MB6454.namprd12.prod.outlook.com (2603:10b6:930:36::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 16:03:27 +0000
Received: from DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48]) by DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48%3]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 16:03:25 +0000
Message-ID: <aa40f287-a123-4450-8561-d5c3b67f00f7@amd.com>
Date: Wed, 2 Dec 2026 17:03:12 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] dt-bindings: xilinx: Remove description for hwicap IP
To: Rob Herring <robh@kernel.org>,
 Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Cc: krzk+dt@kernel.org, conor+dt@kernel.org, arnd@arndb.de,
 gregkh@linuxfoundation.org, Aravind.Thokala@amd.com,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, git@amd.com
References: <20261201101002.336643-1-radhey.shyam.pandey@amd.com>
 <20261201101002.336643-3-radhey.shyam.pandey@amd.com>
 <20261202152906.GA2712594-robh@kernel.org>
Content-Language: en-US
From: Michal Simek <michal.simek@amd.com>
Autocrypt: addr=michal.simek@amd.com; keydata=
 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
 mpwx1d8=
In-Reply-To: <20261202152906.GA2712594-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VIVP296CA0041.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:356::6) To DS5PR12MB052986.namprd12.prod.outlook.com
 (2603:10b6:8:47e::11)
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
X-MS-TrafficTypeDiagnostic: DS5PR12MB052986:EE_|CY5PR12MB6454:EE_
X-MS-Office365-Filtering-Correlation-Id: b27669a7-7681-4bec-27e6-08df508dcbdf
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	CxGZtMopJj7FiHFHW87jpC3PNe16hTzmk5tmvSdE4t22dmG57Xb/St0daOMt34X+bSyCOWwPEyQdgQmbtAN68tKEmUdHo7FXOv8vHATFY3NoqBNYoVjm56QftB0T8oNu9WPLMis/5D3ZIOcyg/SEZUI3f2eN+RJ4iZsXRFEzBOB75/MdgkVHvtVn9OxLA+z3RH+0uvGnqie5uRs61fy6xeFdv7I+6dxZky8eeValdBZWJ6wTTszQAvQLWjeqacx/vWYGF9iGO1eSMmTUU52JnB7VRSesq8hR952GAf10dr7/FoTCmdYl+bzRSpaIQZu9kMsXghnxz1vkSqhtTnuQlf0JW4JQRe0b1iCyF80JL8VIdPTxhotB7a+ZkQpiccCdx/I0B8+OhHLoCJan624RtwkLlT06wiiC9l6wtr+ALGU6UF6MUDVZ3hqFjJmkRZGgxLImf5TvxCMC0DovvU54PptrPkvXP4r55U/r57JbuqtDBZURBDa3kZqJqpcX/smNqK8IoCK1v2qIbPHNS+Pb/glT0qQYnRcHw3XxGKSFs3qyzt7i6hhUqgI8Y3GzlJ+0a0J4744uWr/kPCfgpFUgDuIBJU+tC1oEd4SBUPNSmd/MPxChsxvb4oB6MbstbBRdopTS3ba8hWnRjzRHByALaMFARvI5SibqYiMZXP7UFpo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS5PR12MB052986.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?d1UxaFllMGliOFhTT3ZROThZZnJoN0JGOEVFMWxMRlc2NE5SZ2o0Y1FkbHNv?=
 =?utf-8?B?c1d5OFlSMnRmM1BBNElSWFFLanQzTXcvTmRIK3ovVFUwclQzNnowVTBDOXls?=
 =?utf-8?B?Z2FHaWFsVDhYaktQNXNNQXdFY0hHN0t2OUFJd2J4cHFmNFp6SjE0YmN5MWZK?=
 =?utf-8?B?cWE5ZEwvcmhpMGpzUEdwaDc3bENQc243Q2JqZGxGc1FKOVJkMnZLTlJRd3c0?=
 =?utf-8?B?QlJoNnUrS1FsTmgxQlhJcXJVbzJtR01iVGthQmY5dkhNNXprdmluc3FjZ2R4?=
 =?utf-8?B?OHJUdTRRQ2l5TmJlemNVU2FXb01DVmMySHM5TFpSbUZiR29FeUNiMTlaTFEz?=
 =?utf-8?B?SHV5MFZvQlE0bVBMYjRTVDNZM2xqQkhrUU0xZCtnUnJ1bC9hY2IrS1Y3WGpW?=
 =?utf-8?B?ZHRaS09mdkxOUTRPWEU0NzlzQXJ3cFBOellhSmdZeVExY3oxSVllZkNoNVFS?=
 =?utf-8?B?aDZwUFAwUzFXY0JMMjAvalBKeEpwRENVU1pSNmhRd0xzMmF6bmE4UVlRVUpn?=
 =?utf-8?B?N0lsd2VwRFE0cm02eVdsZmJoQ0dQaFFMclk2WVRPeTJyWVRacGxMZjF2SEJZ?=
 =?utf-8?B?VjM1Z0IwRjVBY3JwbUxYU283UEc0TXNZSmIxMjVCbm5GZEUvTnFsNUtqbzdH?=
 =?utf-8?B?UE1rajd4S3NhM0FWYVdQVTJQbmVWenBVTFhkVG1zVXNCUHlLVjhDSXhqa1lz?=
 =?utf-8?B?SkU3SlNyMFdnSk5xSTV6NXNOaHI5N3FiZjFuMG5oYy8rZlh5RnpPM2J1MlRs?=
 =?utf-8?B?eUl2U21ndGJtd1ZrOHd3bGxnZkcyNllKVTRsZXdMYTBpRUlxMElmMU84ZTdq?=
 =?utf-8?B?U3Z0YWNoanNQOWxqL0QvRXZRcHZzbFVlZDE2eEF3LzZKVVpINlNjNndqYnFs?=
 =?utf-8?B?Wm9ienk3T0wzUEtpdUJhNXJEUU5OWktnNXREZy9hZWhHUEFwZGtOWFNlN3BO?=
 =?utf-8?B?U0dNSGVmSlp4OGFSbGtWcXR6bmRLNk5MTkFMYUo5UHhyQmFDbmVoTG1abThT?=
 =?utf-8?B?M0FEaWRTb0NRODlkdS94WmhhNFJuSHlJdHBDUFVpWURkK0QxNEk1emlJd1Z1?=
 =?utf-8?B?S0lmTTg1dXd6RnhydzBBb1k5dEZmY2Nxd2VPRW5qZldSakthRktqeVYzMFdn?=
 =?utf-8?B?c1dLSmhRbDFobjdJSE9vUHdxTWd1V01RVGt2ekxRRitDM1hPT0NKMG1xNjlt?=
 =?utf-8?B?anFPU0c3SERUcDZsd3RDMmd2MGxPR1ZGZGEybHg1MVM4N2Z1TnRjd1dSYWJp?=
 =?utf-8?B?bVN3eDAxVjJRVm50QUpVd1Vzdk1oNzN3c1liUmxLL2VzQ3VqUllqd3l3bito?=
 =?utf-8?B?VnU1S0h2NWlhYjAxRGV0V1FUdVIxd2lveEJBeHJXQ1o0eFYyTlZJdXpqR0J2?=
 =?utf-8?B?R2hVZ3JVU0U2dUNGSDdqVS9kQThlQ0M1VlpJMDRiNUQxWG5Va0FucFFTMjNV?=
 =?utf-8?B?ZVQwVUVLbHRHRFZ3QUpicVZUd04yVXgyVjdvS0NzT3Y3V1ViN3hlYk5NUnRU?=
 =?utf-8?B?RytIMW5SMG5RRmNKMVpVZUZsQ05WamttcUhzOU54SUFzb3BZbVBoVzVNc0Jh?=
 =?utf-8?B?TFR5Uk00aDJodlpkN1JUcDdJQ3R5ZlJORHRCUXY4OWdDWU01L2dzY0ZWWm03?=
 =?utf-8?B?OVdLLzZNVWhmQ2tNVkxROWNDR3FYUC9JOUFia00yZzJPM2VSTGlhM1FjN2Qz?=
 =?utf-8?B?T2Nnb2pqMm9BUCsyVWpXcDlwNlN1RGJUU1ZUYmtmY0FJQlNrbTNRdjY2TmtI?=
 =?utf-8?B?dzVkVFovRHNFWkJjR0RBbXhVZlVLSElucWR6MFdvdkRiaE94Uk8yallhNFVo?=
 =?utf-8?B?em5nd2hLdjRRTGRoaDlnb3pFRGpqazV2SmpPaW44T1UwdzFlQTV5V0NTS0JJ?=
 =?utf-8?B?QTdrVm5aMFd0TXNaa3ExWmZncFdGOHFrdmNYcVJVQUtUOWVWek4zUFFCU3Nj?=
 =?utf-8?B?aDR0eStzd254Y3hsWmtxUW1VbW1KMnRtTE1UZm0wbzNSYWlreFF5aTFKUk5P?=
 =?utf-8?B?dHZsOC82azdJUDdUTzlCdWl1dlFJZ3VUMWFCM1VUZ1Z3OE82MndMYkFrWGtX?=
 =?utf-8?B?ZWpncE1Kc1lWMjRobEFFakVJVk8yZTVEVW1IQ1hjVGhkU2Z5L3JPTXhyalRa?=
 =?utf-8?B?bU1OeTJyaDBubG1CczB2Rkp3ZTdqMjlWSHc4SW9tOXFGMjladE4zRm5UTTRR?=
 =?utf-8?B?UXZTWGdNYnRXTGZSQUdzSkJFMlljWXdKOWhyenVDdWlNenVuUWo0akJIQ2Zl?=
 =?utf-8?B?Kzd1YXBING1zWExKQ1ZHRnQzdEVwQTl6aGN2elNnZE9zd1FNZXV4TmlpNm9s?=
 =?utf-8?B?TUcxQzViQk4yeHU2N21MOUNjWnZIdVc5YlI3emhvai9MdTI3VHh4UT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b27669a7-7681-4bec-27e6-08df508dcbdf
X-MS-Exchange-CrossTenant-AuthSource: DS5PR12MB052986.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 16:03:25.2966
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5cGZc9FKSKIwS5CC4maQ1FU5hTg33MXZUxhKLoWWokeiuGhcZJ+Tsgte2xm513gX
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6454



On 12/2/26 16:29, Rob Herring wrote:
> On Tue, Dec 01, 2026 at 03:40:02PM +0530, Radhey Shyam Pandey wrote:
>> The Xilinx hwicap IP relies on Xilinx Platform Studio and the ISE Design
>> Suite, both of which were discontinued years ago.
>>
>> Driver support for the controller is removed by the preceding patch. Keep
>> the bindings in sync by removing the corresponding Xilinx hwicap
>> description.
>>
>> Signed-off-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
>> ---
>>   Documentation/devicetree/bindings/xilinx.txt | 18 ------------------
>>   1 file changed, 18 deletions(-)
>>   delete mode 100644 Documentation/devicetree/bindings/xilinx.txt
> 
> The problem here is you have been removing one device at a time from
> this file. So now we have those spread out in different trees and this
> won't apply for any maintainer. It can be fixed up, but then we'll have
> conflicts. The driver can be removed, but send this again when it
> applies to Linus's tree.
tbh that was my suggestion too. The first part was removed from top, second from 
bottom and this stay in the middle.
I can't see any issue to wait with this and send it for 7.6.

Thanks,
Michal
