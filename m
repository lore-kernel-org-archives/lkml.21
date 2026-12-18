Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797620185;
	b=14NQZJr65d3mzotVrtEu61lxc9q5adQnlDxZla8mExzRSMHiMiQ16XVxpwUsz6HMT3j3
	 9B5GDQKcxCKwBCadJL7VnX5te+EI/hLxwBTXB/OIoTXRDGSokeRAse14EcKWptPBAtxU1
	 Lbg56yuiSnOBQKjmWUJ62NPX3FtHyqoRgrZLNZHxHfZu3odWm55wOaTzquGlmKhIyPXUJ
	 PQV0omQfgopeFh3GCcUEmi9zXZuDnIQatmGHw3iswCpOr3aQ9ArL7Dh5flXwEnTOx4XLY
	 NEkTxDl24xfeD9NTlcNVv+0Sn3p0Zprpnh2dtYZElTd2HrOVC1tJ7gNTuhydGpdK8nQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620185;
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
	bh=a5UU0udl/sf7cprVcs3/va7kf4FHKIAjNgYa1fdKqsw=;
	b=KApzrm6wMD6tnOG2B8cRkEEYTyLCLYsca+eqGsNfiMBKEG2NtBQSckw4FahK/QJUVWcD
	 PlAyIZTgcnhZBCsmHZe4RzLO/OsfXrYxdhpbIuWo1nEBAbMN5xApTd2yNLMsJS95pRgl/
	 sswG7GpcNSM17hNEZ+lG8VbPr5uyXBAsxF2Sfdx6mc8rDP2cP7QYmKlj6JXK1tAQWEVnG
	 x/GlPXGZgCzZEsfXGPHNB5XLiRZlFxsVjEK8xs732lKAC2V3vEB5YJ/vxSgt9jzXYS33M
	 Vph24+zH4sAmi+muRgpOE9FW0vwS7dMmm/HtGBMLkypAurU3Vhlok0m8jAi6zum9v1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=t5MPFqH2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.20
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010020.outbound.protection.outlook.com [52.101.61.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ADB5606A32D;
	Fri, 18 Dec 2026 18:56:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ADB5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=t5MPFqH2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JwzUgA1Dk7HhVqRriJ7gVZY1q3AZY9uakQoN863IfCSyAKl69zwiSeVDeGAsmBCQFIeVtWf+sCwWO3ZvUh2uvWJ5Yb88L9CwsvfWXGLd2uWqXB+5KeJoHLX8csF7LuwVZlDDpb/76SydZEEXTf43GldPFQzB0ZNpjzLayaqI1cS+PAsUw39qjLzrzqYkfaFXWAzEKDe85cJXLFj3yBETsDLlF+xr9G5uIBwed5bnbNwzs5w8rXys37ybAnUAVGslzmGnQru2DR6SJKhLMQ9tOXpnwtGBVhypnvYOW+oq9IZ3O3p+mm6j7Nbum+T2xwYC1oLd2AzBZkqmejLPy+/CSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a5UU0udl/sf7cprVcs3/va7kf4FHKIAjNgYa1fdKqsw=;
 b=VPOYxssoCsCNd8bQXLigR7MxCAigKpz4IpFRAqwWa126uWaF7jdDacPVWBNukUEt28JKlxLmzCGfPUBW4S6asaJqqaxjqY5sUwmfJE0ynyeJv7ZXTFHgR4QQu6Yg/vj9E78rd+fEqibSFo+oomyJNi3hD8kihUm4buf6z4qc1Jkx55wh1BYbIhZWPLapqCDnB1mBhO9BVxPjm64qlChe/7MIJFo7VX/NfzdHGm3EWKFnaOR1Na0Ous8EBeoWli6R+kK6UYycPXm9q6p3N+gq833lqDJsS372ifT/L2MHI4HeiTaj7R5sRwa5dlF52zkSSXcxOdpbgt+UVRf67rx1Ng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=a5UU0udl/sf7cprVcs3/va7kf4FHKIAjNgYa1fdKqsw=;
 b=t5MPFqH2/E72B9XzmQ5JgvX3k5DBh3ml0TKK40UIdBZ1CUaQFY7H1J6j7PErNKyIjMun7P034a4UkOUV3V/xrwiGAwemHB8tDqEi+pi1Opn437DbTA4kMZ7U1XFOXcAh7lXvm/FN/RVziSsMPcTJXEzohrrdVajqABZr2QvsakY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5320.namprd12.prod.outlook.com (2603:10b6:208:314::17)
 by CY8PR12MB7707.namprd12.prod.outlook.com (2603:10b6:930:86::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 18:56:20 +0000
Received: from BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1]) by BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1%3]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 18:56:20 +0000
Message-ID: <9602e9c2-88b8-4638-89a2-7119235330e3@amd.com>
Date: Fri, 18 Dec 2026 12:56:16 -0600
User-Agent: Mozilla Thunderbird
From: "Moger, Babu" <bmoger@amd.com>
Subject: Re: [PATCH v8 05/20] arm,x86,fs/resctrl: Introduce arch hook to
 program global per-CPU kernel mode
To: "Moger, Babu" <Babu.Moger@amd.com>,
 "tony.luck@intel.com" <tony.luck@intel.com>,
 "reinette.chatre@intel.com" <reinette.chatre@intel.com>,
 "ben.horgan@arm.com" <ben.horgan@arm.com>, "bp@alien8.de" <bp@alien8.de>
Cc: "corbet@lwn.net" <corbet@lwn.net>,
 "skhan@linuxfoundation.org" <skhan@linuxfoundation.org>,
 "rdunlap@infradead.org" <rdunlap@infradead.org>,
 "x86@kernel.org" <x86@kernel.org>, "Dave.Martin@arm.com"
 <Dave.Martin@arm.com>, "james.morse@arm.com" <james.morse@arm.com>,
 "fustini@kernel.org" <fustini@kernel.org>, "tglx@kernel.org"
 <tglx@kernel.org>, "mingo@redhat.com" <mingo@redhat.com>,
 "dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>,
 "hpa@zytor.com" <hpa@zytor.com>, "fenghuay@nvidia.com"
 <fenghuay@nvidia.com>, "kmehltretter@gmail.com" <kmehltretter@gmail.com>,
 "arnd@arndb.de" <arnd@arndb.de>, "rppt@kernel.org" <rppt@kernel.org>,
 "dapeng1.mi@linux.intel.com" <dapeng1.mi@linux.intel.com>,
 "elver@google.com" <elver@google.com>,
 "enelsonmoore@gmail.com" <enelsonmoore@gmail.com>,
 "luiz.capitulino@linux.dev" <luiz.capitulino@linux.dev>,
 "seanjc@google.com" <seanjc@google.com>,
 "binbin.wu@linux.intel.com" <binbin.wu@linux.intel.com>,
 "ewanhai-oc@zhaoxin.com" <ewanhai-oc@zhaoxin.com>,
 "Dadhania, Nikunj" <nikunj.dadhania@amd.com>,
 "ricardo.neri-calderon@linux.intel.com"
 <ricardo.neri-calderon@linux.intel.com>, "Kalra, Ashish"
 <Ashish.Kalra@amd.com>, "peterz@infradead.org" <peterz@infradead.org>,
 "Lendacky, Thomas" <Thomas.Lendacky@amd.com>,
 "superm1@kernel.org" <superm1@kernel.org>,
 "Phillips, Kim" <kim.phillips@amd.com>,
 "Sampat, Pratik Rajesh" <PratikRajesh.Sampat@amd.com>,
 "Nangia, Prathyushi" <Prathyushi.Nangia@amd.com>,
 "darwi@linutronix.de" <darwi@linutronix.de>,
 "linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>,
 "eranian@google.com" <eranian@google.com>,
 "peternewman@google.com" <peternewman@google.com>
References: <cover.1797449633.git.babu.moger@amd.com>
 <ddda3da7e3396fc847c1834785ee4753d2454be2.1797449633.git.babu.moger@amd.com>
Content-Language: en-US
In-Reply-To: <ddda3da7e3396fc847c1834785ee4753d2454be2.1797449633.git.babu.moger@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DS7P221CA0013.NAMP221.PROD.OUTLOOK.COM (2603:10b6:8:25b::8)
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5320:EE_|CY8PR12MB7707:EE_
X-MS-Office365-Filtering-Correlation-Id: c8a98292-eaa4-4144-3f34-08df5d389a66
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|18002099003|22082099003|10067099003|260925022911599003|260925021311599003|260925021911599003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261028144727099003|6133799003|11063799006|4143699003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	4hwvpTyhclHoqu+V1TM7spj6hxF8YZn1F9fb6rI7mUFjFX2bgB6uRvVe4rFmuHDSomt7MKBhwwzXlV+OU8PGaHWlCDvclqx4STupeDAI7e1LHsHoN4jup66AxPFkN371IHZDPJZdQUl5q2vx6/6/uUgNo3n8AnbbPe9HE1JzLWFudJcQVrmpp7XHLP5hz4gRRr39Xl7CWfZv2hZvgKTTmCCre7ACqg+fDXUcvBeX99INGFFTuwB93fI3+FgWS+Y5VxyYgRrym4MsS38Td4uV7h8IasbyapD8fWCsgUW/N3mv6kOYeEcerEVRO9jIUSgDQBw5SIuxRF7vRexbcEfpO6SSbGYnGMs9P6NB7vkUAvocU11amL2H3zmQyFipM/LsSGe1irk1N+QTSp6p8a/tJsvn0PuD+ZL7xPKGBCck+mmqLsGgrpao4acO8YcQmzJoJ1AHSJgOWNJm8AiHrk2kBFlBg8GynPaAdJWWBcPS2YyS1jk2gyvxD06JvY7WdOO9l9eRP0M4pQiU7ZbECGIqIkzJS02ClgJegBC8Mg6oyB9JCqXDkcLagQf/QGnPUjbQIS8D4aBSyY2h8h2RUMw6Id1JfMiyCn+fcGl6tu/gYJI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5320.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(18002099003)(22082099003)(10067099003)(260925022911599003)(260925021311599003)(260925021911599003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261028144727099003)(6133799003)(11063799006)(4143699003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OFY0YnViMHI5WXpwVFJTQlYrWnFFVm0yYXRSS3pxSTBJTGUwdmlTUEJJNjVu?=
 =?utf-8?B?RHRucHFNVi9NdE1SeVhPU2xSUzhCZU5nMXI4N3lTbUJOOTJmNVNMeVdMQU92?=
 =?utf-8?B?MXNyQ0p2dVVuclc0cjM2SzlyMVZyaVhMMno5S3ZsM2htUkNMalpZNmpoZmxT?=
 =?utf-8?B?cjFNYjQ3eEpURW5oUys4c1RIRDNTc2Z5RElDSkRYVG1zNG41d3pLc1gvNU01?=
 =?utf-8?B?UkliYnBvRmptSkVzQXVBVFQrUTFqU3ZDVXNiUEc3T043bG83eEdtM0s3L0pN?=
 =?utf-8?B?blJ3NnZLZHVwR0pvQXVpUS9GbWhSQWVWaWJ6YXBNbzhvWVVJbXNVaW1DQk1B?=
 =?utf-8?B?NSttOEhGMDhyRWN5YW9aVSs2b2gyblMzb1NIL3NJZ0ZDWkV5YVdyY2RjNlQ0?=
 =?utf-8?B?R2M4aExCMGNmKzZ2RG14alZxejNVSjNhd1Era2tvbTY5L2JRRXg2VHBrc3JS?=
 =?utf-8?B?M1FDOUpVL2FCYkdDVmwwQ01Ib3N1TXdraG5LYXBsYXliUnFzdlpUcklCWHRr?=
 =?utf-8?B?WWhQSC84SDgrVHIzbjZ6ZWw2dzlVZ2RWOHhIRnB6cWdSdzlpdXd4ckNGcjNp?=
 =?utf-8?B?M3RFSWVoMGZxeE16b09XMlBEMWJwSFlZUDFHMzNuajJBeVExaFRBbWxRVDR6?=
 =?utf-8?B?ZFFLYVVFTGlXYXhxVU1iN2VQMEZPVks2NS92OU10U2NBK1drWWNzVE15bjVz?=
 =?utf-8?B?MVRrcnY3WDBZclJPZDZUS3VhWktpSTZsejVJTVkxQ05QaHR6NkIrQ2tUeW1a?=
 =?utf-8?B?bUNBYXBPa1U2VUxpNFd3NXltRlVmZ0t1em5xeHB4VlZLN0cybXpVUGY4UUFs?=
 =?utf-8?B?NUw5cHVhbnlvTDJPSEx6dmlMQitNWE80cytxYXloTk5ZcVJFSjhjSHVUS2la?=
 =?utf-8?B?enhpVDR5UjFkOXcvL1pSSzlOQUJoMXBxSitpQlFQVFVzbHpqb3NucnRVZWUz?=
 =?utf-8?B?NW1ZOW8rRXBmUmFBSWNtM2ZrREF2WDhRTTZTdnhmdHcwV3ZpSXloUVdWWmla?=
 =?utf-8?B?UThxMHkvQ0NjSTJDMHRVTzVEN3crL1dXcDlJYURSWlFDbm5SeXpXK0ppRkYz?=
 =?utf-8?B?Ujl4NDlUTjN6RmlYamVOSE52REtveFA0WnQ0Z0E0TFBmMGVZNklMOWthdjJn?=
 =?utf-8?B?NTIwSTBWNG9IelBqZllOLzhFN2dJQ2kzK09hdHdFYkU4KzJJWGFmV1Jvemxj?=
 =?utf-8?B?V254Mmk4cUVqM1hhcGxMYmhJc2tHWGhWRlRiOFQwaWVIRkNTNCtMVVN0bUZz?=
 =?utf-8?B?U3lxeFcrV0d5dENZZktmUFpOU1lIdjF6ZE1Obmw5dy9WaGNrbTM0NnM2dFN2?=
 =?utf-8?B?cHBYblcrNEM1d3VBN1dsYXVBb1RsdHB3RDZsTjBCKzYvLzhTdzdvM2JwdFhP?=
 =?utf-8?B?MEhvblZ6WitZTWNwL3VKRk9qd0NIOHpkK3NwZnp5WUh3VUI3dEMvVXBrcjht?=
 =?utf-8?B?WEZVSFFFeGZDdy9HSG9mWDJielNDTDF2c04ybE5NL3VVM1Jic2VMbUNnb3ZV?=
 =?utf-8?B?K3JKMTcrUEdoaEhyUG82RTFhZUJSaEE3UTFBeURXUEMzbGZjeXN5WUV2NXNi?=
 =?utf-8?B?a2ZYalJBTTlZVWo1UDYzUWw1ZjZkWWRFbkNuOWpyMkJKdTdFOEFpZWs3RmYy?=
 =?utf-8?B?R3RKZWdTUktCa3R1MUdHYkpoYS9PUndpWU9HOW5SRk9pRGIvMklTcDd1V0pi?=
 =?utf-8?B?eWxodlVpb25SMHRjczBxeW5qZWFwSDg2Q05MVmJZZFZjZzh2dmt3Y0FEbmZQ?=
 =?utf-8?B?WVB4L1VmK0VlNUhWTVk3Mzc1MCtXdGR6eGFLUGtmWDN2dzFsR2dIT2NIWlVz?=
 =?utf-8?B?YVhjMm5KODBrblVOQnVEaDcySG5XS1RROHNGNTg4RXFJb2pnbHdGYTJWeXBB?=
 =?utf-8?B?SVpGZXZEbHhVbHIvWnJPTklxOFlEbEoyUU14aEdoUWJOTkdORzBadHhtVEcy?=
 =?utf-8?B?SjZqcDNuanVHN3o1elhwS2RaQ0xGL3dTeVg0eVFVWTRHYUdJMkEyejloZGhC?=
 =?utf-8?B?Y0ZzQ2FmK2llNGx3azVqMzlCaVp2Vjk2ZWRoRTBOQXdieDBKQm5OMGx2blN1?=
 =?utf-8?B?Q0xvcHRoNWVobXludTZJTGF2aUxqRFdWUTQwV3BoUmtnS0Iwa2J2aVRoVEwx?=
 =?utf-8?B?Wkt4SDU1c2F4OTRiZUVuMVhCNGNmWUZwKzl3R3dHem5HbmRuM3N3VUo2eXQ1?=
 =?utf-8?B?MVRBUlR3Y3F2WjBIeXNiT0VQUHlIbFdHOGhjdVFpT3ZtTzZBYUQzVUk5SjBi?=
 =?utf-8?B?a3BxUE84T1M1V3JDVTh5VXlSODhMTVlmZExWeUZoUnU1OHpieUNiaE0vWFZ1?=
 =?utf-8?Q?CFsJGv4+VLUxhC8awp?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c8a98292-eaa4-4144-3f34-08df5d389a66
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5320.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 18:56:20.1493
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dUcxI8WYna2OpqOGyyfrrUmunA79M0ygtSlIzgbDzEx3S+l17rfRMTiXAkqnzDmh
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7707



On 12/16/2026 1:33 PM, Babu Moger wrote:
> RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode enables a CPU to use a different
> CLOSID and/or RMID when executing in kernel mode than those used in user
> mode. On x86, this mode corresponds to PLZA (Privilege Level Zero
> Association).
> 
> The RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode runs all kernel work on the
> CPUs where it is enabled with the CLOSID and/or RMID of a single resource
> group. Whether kernel work uses the group's CLOSID, its RMID, or both is
> selected separately.
> 
> resctrl fs decides when the mode is activated and deactivated, and on which
> CPUs it is enabled, but programming the hardware is architecture specific.
> 
> Add resctrl_arch_configure_kmode_global() for resctrl fs to request
> enabling or disabling the mode on a set of CPUs with the CLOSID and RMID of
> the backing resource group, and whether each of them is used. Implement it
> on x86 by programming PLZA on each of the CPUs. Provide an empty stub for
> MPAM, which does not support this mode.
> 
> Signed-off-by: Babu Moger <babu.moger@amd.com>
> ---
> v8: Updated changelog (Reinette).
>      Changed register name from MSR_IA32PQR_PLZA_ASSOC -> MSR_AMD64_PQR_PLZA_ASSOC.
>      Code comment and Documentation update.
> 
> v7: Updated the changelog with consistant terms.
>      Update changelog based on comments from Reinette with minor changes.
> 
> v6: Rename to resctrl_arch_configure_kmode_global(). Rewrite changelog
>      for RESCTRL_GLOBAL_ENABLE_PER_CPU only (not a bugfix, not a code
>      restatement). Add arm to the subject. Document parameters first;
>      closid/rmid are always programmed. Split fs/arch contract from
>      call scenarios and name the mode explicitly.
> 
> v5: Fix kernel-doc for resctrl_arch_configure_kmode(), wire assign_ctrl
>      through to PLZA closid_en, and update the changelog.
>      Add calling context in API doc.
> 
> v4: Added assign_mon parameter in resctrl_arch_configure_kmode() to program the RMID
>      as discussed in below.
>      https://lore.kernel.org/lkml/20260605100642.1103628-1-qinyuntan@linux.alibaba.com/
>      Reintroduce independent monitoring assignment via assign_mon after removing
>      the task-based PLZA approach in v3.
>      Changed cpumask type to "const struct cpumask *cpu_mask".
>      Added MPAM stub to avoid any linking issues when resctrl_arch_configure_kmode()
>      is called from FS layer. Thanks to Qinyun.
>      Re-wrote the changelog to be generic.
>      Updated code comments.
> v3: Removed task based PLZA implementation so related changes are removed.
>      Per-task RMID handling is replaced by group type selection in the fs layer.
>      Updated the change log with details.
>      Removed resctrl_arch_set_kmode() as arch only provides the modes supported.
>      It is FS which decided which mode to apply.
> v2: Updated the commit message to include the sequence of steps to enable PLZA.
>      Added mode code comments for clarity.
>      Added kmode to function names to be generic.
> ---
>   arch/x86/kernel/cpu/resctrl/ctrlmondata.c | 38 +++++++++++++++++++++++
>   drivers/resctrl/mpam_resctrl.c            |  7 +++++
>   include/linux/resctrl.h                   | 27 ++++++++++++++++
>   3 files changed, 72 insertions(+)
> 
> diff --git a/arch/x86/kernel/cpu/resctrl/ctrlmondata.c b/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
> index 46ec3fa368eb..a1d7324a989b 100644
> --- a/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
> +++ b/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
> @@ -137,3 +137,41 @@ int resctrl_arch_io_alloc_enable(struct rdt_resource *r, bool enable)
>   
>   	return 0;
>   }
> +
> +static void resctrl_kmode_set_one_amd(void *arg)
> +{
> +	union msr_pqr_plza_assoc *plza = arg;
> +
> +	wrmsrq(MSR_AMD64_PQR_PLZA_ASSOC, plza->full);
> +}
> +
> +/*
> + * resctrl_arch_configure_kmode_global - Program Privilege Level Zero
> + *					 Association (PLZA).
> + * @cpu_mask:	CPUs whose MSR_AMD64_PQR_PLZA_ASSOC should be updated.
> + * @closid:	CLOSID programmed into MSR_AMD64_PQR_PLZA_ASSOC. Always
> + *		written; required even when @assign_ctrl is false.
> + * @assign_ctrl: Whether PLZA should program the kernel mode CLOSID.
> + * @rmid:	RMID programmed into MSR_AMD64_PQR_PLZA_ASSOC. Always
> + *		written; required even when @assign_mon is false.
> + * @assign_mon:	Whether PLZA should program the kernel mode RMID.
> + * @enable:	true to enable PLZA or false to disable PLZA.
> + *
> + * Program PLZA on @cpu_mask for %RESCTRL_GLOBAL_ENABLE_PER_CPU. See
> + * union msr_pqr_plza_assoc for the hardware field meanings.
> + */
> +void resctrl_arch_configure_kmode_global(const struct cpumask *cpu_mask,
> +					 u32 closid, bool assign_ctrl,
> +					 u32 rmid, bool assign_mon,
> +					 bool enable)
> +{
> +	union msr_pqr_plza_assoc plza = { 0 };
> +
> +	plza.split.rmid = rmid;
> +	plza.split.rmid_en = assign_mon;
> +	plza.split.closid = closid;
> +	plza.split.closid_en = assign_ctrl;
> +	plza.split.plza_en = enable;
> +
> +	on_each_cpu_mask(cpu_mask, resctrl_kmode_set_one_amd, &plza, 1);

Sashiko reported:
https://sashiko.dev/#/patchset/cover.1797449633.git.babu.moger%40amd.com?part=5

commit f904e9ed3ddaaed8926b639dd550227cb0243984
Author: Babu Moger <babu.moger@amd.com>

arm,x86,fs/resctrl: Introduce arch hook to program global per-CPU kernel 
mode

This commit adds resctrl_arch_configure_kmode_global() to configure the
RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode on a given CPU mask, implements it
on x86 using MSR_AMD64_PQR_PLZA_ASSOC, and adds an empty stub for MPAM.

  > diff --git a/arch/x86/kernel/cpu/resctrl/ctrlmondata.c 
b/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
  > index 46ec3fa368ebf..a1d7324a989bb 100644
  > --- a/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
  > +++ b/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
  > @@ -137,3 +137,41 @@ int resctrl_arch_io_alloc_enable(struct 
rdt_resource *r, bool enable)
  >
  >  	return 0;
  >  }
[ ... ]
  > +void resctrl_arch_configure_kmode_global(const struct cpumask 
*cpu_mask,
  > +					 u32 closid, bool assign_ctrl,
  > +					 u32 rmid, bool assign_mon,
  > +					 bool enable)
  > +{
  > +	union msr_pqr_plza_assoc plza = { 0 };
  > +
  > +	plza.split.rmid = rmid;
  > +	plza.split.rmid_en = assign_mon;
  > +	plza.split.closid = closid;
  > +	plza.split.closid_en = assign_ctrl;
  > +	plza.split.plza_en = enable;
  > +
  > +	on_each_cpu_mask(cpu_mask, resctrl_kmode_set_one_amd, &plza, 1);
  > +}

Can assigning u32 closid and rmid into union msr_pqr_plza_assoc silently
truncate them?

In union msr_pqr_plza_assoc, plza.split.closid is 4 bits and plza.split.rmid
is 12 bits.  Neither __rdt_get_mem_config_amd() nor rdt_get_l3_mon_config()
caps num_closid to 16 or num_rmid to 4096 when enumerating resources.

If a resource group with closid >= 16 or rmid >= 4096 is selected for
RESCTRL_GLOBAL_ENABLE_PER_CPU, the upper bits are silently dropped (for
example, closid 16 wraps to CLOSID 0), programming kernel mode with an
aliased CLOSID or RMID and breaking QoS isolation.

Either cap the supported CLOSID and RMID counts when enabling PLZA, or
validate the IDs and return an error when they exceed the hardware bitfield
widths.
======================================================================

This is same problem reported in patch 3:

The CLOSID and RMID fields are getting truncated if its widths increase 
in the future.

Spec provides option to increase the width to 15 bits for CLOSID and 31 
bits for RMID. The MSR layout increase in patch 3 will fix that.

Should we also cap the num_closid and num_rmid when enabling the PLZA?

======================================================================



[ ... ]

  > diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
  > index 3e2da56427a6f..43c41445c6fc3 100644
  > --- a/include/linux/resctrl.h
  > +++ b/include/linux/resctrl.h
  > @@ -741,6 +741,33 @@ enum resctrl_kernel_mode {
  >
  >  #define RESCTRL_NUM_KERNEL_MODES (RESCTRL_KMODE_LAST + 1)
  >
  > +/**
  > + * resctrl_arch_configure_kmode_global() - Program 
RESCTRL_GLOBAL_ENABLE_PER_CPU
[ ... ]
  > + * @enable:	true to enable %RESCTRL_GLOBAL_ENABLE_PER_CPU on CPUs 
in @cpu_mask;
  > + *		false to disable %RESCTRL_GLOBAL_ENABLE_PER_CPU.
  > + *
  > + * The callback programs %RESCTRL_GLOBAL_ENABLE_PER_CPU. A 
configuration starts
  > + * when %RESCTRL_GLOBAL_ENABLE_PER_CPU is activated and ends when 
the mode is
  > + * deactivated or userspace changes the backing resource group, 
@assign_ctrl, or
  > + * @assign_mon. Each call for a given configuration uses the same 
@closid,
  > + * @assign_ctrl, @rmid, and @assign_mon; only @cpu_mask and @enable 
differ.
  > + * Before a configuration ends, it is disabled on every CPU where 
it is enabled.
  > + */

As reported by Reinette Chatre on v4 [1], does this contract accurately
describe what the architecture must do and what the resctrl fs callers
guarantee?

For @enable set to false, this omits that the architecture must return the
CPUs in @cpu_mask to RESCTRL_INHERIT_USER mode, which is the only callback
resctrl fs makes to restore it.

The lifecycle guarantees also contradict how resctrl fs calls this hook 
later
in the series.  resctrl_reset_kmode_global() passes RESCTRL_RESERVED_CLOSID,
false, RESCTRL_RESERVED_RMID, false, false rather than the active
configuration's parameters.

In addition, when userspace changes @assign_ctrl or @assign_mon on the same
resource group, resctrl_kernel_mode_write() calls
rdtgroup_kmode_global_activate() directly without disabling the previous
configuration first.

A future architecture backend written against these invariants (for example,
tracking per-configuration state or pairing enables and disables) would 
break.
Either update the contract to match the reset and direct-reprogramming
behavior, or update the callers to honor it.

[1] https://lore.kernel.org/r/0764a430-f64a-4655-a44f-5c2ff15f2ed7@intel.com

================================================================

Will add this in the contract:

- When a CPU goes offline or %RESCTRL_GLOBAL_ENABLE_PER_CPU is 
deactivated, resctrl resets the affected CPUs by calling this hook with 
   %RESCTRL_RESERVED_CLOSID, %RESCTRL_RESERVED_RMID, @assign_ctrl = 
false, @assign_mon = false, and @enable = false.

Thanks
Babu
