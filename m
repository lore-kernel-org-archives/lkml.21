Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796941443;
	b=Y6HM2LX/t//p0jsQsuJf3LVSzpCcit0I1Nn0c18oRcDrK30xQYrmyhY+fYjHXWMNQ7KV
	 41noJ6UF/PF/XDMvRvWf72WMtcBAew1uuP22MHDra+01Bq6xyJKNvmazoZjh+DbShfCwi
	 sisLXYRTBVRbzKK4amstCxwlzQiACp8bk5LsHowY/+w4ImKzEVMe/7rN+QAqHBqDIycos
	 sITqDKjGt5ZTE/9utxZ00oepS0NzBiu3RZBg/iIYHVrhochO8lX+uSygF9FgO5yC/RIU8
	 mA8RwGDSSEwhBDGV7cLgIYSGolL0vg3AaxdhU3KFG3JomyySkhmtp8IEeR9W8RfQkzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941443;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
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
	bh=OoH3zvmHmIABZTga1bvgffRz5L2YCMbBYgU49EL0KPk=;
	b=Ao/8WOhzFkXN59MeNC4C0iLA6kwbOiSO7xnr8GlSf9W0XX8zQXVLYue4pwcXQvS52jiI
	 tHXlNTFtbhtzq8PyDoc2ijeLPbAD9Wd1EdrPb64A75ARJhuRmKdPZCr0wUjS+cxGbkqd9
	 c7CaEbvs5XrL9b3adSEffhxOmNfMw/m388OkkraN8UHqJrzqq88e0A/OTMDKU49zJcsPi
	 4ahKBXywFT1QV57xS3JEpjLakAJdx4ekQNCOyN9y0SQV52f5M5lAjVxTtzKfzV53JFPW6
	 vgzsNeWRSvRikOixdfUuDHLOOY6kSn28t1T+dZ/PrUZG1CdzrrYvAAqxQwrA0w00oOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1IWv7rtx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.41
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012041.outbound.protection.outlook.com [40.107.209.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1277606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:24:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1277606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1IWv7rtx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YVcRNtUDRAE1yfZ3rvFq7jREQXbatfoef1wuX1vhrTft7UhwfHOresPShZf8W/2+CXivQFa/RjP9/fyWK91w2Q0AYGsRZDRWHX1lIOLwiJwMiUCFAcrCN36Dj1NH37kjk37dPBl1xjnQIr/yU3MdUAiy/qMWDmKcsQHXb+UWEYv0KqYrkQgvyXi1bmXfydOen3NBfKjPMfAZHRVD/+LCk3m3lZmxd6i6jbySvs0FEH86mbf6QTbm1iRJ1RBcUrd/6p/cTJrf4nqdjXFnAziERq7P7Su2CacYnA1yn6Uo2Hj/tq/20OmmsIZ8ae/DUKB7vBekPaRmkEVtwmy+ZLYrUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OoH3zvmHmIABZTga1bvgffRz5L2YCMbBYgU49EL0KPk=;
 b=Qs3H07Kmb6NLagMrLt5voYCmLqzSQoiUoJKovsUif+UAhB34MoRV45YubuyEnP+1+FWB/IlKNy3G+M3aY/f5C7F2Vtii22tskQ28qI+gXNu6R71JIPzxpSiQ469Ee/5ADjCF7pQsulbA0G0Pn7VPra1YGZ34C/IIrP1gB37pQGR0xgUZct3L6GC50V2iXGzVUMjk2IQ/LhK5wUiZuJ8v6A6fSz60s+qmxqgpVgAKtpMqJPWAGBX3Po9m7qwMs7RZrt7P/y/xl3OW6bF1C8HZx/vxuRstieTc0FW0f1HnlrT7Kt+uVvF466CjFDjSSXOPVXw+oftvW812P8oQKtdHWw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OoH3zvmHmIABZTga1bvgffRz5L2YCMbBYgU49EL0KPk=;
 b=1IWv7rtxbvcPAhUsWCflfFN3Rt+FQaptV2cAOgIb4bBwLCV0Vg9RlllgR8GMHnj+XTgneMypMjNoBv1U53ygI7Dg81QkkV1bC4QAwABJ7yQYjFJEcmBody0Vc+FaYnIhEnz7lOAPsvopfhwe7nZkyjWV8T40YGcEcOu3017R5dk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5320.namprd12.prod.outlook.com (2603:10b6:208:314::17)
 by SA1PR12MB5658.namprd12.prod.outlook.com (2603:10b6:806:235::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 22:23:58 +0000
Received: from BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1]) by BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1%3]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 22:23:58 +0000
Message-ID: <9d2164aa-b7dc-4d78-8057-f86dfd07617b@amd.com>
Date: Thu, 10 Dec 2026 16:23:55 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC v3] arm,x86,fs/resctrl: Generic schema description Proof of
 Concept
From: "Moger, Babu" <bmoger@amd.com>
To: Reinette Chatre <reinette.chatre@intel.com>,
 Babu Moger <babu.moger@amd.com>, Tony Luck <tony.luck@intel.com>,
 Ben Horgan <ben.horgan@arm.com>, James Morse <james.morse@arm.com>,
 Dave Martin <Dave.Martin@arm.com>, Drew Fustini <fustini@kernel.org>,
 Fenghua Yu <fenghuay@nvidia.com>, Chen Yu <yu.c.chen@intel.com>,
 Jinjie Ruan <ruanjinjie@huawei.com>
Cc: Borislav Petkov <bp@alien8.de>, Thomas Gleixner <tglx@linutronix.de>,
 Dave Hansen <dave.hansen@linux.intel.com>,
 Peter Newman <peternewman@google.com>, "x86@kernel.org" <x86@kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <b06e1fc2-87f1-4004-8102-c8cc8928345c@intel.com>
 <b63d0868-68ad-4635-acdf-7a80adfc1346@amd.com>
 <e7888a66-6f8a-4688-8060-dcfdb4e892a3@amd.com>
 <4fae6b67-1bab-4c22-af5b-e251e2d40fda@intel.com>
 <849ea1c6-3371-4dce-b8ed-b4383ee7d1a0@amd.com>
 <c7fab4fa-dc17-4cc6-a3b2-eec259e1327f@intel.com>
 <4b7db855-8292-4d51-b160-3812289d44c1@amd.com>
 <6c8b76b1-ee7b-4c38-afd7-f012629267ee@intel.com>
 <1eb6499d-1b9e-4817-b53a-fd45b9d61d71@amd.com>
Content-Language: en-US
In-Reply-To: <1eb6499d-1b9e-4817-b53a-fd45b9d61d71@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DS1P221CA0001.NAMP221.PROD.OUTLOOK.COM (2603:10b6:8:451::6)
 To BL1PR12MB5320.namprd12.prod.outlook.com (2603:10b6:208:314::17)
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5320:EE_|SA1PR12MB5658:EE_
X-MS-Office365-Filtering-Correlation-Id: 574b9872-1a8e-4616-932f-08df570c48b6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|22082099003|921020|18002099003|261022075727099003|10067099003|56012099006|261022105027099003|261026140227099003|261021123027099003|261028144727099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	I1UObmJMXC9mBSXQCzxYK6PCGl7Z1DCjdQyOPNg5vCrDSwDMJ8I3assqhYe3uWQZ6+58Zg/ULE+T+Np44RFUtzSlIiRN47nkx+Xcq/VQAkwkz//kFRa65Z+NK7SrouChCMZsnwY6oh4It4sybzzzsl9G6IJYuiZ0Gfaebwx7nqWkp8N70bW0/NE2q08WrOTIdHyaxUWdLghLBDY5J6+2UwFummqp3AoF9SOhFZRKdzf/IwhND2EZbtuBW6bz6uvOYYDWanwJPjecPZmw6JI2mpMvxK8Rd5Gms1knHS294tygPAaD8CVaqgvOYLmIse3fpagA405IFSN3LAtXBLxwWuHFini6MtolFeguomQ6BGlPB5AxsoCklynjmzVwwcXl593EOkOpbWfcfvXQF985mYQmdGf76Svn2An82waeu3lOSh3gN+RH0Icl9xeGgLYHHbHemF7bb43eJ+oRAwJxyjNNYPSYXlPEV98I/+NXT84CJyjin7igc/soiYB40/3cE9VoyRwlTiwpTNVNaPWh/Rbt0W0mGKfU3FWTdgIh9hvyM/hn4CQASUCESILwDX2h4+j5IEz+fFLBDJg/IAUmpas2T3zu0MM9DoJACExLJSKicjOwuEoGIZVN/HtBcoKQ5sNqP7ywXs8KxVvsOc4Zrw5siNXM+Pw367cfi1Ob2R0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5320.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(22082099003)(921020)(18002099003)(261022075727099003)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261021123027099003)(261028144727099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(11063799006)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cVJKRmpqazdqZHR3QU9vYlJTRFNlNWJBZCtaZkRSTWJMWFUxZVpZZHhsSnlV?=
 =?utf-8?B?a0tCWnpub1hnc0FTUmtlOXMvYjdaeGRPcXF6a2Y1bllHNXkxSFhRa1hXMDI2?=
 =?utf-8?B?eTBaK0c2cDBCUGZNWDVVQ0xzSTl2dnlnalJJQ0x1K2lKNDNkYWpCd09GNk9t?=
 =?utf-8?B?MzhiM3E5V3NVSGcvRmNtMTY5YjdWT0FzbUdrcWtLSWJMdVVkbWovUmFqQVlL?=
 =?utf-8?B?QW5lVlV0dUR5eW54NjQ0SGZWcnNNcFpZVUV2NlB3b01ybWFzTUkyN0wwZUxP?=
 =?utf-8?B?VVVFYitVUllLQnpzUzJ6Rk4xZFpEczliWVhCV1d1aXBVODBmeWZvcU5XTVRT?=
 =?utf-8?B?VWtPMHNPY2xmanZNYmQwSUdWQkFsRzJtSjlGamIxK1pSMWFPUXJXNTZtVHNF?=
 =?utf-8?B?ZmRlQXlqRmNZQTFqR1JIVGluRWNGbFNSU2x0RHNPZTNCMmdwQUw5THBNZGZ4?=
 =?utf-8?B?QnN4UkZSbmpPK1JzYzdubG9MNmhyM1BRLzlGejNSNHZDR0JubFBHUFkzeXp6?=
 =?utf-8?B?UkhPRXVuckd5ZnZUQnZ6M2FHOW5ISHgvYzBOR2IydVRrbGpncWE3VFFFaHdB?=
 =?utf-8?B?VE5yNmtnK01FR2w4ancwWTd2Yk1iQzNzZUpGK29idmxTQTN5TjA5bVB3VkxR?=
 =?utf-8?B?eGpJNEFGaGNtelBub3p2S0RxdlV6b3B4eklhUFk0WnB0R3hNYzVTaVpycDY2?=
 =?utf-8?B?UFNmenVoTW8xVmdXQVBLbkZEZHlVUGtWMU1WUmJ4WmpsT2ViS3A4bUR3Q3g0?=
 =?utf-8?B?NFQzdHYzN21kbG5SY2J2bm95VVNYcDFjbWI3K2czL2l4cFZ6K29ZcS9vdjIz?=
 =?utf-8?B?cVdOYitLYWhRSjJ0TWtvTGVtRTh5anFPdE9IVkFPS09nM2FVaWdXUldlbmdW?=
 =?utf-8?B?NUIrY1ZJZ0Z0cVBYWWNjbFRWT0VQOE1kNEF4eFNsREROeWxLOWxVamZtdmZr?=
 =?utf-8?B?V0hVYlpJTDFsN3JPWDJCZlo0VkJNbmtSMk9tUG1CNDFIUUVEOUdhNnFpNFB3?=
 =?utf-8?B?NkpITmE4Ymg5VURGVWwvSithejhNdnltZHltSXF4S1Q1WklTc09BQzNZTEVa?=
 =?utf-8?B?Znl6VmZYMG4wVGZyRFlvaElTRVQvbG9IM1pJSUR5TW15T2tCMzNsZ3lxTmdK?=
 =?utf-8?B?cDJZQVAyYnpvNnEwZWdPTVNJejFvVkRGcXJDejZqZlB3TmRyYjhPRDJOUGdN?=
 =?utf-8?B?TXNwMGliSHowZVNrSEMwOFdKVVMrREdPVU9vS2s0OHN6bmFScmwrNXN1MlFw?=
 =?utf-8?B?SmdLRzNaVGlwOCtUNyt2TlRycXkzS1Y1azVBMDZKMExCTlU1SHZZSi9PbXZp?=
 =?utf-8?B?Szh5QStnMTR3eEZXeVg4TE1MMmUvOFh3RVI2UGxoWFU3YTByTG53SXRFbUVa?=
 =?utf-8?B?WEM1NXBaOFI4Mk1PM25LSCs5ekE5NytnZ08vdTVFbUtER3UwZ0EwWDgzdTJq?=
 =?utf-8?B?eDdWNUtSWVU3YXpmSmovRFRLTWlKL2U5MVJYTWdEaXRWRDA5TFM4djNZb2pP?=
 =?utf-8?B?VHpQTFJUM21qMUZqbjY2OEZQMm1iU2hrYmRVSGY5UlFtckpEaDJ4VWJFQmtX?=
 =?utf-8?B?VG02RmRyWklXZDRrTnplek43dGw4L3VwOHkwczJaOGJhN2VqSDVwbGRVc0dL?=
 =?utf-8?B?T1B6QldSdmdGNFVNSUFDWU1LWU5uRmxyT2Z1YkJaWVUrYWd3UFk0RHJkbHll?=
 =?utf-8?B?L3pUYkdwaVBNeWI2K0wrVnBDL3UrN3VwZHZsSGw0czBQNXJ4aCtCcGhLcTFy?=
 =?utf-8?B?Zm5VSXA3ZC9VVmFyTDVLODJ1aVBYaVQ5ZmlRbEdnOUlPT1ZDT3A5RHBvTzBT?=
 =?utf-8?B?R1hnWTBQaEJTZk5Qa3ZBUUVKNmNPTUJwekE1Q2FDM0RWbEpiblJVRlBjNlQ3?=
 =?utf-8?B?cFpXOUlBaHFwRkVERXZUbnAyUDh4NEpPZkN4QS82UGR5MzBManNTWTVLdVhj?=
 =?utf-8?B?KzB1Wm45a3E1NmRkc0Y2M3krSFc5LzFrdzRKYnR0dys5aklqOHlKSWM5RzY2?=
 =?utf-8?B?SCttWlJ5cEwxaWNXbUNDZTFsR2IwTHg4Y0xENUFZQlJnY0NydmZMOSt0WmZ2?=
 =?utf-8?B?ZjlCeERlZGtDaG40TjJ6aVRYUHpQNHY5UnBrN2VybWR1cnMzd1FSSDEvck9D?=
 =?utf-8?B?SUlyQVRPd09TcWIwbmhBaFZUMkc4c2taNEtlRWJlVjZ4MEliRHU5VFFLRGZB?=
 =?utf-8?B?OEptYkV3U0k4WEZOSlUyMjEybzFpU0dub0tDVkJtNnNQZjZmN1pVdmxSKzdK?=
 =?utf-8?B?VFp1bVVaYjhUWmNDcndralE3bjVUR003d2hDbWdIdTBzRVFjZThWVUpVQ3V3?=
 =?utf-8?Q?UmO4b4qvJoISDTtRJe?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 574b9872-1a8e-4616-932f-08df570c48b6
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5320.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 22:23:58.4096
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mAbrghv/CDm3kyufn7uB/f4lU/lQYd4Oa9no4PPa523KA7n0quIHW4/uhq1cFYC0
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB5658

Hi Reinette,


On 12/10/2026 12:19 PM, Moger, Babu wrote:
> hi Reinette,
> 
> On 12/10/2026 11:15 AM, Reinette Chatre wrote:
>> Hi Babu,
>>
>> On 12/10/26 8:29 AM, Moger, Babu wrote:
>>> On 12/9/2026 5:08 PM, Reinette Chatre wrote:
>>>> On 12/9/26 10:06 AM, Babu Moger wrote:
>>>>> On 12/7/26 21:47, Reinette Chatre wrote:
>>>>>> On 12/2/26 9:14 AM, Babu Moger wrote:
>>>>>>> On 12/2/26 09:31, Babu Moger wrote:
>>>>>>>> On 11/19/26 23:04, Reinette Chatre wrote:
>>
>>>>>>> One question about the naming:
>>>>>>>
>>>>>>> User interacts with the supported controls via the schemata file. 
>>>>>>> The schema name of a control is constructed as:
>>>>>>> <resource>_<resource_scope><control_scope>_<control name>,
>>>>>>> <control_scope> is dropped when resource_scope == control_scope.
>>>>>>>
>>>>>>> For GLBE, the naming would be something like:
>>>>>>>
>>>>>>> MB_L3NODE_GLOBAL if the control scope is NODE
>>>>>>> MB_L3SYSTEM_GLOBAL if the control scope is SYSTEM
>>>>>>>
>>>>>>> Is that the expected naming convention?
>>>>>>>
>>>>>>
>>>>>> What does the "GLOBAL" signify? It looks like a scope? Since the 
>>>>>> control name already
>>>>>> contains "L3" and NODE/SYSTEM scope that makes it clear what the 
>>>>>> resource and control scope is
>>>>>> ... what does the third "global" scope signify?
>>>>>
>>>>> "GLOBAL" is the control name here, just like "MIN" or "MAX".
>>>>>
>>>>> I chose  "GLOBAL" because the feature is called Global Bandwidth 
>>>>> Enforcement (GLBE).
>>>>
>>>> This sounds like the AMD marketing name as opposed to reflecting a 
>>>> property of the
>>>> resource self? What if another architecture comes along with the 
>>>> same feature and calls it
>>>> "Universal Bandwidth Enforcement"? resctrl fs is not a place for 
>>>> architecture specific
>>>> terms but instead aims to provide terms that reflects what the 
>>>> control _actually_ does.
>>>> What does "global" signify? Could you also please consider my 
>>>> question above?
>>>> Since the control name already contains _two_ scopes (L3 + NODE/ 
>>>> SYSTEM), "global" reads
>>>> as a third scope that I find unnecessary and confusing.
>>>
>>> AMD's MB control has traditionally operated at L3 scope. However,
>>> customers sometimes run workloads at NODE scope and other times at
>>> system scope. Managing bandwidth controls at the L3 scope for these
>>> workloads can be cumbersome. Therefore, users requested controls at a
>>> higher scope to better align with their workloads. That is why it is
>>> call it "Global" here (meaning either NODE or system wide scope).
>>
>> Right. To use this new feature user space needs to know what a domain 
>> ID represents.
>> The GLBE control can be either NODE or SYSTEM scoped and the existing 
>> planned naming
>> (MB_L3NODE or MB_L3SYSTEM) already reflects that accurately. Adding 
>> another term
>> ("GLOBAL") that can mean "either node or system scope" when there is 
>> already a term
>> that indicates the scope specifically is unnecessary, no?
> 
> Yeah, that is correct. We don't need another name.
> 
> I misunderstood it looking at RESCTRL_CTRL_NAME_REGION0_MAX and 
> RESCTRL_CTRL_NAME_REGION0_MIN registration code.
> 
> Just add the control to the default resource with the new scope.
> 
> +       hw_ctrl->r_ctrl.scope = RESCTRL_L3_NODE;
> +       hw_ctrl->r_ctrl.type = RESCTRL_CTRL_SCALAR;
> +       hw_ctrl->r_ctrl.name = RESCTRL_CTRL_NAME_DEF;
> +       INIT_LIST_HEAD(&hw_ctrl->r_ctrl.domains);
> +       INIT_LIST_HEAD(&hw_ctrl->r_ctrl.emulated_by);
> 
> This is fine with me.
> 
> info/MB
> info/MB/bandwidth_gran: 1
> info/MB/control_mode: [legacy]
> info/MB/delay_linear: 0
> info/MB/min_bandwidth: 0
> info/MB/num_closids: 16
> info/MB/schemata
> info/MB/schemata/MB
> info/MB/schemata/MB/max: 0=8192;1=8192;2=8192;3=8192
> info/MB/schemata/MB/min: 0
> info/MB/schemata/MB/resolution: 8
> info/MB/schemata/MB/scale: 1
> info/MB/schemata/MB/scope: L3
> info/MB/schemata/MB/tolerance: 0
> info/MB/schemata/MB/type: scalar
> info/MB/schemata/MB/unit: GBps
> info/MB/schemata/MB_L3NODE
> info/MB/schemata/MB_L3NODE/max: 0=4096;1=4096
> info/MB/schemata/MB_L3NODE/min: 0
> info/MB/schemata/MB_L3NODE/resolution: 8
> info/MB/schemata/MB_L3NODE/scale: 1
> info/MB/schemata/MB_L3NODE/scope: NODE
> info/MB/schemata/MB_L3NODE/tolerance: 0
> info/MB/schemata/MB_L3NODE/type: scalar
> info/MB/schemata/MB_L3NODE/unit: GBps
> 
> 
>>
>>>
>>> We are fine with using either MB_L3NODE or MB_L3SYSTEM, depending on 
>>> how MB is configured on the system.
>>
>> Right. Depending on how system is configured the arch driver needs to 
>> enable
>> the right control. Do not use a generic "global" name that leaves 
>> figuring out
>> the underlying system configuration as an exercise to the user.
>>
>>>
>>> Now, I am wondering what changes I need to make to my code in [1] to 
>>> have the control appear as MB_L3NODE.
>>>
>>> [1] https://lore.kernel.org/lkml/849ea1c6-3371-4dce-b8ed- 
>>> b4383ee7d1a0@amd.com/
>>
>> ok.
>>
>>>> I understand "GLBE" to control _exactly_ the same resource as the 
>>>> existing MB control
>>>> with the only change being that the user sets control values on a 
>>>> collection of
>>>> L3 QoS domains.
>>>>
>>>>>> I expected the controls to just be named "MB_L3NODE" and 
>>>>>> "MB_L3SYSTEM" as
>>>>>> highlighted on slide 5 of
>>>>>> https://lpc.events/event/20/contributions/2368/ 
>>>>>> attachments/2066/4625/resctrl_2026_combined.pdf
>>>>>>
>>>>>> I understood from your message
>>>>>>
>>>>>>       https://lore.kernel.org/lkml/9f5c1a72-90cf-44e4- 
>>>>>> a269-7bdbd0c923b8@amd.com/
>>>>>>
>>>>>> that you agreed to this?
>>>>>
>>>>>
>>>>> Yes, that's right. I may have missed something while porting GLBE 
>>>>> on top of your series.
>>>>
>>>> There indeed seems to be a misunderstanding. From your answer I 
>>>> understood that
>>>> you agreed to MB_L3NODE and MB_L3SYSTEM. Do controls with such names 
>>>> encounter issues?
>>>
>>> There is no issue with the naming itself. The only requirement is 
>>> that the control name and the schemata name must match.
>>
>> The schemata name is the control name.
>>
>>>
>>> $cat schemata
>>>              SMBA:0=8192;1=8192;2=8192;3=8192
>>>                MB:0=8192;1=8192;2=8192;3=8192
>>> MB_L3NODE_GLOBAL:0=4096;1=4096
>>>                L3:0=ffff;1=ffff;2=ffff;3=ffff
>> The email started with accepting MB_L3NODE but ends back at 
>> MB_L3NODE_GLOBAL?
> 
> What I meant is that as long as the schemata name matches the control 
> name, we are fine. We can simply add the control to the default resource 
> with the new scope.
> 
> With above changes.
> 
> $cat schemata
>       SMBA:0=8192;1=8192;2=8192;3=8192
>         MB:0=8192;1=8192;2=8192;3=8192
> MB_L3NODE:0=4096;1=4096
>         L3:0=ffff;1=ffff;2=ffff;3=ffff
> 
> 

Coming back to your documentation:
====================================================================
User interacts with the supported controls via the schemata file. The 
schema name of a control is constructed as:
<resource>_<resource_scope><control_scope>_<control name>,
<control_scope> is dropped when resource_scope == control_scope.

The resource name is <resource>_<resource_scope> but this is not consistent
for legacy resources:

* For backward compatibility all legacy resources have a default control
   that has no control name, and when the control scope of the default
   control is the same as the resource then the control schema is just 
the resource name.
* MB resource has resource name "MB" with implicit L3 scope, any new
   control of the MB resource contains the control scope as part of the 
control schema. For example, a new "MAX" control with L3 scope will have 
schema MB_L3_MAX, or a new default control at NODE scope will have 
schema MB_L3NODE. Similar for SMBA.
=====================================================================

You have provided the option to specify a "control name" for each 
control using the following naming convention:

<resource>_<resource_scope><control_scope>_<control_name>

On that basis, we could name the GLBE control as "MB_L3NODE_GBL" or 
"MB_L3NODE_GLOBAL", or use another generic name.

Do you see any issues with this approach? Isn't this similar to 
MB_L3_MAX and MB_L3_MIN controls?

The reason I ask is that we might introduce other controls in the future 
with different semantics but the same resource and control scope, such 
as MB_L3NODE_<NAME>.

Thanks
Babu

