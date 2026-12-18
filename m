Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797619436;
	b=cBclM/04nnVFl4ShARroMzDclWZ5Ara5nfSU6b7SUBy6kRWAIQFyTHfBsLaRpF6Y5cdC
	 m/GRswO6TXnRKdaJ4Si2UaaeiymiEzKpbezF1dDVadR09mWkpKYPcZWIxKe+W+JlOWwZF
	 vWuN4fMQrhcrX7bHpCzEu2a70K6nU29hLFeeXaU5ZjTUQS0QNjYMd5N1KQkjKXepMaa3N
	 qYRm5ahJFpPyHMF8opuBTeaigZ1gAbdci8TdKrzhahmwFqw3DvRuRw5jXYVgFcocm78hk
	 2pV6I++MopEz9G6ftZpIyH8LkZCFm8yefOMNFgGVPHuRzNurL4JrL5qiYhlxMRqBPTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619436;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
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
	bh=/7uf6Vj+eYZLoc1iChbHu7Jwwl15oh7KfoKsGFIRJPU=;
	b=Y2r+NOTp27FN89fcCvp9t+KTAOwY2Ftge5CipXx5/z4Vs8sXjHJZMBUbBQ8ncrczUL8o
	 wjvH2/RerAU191SvrN3Svsa32vghvw8TobXxl0RNn02KEth2SEmxdV+M1qqOE5RNk9Tg4
	 f6KKc1mjvfx7sbdtFH5NmQO4JCM+meF/qmaSvAuojYX0RJbfiumK0gkxXum7kZP/eZnf2
	 nI8lGuTkoEmqjA77+NSSLqarap4nv8gXW3Wp62fzl4+TotWRsgHQnak8FkeGhRePeSPO+
	 LGp1IkkQq4D/l4wFQ3Okqyw9BKHsxdwzEjDzEtr5gXZ2Xq9ZkjGOKp6gxZf9cfECNrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=35UObmq+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.53
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013053.outbound.protection.outlook.com [40.107.201.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 059D9606A32D;
	Fri, 18 Dec 2026 18:43:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 059D9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=35UObmq+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LfTGir1JCeuZQ7eq3KnvtifiqT/V/DWmkGuXuFHxmvyz84KDu8hivWstW0PQBe3V3Q25KYEyGhugHmWvwKX2EBp0hLW9P7PS/cyq2TCW5M/J341SLA1Jdt9qjt99Df5M+nV7GrUAJ+zAbxhhrhDTYgm/dJ3seFuEpcZxMl6EZPmAQnkCR3bIrK5rRC5lCjxU2HmaPCOWopkODx6wgs45Z/+Rv/1tLS0dJtQlhgeaO1N8pR/GuCiuWQooEksgNg9AnBY9Hj8MXQOqdUGevELAeQcxBU188sbU7e0zUEwfUD9kUiGs5z/uOvfICfx+bKmur+JyvOGbEIDYXWvc9eIR+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/7uf6Vj+eYZLoc1iChbHu7Jwwl15oh7KfoKsGFIRJPU=;
 b=ohhlV1Vjq2PY2zbsYL3hN1iElxUcZH9eEL+EZsP5dgCJkLQLGCh1VI+lW/Seql3RaoxiYJrFSqYlqZVvvdu/wuUMYQYqbCJeiYTTZiHRFbXFjV16jIaaNZtCorFiCpoX2N+YWpr6NzWFyg2fTwXHM12c42uVjQrE7fw6G7K+RzEJTdqAbaiu/Zbns0NO4LeC58sdwSzPQkpU1pR/qCJ5yBzd/0+YCeUDz3pTzEsNv3DrcFps+ikQd9eSaH+lxGWDt8ZM21iIFxW600u7PAfWw7QkfkuFjk/INBkPgm5ztF4AMIJgH73JPU2JG2jCR3zL5Ndos18C8Q3vfcTBoD/lzA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/7uf6Vj+eYZLoc1iChbHu7Jwwl15oh7KfoKsGFIRJPU=;
 b=35UObmq+UlYx+cjhGXPPpnN+msRnbw/wiNE2bBxzsHh+vvzxKS9t3kSg6KTgtivFawb/AmYkRximxwAHNoSb4QSOBptGMYEc7uebB5HOSGUAVf07/uk5Lrvh9Ao2Js726zuS3o3s3wOCextxjRW28D5hrIZlwWsHn3rlYsuVn1Q=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5320.namprd12.prod.outlook.com (2603:10b6:208:314::17)
 by SA0PR12MB4462.namprd12.prod.outlook.com (2603:10b6:806:95::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 18:43:52 +0000
Received: from BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1]) by BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1%3]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 18:43:52 +0000
Message-ID: <f298490e-9eaa-4cda-aceb-9ff8db2925dd@amd.com>
Date: Fri, 18 Dec 2026 12:43:47 -0600
User-Agent: Mozilla Thunderbird
From: "Moger, Babu" <bmoger@amd.com>
Subject: Re: [External] [PATCH v8 00/20] x86,fs/resctrl: Add kernel-mode
 (e.g., PLZA) support to the resctrl subsystem
To: yunhui cui <cuiyunhui@bytedance.com>, Babu Moger <babu.moger@amd.com>
Cc: tony.luck@intel.com, reinette.chatre@intel.com, ben.horgan@arm.com,
 bp@alien8.de, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, x86@kernel.org, Dave.Martin@arm.com,
 james.morse@arm.com, fustini@kernel.org, tglx@kernel.org, mingo@redhat.com,
 dave.hansen@linux.intel.com, hpa@zytor.com, fenghuay@nvidia.com,
 kmehltretter@gmail.com, arnd@arndb.de, rppt@kernel.org,
 dapeng1.mi@linux.intel.com, elver@google.com, enelsonmoore@gmail.com,
 luiz.capitulino@linux.dev, seanjc@google.com, binbin.wu@linux.intel.com,
 ewanhai-oc@zhaoxin.com, nikunj@amd.com,
 ricardo.neri-calderon@linux.intel.com, ashish.kalra@amd.com,
 peterz@infradead.org, thomas.lendacky@amd.com, superm1@kernel.org,
 kim.phillips@amd.com, prsampat@amd.com, prathyushi.nangia@amd.com,
 darwi@linutronix.de, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 eranian@google.com, peternewman@google.com
References: <cover.1797449633.git.babu.moger@amd.com>
 <CAEEQ3wkUHoo6XKvyGG=aE9sumOD5AB_8jH7=PvuuJG+q2JGQ6Q@mail.gmail.com>
Content-Language: en-US
In-Reply-To: <CAEEQ3wkUHoo6XKvyGG=aE9sumOD5AB_8jH7=PvuuJG+q2JGQ6Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DS1PR04CA0022.namprd04.prod.outlook.com
 (2603:10b6:8:243::9) To BL1PR12MB5320.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5320:EE_|SA0PR12MB4462:EE_
X-MS-Office365-Filtering-Correlation-Id: 82277637-aef2-44b6-d735-08df5d36dc4f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|22082099003|18002099003|10067099003|261021121427099003|261102124527099003|261102123227099003|261022113327099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003|261026121527099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	hrhvqP2u7Ik/jis9hq6hm+FtNRvN7Y0mMIJrrBaL/iWvve4xRLhszgvXexYz3M7iyTMKr35jRC/Q80R0Yu7iX1CIiulLtvNvyxyk45ntBWER1ymioDbMR6VkfN7IUDp2bhbXV9DRSweBJ12R9tnxPgI1l97prMk4lzHASAQHiSUi0WEw0jIvvvBDQXQp8PT4ygigdVFCWLm5WYEDZCYLDIMxBfWUnNyFaw3lBGIBtycSJglF7aSNmhcHKa4VPlr2sjsuZL/DMqLAU+kTHegI1ZCQoHX9ayT6Aai/B4732cadiUT8Vmg1uQerC9iJdEHBtjqU9dgDHsI4O1yC6JTlWtoi4d2HncfBzG5C7N6ku4ciwJ0HGB01bz8fxYXZg9cueFRaHSkUXFqMCqmxBhA3uJUvIGt/kPw2aQTccy1sq1nCtcNTi6vM3fWQ9p1AR2TcmFlThWaqytjUOkd+3Q9DEVDxjUptQUTRjOCHyLQVeLUS+B62tKqbZfyI/s3XXlOTpCe4gq6Mc6zvM2JMrGJuVBEeKEbIbLvRECSCc+4Yn2H141+t5lYPE0UmGqE7jouGhdAMt74pWEqnkbEVz+zS/JWNnhx6xX60Muka/XtfiXBhpqiHRKweMfFBxyMLTjGY
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5320.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261102124527099003)(261102123227099003)(261022113327099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003)(261026121527099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UlVEWFJPU2NWZEJ2Qkk3QW8xcHl6OW1jQ3VXZmNHNkdaa2toeG9CL3loWmNx?=
 =?utf-8?B?YldIUmRiVXFOaFdzZStwcFR2eEhNajVSdkJCSG1TYUN4aXhnNW5qUFV6b2Vw?=
 =?utf-8?B?Z3NZSWxEalNKQ2JaemQ4YjJ5SW4veGwrOFh0bm5JNTViV09jaU8yYmhYeXFI?=
 =?utf-8?B?eWtSMUlMY1h5citjeUN6dmpBNkh4a1lHUGd4TkhMa0pOYnN6QzBwVExnWWth?=
 =?utf-8?B?MXBUTEZLQlZYRld2TWp3bEZ4VXNZWTkzVS8reFc2R09Ed2xVbXNGZTJsS2Rj?=
 =?utf-8?B?SEZpc2lzZjdFQVhMNHNxaTZaWndNd05lQmwvRkd5eXV6bmFpVStPSmN2VlBo?=
 =?utf-8?B?TUN5bzFucnZXS1hCNTdXWW1YbzFjZTdBTEoybjZOVzVmVVpqUzhTOFlVNlpL?=
 =?utf-8?B?SjlNZnhFekJ0ZHhFc0R0VTNiNnFKYkM0VE44dk5PT252Yy9xdzYrNjVuS0U0?=
 =?utf-8?B?VTBqWThYaWtuSTFzWHFYckRrM1BadG9BK0ZPbkZVVis2OGo1eUhhb1dHRUlq?=
 =?utf-8?B?TEE4WDRTRk5kK0FaZDJrcTRaRXNuVlQxOStSVnRGMzd2SWl2R1dHZnZuZ0U2?=
 =?utf-8?B?YkRrN1dBV0lLVlFJc0p5eUNBendlTkNmL0k5OWdWQjhKN1JWclY4Q2dXUkxw?=
 =?utf-8?B?NGhqLzRDaUtoOGltRWZVZmRIR0lzY1ZjK3ZzQmppRTZhZkhWZXZzSEVUVFll?=
 =?utf-8?B?UTVWTXpVU2J6ZkRmVUJYeGlrMEpOR3MvSDFGSk5qcVFJY1ZudFB0OFUrT3Ja?=
 =?utf-8?B?ZzZsaSt3R3kxRHFMcFZHMUFxaUx0MWF6OG1md2wyRVpoV1dxRUNqeEJmMTA1?=
 =?utf-8?B?K0NPVExkZTI0QUc4UUNGdmgxODBiZ1Awa2l1VCtGOUZiMGY1NVdveERVQUZN?=
 =?utf-8?B?K2NrQ0NwK1RmcU9NZjUzSUFpSkhtY3NSc2dFTDZFejJyZm9QcU14bzNwb3Nu?=
 =?utf-8?B?MVI4RHNyRGg2d0dZRnV2S21LcnRpc1V4SEF0Mkh0OG9vRDA3V21iWjhUbTVE?=
 =?utf-8?B?TTZaL2JKemJMUzNQNG5PZFFpWnFQTFdlRE5vRzZPTG1nRUNBdTZDdXp0Tjc3?=
 =?utf-8?B?Sm5FL1RFMjVwM0NxeVRnak9sN1JFZHNRbGU2NU1LMTVOZmNXRTRXSDl3NXR5?=
 =?utf-8?B?bExjcmFjeHdjcWhyc09YcVpUekdvQ2V1TFFrNkM0NXZydjZ6NXNPa0lTdTRw?=
 =?utf-8?B?eDJZVUdWZkZ6S0E0Qi9IdEFuNDFXcms5dDIwZk9uVHA1SDJkNHZDb094Vkpl?=
 =?utf-8?B?bWRuTVpMYVVlWU5mNlltRXEwTHd4YkNtdUx6V2hiRVo0eVdoY25WdWxWaU5y?=
 =?utf-8?B?K21FOHhhNmJ2UlIveFpCSEg0Tkc4ckw4aEJJVmJlVXhicFY1eS8zbHNuTmFw?=
 =?utf-8?B?TkVuWmxHTHQvdWkzeXh6bW5oNEpEK2pHU1phLzB3ckpWeUVLVkIvNlJ5R0tW?=
 =?utf-8?B?Y05LdEVucnlSZXpheVpWQVcwdzRVVGtqcGtia2JOMElkakRkbUFSZWZWUG9h?=
 =?utf-8?B?RjY5a2xZVTdCQzhkbHdFazlUaVh4ekwyOE9yMlBqdGdYUWpnM1o0cWVpMVB5?=
 =?utf-8?B?akdJNlJKM0lFaitXbXhyTUZZVWpnNG9RalBnaEUvdjczRDFsdlFEQ2NNdy9z?=
 =?utf-8?B?MnZvcHkvNEpMVDYrS1FjdXJSVUtuRkRhZkpzb0ZWSGc1OU1SU2RtRGx0Tzk3?=
 =?utf-8?B?ekNtVXJ4YXB3bmZha1lLRXY3TUtMM3gzM0JBUkh6QWtoeHVvalEvbFJGTmJ3?=
 =?utf-8?B?YmZQWXppQzB6ZXd4RUp4S0U4WFdneFFtRE9OV3BEY3o2SnZRdEI0UStpTFIz?=
 =?utf-8?B?U2Z5T3VYM0xqUkxFeVUzRVpiMUdqOXJhYSt6TkJ1cDdUbXZEejhPREN1NVhm?=
 =?utf-8?B?Rzc2MjBGanhtcHBTeXdUWXFFUU5jT3J0dzFtTmgvQmw5d2o5b1VPY25KbGdW?=
 =?utf-8?B?SkpFMlFmbjBlQWhvWXF1SmNHVzhiY0U1VkRXQUhYbkhOWnVTeWNTaHR0cytu?=
 =?utf-8?B?K1JkWVh2MkEyVjRSdkRWQmtNVUdOSnBDakRNYW9COEtNUVhQZWhkYms4dllB?=
 =?utf-8?B?M3NydENVZ2p2N2xHRTZFM1JpZkh3cUVQMjd3ZWpmMTdaZzBvN1Zpc1B5WTZo?=
 =?utf-8?B?RFErMWFJaXg2QVcwNEdDVzZSbGFqUG9KUmFhalNEQldOQzB4UmFqOGNLQ0pR?=
 =?utf-8?B?ajhKcm11T2RnOGFTVWRGSFpnejE2SkNvY3BXUi8reUpBVzEycTJ5NVhkbjAv?=
 =?utf-8?B?Z2lnUDVEUkJBdXIxcEhuM2tzTzFEU3g1d1lNTFVLSTRXa3ExYWttRWl5WGUv?=
 =?utf-8?Q?Rf1iyVSXpvJrATyj/A?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 82277637-aef2-44b6-d735-08df5d36dc4f
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5320.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 18:43:51.8890
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: roPayKmd0wOMAfGvkm4Aqh8H2j7X+OojkZDufzi/zIbM3nZG4KOE+oKVUh3+1vtT
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB4462

Hi Yunhui,

On 12/17/2026 8:25 PM, yunhui cui wrote:
> Hi Babu,
> 
> On Thu, Dec 17, 2026 at 3:34 AM Babu Moger <babu.moger@amd.com> wrote:
>>
>>
>> Hi All,
>>
>> This series adds support for AMD's Privilege-Level Zero Association (PLZA),
>> which allows the CPU to use a different CLOSID and/or RMID than the ones it
>> uses in user mode while executing in kernel mode.
>>
>> The implementation is integrated through a generic kernel mode ("kmode")
>> framework in fs/resctrl, enabling future architectures to support similar
>> functionality without requiring changes to the core resctrl code. The
>> intent is to provide a common infrastructure that architecture-specific
>> implementations can hook into, minimizing future resctrl core
>> modifications.
>>
>> The features are documented in:
>>
>>     AMD64 Zen6 Platform Quality of Service (PQOS) Extensions,
>>     Publication # 69193 Revision 1.00, Issue Date March 2026
>>
>> available at https://bugzilla.kernel.org/show_bug.cgi?id=206537
>>
>> The patches are based on top of commit (tip/master):
>>
>>    7e22d14989b0 Merge branch into tip/master: 'x86/tdx'
>>
>> Any feedback is appreciated.
>>
>> Background
>> ==========
>>
>> When memory bandwidth associated with a CLOSID is aggressively throttled,
>> and a task with that CLOSID moves into kernel mode, the kernel operations
>> are also aggressively throttled. This can stall forward progress and
>> eventually degrade overall system performance.
>>
>> Privilege-Level Zero Association (PLZA) allows the user to specify a CLOSID
>> and/or RMID for execution at Privilege Level Zero. When PLZA is enabled on
>> a CPU, kernel work at PL0 uses the CLOSID and/or RMID from MSR
>> PQR_PLZA_ASSOC; otherwise, the CPU uses the CLOSID and RMID from PQR_ASSOC.
>>
>> Here is the generic scenario:
>>
>> While ago, a customer reported significant increase in softirq CPU
>> utilization was observed on AMD  systems when memory bandwidth limits
>> were applied using PQoS. A network-intensive online workload was running
>> alongside a bandwidth-limited offline workload. Softirq utilization
>> increased from approximately 10% to 30%.
>>
> 
> Could the increase in softirq CPU utilization you mentioned be due to
> RX softirqs running on the same CPUs as the bandwidth-limited offline
> workload? If they run in the
> context of an offline task, packet processing can inherit that task’s
> bandwidth limit and take longer. In practice, deployments that pin
> online and offline workloads to
> separate CPUs typically keep RX processing for the online workload on
> the online CPUs. With that setup, I’d expect this kind of throttling
> to go away and the benefit of PLZA
> in this case to be limited. What do you think?
> 
> Apart from this softirq case, have you seen any other workloads that
> benefit substantially from PLZA?

I do not have any additional workload examples, but I believe similar 
situations could occur with other workloads.

I agree that pinning workloads to separate CPUs reduces dependencies 
between them, limiting the benefits of PLZA. However, CPU pinning is not 
practical in many scenarios, where PLZA could still provide benefits.

Thanks,
Babu
