Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796401291;
	b=jJgUF2QxfEydfP763khUQafF1E7jmXDckpe1xQP05VpoJZGT0q6QfVjV2wiSjzJLPWGL
	 xjJH4h4mQ1QAIrQFEzsCFa8oze9zNCj3/ldsSqVZwNM4rMkE9lH8v6DOUKih/jsj8CgYr
	 VsLieRrntn3659yay1ziOEDZcLi+AvGBPWqEBJjxfxZQGPXth6j4a///OMC8WXoAxMqmz
	 CAtUrK4Gtrv0phMM7icJ6R6vN8JZuH/i8/OCX1AcLCT3yLgu2f2smsF5tVrmPvrhvHYgz
	 8+11rSCQOtj47C5xZLn49Gg1Iks1+3EyMV+bdtJW50AUfMyuxrq05vt44PJb+5YVsiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401291;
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
	bh=eadH+vXyizitTQVgLnTUZyIlymQkXnvGq12emr/KKM0=;
	b=D5qhJqk6PUqaCrJNwSm/bwLwJIHhBjte8bT4+yvcfoZK4ltu5EWn6UAfQpWM/Sd7IQkA
	 M7kSejIzlFCeDzZIcH0eKdkNt/Gj5TPdfnmMHhfCSQI9ap70kwJH1VTMjdhvtRkYC9N45
	 hC76vXT7xrqcXWSZG95L/0rMnKliankIe7gJQ+YMdss7SreVS/KyZ+ws3kC/q46d79waa
	 Nxktjr2VtEtk9nSUjcnPPwVfgp6gdaOOIPMH7uHwAqCQnXK7Qq4GOyzV5nVNPxHqL3RoX
	 r2zRjzk2EwCbeNDNKkf/0vqIpCyU566OTLEuswqPQShrqiUaSdhSkhTqvnFA9qIh9uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=obE1WQyN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.19
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010019.outbound.protection.outlook.com [52.101.61.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02C72606A332;
	Fri,  4 Dec 2026 16:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02C72606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=obE1WQyN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nxxYZrzMHEhpfpRcDwx9tOQiJ1mQdETfB6dEln85Qyr2uBTOCQpUxWIt0NC7gaB51fy1YWERsbBW2+MLt2R/Uyww7KMq6PqP0Kg+qPIfTvfZ9H4WPbxF3WR5LDk//fzbqwwHYmeMhUqD5RMhduD6AXpkL69XPfwrzekn0+xjPOmM4/sytFY8nZaj9mxsdM4Lhrp4uK9oV4L+m/NfXF21X2a0jF3PDwUH0u9sDo0EoMpxg2xtSzL9Qp05Xkw1pBpH9n1kl6vPcxlTtdlBIGAnwB4AMdbFHuPz4iNbmdRt2x+22MVD4WNr81uVfI0U1FwPr/TErnoJKPoy9ePDL8b8qQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eadH+vXyizitTQVgLnTUZyIlymQkXnvGq12emr/KKM0=;
 b=FR6wmxxkgipORrjWzGg8GgCbTJ83M7+mbX+vhVhHh9239hNqWmJAlJcmR4emA73tAH2soKGbHvFf1+LPHmIoJrj2io8FCr3pKnJq1sopF9r4jdsTW8Z/S9FJVQ0xEA+aUk5JfU+aaQaRY5BetryEjxeuqjRz0o1RtcZejs2VlFevQLFqhvHUmUtK7SsVltytwUNhUIeAoI3y6WqiSNucaY775SESrhU6M8EWH0fqhSeYd83lZcTzzRUvNKae4ifhHkBGIEMrWQZdZ161ycuY0cpcv1YzF8xs83IpvOIwMrp2DS5Fbj+5PD3XOtH3rjAuB8ZfnmdYacRLhumj7xoGfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eadH+vXyizitTQVgLnTUZyIlymQkXnvGq12emr/KKM0=;
 b=obE1WQyNdNWaj29BaeWhjlau/9LaetCkFlCsvnxA0lDKQ0Zc8U70sn774HsHByfLQ7gpRkJ+oj9oPDYMuIWVGSpPCIZvWGfrouXjC1uoKOLPpY+dPg4c+I3HF7nWlZGuiUemADr9wz9DSUF5CfJmXZJOZgXIa2sgSgXya93KLos=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5320.namprd12.prod.outlook.com (2603:10b6:208:314::17)
 by SJ0PR12MB6783.namprd12.prod.outlook.com (2603:10b6:a03:44e::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 16:21:23 +0000
Received: from BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1]) by BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 16:21:22 +0000
Message-ID: <d9c96e84-2780-411b-8c7a-b6025c06df98@amd.com>
Date: Fri, 4 Dec 2026 10:21:19 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 06/19] fs/resctrl: Introduce data structures for kernel
 mode configuration
To: Reinette Chatre <reinette.chatre@intel.com>,
 Babu Moger <babu.moger@amd.com>, tony.luck@intel.com, ben.horgan@arm.com,
 Dave.Martin@arm.com, james.morse@arm.com, bp@alien8.de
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
 <4c86fe8b1d5d5e405faa67d19b5f6a236843b093.1794437052.git.babu.moger@amd.com>
 <faebd292-992d-4405-b69d-3a122667cecf@intel.com>
Content-Language: en-US
From: "Moger, Babu" <bmoger@amd.com>
In-Reply-To: <faebd292-992d-4405-b69d-3a122667cecf@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SA1P222CA0039.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:806:2d0::12) To BL1PR12MB5320.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5320:EE_|SJ0PR12MB6783:EE_
X-MS-Office365-Filtering-Correlation-Id: f81f8496-947e-40e5-916b-08df5222a2e6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|23010399003|366016|1800799024|11063799006|5023799004|4143699003|6133799003|261009223027099003|3023799007|18002099003|22082099003|56012099006|261026121527099003|261102123227099003|10067099003|261021121427099003|261028144727099003|261026140227099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	29sBziy8D/dLJRrHpXn3DwU3vwvdat1zY5NzVEHZ1luDjfy0qagNZrYrQBBpt7J/8nWhH0geVZs+OrxPHEAkUTQE8i3F4qckm0GaW6H3Dd8lI/+foe1Sd1dN/1DlE/vngx2BAvMAIn3fX1qhDFczh1kVsKM1kMWNv7jXN3dqHZyWtsXUrGmcSmj/R6pFg0C1x+IFLxRWuk2P/2lt9qWOrNhjl6G6Tt9PxSlhqxwWBtD8pb5xJyBIl9uueWmVjqE3TkD0XhRZqaGZjitb7Rj0riWafiOtWFpaG756lNwnYeqMco7oFS+IDF198xjkVaTYT38hapIZS4U7nXQtp6X4b5iVKZjT+Uuf5L1Ml8arhZzZbs69f9qVNvAtaaOhIZgfVvIp+laSSEo8yQrhz/vx3+5Xj+IIy/OqxCmfe8g/mfL7MkXBjuZZJT1LMh2sZNOLetm1u49z8PYt1gKW9GVHt1KI+R9Q7/efQWrRXngl80y6JxWciS/REcBHGcQDnoqQ0BBGamPI0hfHT+XAM7X5X363LY2ddsDvj+tP2UcAf1eUjV+ERfETit1qgJBEsb4O5nvAqPy49Y+A2pzBT+uJoub/pEC4bqJur0+dMoqjNQ2z7tIi6jsLGyhJLlF/pPlS
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5320.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(11063799006)(5023799004)(4143699003)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(56012099006)(261026121527099003)(261102123227099003)(10067099003)(261021121427099003)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?V2xJdklLT1FEY3NuZDNkdjBJM3dUT0pieEJKaGhVV0N6amhLcTBtQ05sYncv?=
 =?utf-8?B?MXllUWlmNk1remFETTNzd1JtcnVFN2JLMFFIc1NpUGhJekZ5TU1tZFlSSmdH?=
 =?utf-8?B?TlE0NXd5UDBNWllPZjZVRHEzRjVyRmN5OFpiVVdEMCtuNmtUekh4MUJiVHVC?=
 =?utf-8?B?RWZDUEtESytSREF4aCtlWnRGQmN2bU51T0I1OHlOd2czYnhDd3UrUk1kT3FP?=
 =?utf-8?B?RnJOYXdXYVFLc0t0QnAvVDNzL29UWDFMTmZ3QjV0TGkyekk5Und1S1pEZktJ?=
 =?utf-8?B?OHp2MDJEd0toVUNKQnB4T1FsenpTTFhNc3dEU1BKRFJ5c3lYZEQrOTVlR2V2?=
 =?utf-8?B?L2dZSTFqQS9abGhuNmJ0T2pSd0VGZ3NXYmEwbWRPUHJDLzZaMVlRUVB0Nnl5?=
 =?utf-8?B?MWRIUFVQTUU0UUpoR3lzUGFZck1LWW00OGR0enJpdU9YSFhPOHZ5Q243azJN?=
 =?utf-8?B?Z0xDMU5sSEo4VEs2Zm55b1h6bFBTUTdFbVpYQTdha2RzMXZUZWhKNlBKbnps?=
 =?utf-8?B?K3ZUYXl2aXlzL1BTT2djUlI4eGZsU2dnVCtGVEJ2UjFHSTFWa09BcEpabHNL?=
 =?utf-8?B?UnprRkpoZFdUSHczdXZycVpkamtscnNENE5BME9tc0V4MEcweGJ5Zm1ZZmVX?=
 =?utf-8?B?MWhiNzhuTkJYd2lJTkVwcEpDSUlPRDVQTUVJNHRnRkRma1RwRHU2NVhocFhF?=
 =?utf-8?B?eWw3eTYyS2dYeEtqKzQ3Y3d2dUdkOEZtYjlTWFF5clUyTFZBdTVsK1o4QW1s?=
 =?utf-8?B?QW40dzd5dXJOYVVsemdzZ2tOOFdueC9mUWpFY1dydWZOM3o2QTJnSWhIT0lJ?=
 =?utf-8?B?ZG9XV0dJcjl6SFlRSHlSV0x3TjRHUVVxaE5FTE92cEZuMytmUEJVVEJWZy9n?=
 =?utf-8?B?T29XZVFqc3pRNk55RlJUeVZJZVVienhnQy9heUZXOWcxNEtwQkRlblFIY1ha?=
 =?utf-8?B?WjVHcW1FUUhBcGZSY003Mm0zLzVPb09uQ2JsNHE0ZFlQZk1HdXhHclJwYlYz?=
 =?utf-8?B?TmJQTDRCR2hXMEF2SDBSYWl1M3ZBN3ByV3FQQ0t2dDZaeE51SkU3WVRsOGJ4?=
 =?utf-8?B?SW5SU0lQQzgxOFN2RTJ2THh5Q1krT3poai9DMWNkWlM3Sy9obDRQM0Q4R0NE?=
 =?utf-8?B?K1F4OUxleEs1L2U2dGZYMDVIMGQrdFZMNUN6a0pyVTdMTGFXcWRkVXZ4dE9T?=
 =?utf-8?B?cnJUbXFDVEQzMUFwOVVmKzYwcnJrSnMrcXBXdzFzcFhpV3hQUlFzU0FCNXFQ?=
 =?utf-8?B?dkk5ZFZtbXV6Y2FRQllmaWxzcU1xUitvQUVGbVdaNmgwNFhDbjFZQkRjQ2FH?=
 =?utf-8?B?ZnJabFVVYTZBSnY0cHkrYWlzblhmejFvZW9XbXdSZGozUzlKcWt4U1Y1Y2lY?=
 =?utf-8?B?WHRwRTdVZ2xGdGU1cWxqb3doNTZxamxoRzU1VEwxRUdicUdsZE5KOU5EYzgx?=
 =?utf-8?B?NWpCUlpveUdVVk90OCtGbWVIUm1jUHBJN0grVjhzb2gweThWKzJneUV1aExK?=
 =?utf-8?B?UVVhSHVjTmwxSHZsR1pXcytBd0pBWEEzQ1prZ0FBeHlUeHJaV3JZdHZEYTVj?=
 =?utf-8?B?cG1WWDdXMHg0VVFIb3dKdEhBY3VXTXBZV1hRNWkxUE9wZjVVR0h1UXFpS2J0?=
 =?utf-8?B?R3NtcFRHRmJ3VXcvdUNnd2M3UitvQXR5NFJaWGN4NWlhNHN4TFM2YmJGSlJv?=
 =?utf-8?B?QlVsaGVLTmJXQmFmYW8rSDVaVjAxR0xkZm9VRGhVdDN1aThoNFZ0c0JFeFIv?=
 =?utf-8?B?cEpJdjFXR09kSExYOXpwTFk2eGJhTjZnU3doTnAwdmVPSTBLUmNsN0IrQlZn?=
 =?utf-8?B?bU16ckFuSjhYRlM2NFVHS1VkWkZJS0xUS3RqUGFlZzdCOXhPcmVQejBPUmVZ?=
 =?utf-8?B?Umcvdkt6dDNmUlY4TzVERHBqaGtLaThnc3AweFMyeUZTSnRMWUg3ZVFMSUxN?=
 =?utf-8?B?TWJmYWVlZXVzd0pEcFFoYmdjWUZIU252TnpvM0c3OGFGUkhQTE5GVE5GUHVz?=
 =?utf-8?B?RTJnaU5IRTF6T3VXOXlUanhyY1JtQlRNblRjcDVhMUlnOE1hSWR0NlJWQVI2?=
 =?utf-8?B?UGdQS3RlZEpKYUZWNXFacXpQMnJDVmNaMlI1b2s3V2NPU0RkY0wzRDZ2VENT?=
 =?utf-8?B?MWYySVRVdjZWN0RHWHh2ZVU3L3lLQWo2RUNtcTBQUlFFL3g2Nno4T3RiTDNW?=
 =?utf-8?B?RTduWHU3VHl4Q01nR09vTVd0SUpyaC9UbmhyS0RrQzMrY05Dem5HazMxYkJn?=
 =?utf-8?B?SjRWQURsc2VRR0QrTVFYYVNCbnVMeU82MDdvNGJWT3pOUFY1eVB0OFphMXFU?=
 =?utf-8?Q?sPS3HRzATWTk2+qBuU?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f81f8496-947e-40e5-916b-08df5222a2e6
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5320.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 16:21:22.7715
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: i87g7BpouAX0Xe8+6lTUjFVoCK2RLhUJlClte5EbS1AuQV8oMzN+e4rrhM+2C63m
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6783

Hi Reinette,

On 12/1/2026 10:51 PM, Reinette Chatre wrote:
> Hi Babu,
> 
> On 11/11/26 2:43 PM, Babu Moger wrote:
>> The resctrl filesystem needs to track the supported kernel modes, the
>> active mode, and whether the backing group's CLOSID and RMID are assigned
>> or inherited.
>>
>> Introduce struct resctrl_kmode_cfg to represent supported kernel modes and
>> their configuration.
>>
>> Signed-off-by: Babu Moger <babu.moger@amd.com>
>> ---
> 
> ...
> 
>> ---
>>   fs/resctrl/internal.h | 27 +++++++++++++++++++++++++++
>>   1 file changed, 27 insertions(+)
>>
>> diff --git a/fs/resctrl/internal.h b/fs/resctrl/internal.h
>> index e62a277dee85..38aa0c0cfb7e 100644
>> --- a/fs/resctrl/internal.h
>> +++ b/fs/resctrl/internal.h
>> @@ -314,6 +314,33 @@ struct mbm_state {
>>   	u32	prev_bw;
>>   };
>>   
>> +/**
>> + * enum kmode_state - Kernel mode association state.
> 
> Could this make clear that the state applies to one ID at a time? For example,
> 	"Source of a CLOSID or RMID used by kernel work"

Sure.

  * enum kmode_state - Source of a CLOSID or RMID used by kernel work.
  *                    The state applies to one ID at a time, either the
  *                    :qCLOSID or the RMID.

> 
>> + * @KMODE_INHERIT:    Inherit the CLOSID or RMID from the user task.
>> + * @KMODE_ASSIGN:     Use the CLOSID or RMID from the backing resource group.
>> + */
>> +enum kmode_state {
>> +	KMODE_INHERIT,
>> +	KMODE_ASSIGN
>> +};
>> +
>> +/**
>> + * struct resctrl_kmode_cfg - Kernel mode configuration
>> + * @supported:	Bitmap of supported kernel modes.
>> + * @active:	Currently active kernel mode.
>> + * @ctrl:	CLOSID assign or inherit in %RESCTRL_GLOBAL_ENABLE_PER_CPU.
>> + * @mon:	RMID assign or inherit in %RESCTRL_GLOBAL_ENABLE_PER_CPU.
>> + * @rdtgrp:	Resource group backing %RESCTRL_GLOBAL_ENABLE_PER_CPU.
>> + *		%NULL while the mode is not selected.
> 
> The initializer in the next patch initializes ctrl and mon to KMODE_ASSIGN
> that matches the default the user sees when viewing info/kernel_mode.
> Considering this, should @rdtgrp not be initialized to point to the default
> resource group to make the initialization consistent so that resctrl_kmode
> contains the defaults of user configurable parameters?
> 
> Doing so will enforce the requirement that resctrl_kmode_cfg::rdtgrp
> not be used as synonym for resctrl_kmode_cfg::active that we discussed
> in

Sure. Will do.

> 
> https://lore.kernel.org/lkml/f7a56c83-b732-4959-9f31-6273d25963d1@intel.com/
> 
> but this series does not consistently apply.
> 
> This should also simplify the info/kernel_mode _show() handler.

Ack.

> 
>> + */
>> +struct resctrl_kmode_cfg {
>> +	DECLARE_BITMAP(supported, RESCTRL_NUM_KERNEL_MODES);
>> +	enum resctrl_kernel_mode	active;
>> +	enum kmode_state		ctrl;
>> +	enum kmode_state		mon;
>> +	struct rdtgroup			*rdtgrp;
> 
> Looking ahead there is one more RESCTRL_GLOBAL_ENABLE_PER_CPU data structure:
> the cpumask that tracks which online CPUs has RESCTRL_GLOBAL_ENABLE_PER_CPU
> enabled. Later patch adds that to every resource group (rdtgroup::kmode_cpu_mask).
> 
> A system may have many resource groups (num CLOSIDs x num RMIDs) and with
> a large NR_CPUS a struct cpumask can get large.
> 
> It seems wasteful to have a per-resource group struct cpumask when only
> one resource group ever needs it.
> 
> Could the RESCTRL_GLOBAL_ENABLE_PER_CPU mode properties all be together here
> and also include the cpumask on which the mode is enabled?
> 
> 	* @cpu_mask:	CPUs on which %RESCTRL_GLOBAL_ENABLE_PER_CPU is enabled.
> 	*		Contains only online CPUs. Empty while
> 	*		%RESCTRL_GLOBAL_ENABLE_PER_CPU is not active.
> 

Yes, this can be done. However, it changes a few other aspects of the 
implementation as well.

With this approach, we would no longer need:

Patch 11: Add support for hidden resource group files
Patch 17: Control visibility of global per-CPU kernel mode group files

The remaining challenge is finding a clean way to display the CPU mask 
when RESCTRL_GLOBAL_ENABLE_PER_CPU is enabled.

What are your thoughts on handling that?

Thanks,
Babu

