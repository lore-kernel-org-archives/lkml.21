Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796311835;
	b=Unx6Y7hYFL4CCCfXwhVXgNMoVsPqRuQj9pv0LspXIa462voxZpKIFq2oFWTBO3q+ZQES
	 N9FQZGZjAHc0/DMVWKgHYh8ppsNmzw7tDty17t15QZEjMxKFCjblCQuUsUQ1bSu9QmY4r
	 9xS7NY/ZvFW5yRelGmm1jue/dVJqGGg4XRacqbTlkwMQUnpOBvpeiHd9xPbuMmLEhs7u3
	 uh8PXGdEF9UViXGOaIuTo2QVVk6rathnPfrEbLI2bn4Um4RdxcC75pljAKhjyQBsf8Zkj
	 wzp8IGE6E+ga4j97QMKbLUoP+hQiTQOhSkTSWtqBNcMx1PyEz2M1GMGpV6xCO/sIY3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311835;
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
	bh=3bOPESc8KNc30UVRgD91lwAGU/5cuCcQyN9NPO3IFPM=;
	b=tVBP4PK2YaI6heGWjjUAaS77bMhY6zYvKqxKbyRjQ+hTMdpd6QrwGqUEggZ5N3rs9vND
	 UO7nCQPcLxj/TRDO/XtIpkm6yHgWZxQqb6n7cavi/GuQSVfhKX7TE30KpTbBYTcdCm7sn
	 WSqx9o1H0CcYb0e3CXO9M28pCH3fJ1D3PlakBuEathrgv3U5hZ2GRILQOkaAKBAYoon1b
	 s99bGV10cxUW4zaL/16guFVjPvJoefjzRJ5Ovepkm7MZscplTfKCTYwv1UQ61kSp+Trj9
	 b3nyxIk6EY4n0QX4O4wWqc63MNCWfnip6m8iq5pPRC9kl9iz/MJUrd/SjVQhInhskag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Pj+541sm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.70
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012070.outbound.protection.outlook.com [52.101.43.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E69606A32C;
	Thu,  3 Dec 2026 15:30:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8E69606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Pj+541sm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RMWO2j9zCfTYgdv0QwiL8/Be8aF1owMhKZR2N9UA9cXx2kcze9sUo+dGM4Db67TAhykmtAxaYDW4rZ0T7icsW7wwvWQXbKbm3nTUkumrs4KJMKHZU0czlwdeuFD+GuKyK60BIfOe1rM9bTnyH/Z3NJq4Hd3e/0HJBn4cvMbG1K1KRvs5q7v1b8dUhyrBbX3gyd+r67KCB62RnL/Bf0ZJ8AHW8HSR3ZPQ0oXrvFJoDLbSm6EoJyUIYDqTC/X79hROqZYSqayNt7DK+IHapDIU02ehuOrY/ncYOAEx3407aFpFEKuwSyAhXpcAfPq788zfLI+dbjdUljr1MYLjuLV3tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3bOPESc8KNc30UVRgD91lwAGU/5cuCcQyN9NPO3IFPM=;
 b=YP107lS6KwjELW4WZHWVFi0EqPUf9mHDlT+oFz8W5oajm7BXLofYN7cnxPPzN1Y4E4tmrqupd7KY4OoxBpPB8XmPZCUl8fIdIRCGZXDPSr0izxMYs9jSxHpRR6S1Wp2DNsPcyhQUYfmeFnm/JlagvrjH5DJxLJHLUuzdMr3lWySdVMm5PZI7/G1di4hMIe8lhnRZB9+Jc+2HPsL2ETH4hlW2aKNCBSXq52/8tvd6CnXsh61DiPJfHIKRg2exBNmjoKutcit9lSLP1ftmyHu5H3AP/gqm0yUUbYkL1cPA1YVfqupD8j7dOxrZsIiXcYyUrhO6oCAAWhDi+m/SSJbZHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3bOPESc8KNc30UVRgD91lwAGU/5cuCcQyN9NPO3IFPM=;
 b=Pj+541smEPZp0Hsrpcgli6/RuRjCOmjNt2oEO/E9e6YKDTMwpfzX6woDM22G5dRAqImDIzO71U5CZudnOA0bIzeh9h2WXIQdAoj2x09tlvrsLPIZThNoKEFP/qWwvg9/xZDJKh++ZpZL24jpS4xGBA6TWmKnburxk09KoMnS/hM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SN7PR12MB8147.namprd12.prod.outlook.com (2603:10b6:806:32e::5)
 by MN0PR12MB6272.namprd12.prod.outlook.com (2603:10b6:208:3c0::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 15:30:22 +0000
Received: from SN7PR12MB8147.namprd12.prod.outlook.com
 ([fe80::3923:c1a4:778b:56f2]) by SN7PR12MB8147.namprd12.prod.outlook.com
 ([fe80::3923:c1a4:778b:56f2%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 15:30:22 +0000
Message-ID: <af597d39-ecaa-4918-9795-7de778db1db1@amd.com>
Date: Thu, 3 Dec 2026 21:00:15 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v2] net: xilinx: axienet: Derive RX frame length
 from residue in dmaengine path
To: Simon Horman <horms@kernel.org>, netdev-bot+sashiko@kernel.org
Cc: srinivas.neeli@amd.com, radhey.shyam.pandey@amd.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, michal.simek@amd.com,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, git@amd.com
References: <20261123164251.48234-1-srinivas.neeli@amd.com>
 <179553877690.3135.3125454257939180385@kernel.org>
 <20261203144857.GA154626@horms.kernel.org>
Content-Language: en-US
From: "Neeli, Srinivas" <srneeli@amd.com>
In-Reply-To: <20261203144857.GA154626@horms.kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0098.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1a8::10) To SN7PR12MB8147.namprd12.prod.outlook.com
 (2603:10b6:806:32e::5)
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
X-MS-TrafficTypeDiagnostic: SN7PR12MB8147:EE_|MN0PR12MB6272:EE_
X-MS-Office365-Filtering-Correlation-Id: 7ade88c7-015b-4c9b-3452-08df51525851
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|1800799024|376014|23010399003|366016|10067099003|56012099006|261022105027099003|261022075727099003|261021123027099003|261026121527099003|261026140227099003|261028144727099003|22082099003|18002099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	6ZUejJRvn1Lzl7TYoIiH6JX43v9RvkYML4GcRdaMINzAH/szJvwOpmX9Fxa/9LTHwLUo1GSrti8RWUBzAAVzV48ei7j5yZTgyip91mBKqDQpfdygSpbmeOkHOpcC5804MBjTyFa2DBLmI6Cs3M2IZRnwWUNOT37oXiNzDpgYRSam1kGNY7IVXcqM/bqGKVdTMzxvpWHbmyACK9pUXgeoEkskVd2ujf3r5mD9zkU7oRR/u3dCHqgkZ5fkcgf1BljDnVfWOn/gXbGvyGZoKEYhGP1k85RwBQZ50A8H++/gFTwXbG8YCaup6lHYUIqE+TxSscCgba5PTJhUYCDgljBoW8pyuQwHeGXAz9etJU2MTZHRil2yJySP+WUVF5piRht7CzQTjFsaZ7xYdVs4w8agbxApCWNREGlNHYdCxKYBkvP18p0u6w/GZ3DdRWROoJlpMEd7Jl+ofAhQk01+ZsdkGYqewq9USQh0TiEuK1mz3ueKB4TYlRCIiC7nJAO8ohm85ewG/sqOZBDs0ODrLCB1/jpXuNsfYJ2MPM4Wl9LtHFrSsA/uPh1lU18MG7f/isso8N8xlnQLXTdJKT/YLU0mUQfQJKGcMCIei50GtdVoQ/9sC6G2h4GJh8vJNY8YP+tjCO7bf8o+FKfzVeBRkm6FHv8GT7HJu0yrOmWi+dV0eUU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN7PR12MB8147.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(376014)(23010399003)(366016)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261021123027099003)(261026121527099003)(261026140227099003)(261028144727099003)(22082099003)(18002099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YlBaSVVrV3didmV1dVNMK2l0Nlc2K1E2SmNkZ1RnV2hNczdUZ3k3UG5xYndW?=
 =?utf-8?B?eWNhVEp2bHFXV2FaMyt2RTV5ZHZKTjhIZ2R2Q25lY29LeFFSZmhreDY1NHdU?=
 =?utf-8?B?eE1EektMVW4walg1VlJuN3dpTUdqTHptSzdOWEJqdHRNUXkwZ0N1SGl1aEMz?=
 =?utf-8?B?ZDM1NFNtTkVGQkJDMTdVc3NUdHlHakRKckM4elhzRWlITGNSRXFDbUZGQUd5?=
 =?utf-8?B?S21FRzRDa1FHRndLNmxLTEtwM0VJNUc0OFU1UnJoVVY1NUNLRTlDdW9Dckhw?=
 =?utf-8?B?OUFaKzd4UHVZV3BWREF4MnlGY0x4Z1RkeFhMUlZST3Z6MjdIQ1pjZU52eENG?=
 =?utf-8?B?WkkyU0Y4UGdiQmxNMUs5N2JwNVE2dkpJN29GYytLeDBZbFJqUmUrN3I0ano3?=
 =?utf-8?B?WjF1bWg4RmxBTE9oZWMyeS9KYWZDNUg5RmJOWlViZTRJeW1sMnpEMDZZWnJU?=
 =?utf-8?B?anJmSUtzNko0bFJGLys0UGxYQkd4c2tzNW5DWjBWNXIrMjdKc3d3aS9yQ2M1?=
 =?utf-8?B?NkpuUjVPd3FseU03MkQ5elJIYzJOa0p5cHBydkh6RjBSdTZPdEF2d1pQWlF4?=
 =?utf-8?B?TTFxajZkS0txUWFnOElLSmJsZ0h3aVJWbWFPaExmeDJZb2sxV0tGTHhObTJJ?=
 =?utf-8?B?c0g0RGsrak9vYXJTZ0NJQ20zWjkrMjkxbXlUOG1KZWdUaU9rNjVLVFQ1TFJN?=
 =?utf-8?B?TTRWdWRybTladTEyTFppSWt3OEU3QkxhenFia2pUejNUUFRlT3RVTlczVWc3?=
 =?utf-8?B?WThyTkhaelpiK2lWL0YxRWZTaEFnM3E4RkQvVWpTODNOZGlaZ004WGltYUZH?=
 =?utf-8?B?SjZkMVFLSmliaGk2U2pVZjc0T1RhY3ZEb2NIZWhWR2dvM0h5SWxXL1VKVFNt?=
 =?utf-8?B?ekk1RkZlWHBuQ3U3Zk9RdG5Yd29oM2lnTE1UTXFXcDhrQStjajMrUDNKbEox?=
 =?utf-8?B?L2FzQ2JOMktXMzV5MldPUDFQcFJFNldOZVN5RjdQU2k5Q2tHeGZHUlhraUhU?=
 =?utf-8?B?ZDE4NHBYYU56SGxLRkF4V0ZMZXpkL0tTcWdpb0wxUDBHdEwyWkNkWTFuZHZJ?=
 =?utf-8?B?WkRNRlFuUHl3T1J6c3FWaFdTdGIvQ0syNWlqblFEQ1ZtVk5vaVlydmZhWDlI?=
 =?utf-8?B?ekdPdExRZVBCSVFYSzJJT1FIUlJueERydnBydllOZjd1emI4SUpsWk5SOXJi?=
 =?utf-8?B?RGlROXVLOUloa2k0Q1JqaHhHVE5EdElwQjJOZVFLRmt5dmJVSC9naFYwZ0Q0?=
 =?utf-8?B?MUhpU0RoNnE2SXZrM0huNThRcTFxaVFpSGZLN0E2dThKcisrZEpPVGtDSEdU?=
 =?utf-8?B?aHBwV1ZMdnNlYnZuNFo1MTBpSGhWMnB5ZVJNWmwxNU1qa0NFUVpBSXNqb2JE?=
 =?utf-8?B?cksvNHA3djlkMlNXTFRTZ04wQ0hEQkYrMDNWR1JNWXRvYk1QWjVYMlBGaDd3?=
 =?utf-8?B?cjNLVDZ2c0dWbXlScVhvUGUyUXJETzI1UkZpS01YTXZKbkV0MjFUbUVBd0hL?=
 =?utf-8?B?TFpWNHJPWGsxTDRuWFBNNkd1R0JjTHNaWlF1d21MSVVLTzNjOTczdFdVYmlR?=
 =?utf-8?B?c21LaDFOcEN1TjM0YXFuRlp6Z0tjT296VW1BVk9FL1R4NTBSRzNEc01pbTFT?=
 =?utf-8?B?WUNYcjltNGJ0WHhBM2JtdTcyRkN5dVB6V3ZwT3dVN1JEWmg1TGFFbnZCSlFK?=
 =?utf-8?B?ODFiNndwK2wxZjFWQVNPR2FuOFRkTGZVRzF0alczUHBWUWt1c0J4b3QrRlV0?=
 =?utf-8?B?c2tHblVYV1VLeWxQSW0rTmpCaUdVQm80ZGo1Snlza3V1MTA4K1VBSkZTK0M5?=
 =?utf-8?B?SW5sNjBVeloxUXdET01mL1FURm85QnRNb211UmF6bnNvMnRyQ2hGTUU1QVhW?=
 =?utf-8?B?TGJpZFNGUkU4V0VrY1BnMlhFRE8xbGlnSDRZN0JmVWtmS3RZb0gwcEhHcEVq?=
 =?utf-8?B?SXRhQjZ6d3hhSWtxN2VJRmtCbnZQcVB5V0taMlZZRjNGdnlTdDhENlFyV1pj?=
 =?utf-8?B?VTVpUkdyUyt1cGhKcDh2STJvSFZVNjUwTTEyNmp3RktiM09HVVNKSGloOGRZ?=
 =?utf-8?B?VVdjQWdoRUJOZmtyWnprVllFRkpCcmh1UFNJUDh2UmdrdlAwR0ExbGJIU3ky?=
 =?utf-8?B?UHMvRzIyamdkeUpoWStJSmozL0ZObGhtWjhveGFrdCtNK3laNG1haTJtVHB0?=
 =?utf-8?B?SHFuS1FtZXZUMFMwZ3VHK1pvWjY2QVFuOGNaU3lHNUZWTkNUMFJPSnY0dXh3?=
 =?utf-8?B?cXhXM01CMk1nR0VBc3hCSlVDRjFCaTV5N2d4c0hSTHNkRHZnRTBEZngzRnBu?=
 =?utf-8?B?WEg4K2dwemxzQmVMK1lON2txemErSHl0VCtxVzQ2VkNkYmIvekhzUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ade88c7-015b-4c9b-3452-08df51525851
X-MS-Exchange-CrossTenant-AuthSource: SN7PR12MB8147.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 15:30:22.2403
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: V4vgLTW1NJ3xW50BJDXW9WlI4z/wcU1Mq0PJvfDxasHeS5Cep7Lp+h9h3W5sJEEM
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6272

Hi Simon,

On 12/3/2026 8:18 PM, Simon Horman wrote:
> On Tue, Nov 24, 2026 at 04:46:16PM +0000, netdev-bot+sashiko@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 3 potential
>> issue(s) to consider.
>>
>> Critical: 0 · High: 0 · Medium: 2 · Low: 1
>>
>> If you believe none of the issues are legitimate, please reply to each
>> issue of Medium severity or higher and explain why the AI is wrong.
>> If any of them are legitimate and you plan to respin, please let patchwork
>> know by including "pw-bot: cr" as a separate line at the end of your reply
>> (one such reply per series is enough).
>>
>> - [Medium] The commit message says the residue-based length is "correct
>>    across all designs, including multi-descriptor frames".
>> - [Medium] The commit message says that summing the residue over the
>>    chain gives the correct length for multi-descriptor frames.
>> - [Low] This patch fixes a real, user-visible RX failure in the dmaengine
>>    path of axienet_dma_rx_cb()…
> These do look like legitimate concerns.
> Please take a look.

Sure, I’ll take a look and follow up. Sorry for the delayed response.

Thanks,

Neeli Srinvias


>

