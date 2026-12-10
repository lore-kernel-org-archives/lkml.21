Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796888020;
	b=wXpV8wRmwKWX6o45wv3Zn6V/oVKOjq1/ztclLZJFc4pXYthdH0ADXYMtqrDflW/083z1
	 ejlKahnmksZvlb2auR8Jf9ugzobDPgVUQWIsMEQ/BbaMl7kcr0tQqu9mivj91wwyYnce3
	 Jz5ioB8/EWgAcWxuwuxjQUUd9DOPvLo+apAFDOUilCL/sJeV0zhTux/dL07T7NrjlM83i
	 J8vQbCKWw+6bl6madOtZpDxmbSPqW7j4wmJRTsxxv3p0Cp8eEb9o7LmWBSVEXRGRH3Iaq
	 fHWoXUyeS7Ppa6wVXeQ4WjFTlQfyl+izX/l+xl+IEHdZYYXtBoRNyOo4b0kZpGD02rw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888020;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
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
	bh=NeTCG/5Uiz9IKy3v+cU2FHTdK25GoEnd4QW4/4/zf2s=;
	b=mAWquPtButVuIFh5KSTIgWMLR1M6ci1vXI4+UzIUXmffZZWALdZ+46xAwvkCFhN7qiFQ
	 Kuvwai94HiOzMoOFPdPvc94yIcd8ilE0Mo/A/rwrvF3cVGzwYlKZV5TRfNYnLqUJQO0TT
	 WHNgABdeUBOuCrmWO8nQ+Rm/kjUgV5JX4NzkbxUDFbLx4bfzUSSEOQlFnaCDuO/UHywhv
	 BEPfbKIdlvQItJdx7qYU/bC4u4c0DRIAsonMP7kCzZr9jHnToC4+597byjTslhXrqqHwT
	 Pd/Y7vucB26Bhn2CeREEH8FTKOpUVJ1b5RWHR7fJ4bwC2vrxAc7RZwdjuOXUXkQ5xOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lavbxvqo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.64
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011064.outbound.protection.outlook.com [52.101.57.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A249606A323;
	Thu, 10 Dec 2026 07:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A249606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lavbxvqo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tMRWN4VxsSdlBZhBGpM5H+8L7qJYsWZVK+AnWXWXzFr4Y1rDBzu+UEItoHL++0LHPlq7hvJi+ATZPIV/buoJ3oZNwwlJKWlGZKFo20ruFv3q5xlUHPsf5PZBLRWfrg/B1xHYaMcxRS5WhDruduivSWoy96TZqxjBbFZWZBgksczfeyaNEdRLaPftgfLqjrpp5IsVdRLHFOwh1tsheYok2wZqPcgiizUDbpf+tWB7U102lnIAu85pWGhQiF9waxn1PbdCLHozZHxLY6qJ8ta4vEBWZwrNn1o/vAW/e40t8XVhdkhyuzz+85k2ISvhy+XdgB6tsw04htSZpH1r5o3bSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NeTCG/5Uiz9IKy3v+cU2FHTdK25GoEnd4QW4/4/zf2s=;
 b=Zw2oOIV5akR31F0VYH5ytVq9y1YVIWqDp9D0nzZrI+iwLZacIl5Mlb3e4yHVlHGJxLQ9ZPwDNRcmRCsc3r6WoLQZmsu9/Yux0sJKHNgr+SAL/UOsoWtqQrXRF1kziMJdKhvkfRsnaIuLDp/Bsl7wkYi6bXYeKmF1F7YcLDcJdU9M9WKn14TO63Fu4ihbHTKTdyqgO+X8Zmt1mBIRtwK7aV1Xg57HhqjkBlggWz63rTrWiYxRBLrg+2cyNSCP3wXxLUQ8KOZuutfLxxTHkvh6B9mYruLx6FuG2Mu2D3gjZtEPrIAnE+EcekBkWCtv8DbI4AbmCzf17ltGYpc3/W09og==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NeTCG/5Uiz9IKy3v+cU2FHTdK25GoEnd4QW4/4/zf2s=;
 b=lavbxvqo2BVlPoQkXPd9KuLkA/iRqN1Pa7y/tVrS70pgfWXe8eKV0BRznhNj6AnIjUTrM225twJSCq5MrO1//Eyx1wfHKNk3lDnyNxEbBUhe3KvfaeByW0syoF2UsVqF6/SqPkqw/u5s3QtYjgvrX0fdUxABQU4u2FsfAjPokuc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY1PR12MB9697.namprd12.prod.outlook.com (2603:10b6:930:107::6)
 by CY8PR12MB7610.namprd12.prod.outlook.com (2603:10b6:930:9a::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 07:33:29 +0000
Received: from CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d]) by CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 07:33:28 +0000
Message-ID: <7e646e4f-3100-49fb-ad0c-bd7cb5aef6cd@amd.com>
Date: Thu, 10 Dec 2026 13:03:21 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/7] EDAC/versalnet: Make get_ddr_config() return
 errors
From: "Pandey, Radhey Shyam" <radheys@amd.com>
To: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
 linux-kernel@vger.kernel.org, linux-edac@vger.kernel.org
Cc: git@amd.com, shubhrajyoti.datta@gmail.com,
 Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
 Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>,
 haydenrinn@microsoft.com
References: <20261208124624.460000-1-shubhrajyoti.datta@amd.com>
 <20261208124624.460000-4-shubhrajyoti.datta@amd.com>
 <8332d837-fa11-4a8a-8487-8ab2fc1d291d@amd.com>
Content-Language: en-US
In-Reply-To: <8332d837-fa11-4a8a-8487-8ab2fc1d291d@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0154.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1ac::15) To CY1PR12MB9697.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY1PR12MB9697:EE_|CY8PR12MB7610:EE_
X-MS-Office365-Filtering-Correlation-Id: 9fa5b2a1-e68f-4cb0-53d1-08df568fe1fd
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|22082099003|18002099003|261022075727099003|10067099003|56012099006|261022115727099003|261026121527099003|261021123027099003|261021130227099003|261026135527099003|261026140227099003|261021135927099003|261021133027099003|261022105027099003|261022113327099003|261026130827099003|261021121427099003|261102123227099003|261028144727099003|261009223027099003|11063799006|4143699003|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info:
	pkuYex4t01K9ioVZqnDAfhRULjOU0uHI7wVIAPJnOpyjY0SaW+q80/iQdituLBQr2r8CGhOYIxai7n3tIQGtlzQD+LsdfyTuCMVR2lJA7QDVDQ9uZWpuUaORqpy65DngEa5+Ps8tT1lBF0AVYHpd9VYJyUostRp6lM/gedzxZ/KVk/CpzqQmJxKAKeXkaBSK8zflQbAO8Ru1UK73eKtAC8jKmKwawewuLELvTEh1t2if5QrCO9oljCrKbcgMdHbPn8Vl5kFJHmvC3pBKNx6vVlZmjt70AzDe+LMqRlO2l7kwI0b2GfRjniiCvLHZwlUmXHnn336U6Bg0phgZqUHNDGYp4asNXbKuDNgF4EZ6KFftQXknTQpoWn8ehcsTKhSoU/MDi1UjMzMrcjCqiNYKdzrhOp/6Bfwx9eHl3Z4rQhwKBCPkgt2NE1vIMSgHkx0ycssMdgUvUcXCPSqGjdk3EQXZI4lpYT9KXx2Bgs/6XH3Co4TPyFA9USTFbpbMnmELGHUnYjcGNqmRQvMgb7Ydih7RzLg4StV41xwFyxYshLLcgFqqFHf5O96T8AeKVbqxBOjEd5UBfC0yX4xEXlKaZ4yPXVbNxjNmqkr7PpKuxuY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY1PR12MB9697.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(22082099003)(18002099003)(261022075727099003)(10067099003)(56012099006)(261022115727099003)(261026121527099003)(261021123027099003)(261021130227099003)(261026135527099003)(261026140227099003)(261021135927099003)(261021133027099003)(261022105027099003)(261022113327099003)(261026130827099003)(261021121427099003)(261102123227099003)(261028144727099003)(261009223027099003)(11063799006)(4143699003)(5023799004)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?a0ZDd1BnRVhuVlJ0Z1EzWkFDUnB2OHBweXB4cVhPeDBiQThLWnhmRUFKbk1p?=
 =?utf-8?B?YkxpWENqR2RoNk1CdEVZZXdaZ2ozWVRhMURoVjJFSjhrV29PUjhCb2NkelJZ?=
 =?utf-8?B?UnNnWCtqWDZET0VwNE5WZHE5M0RPbVd2elFVVnY3Ni95UjNwWFppWnB3bXI0?=
 =?utf-8?B?QW5FN2RubUdrRDB4NWZBR0ZsL0xlb3RhNGZNeWZ6TjRFS2NTWVlIQytiY1Bq?=
 =?utf-8?B?QXE3Yi84aTh4MzdXNFYrV09wRDNnNksramtraTMzMmt0Vk1HQTV0azZXU3dF?=
 =?utf-8?B?VWNRajMzSWdzdUgvbC9ad0cwYXgxbG4xajc5K3lRQUFtQ3NQa2VCNDFBTTFG?=
 =?utf-8?B?MzVzMjJxLzR1WFFJdjdESE4vak5qZDdMdkNRbEFYVWtxcldmdlI3VkZtMlVv?=
 =?utf-8?B?ckNOTXNTYTZ4T05NYlhDUFErdXE3NjE1Vit5K3o5MWp2RlovQzRONC9DZC90?=
 =?utf-8?B?L3JwQWliZ05iMFdobVBmSjR2NG9qS3JnTnRUdEpCaDF1d0VpSEYwYUVKdWIy?=
 =?utf-8?B?WTNDT0cxWDB5YSt0QStGMFI0UDYrdXhZbStQTGZncWMvZmFVeXhSTzZReGV4?=
 =?utf-8?B?OE9uM3FxOGQwcHZZY3FSWnlrVEhIQi80Q2Y0empXY00wNTBXL2V5Vk1aQjdz?=
 =?utf-8?B?SUE4ZjJTb3kvOTdBMm1VOGtCcHQrcDhyVlg4NzRDNUgrWUcyT0MxcmtWZlo3?=
 =?utf-8?B?NTJ5aktUQ0g2NWhQK1BhbzBCSDF0V3hWRTJaQVcxNFJIWkZMOTZuRE1hVjJN?=
 =?utf-8?B?Uyt2Y2phWDF3Q3VsK0xLVk4xdlp0VEs1QTkwSSswK0xUeGlFWmRrOUJHcjNG?=
 =?utf-8?B?OGxhekVCeXlNVDI5UllYZUhUa1M5WjVReTV0TTlzUVhBNlJvRFYwU2lyZUlT?=
 =?utf-8?B?V0cyM3Bvb3RQdGlXV0N0eThFQlVlTHBkUFNFclVkQXVuOENBeUVtL2IzSFJ1?=
 =?utf-8?B?RzJHaU0xS3hrWGhmU0ZkZzFpditlRXFqZDNHb25QNzlvMUUzY2Yza1NQeW1p?=
 =?utf-8?B?a2I2RzFpVG9rd0swdHl3MGYzb3R4L3RpU09WQjI2YmtKdDFlMmN1WjU2MHE3?=
 =?utf-8?B?RWY3Y011K1lXVmVrMVluM0FDYzRxSG9ud1lFSzZ0RFdvUWxCTVBqTXZMclNv?=
 =?utf-8?B?TzNqQlkxVVRSVlM0ZU1LQW56UWp3cm1LQVFWSVdTNlQyZTJuNWJINnBsdmFq?=
 =?utf-8?B?R3pCUFJnNHE1Y2hhVE0vUDQvNUg3WWtNWERnaWZUUTVrbFhzSHMzcG1ITGtw?=
 =?utf-8?B?NWprdnpvZ0duQTk4TVp4K3hHcjNBVkhLNHVVV0p3L0h4Z3ROM2VaelVQWEdJ?=
 =?utf-8?B?UVFOT1hDNE1hVFZhU253Y2lGVUtkbUVzTkdEdkxhbXZoNmxkdE5yV0d6SXE3?=
 =?utf-8?B?VDIwWVFlcCtoN041cHp5dHc1am92cjNqWm1YMWY3TmtpZktpMnFDRG93UUZD?=
 =?utf-8?B?N0cyWjh0Qkh3UVI2WUNoTkZCcEUzQnJqVThuYyswTERQM1ZkMHU0Zk04d1Bo?=
 =?utf-8?B?TkcyakVwbWRqZ1J5K0NuWTROMUN0T1lPelJ6b2RSWnlreXZueFF4bjdRT1M0?=
 =?utf-8?B?UHdlT2orYUQreDJYdGtsbnlnZDd2Zkk1UVIxQXVTK0ZlUXRDT1hIMi9Jc3lS?=
 =?utf-8?B?S1Jid25INkU0Qi93L29kbUlaMlBaazJib1VoTEJhSUtoNkdPek02blZiMldO?=
 =?utf-8?B?NFBrVVNQVDQxNGlZUDI2dWhiQlY4eGM0MU5ZNk1Rc28vaW0yd0p6aFNLcCtp?=
 =?utf-8?B?bXpwVWxzYnJkajZKZlUxNW1qT1lvTnF5MzVDaDhEcGc0SlBiWDR2Q1RYMHFu?=
 =?utf-8?B?YUNwY1BSVThsc3lINzJhT25CT2ZTaWJRU0hhQkhMY282SWQwcHkxSkFUMWVh?=
 =?utf-8?B?eXljOTZlRDEza3JtSURHbk1OSEJuSWtiQnJiTjRkQkpYQStGbmhrV0NRMjVi?=
 =?utf-8?B?US8yS2NyR1BETlBQdnBVTWttdUFLKy91alY0dFRjNThXSjREMjNXSUNqMzha?=
 =?utf-8?B?dkpiWWVtTWVSbi9Ga3pXcTUrUndiUGNIVDQzZjFqeEh3aGZQQldLbnJ5MG1N?=
 =?utf-8?B?QmZ3dkhCL0lPODhhbnF1ekgvSmNZS2dvVXJpNlpKVitmZTM2UU1lQlZ5L2Vk?=
 =?utf-8?B?dWlkYTVCMnRXN1RpVEhqY1dBcEJRUGtYYWNCTGIwQ21FL09IWEU1NmVROWxl?=
 =?utf-8?B?V0xQZHordWV4eFJTWUVLaVF2Q3Ezdkw4YitXbUh0dm9ZVWZCVEpDV0FVbHRz?=
 =?utf-8?B?YXEzVVBaejRLam91ekJYcE1nWkJMaFVPZEZPWnVIMGE5TW5GcWMybkNWNllW?=
 =?utf-8?B?K1BrVlZGMFEvSko3SnREbUFHOXpwWEFmckVzQ2xwSm1hb1pOQ3lGUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9fa5b2a1-e68f-4cb0-53d1-08df568fe1fd
X-MS-Exchange-CrossTenant-AuthSource: CY1PR12MB9697.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 07:33:28.6229
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IfkKpOiewIK4CucvUJBDiZUDJc6PdgI3eVK08q5RFEOK7E8VM/TY1IY5ydIiOJZN
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7610

On 12/9/2026 7:58 PM, Pandey, Radhey Shyam wrote:
> On 12/8/2026 6:15 PM, Shubhrajyoti Datta wrote:
>> get_ddr_config() invokes cdx_mcdi_rpc() but ignores its return value,
>> and proceeds even if the cdx_mcdi_rpc() returned errors. Also it
>> copies the data out of the response buffer without checking that
>> the firmware actually returned that much data.
>>
>> Make get_ddr_config() return an int: propagate cdx_mcdi_rpc()'s
> 
> 
> int: ? Nit - avoid too much implementation specific description
> and describe it in plain english.
> 
>> return code on failure, and return -EIO if the response is shorter
>> than expected. Update mc_probe() to check the return value and bail
>> out through the existing error path on failure.

Should be setup_mcdi() instead of mc_probe(). Raised by
sashiko. 
https://sashiko.dev/#/patchset/20261208124624.460000-1-shubhrajyoti.datta%40amd.com


>>
>> Now if the mcdi rpc fails the failure is propagated to the probe.
>>
>> Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR 
>> controller")
>> Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
>> ---
>>
>> Changes in v4:
>> Reordered from 5/7 to 3/7
>>
>> Changes in v3:
>> use sizeof outbuf
>>
>> Changes in v2:
>> New patch added to bailout if the cdx_mcdi_rpc fails.
>>
>>   drivers/edac/versalnet_edac.c | 24 ++++++++++++++++++------
>>   1 file changed, 18 insertions(+), 6 deletions(-)
>>
>> diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/ 
>> versalnet_edac.c
>> index 6ead249025b3..1b95b3448f48 100644
>> --- a/drivers/edac/versalnet_edac.c
>> +++ b/drivers/edac/versalnet_edac.c
>> @@ -541,7 +541,7 @@ static const struct cdx_mcdi_ops mcdi_ops = {
>>       .mcdi_request = mcdi_request,
>>   };
>> -static void get_ddr_config(u32 index, u32 *buffer, struct cdx_mcdi 
>> *amd_mcdi)
>> +static int get_ddr_config(u32 index, u32 *buffer, struct cdx_mcdi 
>> *amd_mcdi)
>>   {
>>       size_t outlen;
>>       int ret;
>> @@ -553,9 +553,15 @@ static void get_ddr_config(u32 index, u32 
>> *buffer, struct cdx_mcdi *amd_mcdi)
>>       ret = cdx_mcdi_rpc(amd_mcdi, MC_CMD_EDAC_GET_DDR_CONFIG, inbuf, 
>> sizeof(inbuf),
>>                  outbuf, sizeof(outbuf), &outlen);
>> -    if (!ret)
>> -        memcpy(buffer, MCDI_PTR(outbuf, GET_DDR_CONFIG),
>> -               (ADEC_NUM * 4));
>> +    if (ret)
>> +        return ret;
>> +
>> +    if (outlen < sizeof(outbuf))
>> +        return -EIO;
>> +
>> +    memcpy(buffer, MCDI_PTR(outbuf, GET_DDR_CONFIG), (ADEC_NUM * 4));
>> +
>> +    return 0;
>>   }
>>   static int setup_mcdi(struct mc_priv *mc_priv)
>> @@ -577,8 +583,14 @@ static int setup_mcdi(struct mc_priv *mc_priv)
>>       amd_mcdi->ept = mc_priv->ept;
>>       mc_priv->mcdi = amd_mcdi;
>> -    for (i = 0; i < NUM_CONTROLLERS; i++)
>> -        get_ddr_config(i, &mc_priv->adec[ADEC_NUM * i], amd_mcdi);
>> +    for (i = 0; i < NUM_CONTROLLERS; i++) {
>> +        ret = get_ddr_config(i, &mc_priv->adec[ADEC_NUM * i], 
>> mc_priv->mcdi);
>> +        if (ret) {
>> +            kfree(amd_mcdi);
>> +            mc_priv->mcdi = NULL;
>> +            return ret;
>> +        }
>> +    }
> 
> 1. resource leak on the new error path. setup_mcdi() does 
> kfree(amd_mcdi) without cdx_mcdi_finish() when get_ddr_config() fails.
> 
> 2. Series ordering- The num_ctrl count assumes an absent controller 
> reads back as DEV_UNKNOWN. If the MCDI RPC fails, get_ddr_config() 
> leaves adec zeroed, and zero decodes as XDDR5_BUS_WIDTH_64, so every 
> controller is counted as present with zeroed geometry. Propagating the 
> error first makes num_ctrl trustworthy.
> 
>>       return 0;
>>   }
> 

