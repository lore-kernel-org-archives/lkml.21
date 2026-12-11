Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797021537;
	b=JdyOdu7YHI14vsgLi7w9qSat4MIfbwo+o53L40Tm/1wTUJTMyuasahqPkB7BEVDLsh3G
	 LTLCtHXBNYfwNeBtSL3CyQlD32KTDH9crqMN+BFPTF4DOZMEksdnyx/5Uuv8KmMOqBrPd
	 LC9SP9ltf0j/CbqH8Y/LGa3dgoOklc1idSm0OgOgG/FWcTwJxwGLRQE/NkBDh48RaXIuM
	 9s+UkfOvXqkcfi9EP1uDt94wgotbw+SIw1lW13QbAhHInZD1g2bVFfjhDIUFxtOG7Blf/
	 X2wyJbDfKKpQz1IfXNmXf3wWZE/h0hMI3+xVk4y/v57FzU27Ql/bHT7t9umkiBRlrOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021537;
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
	bh=LcM3BwzFNZ9zeZwv7otSIlkTVgaGJQW7JQgAg2m9XYo=;
	b=pR/dUd/4TKp84lcqWqO+crwGHunPSBLxM4lfVFaw/WwzVuVSAv+rfS4o2cg0Mg0Dl4DO
	 ZD0oXZiXCiSJIyG7Vd7TO8bHfxs2fQ4LfeT3jAiuA9pqfPfhl+00ZUXMXoSErDckprKh4
	 QM518v2PgPdNG3gWqOiA4bnAqAns19tPVokE/CwCrZq5+7cAw4/ZgQu0YyWj70sxLQd1G
	 HOLfFlBtiIuMtM4BDcJOl8wqJqz4RXudKkyDaoBzv3gZVndas3UZiXAJE/HdSLskWMXlo
	 4GZLPCShl6JV51Aua4W2qdSZZHqlahtMiOT7guj/Aj0Bg9Z0mu+FfVraz++FcYG8L+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=UuRBn15h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.41
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010041.outbound.protection.outlook.com [52.101.56.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DE6F606A329;
	Fri, 11 Dec 2026 20:38:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DE6F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=UuRBn15h
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fVNwKZqOO3XLgQKsNHHNEDaA+US3Mqdw5qj+RXfCmDmFE4U5+gSQACe9s4gs3UMtvDusSLh751C/ozsc+jMlggfXGnc2btIULs96aPqmjF81KUHiODJofj3ee8jckCmWf9miurxl+f67wIFVVgrhhxVtSnhJYeIZtpMh1GOcJ1OKr+4lsx7WZGdcl1F6TdtROLEcVt53Jlj1RpCUi4oiUythgECWnxzFD02AejJ1o7qYpkaBOjPFHn8RNvbZET1Xwr6LsL1CBq3YEBVOsCTwmW+zzDTDTsxYQ+BAADiaMZ7bB4wk9HTVmccYojW5PktzNKMDYpZWqJpvz01DAWkc4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LcM3BwzFNZ9zeZwv7otSIlkTVgaGJQW7JQgAg2m9XYo=;
 b=bL/vNBof6xReW2Edd8mQlglfma5TZenONlCX0qe9uV/vUa+erirnYRYHEmv7IPq3zGVL2fJjzIjNxZvvovo0xyMqmCSSvveXgPCn5dthknJJpQn2t6l6dYuDG2o5y/QqmgfUPZNdviOp2WvxvIxD/Bk51L8/y9u2UQxEm+O2l5rW1CXw39My8654c3242A4rvo+BKzgDhOccmgPiIafGOCxUxctEnJaUtQIOiRo7AheU6vsD0Ak4QP95bzEJ30B0LD4sN6BErvpq3EkYwaH5NvY3awrPtlgVM1xEZo/DKxrXSEM8FSjaYoTMyfETT+KhLMBZiTB/3EpBmVU9SOw9iw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LcM3BwzFNZ9zeZwv7otSIlkTVgaGJQW7JQgAg2m9XYo=;
 b=UuRBn15hE16nr8uke33h2lDHLeN6HLUM6VKksYB1i+chdRkxZtjdfB9oMChMNowtK6iE4AxE/sxmt/GIPf1J87cPv6+31SRk6dNkJ9sWq8Dl0Ud2XosPLnhrcWQK+91P4q9srMzbQUarCrlvkYBGT6IZhsmKBUcxH9ByIf6MsM0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5320.namprd12.prod.outlook.com (2603:10b6:208:314::17)
 by SJ1PR12MB6027.namprd12.prod.outlook.com (2603:10b6:a03:48a::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 20:38:50 +0000
Received: from BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1]) by BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1%3]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 20:38:50 +0000
Message-ID: <fdcd89cb-8894-461c-89cd-c76691e67710@amd.com>
Date: Fri, 11 Dec 2026 14:38:46 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 18/19] fs/resctrl: Allow userspace to write
 kmode_cpus/kmode_cpus_list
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
 <f236e7f6d752b59d8871e13e439357221ee2c503.1794437052.git.babu.moger@amd.com>
 <36f63c34-6ade-4ca1-becd-3043b4c8a6fe@intel.com>
Content-Language: en-US
From: Babu Moger <babu.moger@amd.com>
In-Reply-To: <36f63c34-6ade-4ca1-becd-3043b4c8a6fe@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH0PR03CA0294.namprd03.prod.outlook.com
 (2603:10b6:610:e6::29) To BL1PR12MB5320.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5320:EE_|SJ1PR12MB6027:EE_
X-MS-Office365-Filtering-Correlation-Id: 4c13f2d5-db7d-4743-b4f2-08df57c6c32e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|366016|23010399003|1800799024|22082099003|261026140227099003|260925021311599003|260925022911599003|261022075727099003|261028144727099003|261102123227099003|261022105027099003|261009223027099003|261026121527099003|10067099003|260925021911599003|261021121427099003|18002099003|11063799006|4143699003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	SuGNJTU5+V1mTjAe9rW4iX6T2nLWU1eE6P+H1aKxaMKRKK01M2dQlDX/ZdSV4VyJrwDhTeeY2SwL0Yjjqt3WF4k77g5hWZCdoVq8K0SJcx1BqWQlCYZ29yEtQZozIGB1aUvo1zod/dkxSwO7fYSDQ4Wu4QVsl5tu5hCBOwest062OlxEY6aT/9+pt5U5OgwWlQr6AZeXMX4A0iZjEHyy8+prpDa5MCzE0r4JM6n90RrRO3qFeL0OxHo+pTqcXVisPN9TGies2kxFFecSzCGVprb1oX0Y4IoAk1d1v3LcE2HnohbKejsuRVTRcadMr9R44fAsChhqhuwUKgEPiPewv9oSfPixWFHWKFVKaUDNiskO9rfkaDVoHn/14GRVeBz7j1YjsjqRmWmFaWH4htYaz7YpRi+SVhhOPNdGUTnwBDxYpYfjqHtCsJxa/sAWtyTe1WUz24iNsxy44Eoo3bp2Z48XwI8LY1qwOTh9YXqIUWkxFHj3cRmVeeXWFGgKthlij7erVPS232IKPySF7+2//qAag5630Or/Txu7vquAv1/TcyARXd6jlLIw73ZpoLPolqAGUlPU3bJZAk7xYh34+qg0vVgIyZlLLRzi4xJPZtkvoUpxZPTSKRt0NEwNIb2qaU8WG5D+XLyumYg0qGKkIDzk4Ywr8uYFzFEfyuJbfC8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5320.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(22082099003)(261026140227099003)(260925021311599003)(260925022911599003)(261022075727099003)(261028144727099003)(261102123227099003)(261022105027099003)(261009223027099003)(261026121527099003)(10067099003)(260925021911599003)(261021121427099003)(18002099003)(11063799006)(4143699003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?akxpalNvU3hsT1dGbmxBWnQ0TGtVdjlRSzFTTmdmTkZ3bkQ4VnI4ZFIyOWdI?=
 =?utf-8?B?R21HY1dZaG1yM2ZYQlpWL0xFazh0TzBDb2ZtT21rLzRCMS9ldmZoQnV1Q2E0?=
 =?utf-8?B?N0tNOW9zWjJqSk9iUkZ3WFhtbER2RGVSQi9SSUpHTlRrTEFxay9rNkJPN0R6?=
 =?utf-8?B?azZoVG5hSE0vMjhVcWN6eElsRWZZQS9zc3FvYXdhMEozODZaY05NQjc1cm15?=
 =?utf-8?B?VlRwbkVnOGpRZkhMSVVrQjRMRFZDVGM5ZitsQlA1SnJOWHlBckZDdjloSmxp?=
 =?utf-8?B?QW1MTUszWS9CZzRHVE5pclRJb1JMVnFCM3VtanY0UWtkalZTUHpZaFpKWFhM?=
 =?utf-8?B?bkV1TzVXOGJxb25teWg4QWd3ZUFIOUtFWmZzaDZ5cU8yY0VHdzVmRWpjRzZ5?=
 =?utf-8?B?T2ZxaGRtYTFkNS81ZHhCaHUrbi8rRlM5MEFvQjRIYmFhSFM2bjF5WXNUazlE?=
 =?utf-8?B?aTc0b2dLaHUrWTN3OHY3N2Y1UVdXV1hnWERjQzBsSUM2R01wbWxqbmxYRjc5?=
 =?utf-8?B?L1dDQTlLOFZpeEhBamhOYUdZMDhUYUZVU3RUT3VUbS9qNi9RUjRLS3Z1WnJU?=
 =?utf-8?B?bFkxQ21uTDdOclM0QTl1MzJNNWVnMHk2bG9HYnZ2TWtrYzJrbXI4VnVwdkE2?=
 =?utf-8?B?ZkkwTzNKajNHZjRWcjZSR3FoSUNEZW9vYnp4MEZNZDdRc1ZPdEdIV3NrcUFH?=
 =?utf-8?B?dk1NSklaSWZSbVl1ZUtPbDNxdnVFUEJxNVk5YlZJSEQvcUZuZ21kWmF4ZUZW?=
 =?utf-8?B?T01oSFA4a2MzVHVtMG1zWVM3YTErNk1aMDhuZWFPNGVtUzFDclAvYkxBd3dP?=
 =?utf-8?B?THovcFFpM3pMc1FtY0Nqd3ArVTRsVEtYQ01Pa052dlhtOFJtb0wzaXFSUUdN?=
 =?utf-8?B?Vys0bXAyR3hLZjhTRWx4bFB6aW9XNVlCOGtwWEJLaEt6d0NiQ0NQUWc5VEN0?=
 =?utf-8?B?d0R1SDlrWDl4eVpTYVpMZXNOa0VBMDNpdWZCUXp3WDRzdUJYMVcyeVR1c2p2?=
 =?utf-8?B?aEQyRmc3eE4yMEdjMjVweFUvTFdBRnBNUTFlcnVwWG1PSE1TQ3IwdjFNWG1Z?=
 =?utf-8?B?ZCs5d1F3dVpSQldiMGlLVjV4N2hUNWZFbE9TN2t0V2JkZndqNSs0TGRkbjY2?=
 =?utf-8?B?WmxybzRhWmcyS0xlUkI3VjQ2cVR2ekJFSXZ3K3JRNVp3YjF2V1Z2MDFhQkxR?=
 =?utf-8?B?MHA2T3F5aUJ0T090cFk5LzdNd0t1dFlyL1AvdmQrdS9DNmhMWHI3UGVlYlhB?=
 =?utf-8?B?TVlicmI5elZPanZ0cE9QS0JoUkJiYXlmR1NyOGJpY0ZicmlVcTFMMDZEZ24v?=
 =?utf-8?B?SE5jUTdhY24xVUFqcTFPYVZtZHE4ZlduSTlYbCsyaEZWL0RuR01sZkJpSXMr?=
 =?utf-8?B?MVZPaVlvdm9hUGMzYXpCWkxNWDlKbGthMTBZcDM2YlgxcjFvS3RnNHNmenlI?=
 =?utf-8?B?WHR3bG1xMnAyYWYwSVVvYUZxdWZndzc1K0huWDVVaTVzcEk1K3ljMnhBS1Vh?=
 =?utf-8?B?bkJzbVp3VXNxU0psbERLUXRuL3JrRzljdFB5cEdYMnFMSTFya2hFdlM0cG9D?=
 =?utf-8?B?WllXWEVzb2YwazQwSlJsa2xwMTdOV0VxWXUzT3prMGZySEppOVMyQXBrUzRU?=
 =?utf-8?B?dDRMU1R2ZHEwN2ZEUmdYYnFLVm1VbjBhSG9XelZQSDVNQkZlQUd6bC9YVkls?=
 =?utf-8?B?cEpHV1EzSHMra3RLTG90a0gxNTBYc3BxYUg1YldLdEZGZ2t3WkdDdTFXM2pK?=
 =?utf-8?B?Y2crYWlKZkFjOFIwZEkzTjNHdzZIbENidnBEcmRiUmlYSTZKYThNZHdkc05H?=
 =?utf-8?B?ZlpWc0dMUllGTS8wRTlqVzhPb2RmUlNXenhocmdkdzdCVmh2Vmx5eEdvMDVk?=
 =?utf-8?B?bTZVd0lGblBISUh4QnRUTTRuY2Vxa294UExQVTc5OTAzWktnOWFWaFRZUnJ2?=
 =?utf-8?B?TTlRNnF0dkczNUtCSDQ2eUowUXlib1M2UUJNVFBraktteTRzMGk4RnY4TDhO?=
 =?utf-8?B?VnhOb09yV2s0Umk0SDZLQ2dXYitqWklSMHJGb3EreVhzWWROWEVZVVYxRE9R?=
 =?utf-8?B?WGF5N2VoYXpOZzJhWU00Z1QvZEZUTktuMG5ydGJwYlFKMGF4bXdqYWx2UVJ0?=
 =?utf-8?B?UVFmVDRLQVdhWGcrUHZLMzlBSzZVT1M4VFN2QTZXNnZ4czl2eWlpU2xjNkN6?=
 =?utf-8?B?MENSWS92QzVFZUxwcWYyRVptdStrVW85MzQ1ODdJT21EalZKUjRBNjdzZ3RC?=
 =?utf-8?B?UkJFcHhOdTlVMmh6NHZ6L1BqWDJqVEtQQVNYczJaUWRYTUF0NEVHQlNxMmIr?=
 =?utf-8?Q?0T+apeFIOCZryUs7hv?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4c13f2d5-db7d-4743-b4f2-08df57c6c32e
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5320.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 20:38:50.4201
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +qwNaQHIsxqI7WNbKc5nZjWtOAAmqv+t/hCCMBpfMtCMmZ7Q7Xxb0fYXAqMnpLFs
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6027

Hi Reinette,

On 12/1/26 23:11, Reinette Chatre wrote:
> Hi Babu,
> 
> On 11/11/26 2:44 PM, Babu Moger wrote:
> ...>
>> diff --git a/Documentation/filesystems/resctrl.rst b/Documentation/filesystems/resctrl.rst
>> index 1a1877222624..2f0f6f01766f 100644
>> --- a/Documentation/filesystems/resctrl.rst
>> +++ b/Documentation/filesystems/resctrl.rst
>> @@ -716,6 +716,36 @@ All groups contain the following files:
>>   "cpus_list":
>>   	Just like "cpus", only using ranges of CPUs instead of bitmasks.
>>   
>> +"kmode_cpus":
>> +	Accessible only within the resource group backing the active global
>> +	per-CPU kernel mode (see "info/kernel_mode").
> 
> I think it will help searching documentation to use "global_enable_per_cpu"
> instead of "global per-CPU".
> 

Sure. Will do.

>> +
>> +	Bitmask of the logical CPUs used by resource group backing the kernel
> 
> Similar to earlier feedback, this can be something like:
> 	"Bitmask of the logical CPUs on which the global_enable_per_cpu kernel mode
> 	 is enabled."

Sure.

> 
>> +	mode. When kernel mode is activated through info/kernel_mode, every
>> +	currently online CPU is included. CPUs that come online later are
>> +	automatically added to the group.
>> +
>> +	Writing a mask replaces the CPU mask. The mode is enabled on CPUs
>> +	added to the mask and disabled on CPUs removed from it. An empty mask
>> +	disables the mode on all currently online CPUs. CPUs that come online
>> +	later are still automatically added to the group. The mask must
>> +	contain only online CPUs; masks naming offline CPUs are rejected.
>> +	Errors are reported in "info/last_cmd_status".
>> +	Example::
>> +
>> +	  # mkdir ctrl1
>> +	  # echo "global_enable_per_cpu:ctrl=assign;mon=assign;group=ctrl1//" \
>> +	        > info/kernel_mode
>> +	  # echo 0-3 > ctrl1/kmode_cpus_list
>> +	  # cat ctrl1/kmode_cpus
>> +	  f
>> +	  # cat ctrl1/kmode_cpus_list
>> +	  0-3
>> +
>> +"kmode_cpus_list":
>> +	Just like "kmode_cpus", only using ranges of CPUs instead of bitmasks.
>> +	Writable with the same semantics and restrictions as "kmode_cpus".
>> +
>>   
>>   When control is enabled all CTRL_MON groups will also contain:
>>   
>> diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
>> index 86bd6a66812b..0d67e7086e25 100644
>> --- a/fs/resctrl/rdtgroup.c
>> +++ b/fs/resctrl/rdtgroup.c
>> @@ -427,6 +427,114 @@ static void resctrl_configure_kmode_global(const struct cpumask *mask,
>>   					    enable);
>>   }
>>   
> 
> ...
> 
>> +
>> +/**
>> + * rdtgroup_kmode_cpus_write() - Write kmode_cpus or kmode_cpus_list
>> + * @of: kernfs open file
>> + * @buf: CPU bitmask or list from userspace
>> + * @nbytes: length of @buf
>> + * @off: unused
>> + *
>> + * Update the CPU mask of the group that backs the kernel mode.
> 
> "Update the CPU mask of the group" implies rdtgroup::cpu_mask, which is not
> correct.

Yea. Agree.  Will fix it.


> 
>> + *
>> + * Return: @nbytes on success, negative errno on error.
>> + */
>> +static ssize_t rdtgroup_kmode_cpus_write(struct kernfs_open_file *of,
>> +					 char *buf, size_t nbytes, loff_t off)
>> +{
>> +	cpumask_var_t tmpmask = CPUMASK_VAR_NULL, newmask = CPUMASK_VAR_NULL;
>> +	struct rdtgroup *rdtgrp;
>> +	int ret;
>> +
>> +	rdtgrp = rdtgroup_kn_lock_live(of->kn);
>> +	if (!rdtgrp) {
>> +		ret = -ENOENT;
>> +		goto out_unlock;
>> +	}
>> +
>> +	if (!buf) {
>> +		rdt_last_cmd_printf("%s: Invalid input\n",
>> +				    is_cpu_list(of) ? "kmode_cpus_list" :
>> +						      "kmode_cpus");
>> +		ret = -EINVAL;
>> +		goto out_unlock;
>> +	}
>> +
>> +	if (!zalloc_cpumask_var(&tmpmask, GFP_KERNEL) ||
>> +	    !zalloc_cpumask_var(&newmask, GFP_KERNEL)) {
>> +		rdt_last_cmd_printf("%s: Kernel allocation failure\n",
>> +				    is_cpu_list(of) ? "kmode_cpus_list" :
>> +						      "kmode_cpus");
>> +		ret = -ENOMEM;
>> +		goto out_free;
>> +	}
>> +
>> +	if (resctrl_kmode.active != RESCTRL_GLOBAL_ENABLE_PER_CPU) {
>> +		rdt_last_cmd_puts("No active global per-cpu kernel mode\n");
>> +		ret = -EINVAL;
>> +		goto out_free;
>> +	}
>> +
>> +	if (resctrl_kmode.rdtgrp != rdtgrp) {
>> +		rdt_last_cmd_puts("Group is not backing the global per-cpu kernel mode\n");
>> +		ret = -EINVAL;
>> +		goto out_free;
>> +	}
> 
> Another potential user of a new rdtgroup_backs_kmode_global() helper?
> 

Yes.

>> +
>> +	if (is_cpu_list(of))
>> +		ret = cpulist_parse(buf, newmask);
>> +	else
>> +		ret = cpumask_parse(buf, newmask);
>> +
>> +	if (ret) {
>> +		rdt_last_cmd_puts("Bad CPU list/mask\n");
>> +		goto out_free;
>> +	}
>> +
>> +	/* kernel-mode association is only programmed on online CPUs. */
> 
> Please pick one: "kernel-mode" vs "kernel mode" and stick with it throughout
> the series.

It is is kernel mode.  Will fix it.

Thanks
Babu
