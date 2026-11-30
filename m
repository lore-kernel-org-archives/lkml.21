Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796021360;
	b=r7SpqTTOipbiN8qIbCSwY70iS1hJfy5pXyajfDzQm3Ms8EbNNGhiic4iKI/UduD4U+ce
	 paPHoPn1HH0exty91jXI2cYm6iickzNLtNUSMhzPOHu/4XWU0y3Ld8Bq4HJ5XL6a+JgMG
	 LiQubDfeIhRr3weVFJdKwlbISfZ6lt0iizhQxc1powJ+DP08vsXJiiIKEUnvqaXfS3S6/
	 LDQ5TS06x4y7EJrNyDHOpSAKBoxaSvekjUXNremng1JaZehdiN8xqUWv5e5ZHbSOM3WxR
	 CPWY44VvohxCZLgmNQlp8M8hzvWt0UhEr0XSD3ST0MkZyMWmC1BcXJEDJw+lEHKoVeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796021360;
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
	bh=eojWEqdwk6EzFfQr3lxQ4ahxOlns2D0JEKeWEbTZ5Hk=;
	b=V6yzNhkN/9+Z46zd9Qo7sTNEc2zAAPKduqq63S2D3EawLWK/A/E0+GZttvA+zddg09Zz
	 ziIy870MxX8R2sqoKTkp65NGYVubuLqMe55ZMDzG7MrG7b6cNgxCLJxyLfRd71WHbzU0u
	 f/hD6KXDtC7XiduC+xLTpY2vdq8l1Exj29gST8o/HDeHFPhdDSt8bFwM+gLfbZDr9GAqT
	 flfdPpJOpumjK2qmZzSXVt3sahMywjP1kuEFxdXrmi+rV5Pm1NQt1EuhYhLAUN/J4s1+c
	 qUUh0oR6jfZRS/sveaRrj5uxnAzQdzx42kEGsa/S5FgoMSRWm0dE+RNeumdc+QTxlEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gYDpKdtA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.7
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012007.outbound.protection.outlook.com [40.93.195.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 242AD606A31C;
	Mon, 30 Nov 2026 06:49:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 242AD606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gYDpKdtA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XeUmzPIbMpURXcBziMqBbSpFMuNe/+xIzw6P0S9DmO3cS8tvwA0n0mZ+InoOhf6KVC5/NT5PTIVAiEXZQ03pJPbW3AUHvPjMXRxlPzVnbhuIiu0OkUbrIqrb4NovZhcvPlsHxD326t00jEqDazJnbFciEWE3DWWvzNWMt0StOxxWjI5KFrY5mrL2DipI3sNEFpglUS5DtXX+Qv0xr1FHOytTFtKsWaNI14hvCxTWfPFtyC3yXPQb2VqLEGohR/tgG6nnA33E5i+G312pFr8Jv1rWpRELOhl3TWEAsL1oDPi8VnMwGVluZXt9Hu3MJTHU3CynRqiPCM7hpgje4mI4ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eojWEqdwk6EzFfQr3lxQ4ahxOlns2D0JEKeWEbTZ5Hk=;
 b=oYz4lNxcikR7OmFPTHDhsaRmJtQ9hguhA+EFpX6AsA75r8ptI4GCRI0Nc5+IIU7JTQC8oWsBe+yyqMRUY+4MfSi/ylEO81W66ynAvAumuOEdg+GV8RrukEGVkwetZzYtXFI79nNfFjaHqjtcIeDNz5FU5q61naP78qgf6FLih4I/moGYPB81nHhziY3VxpM9JSFMfz2FqXsYQc51KyfE7R3hLS6YDUd2HXLE+IqvvEAtNCZdyfNP+C0mT4swyHqMXbEsRzr73bYVVt0yIuYp3Gq+XlNhwdnIuWxkMtE+ka/6qsFBuFgltd8b0F8Cq8Zkxgoy84p5gZzKQItiez+xZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eojWEqdwk6EzFfQr3lxQ4ahxOlns2D0JEKeWEbTZ5Hk=;
 b=gYDpKdtAlU8JzuNolKlKlPIKlVsczEc/zpJoojnhC6A9waNd1YeV9QulOaPWEAgmxcFjZHvBAOXe8+p2h/lADYLG1nk+GhfHs7spfr/PBj/ezl13zj3piyLqh5wLGJB4Gu/+OUDEruaaQDmKxLbZWCHM5UNhjmPFAvhxwEdA4wI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY1PR12MB9697.namprd12.prod.outlook.com (2603:10b6:930:107::6)
 by MN6PR12MB8544.namprd12.prod.outlook.com (2603:10b6:208:47f::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 06:49:14 +0000
Received: from CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d]) by CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 06:49:14 +0000
Message-ID: <8c9a1b47-1b90-4f46-8372-f04d697fe76a@amd.com>
Date: Mon, 30 Nov 2026 12:19:07 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/7] EDAC/versalnet: Fix error handling, teardown, and
 robustness
To: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
 linux-kernel@vger.kernel.org, linux-edac@vger.kernel.org
Cc: git@amd.com, shubhrajyoti.datta@gmail.com,
 Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
 Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>,
 Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
References: <20261127163853.3563991-1-shubhrajyoti.datta@amd.com>
Content-Language: en-US
From: "Pandey, Radhey Shyam" <radheys@amd.com>
In-Reply-To: <20261127163853.3563991-1-shubhrajyoti.datta@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN4PR01CA0088.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:2ae::10) To CY1PR12MB9697.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY1PR12MB9697:EE_|MN6PR12MB8544:EE_
X-MS-Office365-Filtering-Correlation-Id: f920d234-7712-4004-5fd5-08df4eae0c0a
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|11063799006|6133799003|261009223027099003|18002099003|22082099003|13003099007|3023799007|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	idfDt5gzMGu9I73Pxj5r5Adf8obUQmMLEjmhehu9ar88V1JigUri8ryvwgg6HG4YnKsmpBBYpn1o720EZTQ4eSRv5Br2btpkhmDJQDoMcrMAcLqYTRJuwB96Md66lEO2i9muYfA1XKK+/fdzLN4GRLa4XC/tg2g9db6avSX1F1IfETiNKSDy6scR1mm7ltL+nFB1gUpSuCjznT+tJLiuW/7ukYCIZtnjfX5ZVMz1cJHGtZnbJCxSOR2B5pGeUNfENuAOjFaRx8aTLg5DLwUO+2hfDIraeDPx2IZrpllvHZX+yUvGRVDpGLDlRVhaBSMGN4BpIj1a9oyXml+puUHlSqUA4LRvjuBfv7BQ8gRs5AyDHYOdOpepbf5tN6BvYzM8XcdNSj40MwJzE0FE3zwdjGfWPFvjYlVceIsagDE8s9u/8/03DF4ICiIiFMFs0M9DxzYEDn2Owtzqiel3XBBaWngdjGQonMXkaOm3Yvl6+iVez+p/8JngQAZTNDwUFB2Yy2erie0JreXVuBPNYr9Rct2ihe5mlsKQiiL8KKu0Y+AuZFUPyq9IX1sJbEKWybSUZdeHuyL1oeI0/Anu17z+xo4BUJTMBlLGWVV9NECbvchR06qzenlM9jSlvYL/kkUp
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY1PR12MB9697.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(13003099007)(3023799007)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NlBhYitMVEE4djVpN3NUNVBJNnNRVUY1aFZvTm13aEhpdVpMU2lkcDBlWWhu?=
 =?utf-8?B?bWVPbDR5eXJRc0x4VHB5ZHJ0OERmMTVuQmw3ZnAybmxESXFYMnpWajhTOU9z?=
 =?utf-8?B?NUdOT25mM0lZZGt0cWxQRjRBaElIbHFGQVVUTkRyaHpteEdkYWU3QUU2dzhm?=
 =?utf-8?B?RElXcnExRzRFbGJ1azM4eG1Id1FsRWx2S0EraTk4RUZ2T01acHl2dXk4Y0tw?=
 =?utf-8?B?WVJjOXlITmw5TTdJb1UrOHhGTXN3dUZnSjRrYVlPUFBiaEFiTmxVbmFuMmVR?=
 =?utf-8?B?OHdraUttTGJnMG96NEMxc2FvQmlSeHlyUDNnUERmM3kwaTFUY2QrbjRGYWk2?=
 =?utf-8?B?OFBuRUgwUFMyam1PY2lMMGhJMnpXU24wRUlFSFluUW5YRCt0YURqQ21saUo4?=
 =?utf-8?B?eHhNQkRnRDNkbmJ3dXlnbVRYTXpzcGJiYWUwVXJsQ09xdVN3eWZMS0RFLzh3?=
 =?utf-8?B?MkE3SkhjV1ZvMHFCV2NNUnRnVkJGeGIxMXJSaHZkclYyNkt0VU82ZVpEZ3RF?=
 =?utf-8?B?RU5VNlhtcFRhanRBNkJJYkY5Zk1NSTJFOXZUcHRNZ3JoNjFGQVgyOU1BYWlU?=
 =?utf-8?B?TWZBUzFSQ2Rrb2tRWjFaWjJqZ2hoRVBPNEE5dHFpLzlMME5vNDJjMHA3bFU2?=
 =?utf-8?B?TnRXekZ3bGN2a3dZb1VCaFVnS2UyTUhmTWJmSUdXejFFNCtyYnFzNUJWVmg4?=
 =?utf-8?B?TVhsUW41L1BPQ2hpQXJnZG8wVStoMEt5MzhmRWtsbzhQelM0VkJvRGRJbWYz?=
 =?utf-8?B?UVE3MjhZNWtXanFtWlZSbUIySWFRTXhNRzJuMHo3UFI5cUk1WjFYWEhUSVI3?=
 =?utf-8?B?cE1ubXV3dnhiVE1XR2lHM09kV214K2JabXphZThZVHlHOVQzbEc4dURxclZ0?=
 =?utf-8?B?eC9ERWdKN1o0VHdLbzYya2VmOHpKbEtZVEtrYnM2bGtNTDZGY1M5aWxjQzRZ?=
 =?utf-8?B?VzR2aXBZSllZWCtvclJZVitLNnZGckphV3crc29GV0JwZmhsdktrYTdmMy9p?=
 =?utf-8?B?V09zVHBIZEt6dzZRMmQ3bCtqMWhneHNaUkhwdkZhSVAzSTdiUXdVYkNTbFIv?=
 =?utf-8?B?Wi8rWVB3aW1tTlJnRHZ3UzdPQ1VET0x1TUhmd0VtbHVwUUtGSmI1bGZoZmx0?=
 =?utf-8?B?WVJQTmlkMXpVVzNpc1EyTmlrSVhMeklIVWx6YjNvMW5oY3VscnVzVTk1WjZr?=
 =?utf-8?B?cmhEVEJ5SzEvZEJyQWNKaHY0a2FsQTRJTEF2ZlZUWUQvT25HbFJ4MWdPWFNM?=
 =?utf-8?B?bWJtRlQ5NjNabTdrU0x4cDJiTUZmbUdLNTI1YjJ3ck9GU0xyTVdHOTJTV3JD?=
 =?utf-8?B?NUZCaTZRUXo3MjF2Nm8wS2t2bCtUZzduTkN3M3M5eTljR291dGtGWk1GeUJF?=
 =?utf-8?B?U0FhSm1rWFVya1JreHF5TnpNQ3ZuUUVrY1p2aFlCWitsd3BiWkZXaHU3bERa?=
 =?utf-8?B?Z0w2NDNCZDBrSHhDRGlFRnU1cG96VFZYd0N6NnlBclNiZmpyWEkrOE5DWU5a?=
 =?utf-8?B?WHF0cVNCU3FEckFnV0Vub2N3M1F3UHNlVGZEK1VMb3h3OXU5dXkxdFhwQTE3?=
 =?utf-8?B?bWVld0pVNDFRMzVleUJpRHpEL05VdVp1RWQvalRhNGRVMzM0aU1IMUlDOEk2?=
 =?utf-8?B?emdqRWxKMG5KTEZvZHV1Q3krREpsc3BKNHRKSSs0UGFBUFhSQjVHNUcwV0Nh?=
 =?utf-8?B?QVhld1NsbFM2dEVIN2hzU0dKakpFV3crTnBXcGNQVUtacktKTmpPK2FQQm9i?=
 =?utf-8?B?TkhoQ080LzlsQWtNZVpJUkpuejRFUEd6V1V3eGFjaFdXTXRNTDh3M1Z3YXhZ?=
 =?utf-8?B?bTFQb3A2VGtjaUZNT1E0cFRiS1VwNFUrakExV0VWa25IQzN1YjN4Q1UvRGZB?=
 =?utf-8?B?aUJmVEV3L1VZQkZSUFpuTXAwcXhqaGxVOXVydks1SyswOW5IL3FiMDZxZWNq?=
 =?utf-8?B?eG05Qm84cVcxRGVROWJMT0JJLzhBRGVwVUYxY2grU2p0U0h1S2VGdTF2NjVz?=
 =?utf-8?B?SnQ0Q1hra25FZFlOUDVFMU1WUCtEY1k2M2NCR3orc0k4bkRSNFNxL1I3Y2g2?=
 =?utf-8?B?aEgzdmMxTm45NTJDQnhsSi84ZmhZR2ZOYkMrdEMrVFRTUFBsckE1dWFHK0xo?=
 =?utf-8?B?aCs0YVVHTW4yZTJaakViTTFldTMzdHRoaTBEL25vdVJzRkZFOFp5aW5IQndz?=
 =?utf-8?B?b3ZpV2FyTkxuSkQrd2E0OC9KeGdMY051QWdGbHBna2tjczVNQ0g5S0p4bU1V?=
 =?utf-8?B?QVhzR0F6TXJ4TTVqRnpvVFpGRHgxazB5M3JqYzdaNy9OUUVDYUlQR0JqYnd0?=
 =?utf-8?Q?H8IhZkSph90USlWkon?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f920d234-7712-4004-5fd5-08df4eae0c0a
X-MS-Exchange-CrossTenant-AuthSource: CY1PR12MB9697.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:49:14.4428
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8si0gmy7N77Rkvm0AqWtKYN1aPgqAmRPqWYmGNVXn59lNrGE35EPCjc3OzzYTEGY
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN6PR12MB8544

On 11/27/2026 9:59 PM, Shubhrajyoti Datta wrote:
> This series addresses several correctness and robustness issues in
> the VersalNet EDAC driver, including NULL pointer dereferences,
> resource lifetime problems, shutdown handling, and probe/remove
> path cleanup.
> 
> The main fixes are:
> 
> * Robustness fixes
>    - Add bounds validation in rpmsg_cb().
> 
> * Probe and initialization cleanup
>    - Move platform_set_drvdata() from init_one_mc() to mc_probe().
>    - Reorder probe flow to initialize MCDI before RPMsg registration.
>    - Remove unused pdev parameters from internal initialization
>      functions.
> 
> * Resource management fixes
>    - Fix error handling in init_one_mc() to avoid a potential
>      double-free by reordering device_register() and edac_mc_alloc().
> 
> 
> Changes in v3:
> If it is a split message tben discard both the messages
> Updated the description to dtype
> Update the memory allocation in edac_mc_alloc
> Update the kfree sequence
> Squash the "EDAC/versalnet: Wait for RPMsg endpoint initialization"
> Add reviewed by tag
> use sizeof outbuf
> Add a print for the failure
> Update the commit message
> update the numctrl check
> implement get_dtype

What's the base for this series? FYI on latest origin/edac-urgent

git am ./v3_20261127_shubhrajyoti_datta_edac_versalnet_fix_x.mbx
Applying: EDAC/versalnet: Add bounds validation in rpmsg_cb()
Applying: EDAC/versalnet: Make dwidth per-controller
Applying: EDAC/versalnet: Wait for RPMsg endpoint initialization
error: patch failed: drivers/edac/versalnet_edac.c:559
error: drivers/edac/versalnet_edac.c: patch does not apply
Patch failed at 0003 EDAC/versalnet: Wait for RPMsg endpoint initialization
hint: Use 'git am --show-current-patch=diff' to see the failed patch
When you have resolved this problem, run "git am --continue".
If you prefer to skip this patch, run "git am --skip" instead.
To restore the original branch and stop patching, run "git am --abort".


> 
> 
> Changes in v2:
> Add the codeveloped tag and remove the non standard signature
> fix the name stack warning
> Use a macro for channel name
> Add reviewed by tag
> Sashiko comment
> "This is a pre-existing issue, but are offset and length validated before
> being used as indices?"
> New patch to fix shashiko review comment "this is a pre-existing
> issue, but is the per-controller width overwriting the shared
> state for all controllers?".
> Patch addition for the rpmsg endpoint race
> Update the labels
> Address the sashiko comment
> "register_rpmsg_driver() exposes the callback endpoint before setup_mcdi()
> initializes the mcdi pointer. Could this lead to a NULL pointer dereference
> if a response arrives early?"
> Patch addition for the rpmsg drvdata race
> Add reviewed-by tag
> Add amd,num-ctrl property to device tree
> The property was requested in the discussion below
> https://lore.kernel.org/all/34ffba5a-8e9a-49b9-9e36-c31d0e4369f8@amd.com/
> Adding the device tree parameter was suggested in the review in v1
> https://lore.kernel.org/all/34ffba5a-8e9a-49b9-9e36-c31d0e4369f8@amd.com/
> New patch added to bailout if the cdx_mcdi_rpc fails.
> 
> 
> Hayden Rinn (1):
>    EDAC/versalnet: Wait for RPMsg endpoint initialization
> 
> Shubhrajyoti Datta (6):
>    EDAC/versalnet: Add bounds validation in rpmsg_cb()
>    EDAC/versalnet: Make dwidth per-controller
>    EDAC/versalnet: Guard against NULL drvdata in rpmsg_cb()
>    EDAC/versalnet: Make get_ddr_config() return errors
>    EDAC/versalnet: fix the remove controller crash
>    EDAC/versalnet: Move platform_set_drvdata() to mc_probe()
> 
>   drivers/edac/versalnet_edac.c | 257 ++++++++++++++++++++++++++--------
>   1 file changed, 201 insertions(+), 56 deletions(-)
> 

