Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797620834;
	b=w1hmRMPpi89rBbhe36yQCK1T7jIC/SJcjVNAlZDiC+MCD/Ki89cF/z0wXcrhi7ev1sfO
	 Sd6rtmBaU3cvvVeOFOkk8CuJLTAAebS5+jjUAwTEwICeDEifH0YTMI6opedMm+oVN/d9W
	 N74Ths4rg8v3I82PulRsBrjRzzHoI58lXxGC1pL+FSS8WFE1d87mcuVU0J/p979GJR8Cg
	 e9Tc8aSk0A5RD+4pfoIRZ/6+Aj+98kMJQLRpAzjrGGy4rfDIGZrk55laCs75/MTPOFw7W
	 NUEkPgIqtTyw83cIHgWLwjP7WX6G77MUcde3saw30aDmDKYEgcykrkVLeWtdaBIMkhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620834;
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
	bh=n7wVjTj36t6aWXi0rA/rze+CagX5VM/MiKO9/6jvuVs=;
	b=uh1xPXWaY1V8Kv2lxdqhI/9V6jwNUpdaCvhzN4J4qzK/YHFtFv2J502K/ZliGBgNQFYW
	 ChKxQqw+6wEt7FawwmUD/sJ7jJ+Cuc5V4EnlUebdZ7j3qHfH3N2TLKlHCGDuTZVL8I78j
	 LAA75DupCCJPdItlhTR9lqGRIhkErmqX9oOYBYlfxi4tTjyVJTQ90QPwVzV2C3wwLh0YL
	 QFi557S460U39TyQ4Z745/6KVCDp3A2A4dSDySdEStW9sFwsfOuw6qoOzqC4Z5YDxJCGc
	 W2V8zUX3d4S7GE8oOTZjZ+4PX05b8RFCiDGkvzwwMFHtqfvoJeCwZOB3iOI+z3/GG5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=pVEJGqFy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.22
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011022.outbound.protection.outlook.com [40.107.208.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FE76606A682;
	Fri, 18 Dec 2026 19:07:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FE76606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=pVEJGqFy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yECfY2cPAV74eciVzF2/hmtougifuIdltD40/y195/ngZ0fzfm+kDR0OeFLVNrgN0SNNZvHZ+m5w20D0PtxOHuN3F9I1+8j77d8rRy57nmimpScctxdQwaMQ0Mf+QnLnbX/sgjWa2lh93swQO2WSAfzk+VlCSP0ZEmo/o/N6+7WJBEQRKvH7eaO5GE8qkdoBwaHEQLbWPlMtf5keeJgJMpDmGharIcD5w11s7Q1DYtM9G9IZfKpqEY8Ffwc2+EhZRo78P4Ib0Ee1KA9HSTWcLpt/T1umaSzFUowa1eG2ms8vevkWyOP822z45J571zYIT27nmvRjE2w2y/6ouIBYuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n7wVjTj36t6aWXi0rA/rze+CagX5VM/MiKO9/6jvuVs=;
 b=CFUwr/EMVWZZhcDcq9stp2mGy0UynfmvoZz9uJyxBMqfxkIbVQj0faSPULz8XgXbvQueAeDy8KmgjEaqQn7Yjznn/cAKAoipkg7RIVI0Iv6WHNFitKTRC4lc0qmKbqfU6cUUrImCTFjESCt2mzMqcWeUiV1mUYlE644O5RQXjP30IQ8yMXH/LICvJ2nxHJyCJKyVQYIBv4jK7GJ7oZaKDawTn+bCLb8UGuvAS82/GzF0UwJnRwx09m2uQC3GTdAz+PHPwYPc8+6YwZhJlc0U2XgoBQTUlBgBVPIq89wV3KpWYOT5LY5L1D2HpdOOeFaNK8++znjRwQPc8F0cEcKcHQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n7wVjTj36t6aWXi0rA/rze+CagX5VM/MiKO9/6jvuVs=;
 b=pVEJGqFyqEPzZoMOySsd+uE83D0jISKIeApX7qq7MM8gdb5RTZ4Up1sYCPpfPhOenwxjIVKMOtLvb4+A3usQSY56zdLNdtsRFeXdMoTUD28MgOQT3rer3A+fPp4je/LOZHuw6u2uvFI38r4Qg8st1K9VU6dN4XD83PU9xmLNyac=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5320.namprd12.prod.outlook.com (2603:10b6:208:314::17)
 by SA3PR12MB177419.namprd12.prod.outlook.com (2603:10b6:806:53f::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 19:07:11 +0000
Received: from BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1]) by BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1%3]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 19:07:11 +0000
Message-ID: <82eb5e39-f21d-4b11-9d0c-06fada918934@amd.com>
Date: Fri, 18 Dec 2026 13:07:07 -0600
User-Agent: Mozilla Thunderbird
From: "Moger, Babu" <bmoger@amd.com>
Subject: Re: [PATCH v8 13/20] fs/resctrl: Add CPU hotplug support for kernel
 mode
To: Babu Moger <babu.moger@amd.com>, tony.luck@intel.com,
 reinette.chatre@intel.com, ben.horgan@arm.com, bp@alien8.de
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 x86@kernel.org, Dave.Martin@arm.com, james.morse@arm.com,
 fustini@kernel.org, tglx@kernel.org, mingo@redhat.com,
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
 <4706956cd63c79f6421b542ac4959def58cfa77d.1797449633.git.babu.moger@amd.com>
Content-Language: en-US
In-Reply-To: <4706956cd63c79f6421b542ac4959def58cfa77d.1797449633.git.babu.moger@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SA0PR11CA0016.namprd11.prod.outlook.com
 (2603:10b6:806:d3::21) To BL1PR12MB5320.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5320:EE_|SA3PR12MB177419:EE_
X-MS-Office365-Filtering-Correlation-Id: afb2f9e0-9ced-49d7-b735-08df5d3a1ec5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|7416014|376014|1800799024|11063799006|4143699003|56012099006|6133799003|18002099003|22082099003|260925022911599003|260925021911599003|260925021311599003|261026140227099003|261022075727099003|261022105027099003|261026121527099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	EF8QViNA5Wj2pi7tIl/VgM3Xg0wLAqfi4siZ/AtDHgot5knlKF+7CQ4/OvHNSNP70Ug4mavSTDwdA7BKzNJqvsswgRIkNi7+O3QYy6QogQhdTa2YtAOPJ1KrITiYHn/Obw8rfndMOV8rsiT16bUIgc0MIV9xM+7N8nHKRWP46V9g4Qg8dQAHdkIy/jrzRje6MV+c6oEaaqsshBaV243+LXpp2Mc3d4jQBXgPz3cVKX38xJZDnHcbmmYm6k56ZwmcwCZoRMCBBl3u8zuOllzeChovPaLx+azZU1sKd7ctwAnhaPS4tLhzaforxxnblDGiHxo+e+Y3JAMuaUTHHssJBm9u39cHcMLyR2+jojykbpS2Kv5vW7U8iNKMm2/70zRFfJ6wvV5m+d0OseQY8D+VYoxRUpL6zAJ1l17DEplqht0nUQaWBySsAl6ySyRAhFLSO/Y+nE6se5RWMMFHpespZyKkO+GN4ip1J900lx+4lGJQWMrIAf1OnLBStz66eG1i7SCwbpxMvLHyl4roLOxMmgbYXlzkICpcUxOyZw7/k4+G1rqk9jrmvaV4Unb4tYazpoOWCLNBzTOFL8bUrIj3arm+P6t51ECRDrEviv0bqzA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5320.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(11063799006)(4143699003)(56012099006)(6133799003)(18002099003)(22082099003)(260925022911599003)(260925021911599003)(260925021311599003)(261026140227099003)(261022075727099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?citKeWYrejJTVHhMYVdoYS83RCtEaHk2M1JrZ3VNOGhVajBGSkhsdjVNNmwy?=
 =?utf-8?B?SUxvenZBYS95UFhOQ21YZFNFdE5MaWpxM2J4MWk1eHpMNS9LWFBuWUorY25z?=
 =?utf-8?B?QmoycGpwaVVKN29Ndy9nWXArdG9tTkZWeXE4MXkrQ0YvTzZGTVk0Mno0Tmd2?=
 =?utf-8?B?bnZaTUFuZktuV2UrcGJCVTlUK3dTejdiOGNIb1hZbWU4VzRwNFIwWmk0TVVR?=
 =?utf-8?B?VlNZUGRTOEYrMUVwVFhrUFZ3ZEtSQk5CMVY3VnpEUTBVcHZjL2RnV3pBZzI0?=
 =?utf-8?B?MzdvMWwwZGZ5R2hadXArNGx5bE5qUmZSTkw2eTI2OHhKSTc0L05UdHVzaGNJ?=
 =?utf-8?B?N2VHSFdwaGVIZXh2R3U0YWN3dk9Lalo2WUtYSkpOQmVFYmJFbDI1R2p5MGlr?=
 =?utf-8?B?ZzNBVi9RUlJVMnR2NjVlNkpoNG1RRkYzUUJwUE9JcGxkVFhRZzhZTTg5L2Nt?=
 =?utf-8?B?QXJ1RVFiRE5CTHZyR0F2amhlSEtMcE5MaENZM2JjWmdnNUtDNlhVZVRic3lP?=
 =?utf-8?B?Rjg2UVRoS01jak01M2dkWUtDRmVCQlpIYzBEbEJoSXVrQmY1c1cxaVlRZmcz?=
 =?utf-8?B?c3BHSmZ6cWJjRk01dXZRVTFjd0J3RkRBTE01Z3p5cVpBdzMzeU1uUUVZQ042?=
 =?utf-8?B?bVZFTXFxTUNTeXNDenQrb2owMEFrSmN6SmtnQUY0WHpXNnhJSmZQN1ZSMGNT?=
 =?utf-8?B?RW00emlTV0RvVFBMUUlTV2cxMzF5U0lNbEI1bmM5WmFnVE0ySHhXcDN5eWNO?=
 =?utf-8?B?ZGNHd3I2ZG45aDFjckZWUE9HRllrbzR2dnZrcEo4QWpIa255M2lEakt1WXNw?=
 =?utf-8?B?Q2hUUUpNWVFoUDQ4MC85alcwYmNVc3JORDBzSmdHWFJOaUI5S2NqL3pVdVh4?=
 =?utf-8?B?TVlMMGdXQ2VDSmgvTW1qMDN3dW5wOEFjekdTMDN1cDdkZC9nSnVQeHIwQWpO?=
 =?utf-8?B?eHIvbjBYWm9CaU8xS20ydFZORTFsTi8rTUluRVlrRGhSZnV0RVhyY2Faa3Rh?=
 =?utf-8?B?Ylp2RUNFaDVFYkhXK1g2NnNFNmc3R0grT0JvZExlM29qK2ZXVzM1LzRzZWo2?=
 =?utf-8?B?MXk5dFpKU2t1dkZTUUlBeHZvQzlIalgzU3VNNU9aYXN6UlJDbnR2YS9aVzYr?=
 =?utf-8?B?ZUpIQVNVOGVodnoxYThVM05rd3c0QmtxaVlReFFqRG5vQ1BzSHI3RmFGNWFF?=
 =?utf-8?B?cUtBNHU3cCt4TENqZkxxV1VGSVpFbDkvcHVzVERNbWhzTXZFSTVMcDFpMXVD?=
 =?utf-8?B?S1EvQW5yZUpEMHV1M3dkcGFuTkN1WVJubXliNXorQ0Rjd0ZCVXA1VnRhNEVt?=
 =?utf-8?B?NnREUnpoUE9vL1BYNm9TM1dkTlNLZUVUbHE1K28zaWNCVld3aHFCeUlOVlZw?=
 =?utf-8?B?WnNuUkE0RTNkamtQcDY1aWdPV3dmWHI2WnNndzBlOXFwQXFTakdvNHk1Wmdk?=
 =?utf-8?B?dFZMalRSK3p0SUNJVk5yd0Rjc0tzb0NCVTVHOUN2Zm1GQnpuK2o5alY0YWdN?=
 =?utf-8?B?RHhieEZEdmNVaUY3WndjcTRMNUxaaU5jcHhacDNucHR2RS9kOHNVckF3OGZz?=
 =?utf-8?B?d3VEV3VXMjVGeGlJVE41WHNrMXFtSlN4S1Zva3hNbkVsSVhWT3BTY2JkeHFV?=
 =?utf-8?B?c0NsZmdSYVZUREJ1THlOdzhOQVVuMnBtTUxmZndpWjZvY0V5czBwT3JseStR?=
 =?utf-8?B?QXJqNW1neWFCcWZzTklHUVB0Ly8rUVRiWGI0NXFBWUFKQjUzWHYrMHppelJv?=
 =?utf-8?B?d2t3SmxRdTN0bUJhK21KZzR5YU1UMlluMlluSEh1Tyt2ZnpKeTdra1BqUW9S?=
 =?utf-8?B?UTVwWWowOWpIRkVJMnJDM0o4aEpTOFVEcWNVTnFmSFVmVGhKZnV6aDNoUnR6?=
 =?utf-8?B?dDJHT2xOTGhjbFllTDJQV0hLYzNzYUMyVzhLaVkzYi9sTVJ2UCsrV0tCcEo3?=
 =?utf-8?B?ODBWajJaZ1VpQ0hwanhlVExlOFRUVHcwdDdHaTh1ZmM2YlBJU0hoRG51OGRO?=
 =?utf-8?B?Ly9xaVFZWENXTlA0aW5DQUZaT0tsdWU5K3oycElkMVhySm9vTVFCaGRVZnhk?=
 =?utf-8?B?NjZGOEZVOE1WcWxhSm95TmJpTHBCZnEwSDdCa2E3alA2enJ4NXoxVHJHcEYx?=
 =?utf-8?B?SDRtY3pjbEM5bTlWMmViSTZ1OENHMGtTWHh2L0pheUhaSmt6by9lTksyaklG?=
 =?utf-8?B?ZzVWZUI5eE9WVU42RXduVlJpMHJyZFFxZmQwV3VjczZpRG9jWWIwOWpqRXFX?=
 =?utf-8?B?UmVmZytWMU9XUFY3T0o4Z3BteDJZVjdQc3ZUNUVKR1kza3RvYnpZbmhDaE9U?=
 =?utf-8?Q?Kr5jMXiZFGA4NeYgnt?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: afb2f9e0-9ced-49d7-b735-08df5d3a1ec5
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5320.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 19:07:11.7686
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BW1XgIJfjt4Ci8GE25iL3d1GOx5D2Ghc1rU5WcjaPwsdqO2/L47A7WjH/ROjV8l4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB177419



On 12/16/2026 1:33 PM, Babu Moger wrote:
> The RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode runs kernel work on the CPUs
> where it is enabled with the CLOSID and/or RMID of a single resource group.
> 
> Resctrl tracks these CPUs in resctrl_kmode::cpu_mask and keeps every online
> CPU in the same configuration: all online CPUs hold the current kernel mode
> CLOSID and RMID configuration and only whether the mode is enabled differs
> per CPU. While the mode is not active, all CPUs retain the default
> configuration, with all configuration values reset.
> 
> The mode has to follow CPUs as they come and go to keep this configuration.
> A CPU that comes online while the mode is active needs the mode enabled. A
> CPU that goes offline needs to be removed from resctrl_kmode::cpu_mask and
> returned to the default configuration.
> 
> Introduce resctrl_kmode_global_online_cpu() and
> resctrl_kmode_global_offline_cpu() and call them from resctrl_online_cpu()
> and resctrl_offline_cpu(). Enable the mode on a CPU that comes online.
> Remove a CPU that goes offline from the mask and return it to the default
> configuration using the new resctrl_reset_kmode_global(), which programs
> the default configuration.
> 
> Signed-off-by: Babu Moger <babu.moger@amd.com>
> ---
> v8: Rewrite the changelog.
>      Reset the kernel mode configuration of a CPU going offline with the new
>      resctrl_reset_kmode_global().
>      Use resctrl_kmode::cpu_mask instead of rdtgroup::kmode_cpu_mask.
>      Move the kexec reset of MSR_AMD64_PQR_PLZA_ASSOC to a separate patch.
> 
> v7: Changelog update.
>      Code comment update.
>      Added changes to reset the PLZA register during the bootup.
> 
> v6: Update the changelog in non-bugfix form.
>      Update the code to remove rdtgroup->kmode.
>      Introduce new wrapper resctrl_configure_kmode_global() to consolidate
>      architecture calls.
> 
> v5: Added resctrl_kmode_offline_cpu() to disable the kernel mode
>      association and update kmode_cpu_mask when an associated CPU goes
>      offline.
>      This addresses sashiko comments:
>      https://sashiko.dev/#/patchset/cover.1783461016.git.babu.moger%40amd.com?part=11
>      https://sashiko.dev/#/patchset/cover.1783461016.git.babu.moger%40amd.com?part=10
>      Also moved the patch earlier than patch 10.
>      [RESEND PATCH v4 10/15] fs/resctrl: Reset the kernel mode binding when an rdtgroup is removed
>      That seemed much more clear.
> 
> v4: New patch in the series. Patch taken from:
>      https://lore.kernel.org/lkml/20260611111706.1981788-5-qinyuntan@linux.alibaba.com/
>      Updated the code to enable kernel mode by default whenever a CPU comes
>      online when one of global-assign mode is enabled.
> ---
>   fs/resctrl/rdtgroup.c | 74 +++++++++++++++++++++++++++++++++++++++++++
>   1 file changed, 74 insertions(+)
> 
> diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
> index 01d869cb0ab8..9f8e6bcbbcd6 100644
> --- a/fs/resctrl/rdtgroup.c
> +++ b/fs/resctrl/rdtgroup.c
> @@ -444,6 +444,36 @@ static int rdtgroup_kmode_cpus_show(struct kernfs_open_file *of,
>   	return ret;
>   }
>   
> +static void resctrl_configure_kmode_global(const struct cpumask *mask,
> +					   struct rdtgroup *rdtgrp,
> +					   bool enable)
> +{
> +	resctrl_arch_configure_kmode_global(mask, rdtgrp->closid,
> +					    resctrl_kmode.ctrl == KMODE_ASSIGN,
> +					    rdtgrp->mon.rmid,
> +					    resctrl_kmode.mon == KMODE_ASSIGN,
> +					    enable);
> +}
> +
> +/*
> + * resctrl_reset_kmode_global() - Reset the kernel mode configuration of CPUs
> + * @mask:	CPUs to reset.
> + *
> + * Program the default configuration on @mask: the reserved CLOSID and RMID,
> + * not assigned to kernel work, with RESCTRL_GLOBAL_ENABLE_PER_CPU disabled.
> + *
> + * While the mode is active, every online CPU holds the same configuration
> + * and only whether the mode is enabled differs per CPU. While it is not
> + * active, the configuration is the default.
> + */
> +static void resctrl_reset_kmode_global(const struct cpumask *mask)
> +{
> +	resctrl_arch_configure_kmode_global(mask,
> +					    RESCTRL_RESERVED_CLOSID, false,
> +					    RESCTRL_RESERVED_RMID, false,
> +					    false);
> +}


Sashiko reported:

https://sashiko.dev/#/patchset/cover.1797449633.git.babu.moger%40amd.com?part=13

commit 36aa1296c6d0992cabd34fb80435ca7f31bbe6e5
Author: Babu Moger <babu.moger@amd.com>

fs/resctrl: Add CPU hotplug support for kernel mode

This commit adds CPU hotplug callbacks for the RESCTRL_GLOBAL_ENABLE_PER_CPU
kernel mode, enabling the mode on CPUs coming online and resetting offlining
CPUs to the default configuration via a new resctrl_reset_kmode_global()
helper.

> diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
> index 01d869cb0ab8c..9f8e6bcbbcd61 100644
> --- a/fs/resctrl/rdtgroup.c
> +++ b/fs/resctrl/rdtgroup.c
> @@ -444,6 +444,36 @@ static int rdtgroup_kmode_cpus_show(struct 
kernfs_open_file *of,

[ ... ]

> +static void resctrl_reset_kmode_global(const struct cpumask *mask)
> +{
> +	resctrl_arch_configure_kmode_global(mask,
> +					    RESCTRL_RESERVED_CLOSID, false,
> +					    RESCTRL_RESERVED_RMID, false,
> +					    false);
> +}

Should the kernel-doc for resctrl_arch_configure_kmode_global() in
include/linux/resctrl.h be updated to reflect these reset calls?

resctrl_kmode_global_offline_cpu() calls resctrl_reset_kmode_global() 
while RESCTRL_GLOBAL_ENABLE_PER_CPU is active, passing 
RESCTRL_RESERVED_CLOSID, RESCTRL_RESERVED_RMID, and false assign flags. 
That contradicts the documented contract:

include/linux/resctrl.h:resctrl_arch_configure_kmode_global():
  * Each call for a given configuration uses the same @closid,
  * @assign_ctrl, @rmid, and @assign_mon; only @cpu_mask and @enable differ.
  * Before a configuration ends, it is disabled on every CPU where it is 
enabled.

Another architecture implementing resctrl_arch_configure_kmode_global()
against this contract could reject or misbehave on reset calls that pass
reserved IDs and false assign flags.

Similarly, the comment for union msr_pqr_plza_assoc in
arch/x86/kernel/cpu/resctrl/internal.h still states that
MSR_AMD64_PQR_PLZA_ASSOC must be programmed identically on every CPU in 
a QoS domain, rather than every online CPU.
======================================================================

Will update the kernel doc in patch 5 to include the 
resctrl_reset_kmode_global() call semantics.

Also will update the patch 3 to say "MSR_AMD64_PQR_PLZA_ASSOC must be 
programmed on every online CPU in QoS domain"

There is no change required in this patch.

Thanks
Babu


