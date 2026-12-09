Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796781568;
	b=xULFYBIKigubG7YfAnmVMqgrm8IR1R0CIcLx3u++iwPnkQza2pSZwHMcSXsXBL/rI5kl
	 DWiQzJYEWFH0tjxnAI5yn6qh3yZADBjql2t7i0su9WfPJ6p3JN8xYpK2swL3grNCw1YCC
	 RKnZ6MfYpP6JEJ+ayZ/mhOn4CUmz5IuqzO3Nq/I//emfcjvOAhpSXGkNSiWFdUOe9qtc4
	 wSCsKHpFKs/thCSuo3J/RhN2UeXlw2P7d7W4rkHk7IhpKJv8UqPg33fpYAm7UoSM7whh3
	 VO8+DPtRjIMkYs8Elr1oOaLSp/DN6+EvBP4Z89ZPOR3Kj4sDOXK+tYSdkbYsuiHg21Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781568;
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
	bh=3VY/79f1oaJ5pXQqHxYPvl5g2MUEHPAAyuPoi1wrrnU=;
	b=xPHqwppxnDN+qwrjDw9Qmlym43ZUbxppyhataIclW0DrFVGes9UT6uICmA+I5H9pMNSN
	 R8hoybLCPamkBmtFLIaauB9bGjZs9d7kFXmDh8FiekUT2tFYqHCB9ZpEoIF7NcSPCepkR
	 BferaJuTV2Q6Xp8NY5x0bjTZ8q1BbK7IYRT6Mil1ZR1HJ/6slIEvhfMrDJRKW473SyAXI
	 EKTxfGCuXalgTFOUUMkBE5B+bKkqQweNbTMu0Xom5kPxDb4rL+kB/htYYPCZZrcBxbBQj
	 9BWXlMH7iiwsi4/DEjqUuoY+Pn/pYUWaOiiOF6IYFPW6VafgNojjDsDiC/WVE28vqJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aEISDspM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.46
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010046.outbound.protection.outlook.com [52.101.201.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87D1F606A31D;
	Wed,  9 Dec 2026 01:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87D1F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aEISDspM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q1biBz9mwRPEej8H9v7x26enQgR1xvT30jU66yzya9Gnud6o/81SUqID0rpcxYT2tWfkU4pC36ynxaqwQ/+uR0Fy/s5jO3HlwDVMIR5R3Ei3Zj35ODeroW7gB7Id+hhQwlRtrpKiW2xP87naoAU5FjpWnGXEabSVQ+jXUwljdNKN4PrKo0KU/DaAkUYDRtu4PA+2LFmZeJ2djCJMJEAMBR8TQGUZ09FlVnwqjNaYz/zRkh0VZl9dKWNnnh/TQcfgeXiXGPze5Ep0s1CwA4RKkaseCXWTkyM+RTfkhUt5T3va5Xp2FAMheUprQRyiE44cA0Hw1bKGvKzs2E1/m4vN7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3VY/79f1oaJ5pXQqHxYPvl5g2MUEHPAAyuPoi1wrrnU=;
 b=CAO6dK+m7ToX5n5ePXsIOWUiPmPdKuu3UEY/gPW+nCmXIwngLALFhYkcYh8JU7kSw9jtgyoVo00U7ZaJzsahe1WVKljfo85tjvfguGrFGSMayT61kFcFioE9lFXZzyuKO3mylR9Gi9aoF2h3+7aCrykoLvUkNYEOKesq0sfR9vAUJXj7loDGRig470FOFhRfUpXT725gpaEjTOMDeoPt+qtRWigXXtdIBQz1BWo1hKW+CKypzRFZxy4pxCjZCgB/X3uGN+iQ4wMhL8/2a1hDiE1FwANuFRX9t7PZDdHjcoZHcpftAZKjQYPPtWx4gXj5mIoDd4pNfHS/3cPBemMKMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3VY/79f1oaJ5pXQqHxYPvl5g2MUEHPAAyuPoi1wrrnU=;
 b=aEISDspMIauqhmzIktx0+dx3JWqcv8w+otoCRD2F8ukVMjlpqGwJzldwmlgYL9gTTUbId74Ulw29CwqKey1sAwdnNk+YyAtr7BzneG6bjEKPqGZyACboJ6SdF4DCs/XMoyQ8JNIUwpM29e5BZc1WdDQN5jCoRXI9VxGsK8pNBMI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5320.namprd12.prod.outlook.com (2603:10b6:208:314::17)
 by SJ2PR12MB9189.namprd12.prod.outlook.com (2603:10b6:a03:55b::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 01:59:22 +0000
Received: from BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1]) by BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1%3]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 01:59:21 +0000
Message-ID: <5ec8e2cd-874c-4af8-bd13-d9a6514c515b@amd.com>
Date: Tue, 8 Dec 2026 19:59:17 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 15/19] fs/resctrl: Extend info/kernel_mode to configure
 the kernel mode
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
 <f2ad1989facce953f3ffe1b8687ae4fcf8629a26.1794437052.git.babu.moger@amd.com>
 <9bf5ee61-b2f4-4557-883d-dfff7fa534e2@intel.com>
Content-Language: en-US
From: "Moger, Babu" <bmoger@amd.com>
In-Reply-To: <9bf5ee61-b2f4-4557-883d-dfff7fa534e2@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DS7PR03CA0054.namprd03.prod.outlook.com
 (2603:10b6:5:3b5::29) To BL1PR12MB5320.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5320:EE_|SJ2PR12MB9189:EE_
X-MS-Office365-Filtering-Correlation-Id: cf47c8de-345f-44e6-91ec-08df55980ac0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|11063799006|5023799004|4143699003|6133799003|261009223027099003|3023799007|18002099003|22082099003|10067099003|260925021311599003|260925022911599003|260925021911599003|261026121527099003|56012099006|261102123227099003|261028144727099003|261021121427099003|261026140227099003|261021123027099003|261022075727099003|261022113327099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	M4plZdSsRBdEbzHzcSHlHb22S7qQGPf+0KOSyJGCjUZwiTGSEPgRUZxXzvRUsdqXsb63NRp5e/+JgLjcoawgcLlQo1amy8aLoTMBGzTUBW9aEflahjypwtUotEG+xNVMNFRai+JdeHxJM+yUQ8xBQrn8RsY0eSY66F5gqOE14TGokAq9Pq4X28yJG1D2JO+d6UKd1prpquMd2SgD0oR+mrtYET+fmQc/KXouXNtyhlYYTRXDgA+EA0+STOnF9irH8n9OQNMS5iUdnmortIBwwhJb6X65iAMcPZ/dSaKb4gCkth/KKi9/Nl3aOayxgiFo2iZWyiRZ6SIqXf5hSbdzTg33wq05Dj97Dyj/A5e614qA3bMjVul826OVlJVQ7MR1LgLjeceyzilLHm9yZORSWvQ4IGW9VmTq5iQmfiXEVpm1YrZj0g1GXQJcqZwNnKGSI6Bt4YHb4cHWrBQiMx+z3HW775iaXGGn+uR6SiELSEczVKWLM8/WYI89kqWkfpdGkRKI+MUQvt6NcFAB4MJ7ZkeoVuXbFNXIPHb1SLDWBXIHa6cu7ELBoWdb0JNgpcJawcpN/R2D2uheGoE09wYtUl4UXob9Hptyt5kKY5fSL/JlIE4JgxiaukL+XHyT28wFqSsz3LKEFnvBDo5+12xNcXCkvdvKGEscAmNzpjh2oIw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5320.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(11063799006)(5023799004)(4143699003)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(10067099003)(260925021311599003)(260925022911599003)(260925021911599003)(261026121527099003)(56012099006)(261102123227099003)(261028144727099003)(261021121427099003)(261026140227099003)(261021123027099003)(261022075727099003)(261022113327099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?b1h2MVVrcCtFOWdBT215ZFNMV3ovcTRvYitIcFpXenJ4dk83SWNvY2hCdU5B?=
 =?utf-8?B?S2ZJbjFPTHJrd2NFcmlQOXVIajVML3dsZzNCMW1hOHhaNmhIbGgzL09yVWpl?=
 =?utf-8?B?RUh4RHp4akFpbEVxT2pCczViYVVPRVhMaFN5d1ViM2srZERQTmY4UVFXSThs?=
 =?utf-8?B?bzAvT1lTVDlDcFZYWGladFd2cHE4YWJpS0c0em43U0R6cjdLaGJTazhibEdr?=
 =?utf-8?B?dlNFcEpvTWdPSUhWR3pQM3d5bWlCSmNMdWUxWmdETkZBYVcvNnNVd2w5a0lh?=
 =?utf-8?B?MnZ0cC9sVGJGNmxveWtRaHA3YmhhS001SGk0N2FIUUlXSlhKNVhOUGZKRkUr?=
 =?utf-8?B?SlJOOVU1R0YxRXRkVXFJVy81QlVodTVmSDJ4bnltT1M2SkMrR0UyUTNCZUgv?=
 =?utf-8?B?bkJwMmlVVUhLZ2RJNnlCSUNXRXQwZVV3SnRObEQ2MmRUamd0dmVZMEJhZ2Vl?=
 =?utf-8?B?MGxIdDFMNjF3TmczeldBMzl3Y1dMZEF2SHdWSFlKUTJ1b2g1Skt0WkZNVTZy?=
 =?utf-8?B?VHFma0J4MXRjY2RlU21WYXdYd1RvUUxhbVZ2NzQ0N2FVN2M5d0tKWmdKbklo?=
 =?utf-8?B?bDJmZUN3UXJGNHgrNUh4TXljVElmT2FnLzZXYXBWU2duU05oTFhaUEhXWUpB?=
 =?utf-8?B?cjVabldnT2k4YUZIWWJiV2hQUEMrbkJMb1pPcjd0KzNLRVVldGZyV29FZ0lC?=
 =?utf-8?B?REpSUGxFVnk3ZnNlRWxhVk8vUzdnc0kvRFVLYm9sU2lZb3MyM2loeE52c09S?=
 =?utf-8?B?aEh5ZXdpNFNKc1JJbXZGWWZMV3NoV0VVMzBuN3FmdEd3bCswVUwrVjNYUmo5?=
 =?utf-8?B?Y3gwMlMycHJmWUR5dG1hWkpDNDkralREMmtTcks1dG96Z0t2Z0paMkR4MXhE?=
 =?utf-8?B?UmlZZk1LeUJDclBzWDRORC9VVHBiQURmSHFQM05WZDl1NkVwVjNaNnBxYVo5?=
 =?utf-8?B?QmVmNTVxN2xKR3dPbkZtUFU4N3I4Q0dQVDlJaFV3SWlrRkJZZW91ekQwUE5n?=
 =?utf-8?B?REh6VTYrR05Mb1BLVk5taEpjYkY1V0dhZzFma2FYVHFUM2pEVkV0c0JwblJt?=
 =?utf-8?B?R1EydjNtTWxSV1dwOExMNFhQS0phdHlSTFFhL3NIMFdSdkJkZkxDRE1KSmRQ?=
 =?utf-8?B?S0I4dnBseUl1NTdWdFVOVVp5QXZ6NDFLWG1rVGFxUHdvc3QxZzBoYkJmelVl?=
 =?utf-8?B?bDI1YjdFK0p2OE05cnRIUkhtUG44cmhBY1lFZ3VadGtVZ1I4MTJMc3pmaE9h?=
 =?utf-8?B?V1BEczdxcnFRTkRXM3p3VWZDSEVBdGdoU0srRFdOQ1hlODRGbjUvWGlJejly?=
 =?utf-8?B?eldJZGFKWkpaZEJDOS9wSWJETzdQNy9TbktMSFZFZUNBbmhrRTArWmhXcHpC?=
 =?utf-8?B?N28rYXBRU0J0R1ZlanIzODd6MTNnMXEwcFZ6WkFDWHY3WFF1d3J1ekl6Y0g3?=
 =?utf-8?B?QlhJYU1nVmN0VUpQMzlGWkJCdU84VDRuL2ZHSWd1V3BOc3JabDVIcmFXR0NN?=
 =?utf-8?B?M0NQejRFdGtKRzBPNXowYm50UjE1MjJVaU8zNldKakE1ZHlIa3VSUXdMUmFT?=
 =?utf-8?B?S0k4dG02SEhidElSUUJ5THJMMitZTThzNTdISVhmVUdSMkpoOWJJa0ZMa3ZS?=
 =?utf-8?B?dUJnQXlpWWJ0aGZlYVU2QWFYVklHd2FHSFlDZVdmTkRIZEw3UU1Ec0M0REZK?=
 =?utf-8?B?ajREaThONmx0WndrbHRXMm5yYXdKdDdiRnV2REtpc2FVTmtCaWtheGprVEJG?=
 =?utf-8?B?UFpnL0lqWXVEZ0x5MzYvRTdHYnQ1U2k5eFhYV24wbDYxZVljZy9rRmwzSG5Q?=
 =?utf-8?B?enhKV3JmMkZ2UFR4em8rTEJRODRabGNRTWFybW0rcUN1YkFuK2RVTHJ5dnNO?=
 =?utf-8?B?L0JZNCtrT2dPeDJ3RFNNVUE4dnpZRldTbTJ0ZVZIT2N4TW5Yckp3ejFlZWd1?=
 =?utf-8?B?c0RxUjRjMFBLRTQ2YmtlcExMME5oZ3ZEbG1CZ0lPcmlzQTRXL2RMc2dkWTJv?=
 =?utf-8?B?S25reVcvYWNUdXNtZWV4RGxuUTJDQTFZNDZkTlJ6K3I0bGZPcWlnSm1XM0lz?=
 =?utf-8?B?U0RpajlhNlZvY1piRER1ekx4eUUxeUl3Q1ljUE9yMWVUM3BZN21jVWtYa0N3?=
 =?utf-8?B?dUJpNEdrMmhSMVA0cjF6cEprTmxRcldhaEk5dGxFSVVIUkUyNWhURlJ2MVl0?=
 =?utf-8?B?Q0xIWXI5OWdacFpTQTZhc2hyeHVJUVVqaGdxc0dHZGMyWFdIaUY5dkt4YytP?=
 =?utf-8?B?QWRxVlZIUFdsWWJwTmxoeVh1S3lVZFlROGN0QVMwQmRyOXJhaGdvVjk2dFo5?=
 =?utf-8?Q?EhmTzyQVswkF3h+P5n?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cf47c8de-345f-44e6-91ec-08df55980ac0
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5320.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 01:59:21.6644
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zkRlGg+oNvnxbE9vEuS+VIrtTdtRYH5d4C0sBcYT+oZNnwXZ1pAxnNek7d+9A9Xv
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9189

Hi Reinette,

On 12/1/2026 11:06 PM, Reinette Chatre wrote:
> Hi Babu,
> 
> On 11/11/26 2:44 PM, Babu Moger wrote:
>> Kernel mode support allows the CPU's CLOSID and/or RMID associations to
>> change during the transition from user mode to kernel mode. The resctrl
> 
> The first sentence is a repetative copy&paste.

will change it.

> 
>> file info/kernel_mode lists the current kernel mode configuration.
>>
>> Extend info/kernel_mode with write support so user space can configure the
>> active kernel mode. Validate kernel mode configuration before activation.
>> Restrict backing groups to shareable mode so the kernel can use the group's
>> CLOSID and/or RMID, which are shared with the group's tasks.
> 
> The "mode" of a resource group is only applicable to control groups. Is the
> restriction still required if user provides "ctrl=inherit"?

I would say. Yes. It makes code code simple.

> 
>>
>> Document the interface in Documentation/filesystems/resctrl.rst.
>>
>> Signed-off-by: Babu Moger <babu.moger@amd.com>
>> ---
> 
>> ---
>>   Documentation/filesystems/resctrl.rst |  40 ++++
>>   fs/resctrl/rdtgroup.c                 | 274 +++++++++++++++++++++++++-
>>   2 files changed, 313 insertions(+), 1 deletion(-)
>>
>> diff --git a/Documentation/filesystems/resctrl.rst b/Documentation/filesystems/resctrl.rst
>> index e57361dd342e..1a1877222624 100644
>> --- a/Documentation/filesystems/resctrl.rst
>> +++ b/Documentation/filesystems/resctrl.rst
>> @@ -608,6 +608,46 @@ The top level of the "info" directory contains the following file(s):
>>   		[inherit_user]
>>   		global_enable_per_cpu:ctrl=assign;mon=assign;group=//
>>   
>> +	Writes use the same line format as reads, without square brackets and
>> +	with a trailing newline. Errors are reported in "info/last_cmd_status".
>> +
>> +	"inherit_user":
>> +		Written without parameters.
>> +
>> +	"global_enable_per_cpu":
>> +		"ctrl=", "mon=", and "group=" are optional.
>> +
>> +		An omitted "ctrl=", "mon=" and "group=" keeps the default values.
> 
> If "global_enable_per_cpu" is active with something that is not a typical default, for
> example, "ctrl=inherit" and user writes "global_enable_per_cpu" without any parameters,
> what is the new configuration?

Currently, any unspecified parameter is reset to its default value 
(ctrl=assign, mon=assign, group=//).

Alternatively, if kernel mode is already active, the existing 
configuration could be used as the baseline. Only parameters explicitly 
provided and different from the current settings would trigger a 
configuration update.

On the first activation of global_enable_per_cpu, the default 
configuration would still be used (ctrl=assign, mon=assign, group=//).

What do you think?

> 
>> +
>> +		If "mon=inherit", or monitoring is unsupported, "group=" must
>> +		reference a CTRL_MON group.
>> +
>> +		The "ctrl=inherit" together with "mon=inherit" is rejected.
>> +
>> +		A MON group requires "mon=assign".
>> +
>> +		"group=" must be the last parameter. The group must be in shareable mode.
>> +
>> +		Selecting a new kernel mode, parameter, or group replaces the active
>> +		mode and updates "kmode_cpus" to include all online CPUs.
>> +
>> +		Empty values are rejected.
>> +
>> +		Example::
>> +
>> +			# mkdir ctrl1
>> +			# echo "global_enable_per_cpu:ctrl=assign;mon=assign;group=ctrl1//" \
>> +				> info/kernel_mode
>> +
>> +			# cat info/kernel_mode
>> +			inherit_user
>> +			[global_enable_per_cpu:ctrl=assign;mon=assign;group=ctrl1//]
>> +
>> +			# echo "inherit_user" > info/kernel_mode
>> +			# cat info/kernel_mode
>> +			[inherit_user]
>> +			global_enable_per_cpu:ctrl=assign;mon=assign;group=//
>> +
>>   Resource alloc and monitor groups
>>   =================================
>>   
>> diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
>> index 97d99406de00..872755532fb4 100644
>> --- a/fs/resctrl/rdtgroup.c
>> +++ b/fs/resctrl/rdtgroup.c
>> @@ -1201,6 +1201,277 @@ static void rdtgroup_kmode_global_deactivate(struct rdtgroup *rdtgrp)
>>   	resctrl_kmode.mon = KMODE_ASSIGN;
>>   }
>>   
>> +/* Program @rdtgrp on every online CPU and show its kmode_cpus files. */
> 
> "show its kmode_cpus files" does not match code.

Yes. Will remove it.

> 
>> +static void rdtgroup_kmode_global_activate(struct rdtgroup *rdtgrp,
>> +					   enum resctrl_kernel_mode mode,
>> +					   enum kmode_state ctrl,
>> +					   enum kmode_state mon)
> 
> This signature does not look symmetrical to rdtgroup_kmode_global_deactivate().
> rdtgroup_kmode_global_activate() and rdtgroup_kmode_global_deactivate() both
> have "global" in their name since they only apply to the RESCTRL_GLOBAL_ENABLE_PER_CPU
> mode. rdtgroup_kmode_global_deactivate() emphasises this by hardcoding
> RESCTRL_GLOBAL_ENABLE_PER_CPU within. rdtgroup_kmode_global_activate() is
> only ever called with mode=RESCTRL_GLOBAL_ENABLE_PER_CPU so that parameter does
> not seem necessary and it could instead hardcode the expectation just like
> rdtgroup_kmode_global_deactivate():
> 
> 	resctrl_kmode.active = RESCTRL_GLOBAL_ENABLE_PER_CPU;
> 

Yes. Will update it.


>> +{
>> +	resctrl_kmode.active = mode;
>> +	resctrl_kmode.ctrl = ctrl;
>> +	resctrl_kmode.mon = mon;
>> +	resctrl_kmode.rdtgrp = rdtgrp;
>> +
>> +	cpumask_copy(&rdtgrp->kmode_cpu_mask, cpu_online_mask);
>> +	resctrl_configure_kmode_global(&rdtgrp->kmode_cpu_mask, rdtgrp, true);
>> +}
>> +
>> +static int resctrl_kmode_parse_state(char *val, enum kmode_state *state)
>> +{
>> +	if (!strcmp(val, "assign")) {
>> +		*state = KMODE_ASSIGN;
>> +		return 0;
>> +	}
>> +	if (!strcmp(val, "inherit")) {
>> +		*state = KMODE_INHERIT;
>> +		return 0;
>> +	}
>> +	return -EINVAL;
>> +}
>> +
>> +/*
>> + * group is "<CTRL_MON>/" or "<CTRL_MON>/<MON>/". The MON component is
>> + * optional: mon=inherit and systems without monitoring do not require it.
>> + * An empty name selects the default CTRL_MON group. Names are not trimmed;
>> + * "/" cannot appear in a resource group name.
> 
> I am not sure what to make of above comments.

will clarify.

> 
>> + */
>> +static int resctrl_kmode_parse_group(char *group, struct rdtgroup **rdtgrp)
>> +{
>> +	struct rdtgroup *rdtg, *parent = &rdtgroup_default;
>> +	char *mon = NULL, *slash;
>> +	size_t len;
>> +
>> +	len = strlen(group);
>> +	if (!len || group[len - 1] != '/') {
>> +		rdt_last_cmd_puts("Group must be <CTRL_MON>/ or <CTRL_MON>/<MON>/\n");
>> +		return -EINVAL;
>> +	}
>> +	group[len - 1] = '\0';
>> +
>> +	slash = strchr(group, '/');
>> +	if (slash) {
>> +		*slash = '\0';
>> +		mon = slash + 1;
> 
> This still just open codes strsep() ?

Sure. Will use strsep() directly.

> 
>> +		if (strchr(mon, '/')) {
>> +			rdt_last_cmd_puts("Group must be <CTRL_MON>/ or <CTRL_MON>/<MON>/\n");
>> +			return -EINVAL;
>> +		}
>> +	}
>> +
>> +	if (group[0] != '\0') {
>> +		parent = NULL;
>> +		list_for_each_entry(rdtg, &rdt_all_groups, rdtgroup_list) {
>> +			if (!strcmp(rdt_kn_name(rdtg->kn), group)) {
>> +				parent = rdtg;
>> +				break;
>> +			}
>> +		}
>> +	}
>> +	if (!parent)
>> +		goto not_found;
>> +
>> +	if (!mon || mon[0] == '\0') {
>> +		*rdtgrp = parent;
>> +		return 0;
>> +	}
>> +
>> +	list_for_each_entry(rdtg, &parent->mon.crdtgrp_list, mon.crdtgrp_list) {
>> +		if (!strcmp(rdt_kn_name(rdtg->kn), mon)) {
>> +			*rdtgrp = rdtg;
>> +			return 0;
>> +		}
>> +	}
>> +
>> +not_found:
>> +	rdt_last_cmd_puts("Group not found\n");
>> +	return -EINVAL;
>> +}
>> +
>> +static int resctrl_kmode_parse_parameters(char *params, enum kmode_state *ctrl,
>> +					  enum kmode_state *mon,
>> +					  struct rdtgroup **rdtgrp)
>> +{
>> +	char *key, *tok;
>> +
>> +	while ((tok = strsep(&params, ";"))) {
>> +		key = strsep(&tok, "=");
>> +		if (!tok) {
>> +			if (strim(key)[0] == '\0')
>> +				continue;
>> +			rdt_last_cmd_puts("Missing '=' in kernel mode parameter\n");
>> +			return -EINVAL;
>> +		}
>> +		key = strim(key);
>> +		if (key[0] == '\0') {
> 
> Doesn't this just duplicate the trim and empty check based on whether a "=" is
> present or not?

Yes. This code will change with suggested change below.

> 
>> +			rdt_last_cmd_puts("Empty kernel mode parameters\n");
>> +			return -EINVAL;
>> +		}
>> +
>> +		/*
>> +		 * group= is the last parameter and may contain ';'.
>> +		 * Restore it if stripped.
>> +		 */
>> +		if (!strcmp(key, "group") && params)
>> +			params[-1] = ';';
> 
> This may be safe but is unexpected and relies on a subtle detail of strsep().
> Splitting a token and then undoing the split is harder to follow than not
> splitting it in the first place.
> 
> Could this perhaps be simplified with something like:
> 	while (params) {
> 		params = skip_spaces(params);
> 		if (str_has_prefix(params, "group=")) {
> 			tok = params;
> 			params = NULL;
> 		} else {
> 			tok = strsep(&params, ";");
> 		}
> 		...
> 

Sure. Will change it with some modifications.

> 
>> +
>> +		tok = strim(tok);
> 
> (sashiko report)

ack.

> 
>> +		if (tok[0] == '\0') {
>> +			rdt_last_cmd_puts("Empty kernel mode parameters\n");
>> +			return -EINVAL;
>> +		}
>> +
>> +		if (!strcmp(key, "group"))
>> +			return resctrl_kmode_parse_group(tok, rdtgrp);
>> +
>> +		if (!strcmp(key, "ctrl")) {
>> +			if (!resctrl_arch_alloc_capable()) {
>> +				rdt_last_cmd_puts("ctrl= is not supported\n");
>> +				return -EINVAL;
>> +			}
>> +			if (resctrl_kmode_parse_state(tok, ctrl)) {
>> +				rdt_last_cmd_puts("Invalid ctrl= parameter\n");
>> +				return -EINVAL;
>> +			}
>> +		} else if (!strcmp(key, "mon")) {
>> +			if (!resctrl_arch_mon_capable()) {
>> +				rdt_last_cmd_puts("mon= is not supported\n");
>> +				return -EINVAL;
>> +			}
>> +			if (resctrl_kmode_parse_state(tok, mon)) {
>> +				rdt_last_cmd_puts("Invalid mon= parameter\n");
>> +				return -EINVAL;
>> +			}
>> +		} else {
>> +			rdt_last_cmd_puts("Unsupported kernel mode parameter\n");
>> +			return -EINVAL;
>> +		}
>> +	}
>> +	return 0;
>> +}
>> +
>> +static int resctrl_kmode_global_validate(struct rdtgroup *rdtgrp,
>> +					 enum kmode_state ctrl,
>> +					 enum kmode_state mon)
>> +{
>> +	if (ctrl == KMODE_ASSIGN && !resctrl_arch_alloc_capable()) {
>> +		rdt_last_cmd_puts("ctrl=assign is not supported\n");
>> +		return -EINVAL;
>> +	}
>> +	if (mon == KMODE_ASSIGN && !resctrl_arch_mon_capable()) {
>> +		rdt_last_cmd_puts("mon=assign is not supported\n");
>> +		return -EINVAL;
>> +	}
>> +	if (mon == KMODE_INHERIT && rdtgrp->type == RDTMON_GROUP) {
>> +		rdt_last_cmd_puts("A monitor group requires mon=assign parameter\n");
>> +		return -EINVAL;
>> +	}
>> +	if (rdtgrp->mode != RDT_MODE_SHAREABLE) {
>> +		rdt_last_cmd_puts("The group is not in shareable mode\n");
>> +		return -EINVAL;
>> +	}
>> +	if (rdtgrp->type == RDTMON_GROUP &&
>> +	    rdtgrp->mon.parent->mode != RDT_MODE_SHAREABLE) {
>> +		rdt_last_cmd_puts("The parent group is not in shareable mode\n");
>> +		return -EINVAL;
>> +	}
>> +	if (ctrl == KMODE_INHERIT && mon == KMODE_INHERIT) {
> 
> Would this handle scenario where user provides "ctrl=inherit" on a system that
> does not support monitoring? I think there needs to be a requirement like:
> 	"At least one of the supported "ctrl=" and "mon=" must be "assign"."

Good point.

Will update the code.

> 
>> +		rdt_last_cmd_puts("ctrl=inherit and mon=inherit is not supported\n");
>> +		return -EINVAL;
>> +	}
>> +
>> +	return 0;
>> +}
>> +
>> +/**
>> + * resctrl_kernel_mode_write() - Set the active kernel mode
>> + * @of:		kernfs open file
>> + * @buf:	Kernel mode line written by user space
>> + * @nbytes:	length of @buf
>> + * @off:	unused
>> + *
>> + * Return: @nbytes on success, negative errno on error.
>> + */
>> +static ssize_t resctrl_kernel_mode_write(struct kernfs_open_file *of,
>> +					 char *buf, size_t nbytes, loff_t off)
>> +{
>> +	enum resctrl_kernel_mode mode;
>> +	enum kmode_state ctrl, mon;
>> +	char *mode_str, *params;
>> +	struct rdtgroup *rdtgrp;
>> +	int ret = 0;
>> +
>> +	if (!info_kn_lock(of->kn))
>> +		return -ENOENT;
>> +
>> +	rdt_last_cmd_clear();
>> +
>> +	if (nbytes == 0 || buf[nbytes - 1] != '\n') {
>> +		rdt_last_cmd_puts("kernel_mode: Invalid input\n");
>> +		ret = -EINVAL;
>> +		goto out_unlock;
>> +	}
>> +	buf[nbytes - 1] = '\0';
>> +
>> +	mode_str = strsep(&buf, ":");
>> +	mode_str = strim(mode_str);
>> +	params = buf;
>> +
>> +	for (mode = 0; mode < RESCTRL_NUM_KERNEL_MODES; mode++) {
>> +		if (!strcmp(mode_str, resctrl_kmode_str[mode]))
>> +			break;
>> +	}
>> +	if (mode == RESCTRL_NUM_KERNEL_MODES) {
>> +		rdt_last_cmd_puts("Unknown kernel mode\n");
>> +		ret = -EINVAL;
>> +		goto out_unlock;
>> +	}
>> +	if (!test_bit(mode, resctrl_kmode.supported)) {
>> +		rdt_last_cmd_puts("Kernel mode not available\n");
>> +		ret = -EINVAL;
> 
> Should this perhaps be -EOPNOTSUPP?
> 

Sure.

>> +		goto out_unlock;
>> +	}
>> +
>> +	if (mode == RESCTRL_INHERIT_USER) {
>> +		/* "inherit_user" does not support parameters */
>> +		if (params && strim(params)[0] != '\0') {
>> +			rdt_last_cmd_puts("Unsupported parameter\n");
>> +			ret = -EINVAL;
>> +			goto out_unlock;
>> +		}
>> +		if (resctrl_kmode.active == RESCTRL_GLOBAL_ENABLE_PER_CPU)
>> +			rdtgroup_kmode_global_deactivate(resctrl_kmode.rdtgrp);
>> +		goto out_unlock;
>> +	}
>> +
>> +	/* Initialize the default values */
>> +	ctrl = resctrl_arch_alloc_capable() ? KMODE_ASSIGN : KMODE_INHERIT;
>> +	mon = resctrl_arch_mon_capable() ? KMODE_ASSIGN : KMODE_INHERIT;
> 
> This does not look right. Why should ctrl and mon have a default when it is
> not relevant at all? This looks to be done to appease some parser quirks. Could
> this be simplified by, for example, ctrl be set to NULL if system is not
> capable of allocation, mon be set to NULL if system is not capable of monitoring?
> 

Yes, it can be done.

I was thinking it might be cleaner to add another state to enum kmode_state:

enum kmode_state {
         KMODE_NONE,
         KMODE_INHERIT,
         KMODE_ASSIGN
  };

We can initialize ctrl and mon to KMODE_NONE when allocation or 
monitoring is not supported. This makes the unsupported state explicit 
and avoids additional checks elsewhere.

> In this flow resctrl_kmode_global_validate() needs to repeat system capability
> checks since this fakes a user provided value. This can be avoided by just setting
> the pointer to NULL for the features not supported by the system, no?
> 
> Something would still need to tell the arch not to apply a configuration for
> an unsupported feature so perhaps resctrl_configure_kmode_global() should instead call:
> 
> resctrl_arch_configure_kmode_global(mask, rdtgrp->closid,
> 				    resctrl_arch_alloc_capable() &&
> 				    resctrl_kmode.ctrl == KMODE_ASSIGN,
> 				    rdtgrp->mon.rmid,
> 				    resctrl_arch_mon_capable() &&
> 				    resctrl_kmode.mon == KMODE_ASSIGN,
> 				    enable);
> 
> 

It may simplify this as well.  I have not coded yet. I can try it.

thanks
Babu
