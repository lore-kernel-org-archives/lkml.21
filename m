Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797021288;
	b=Zokn6RjeCoAHWkmeu4S5lHiWfL5dtJdzPSWAvmE9s4O2w8CwDMJX05zabPFsyAbBG4Hf
	 RMUxanx/zPSz6Xmi4oFjWxhONTDRh5oZl0aTREolc1Ps/zLndvVAIuMHqr6OhzlMzM0Cv
	 bIGBM1MCICr/B+5orZtTTLfvMYjz+kdBXEQXMQq/E2TZABCiFLAurLnOZ+LCiuBtGWGoe
	 kvlhDIXXqBaxy1ts7BjsC8PhshiEotvDwrGg/B1Czz/DnwAfh8ujRxsW+n3g9VaETk5VQ
	 45bnMK13yxvVPRCRSWfak7CBTtwbc5PaJKFEYbSZ7UN220DFeQRIAtYKteIOiH/CIFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021288;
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
	bh=zSM0codjOILyDIFIOoyDmxjhmV1p7ofINldVKHJLC4o=;
	b=AMytjgJPbAKhskcJgjwkKk+7O/0lWOAti5sWpq5y6OhCnBLsluodPpuKeQFfaKeIm8ew
	 6DAaxpetMwbWzam3kc6tcl98C/FW/TGOsm/Wnkg7Y6RSyCrE0NnG46xnDiF7rOduY2X/o
	 ZIoSxUxcKb1fx+cTHDwqA55hX3pMoV6pvAOVCh6PRIGd6RZkkd1/a++G9KXd07N5OunEk
	 ZsNG4iWI8HueiROWmPA00jWJICeyLS9TnMt2nfq6wFApWuqOs0ilj5cMUz1uUETg3nXAu
	 XjSdAxqKJ8Of5XvSrk/oxe+9kABlp9rx9w69Xk0XyE7ODYlcgwOEAtTfrIynq/jPIHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FsI300e5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.38
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012038.outbound.protection.outlook.com [52.101.48.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEE59606A325;
	Fri, 11 Dec 2026 20:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEE59606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FsI300e5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FLNTz56RApUUNIQItDM9UjyJtsitQ/IxrCm7jlfU0bPQCV7zWQTv53CtibNP+EEyirRcR58TiO57ICjyxySzLPwLTpHCys1eggDB5y5h0chqeSsG/clYcJk0Vrd7QuUnFY6PjFMeDPHKmUDWyLsSGEDwS5HYpdzi6woK47TNeS/9pjsTpb4+TA9pEy7+ycirMhRUnX9P2qTWGdGa/6goB2RG54tPiZKFbMjJFqsNcdtkCoQ5zfP9WOJKBnTGqcgTfBFh7l5t+SjPe4uTGCc4UW69vklbQx6H9ttAR6BgTZ3XxfYAYpU8pdrLTmVV+sSbe05hWjw9RaByZhi1D85bug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zSM0codjOILyDIFIOoyDmxjhmV1p7ofINldVKHJLC4o=;
 b=wk0B05QvX3kBcK5gqCb2L3b6av0RnyD+09cwjNwPnP63nXlZz1PHUR0ICz8jLBWmh1YFWhFw6CrWv+S6W7Hnqa/pKerozsSQd/qWedXnZR6tAtJL0X703PzZg8O6TOdJF7aHtjtjLtyrZn89xxO2A7cbtLqtCll0HS/d9MIMBtnJmcnBBSQLy9uRaeLkvUILXBbiqUd3VavqL69n8OOxKtKRrWqpQ1yMsAqZgyJL4T9/Kq0ofF0eT/QjdN5h3sVrfPMBJEVayyfwK/9PDEsuz1WCfTVcGAEPz7s0ujYdFdd34nPOYXJoK7wgJxK0GyncHhOLFQYiSnnORaRdiE/ozg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zSM0codjOILyDIFIOoyDmxjhmV1p7ofINldVKHJLC4o=;
 b=FsI300e53y+niIsiV4RDTyCg1te6RCDV1jOJ2ANPdZv8S2UBsVtSB5RugDuK0c9yKWpvMZszoweREg9/+ll3FRdoaQkfN7wSe9BE7/PgP95PjNye0GKMJlOsa8BNdgnjvZZBF57qKoqLZtzJGg+lYIBmmmL1zMH/lmN8kNHHGfs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5320.namprd12.prod.outlook.com (2603:10b6:208:314::17)
 by PH7PR12MB9223.namprd12.prod.outlook.com (2603:10b6:510:2f2::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 20:34:37 +0000
Received: from BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1]) by BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1%3]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 20:34:35 +0000
Message-ID: <e4c2cc8a-4f31-4f1a-870b-435ab246c0f2@amd.com>
Date: Fri, 11 Dec 2026 14:34:31 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 16/19] fs/resctrl: Reject mode changes for groups
 backing kernel mode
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
 <582409f73650a18edc594c2c40e14b404b0d25b8.1794437052.git.babu.moger@amd.com>
 <319aacfa-8dd0-4c1b-8e1a-99b9af60564f@intel.com>
Content-Language: en-US
From: Babu Moger <babu.moger@amd.com>
In-Reply-To: <319aacfa-8dd0-4c1b-8e1a-99b9af60564f@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH0PR03CA0285.namprd03.prod.outlook.com
 (2603:10b6:610:e6::20) To BL1PR12MB5320.namprd12.prod.outlook.com
 (2603:10b6:208:314::17)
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5320:EE_|PH7PR12MB9223:EE_
X-MS-Office365-Filtering-Correlation-Id: 1d679298-964d-459c-7efc-08df57c62b66
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|7416014|1800799024|11063799006|56012099006|4143699003|6133799003|18002099003|22082099003|10067099003|261022075727099003|261026121527099003|261021121427099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	AH8axmQJqdiMwzr9yd5u6AUsalFnpq64kt2R0HFBW+AJDM+OLSZXgmbs/zHTRfJp1SrTPWyJApuLWnYS15uwJekBcxCb3jD0JbNQeK+ttBprYRP6pbVBwjmcp+BMLJoxizfGiOl+Ppkrm2CzmWm05q/aMSDgRMvQBRd9+yhzeHr6H0uMibD99S/fBmtn4XN7Ejv4hoDZIbX7RydV1ajN9T/tGNAXlSbzKHscRnQcpc25EAVniv2Yg2mTDJmGK/NQvGcbYh78b0sPTlkQzLUBCoy7sVt/vm9+UAxV0nrtPiEl51n4TW7HhuBzYOBsRRXmtvYpCaRf3Cxg+mVSgNOTZ+m+QfOtW/orxbH2ah44h2nZLp9G385oK6P1zGWyHZxC0hJblDaQ2wVL5l7++bEbIc42i580xsNzW3y+uSE+034X+u55zAMwfNQQ3ZBwAlMmToWYZ2AV2yhX2ZXcD2Ilvuzo2LByGYh1DA/7NF2jtVBEth967VL0Wa47sDy8d/6r/eJxhb2Z6/KfGu3oqEOzvEkFqkv5UE/+lxuKnlP8MF//4hdBieTRFg+jMUgcCkp5pHs6QQmnbxU3eC5mIk6SXA1x1PMxYG2uCh13TMQRIGgYPNsoFUYCCs4g/M6WQA9TfqGNXkL5J2O3BjQGTukomrAYYZFgEIy0T+ZODLSLHRM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5320.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(7416014)(1800799024)(11063799006)(56012099006)(4143699003)(6133799003)(18002099003)(22082099003)(10067099003)(261022075727099003)(261026121527099003)(261021121427099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ekJYaE1BWDdDb1JSdUZHSmF5dk12amw1SlRDUTEyV2t0SWt1QjhtQng5SHU1?=
 =?utf-8?B?bnIydHFJa0hVZTVTMmU0MDdpaXh6cUdGa1BsRVFnUE1vVnBhWTFmcityNTZT?=
 =?utf-8?B?M29FMVVZb3g2VkwwYXMzRm5MWUpXVG5wdUp3TGF1N3RvMDkrdmczblBWaUFn?=
 =?utf-8?B?ajltTzdWQ3IzSFhxeWdkWEVJY1ZYaUxJOUhFQXRrNDlrV3hwSlJwbGd6c09o?=
 =?utf-8?B?SWRKOHpYa2ZwZ0Q4bmxJZEpud1EvcUhlMURtcnFmeE11VG14Qkx5VjF3bGxt?=
 =?utf-8?B?dW04ZlIrVHpzRlRZL1AvUmFMQTdESlZaUlBjV1FEVDFweXlSKzFPMVhxT01Y?=
 =?utf-8?B?Y1FpMTJUc0pTTnVvQWlPN3FGY1JnM3pFd3hhTG45YitNRDZoeU43WTk0R2F1?=
 =?utf-8?B?d1cvMGtWcVhFTzZSS25zYkRxYkJINXpQRXUzMitBN0RpR1MxZ01Qc2ZzUGdS?=
 =?utf-8?B?TzBuNUkvdFkybTVrSlQvOXE5Ym0zS2VFaFppZTFhckErMWtuNDNJY1I5WndE?=
 =?utf-8?B?OEJ0UWdMUFVHTVkvY1o2a3pvNytuSnVOQ3dVdG1mVTdhOU1GUGhaY0xnREo0?=
 =?utf-8?B?MmNBTVlYbUFiSTJKVUM3c0RUenNRZklwa05tQ1BhditBb2xuSlBLdHRUdlE2?=
 =?utf-8?B?cFhIdnQzZmJCNmFicWZNa2JIZTJkdW1lcE0zQ3BDVVBXQmxmSkF1NU4wbUNX?=
 =?utf-8?B?VlZza0o5cTRNWVEzcXNTb3hsNStBRHhoVkhzMlIzNFZrbDNSZlE2amk5eE1I?=
 =?utf-8?B?T0lQbSszRWZyRnFKUml1TXRVQ3F6UnZ6RWhHYW9LT1NZK09tMkpVQ0g5S3FZ?=
 =?utf-8?B?cjR4V3NzSzNGc25ZaHZ3ZEdBdEdEOVE4a0RmV1o4YzdORkdGNTUzK3ZJN3kw?=
 =?utf-8?B?a1VjOXRLMXBOZ2IxbjlhYytOTUpXQ1ZQam9mcUQzRDErN3dXUWZRZ2c5VFR5?=
 =?utf-8?B?cmZLVFBzS2Rna0d6b3NzWU1saFJ1QTNYNWViUmptTHA5SE1nTUttYnpQSEJj?=
 =?utf-8?B?a3lGOERPeXE4SFJFaGNOenVvTDhuenJ4VnRPZ09MWmZIaElJbHFKMCt6RkxK?=
 =?utf-8?B?cjdVdmRPdldST29yTkY5WW5ESDIxS3kyaGcwQ01MRWRFMjZ1MWZLSU1ReFlw?=
 =?utf-8?B?S3FJVURBaDM3L09naFhIQVUzcnJSWHhEY3FoOWV0UCtrcXBIMVVNWHluWkYr?=
 =?utf-8?B?L0gvVmNCVG9EVWlqOHZIeUZEWjIyRTVWYkxUZzZCR3gzcW5PMUdUTGx0amNB?=
 =?utf-8?B?eHdoS2ZldzdPNEJraDc1OWE2NFRJOEpUNlJjd3hoYUErQkwzT0dVcnB3dGZs?=
 =?utf-8?B?MU1WWDdTYnFnbmtBVXd6NU9uZXVBWDRKdUpIZTI3SVlVOTZBQURGamxmQzAz?=
 =?utf-8?B?c3NTQWU3RlpOemY4dC92alJLM3doaDJ5b1M2UVJuMVdQUk1JUDJaVnc1UU5S?=
 =?utf-8?B?VFRhemdsV1VJLzNKdkpWUHUrYjRkSUovNFc0S3pZQnh2NUZjMEVHM29Nd2th?=
 =?utf-8?B?bVU2eXU5RzI2b0cxQnVOSk53RTZZV2pqTHRQZDM2NW1jdU1RYmhIUGRpYzBi?=
 =?utf-8?B?dzJhbm9NNXpJWURtVVdnbElpRHNQVGFEUkM3MGIzSU9zMVhheE5QeXJudFlr?=
 =?utf-8?B?Um9TZW01bkNQajNJUktKYnViamwvK2VFdVR6eVNXT2NlMHZXWm1oV3crSEVh?=
 =?utf-8?B?S3FtaEF2Qmt5N2kvMXU3ckVhL3ZzRUlPTm10aUFoT3M5dlgyZFR2MUZ0TFZu?=
 =?utf-8?B?LzlQNlBuc1Y2a01oUUVHeUFSc1FETzBtY2dQNHNxR01uRldxbEtJekpzYVJM?=
 =?utf-8?B?RWNCNjgvSDBra0hQVGhVWlRqaDBWZEVHSFBBUGgvMGduclZza0Z5c0NpdlJ0?=
 =?utf-8?B?cmowd3pwdUtzamc0ZTR6TjZhU0RveTllT2RmNnhDcWlpcm9PbG5JWWJvSksz?=
 =?utf-8?B?MFFEK3N6YkRlRE1JL1p1SnA4VTNudnExOUxMaEpZVTdTWUx3VytzRkUwMkg1?=
 =?utf-8?B?bEVoYW5Fb3RhRkU3bkRJYXNKbzdvVmwydE1pb29TWmd3WU0xUDhEcnU0QzlJ?=
 =?utf-8?B?aTg2RnZLeitFY2FlVFp6OHp2QjRNUGpuWktsS2l3MzZ2OGM3Zk9sc0Jvd2FP?=
 =?utf-8?B?eEpJMlpkeUt6eEFJRHpKaVZRTSs4cUV6VFVSRkhmZTlndDVQL0pSZk9ybk16?=
 =?utf-8?B?N1hLM2NnKys5SldYTVFadUs3RDNVWkNXNWJUTDdxS2hvcWRwVEtCTERSSWJ6?=
 =?utf-8?B?K2NhYVhKWXNiUEJkU0p4YTFmM2xDdzBqRUJWbWpxZGt6VHNHRGlESTl6WEtr?=
 =?utf-8?Q?ph+FopUvfNakb9WVI+?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1d679298-964d-459c-7efc-08df57c62b66
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5320.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 20:34:35.6898
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fbgT8NFyy/jlrhnmL3NO85Sc+yvI+ALv57WTFyBFFUHaV+OzX38X85ehyDscQ9mE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB9223

Hi Reinette,

On 12/1/26 23:07, Reinette Chatre wrote:
> Hi Babu,
> 
> On 11/11/26 2:44 PM, Babu Moger wrote:
>> ---
>>   fs/resctrl/rdtgroup.c | 40 ++++++++++++++++++++++++++++++++++++++++
>>   1 file changed, 40 insertions(+)
>>
>> diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
>> index 872755532fb4..1ad169e714a4 100644
>> --- a/fs/resctrl/rdtgroup.c
>> +++ b/fs/resctrl/rdtgroup.c
>> @@ -1994,6 +1994,27 @@ static bool rdtgroup_mode_test_exclusive(struct rdtgroup *rdtgrp)
>>   	return true;
>>   }
>>   
>> +/* True when @rdtgrp or one of its monitor groups backs the kernel mode. */
>> +static bool rdtgroup_has_kmode_global(struct rdtgroup *rdtgrp)
>> +{
>> +	struct rdtgroup *child;
>> +
>> +	if (!resctrl_kmode.rdtgrp)
>> +		return false;
> 
> Another instance of resctrl_kmode_cfg::rdtgroup used as synonym of RESCTRL_GLOBAL_ENABLE_PER_CPU

Will fix it.

> 
>> +
>> +	if (resctrl_kmode.rdtgrp == rdtgrp)
>> +		return true;
>> +
>> +	if (rdtgrp->type != RDTCTRL_GROUP)
>> +		return false;
>> +
>> +	list_for_each_entry(child, &rdtgrp->mon.crdtgrp_list, mon.crdtgrp_list)
>> +		if (child == resctrl_kmode.rdtgrp)
>> +			return true;
>> +
>> +	return false;
>> +}
>> +
>>   /*
>>    * rdtgroup_mode_write - Modify the resource group's mode
>>    */
>> @@ -2034,6 +2055,12 @@ static ssize_t rdtgroup_mode_write(struct kernfs_open_file *of,
>>   		goto out;
>>   	}
>>   
>> +	if (rdtgroup_has_kmode_global(rdtgrp)) {
>> +		rdt_last_cmd_puts("Cannot change mode for kernel mode backing group\n");
>> +		ret = -EINVAL;
>> +		goto out;
>> +	}
>> +
>>   	if (!strcmp(buf, "shareable")) {
>>   		if (rdtgrp->mode == RDT_MODE_PSEUDO_LOCKSETUP) {
>>   			ret = rdtgroup_locksetup_exit(rdtgrp);
>> @@ -4922,6 +4949,19 @@ static int rdtgroup_rename(struct kernfs_node *kn,
>>   		goto out;
>>   	}
>>   
>> +	/*
>> +	 * Changing the parent of a group backing the active kernel mode changes
>> +	 * the effective CLOSID and/or RMID configuration applied to kernel work.
>> +	 * Reject such moves and require kernel mode to be reconfigured explicitly
>> +	 * instead.
>> +	 */
>> +	if (rdtgrp == resctrl_kmode.rdtgrp &&
> 
> ... and another.

Sure. Will fix it.

Thanks
Babu

