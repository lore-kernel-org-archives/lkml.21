Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797241487;
	b=3GM+fOkYuLA2n1ZB6ewNb4x9gTszYj0k0du3X1txrqHLhZwDv6k7hZ1npfSFM1Se1EVW
	 W4FOMzxuOqU+pkjmEj19DCwSqrIbA/iI0yy0Om4zxM+wW4C0ytGXGErKAURXoIzEqe/tH
	 6qMbfu3AexSBa/7aeMVFEN515wfQw7zeAI4HTgQiPRFVX3oler0XyVNukYfewM9KrLDF7
	 6Ki2lKBQk7VY2q1zYwPEiyJ+xLTMKByxR3wdF4E3bGjf1/HRKdGHlCHkHe+l37XrFDpEK
	 q3IshTfbuOl9YBDU6PFhmYmOMQXFR8vWaz91U3cSFLSiG9mtBkEuQ/MadMhN2P95z5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241487;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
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
	bh=b2LUhbkzv+LipOGpUhyEG+Y/i3zaUqIXZHCh/i9ufoA=;
	b=NbUBb6vUhTUzw+KxYjtosDtcmV1ZtU9eNJhilKeR8I5blc1mlMJkglpr3kBYo2JgFw70
	 RN0ae1YR9174xwgZKk61ZNI1cAwP1A6biaWrVZoYpnsHkjQ9XV+WUUFHLUax80+Z3+UI+
	 MoWKR3amwtVAH5Ke3pnxBk+4O/zvuX7SswKsDOfBezjLr9Ps/CTCtbY49+EiTmI2YREqW
	 QCA7vxMsjvI3kE7to00bwZdlISh7pFYYv19xCYstN1OkoWyzXutb/0EUo+jVTcAIiQQCP
	 MAoFPxPEsHQ8A5AVHwDsS2h1AECe/UQcOo+1vKipsh/IgiqYL06q+XLufalYbEz2p3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=eMUBRmAp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.49
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010049.outbound.protection.outlook.com [52.101.46.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51914606A31D;
	Mon, 14 Dec 2026 09:44:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51914606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=eMUBRmAp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oE327Sjw9yduFkSCZ+vbv/nnq8JyglM+PWvsDwVAGggX4BNJ4vtDBL5UIrQanTDtwdWCYf+D4f8/xI9KjNf9IVZd+QxwBoG3zdwgwivYHuL7w/9bMZsbZCtB31ICzauVTQ7YJpvhwykSpgVevfXpdJy1kZFz2WT49x0PX04rGth3mGb9G+SAoXICz+r7ToQysXaI2+gU8v9yDiZcV/OYMHo8TWi2rpvaUSdmEExE+9kKDHFYjE10tvWcdexA1yrbkKauZtX1NA99xsTCgmoLKUe5YyMHjbpBbArJ2mBOJBd2dHdMwdpxdNBp3/bENoslF5P6YYP7A/LxcH3ck5gkxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=b2LUhbkzv+LipOGpUhyEG+Y/i3zaUqIXZHCh/i9ufoA=;
 b=GEspcGi3p4h8SW0qP2Pw3aSK0B0Z8ZtylMGn8ouD6jFyrcBdRlPa7ZnXQAHDTaeCXo4W5e9+fTQqgqf33IW0xxazb0Mfdt6fzvZpCm7bRiTk28CUBjsMraBFqM2Wwd5lXlaZ2GTY3TTfPXkHZJvHt1p51GFwe4l2GuiQBfrVS5FNFjKycLAI9eAOv3RLXjq9vxonzoyFUgZUKto+Q3k718j56mvOidgjLRkbSw0qAWCD7S3IBMEQIdgmJZ1RaX2lFdry+x4jNmQlKbVER7C07PQDFJf5aDTM/6jqcThzc1fcl1Hygg0snJSelL5t1UVoiWNh+eYao3RnFlUB+JOp+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b2LUhbkzv+LipOGpUhyEG+Y/i3zaUqIXZHCh/i9ufoA=;
 b=eMUBRmAp6RKiaCL4LnkCrc0uBE5gqZ+kUmd1yIjAIDL02ALvLuVb53/VePncbqkQAshn2y/BpV/1XVLRRiNSWvrEb3UxXt9j8eM6cDWDwVib7+HLlkhLUNHvPsljLpS47aiT3bYXqrusUGF78PkPaJCNPBdF0uCZjK7FK6fMwwzHzU6cM9FG/Bhk1nHVhDZyJ1zLhzJq6p9nE8ZUgbLcG4vtmTEy3IBtn//FxjHdIZw7QJFULUNY9pRLaOv1zhxSKB0a+HtkFRG+34NCg+EXUjpaNIQbKuh1PPXK3MjtB2NCpCx5k2U6LGHHlWQxFqVWh/OzDR2760ljOHAhfeE+mw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS4PR12MB033229.namprd12.prod.outlook.com (2603:10b6:8:50c::24)
 by SA3PR12MB626779.namprd12.prod.outlook.com (2603:10b6:806:590::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 09:44:44 +0000
Received: from DS4PR12MB033229.namprd12.prod.outlook.com
 ([fe80::d666:2f16:7d21:b7f0]) by DS4PR12MB033229.namprd12.prod.outlook.com
 ([fe80::d666:2f16:7d21:b7f0%4]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 09:44:44 +0000
Message-ID: <14479c79-ca7f-462e-9d81-5e4da6646d44@nvidia.com>
Date: Mon, 14 Dec 2026 01:44:42 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 2/8] fs/resctrl: Disallow monitor group move when the
 RMID index changes
To: Jinjie Ruan <ruanjinjie@huawei.com>, tony.luck@intel.com,
 reinette.chatre@intel.com, ben.horgan@arm.com, Dave.Martin@arm.com,
 james.morse@arm.com, babu.moger@amd.com, fustini@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, bp@alien8.de,
 tan.shaopeng@fujitsu.com, jic23@kernel.org, zengheng4@huawei.com,
 gshan@redhat.com, x86@kernel.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org
References: <20261210034738.4151622-1-ruanjinjie@huawei.com>
 <20261210034738.4151622-3-ruanjinjie@huawei.com>
Content-Language: en-US
From: Fenghua Yu <fenghuay@nvidia.com>
In-Reply-To: <20261210034738.4151622-3-ruanjinjie@huawei.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BY5PR20CA0026.namprd20.prod.outlook.com
 (2603:10b6:a03:1f4::42) To DS4PR12MB033229.namprd12.prod.outlook.com
 (2603:10b6:8:50c::24)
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
X-MS-TrafficTypeDiagnostic: DS4PR12MB033229:EE_|SA3PR12MB626779:EE_
X-MS-Office365-Filtering-Correlation-Id: 1593d360-4271-4979-e643-08df59c6e1fb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|4143699003|11063799006|5023799004|261021121427099003|261022075727099003|261021123027099003|261022105027099003|261026140227099003|261026121527099003|921020|18002099003|22082099003|56012099006|261009223027099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	/q8ogpuIZ4q8N8DNAsLqUSENh3rWDLVJhlHBLiaNPfZHo78F0kWnc9sXOT52drnXYS0M3dTvgP2tTYAOMpU+qABxK5wIig5EmbnPwbVeskXdKpZ5xYw/kR1pDU/NPduF8k8NZvIYHHA+A8eoqtiedxyyY15hHnPh2kLgJu1MDV+U2eEQiwm5ywC62acsBJdznWJYjuyyHD2FyoQFTsMhmkbdyr3N+SImDdw1gC1XdDP7iEqxmsD2IKb78St6iA4oRjQMAZLr9nIWxMKfYGpXmOnFoL/kYhVG4rmKE+Zy+uo+bX+F2DQiGIPJny7TjUb47xY4pUGUBVE5rBI0O7ujOsjH8LTHAsGjjlDO8WyT3moTmvRBCcy/7gEAhduGci+WCCfLhJBRNCMVZZzimpAnBBeAnwQXfzYDxCS4qY3Vwt9NsXmoiIUoxG/8d8S/8wYbg/h26E4xw4hVx1KZ0YvBxjY3J26DD8Bu6ucad8cYrTTaSDIvfT0agkcyj2k1wHE9HNbhVnX2OBNEN0MlI8XBYCs9qaT1iqi4Wn/F6BYpGi3pgjIBgGcL8iuKw5URWklxeB5ppWXOiD64o92rOpw4435ZURrTNTd+N/GroG437PGVIOut+TzJo1f1oYBGvdcAGyg35KCnfnNDLHqaBgWTkoVzowdMYzuUcZYU+Q/H0wiSNqqAO7Hvgyci575oGI+uKnNNyI5zh8ndLENmroM1kA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR12MB033229.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(4143699003)(11063799006)(5023799004)(261021121427099003)(261022075727099003)(261021123027099003)(261022105027099003)(261026140227099003)(261026121527099003)(921020)(18002099003)(22082099003)(56012099006)(261009223027099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dE5XSWcvZDFZWWJtT0Z4dGdsc0FKTVNPY1k0VjZZSHN5YnlKNUVHSjI0OUpD?=
 =?utf-8?B?QjNEK2g4cG9wS09RbUZHRjdRRWtWMkdKYU1tWFYrN3QzYWpqRXE1c200azFI?=
 =?utf-8?B?cVZDeHluV2UxdU5vcGR4dUh1TEsrZGE2V1FJWk9sN1FmZ3dlbnVHLzhZcm0w?=
 =?utf-8?B?ZUpxNkhhaVBjcVFvdGJuNmd3U2hZRVVhRU8xMGJ4R3FHMkUxR3luc01qS2Fv?=
 =?utf-8?B?WElOYVRYREt4SzRoSEh6d0FLcFRuNFlUWGpVQmJPaWxtWm0rV1VnVU1uRWV2?=
 =?utf-8?B?aXJqQkp4MFoyTUZpeE0rNzBKQ21YL0hTeGROckg4UVhaSUd2eUpKMmRBOXdK?=
 =?utf-8?B?YjlUZEUzc3NnOEFHN2E2ZFBISDIzUk5rR0ZYYk5uaThyY1hYZWk0WWtTQnZC?=
 =?utf-8?B?UzhEMkY4SXpkVitIVVh3Qk9QTUZnYTR5cmVuY3RhZkxnRTlsbE56alQ1VnM2?=
 =?utf-8?B?N0NkS041N3VtOUhKWVVwVXFPY2lGcmZwdFdwMitMdmIwTlJhTHhWNks4MGQ0?=
 =?utf-8?B?Ky96Um9EOGxLZjlxTEZZazZmdVhvY3cwTmRyYjkyUzRWTFNXQ2QwV3FFa29n?=
 =?utf-8?B?Qjh6M2FxTzV4MjdSdElJSGdLTGZMYWFvaGlEME12S2VkNllSdmVnbXdYbG9u?=
 =?utf-8?B?YVZ4QVZucDQ3YTBrYnJNOXFLSHIxOEJ6a1M1YnRVSUFqdWhqRExBQmh0MVRL?=
 =?utf-8?B?aWUrMStqcXVpMytqMmFOWGhBWUs5NmZJQjhySTFPWlk2QzB6M0s0L2I4VWxh?=
 =?utf-8?B?TzZtektFN0d5U2RUVFZZM3JVME00aVM1dUc3L3hMb1BpOERrT0lvdmtlNjZO?=
 =?utf-8?B?cmZka1U0Z3NIOTloZCtKbzQxVGRJZEdZLzc1Nm1iQXVuT244V3NEVDdzaVVC?=
 =?utf-8?B?WWd0Z2VzVXU5RXI5K0wreUZ3YXBBT0N5UHBleVhRVGVkc2VnOERhNElVcFAr?=
 =?utf-8?B?L0JWajE5SkRzTHZFYnZFYUlyUDA5M09KOXF1cWVtVEVUQUp1bHdPM0MzQ0VC?=
 =?utf-8?B?WnpqNEZyMXFqTCtIVGNyWGJXblZXWXBPa0poSE5sYzRXSU1YMFl6d3dMdHha?=
 =?utf-8?B?ekhmR2w4bkk4RVVKWGZVSW1YU2RjSG1RckFmblk2VXNYVXdUcmtRMmI2U1ow?=
 =?utf-8?B?U25uY1hma0RGYlZSOUxSeVBSZWluRngwSEt1RlFzR2hNaGdxa2Ewc1I5OHZs?=
 =?utf-8?B?WFIvc1lsM1VVZGMyNGV1dFhsaXpaZjZIQkxqdXdrV2hGM3A4SWM0cXg5cjFF?=
 =?utf-8?B?dy84MU1CbTIrVXQxeUNEMXBTYnZMWWYrUGZBZncwRk5pRDJWTzUwQnVOOE9X?=
 =?utf-8?B?WEo0NGRuRE5UdGRBeXN5S0p6MUtQNXpOcXRZK3J0dHR1aXBudXk2eFBTcFUr?=
 =?utf-8?B?dGNnR3BnL3BGb2lPbzNuNllQOTArSzVEbDRQQWozYmNucHJJSkd5V1lPbHFy?=
 =?utf-8?B?eW4rR2tRL3AvQ3dmTE1DVzBpSnM1a2o1V0drOUtJL051blhwK0kweTBjWjc0?=
 =?utf-8?B?SXBGRDlKNlNTWWNGeWRQcCtrMmI1ZWd6MVBVV01XSXU1b2E2UzFPbzByTWZr?=
 =?utf-8?B?SENiQllmMHdISEhjaXJ6c0JlaXhTTWExREd2dVZlaUpZZUdjbXFZcUhUWXVI?=
 =?utf-8?B?Y3NDR2NOeTRmSVJkWkxvc2ZuYjZzWUpQMk1uZlowS2hOWWpnREk0Wld4OG1L?=
 =?utf-8?B?UW5RdmFkUHVNVHJMbEJtcTFKVWxYZ3hBSk9OSERlN3NTSklTWCtoMml6cjMr?=
 =?utf-8?B?NjFScjliNU5Rd00wR2pZa3BVZm83TTNFWlBQQjJsSjNmRXRETnorclAvL25T?=
 =?utf-8?B?cmJRVlZuOHgzMkZaRFdKSFluV05iekYyMmtSQ2p3MitVczdBaHNrS29qblBB?=
 =?utf-8?B?TEYxUWN2R095L0Vubzd2ZXlXZFU5WGswL2s0WG5Odlpya0h5SGc0djIxT1V5?=
 =?utf-8?B?V21pbHI5b05uUUZEdlV0RzFDdjdTYXA3bHhFek1TcUtIOFQ1cUY0ejAyeDR4?=
 =?utf-8?B?SnJIQ2pPSkNxT1F4UVVGakUwQTV3YmpsU2ZYS3pvaW81a0xCSytxdDFEWm40?=
 =?utf-8?B?WncrSUVrdUFLbzVuczJhdjM1V2xFQytQN1hxbVNRQ0gvcmt3dFJDaFZHZzJm?=
 =?utf-8?B?MzBvRHFJMU81TzRPREwvVVFDT3NwazBLOGZZMlNCTXcraThCTm16ZFlMWWdn?=
 =?utf-8?B?dkNGRlJCWnVxcmI1YWpMZzZkeHB5aDZDYUVsV3grV25SMDB2cm4ydEV3VFNn?=
 =?utf-8?B?cVQ2a0p5NVdhbVlmYmc3SXlhd0FOanA3TFJvTkZIRmFqUVVRWGVVMXV3Rk1Z?=
 =?utf-8?B?anBkQmxjYW9xSzBZNTM0Rk1jSXNDRUJEWUNQRWtwSDFzMVppVXMvZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1593d360-4271-4979-e643-08df59c6e1fb
X-MS-Exchange-CrossTenant-AuthSource: DS4PR12MB033229.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 09:44:44.1340
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: M92bz0R13FaOO3zfgUaTfFj8oar418fKVr1yJDooJquCT3mOfFXV3mi46vghYYhqtmJslfxTYazWv9JQjG/Z8g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB626779



On 12/9/26 19:47, Jinjie Ruan wrote:
> From: Peter Newman <peternewman@google.com>
> 
> A MON group can be moved into the mon_groups directory of another
> CTRL_MON group to move its tasks to that group's allocation while
> keeping their monitoring data. Where the RMID is only meaningful
> together with the CLOSID, as on arm64 MPAM where the RMID is a PMG that
> extends the PARTID, the move changes the RMID index of the group. The
> move succeeds, but:
> 
> - The group's monitoring data is reset. Its counters are identified by
>    the CLOSID and RMID together, so after the move the group reads the
>    counters of the new CLOSID instead of the ones its tasks used.
> 
> - The group uses an RMID index that was never allocated to it. When
>    the group is removed, free_rmid() puts an RMID index of the new CLOSID
>    into limbo without checking that the group owns it. If another group
>    of that CLOSID holds the index, the limbo handler tests and frees an
>    RMID that is still in use, while the RMID index allocated to the
>    moved group is never freed. If no other group holds it, the index is
>    in use while it is considered free for allocation.
> 
> - The tasks are not moved. mongrp_reparent() sets the new parent and
>    CLOSID of the group before rdt_move_group_tasks() looks for the tasks
>    to update, and the search then matches on the new CLOSID, which none
>    of the tasks carries yet. The tasks keep the old CLOSID and the old
>    CTRL_MON group's allocation, and the group does not count them.
> 
> Fixing the task move does not make the move work. The RMID index is the
> hardware ID the counters count for, so a group whose CLOSID changes
> cannot keep its monitoring data, and it would need a new RMID index
> allocated for the new CLOSID, which fails when every RMID index of that
> CLOSID is in use. The documentation promises that a move keeps the
> monitoring data, so the move cannot be supported, as decided in the
> thread at the Link tag.
> 
> Reject the move with -EOPNOTSUPP when it changes the RMID index of the
> group, and document that a move is not allowed when the monitoring data
> or assigned tasks would be impacted. Leave the move allowed where the
> RMID does not depend on the CLOSID, such as on x86, and leave renaming
> within the same CTRL_MON group allowed everywhere; neither changes the
> RMID index.
> 
> Fixes: 3e9b35823aab ("arm_mpam: resctrl: Add rmid index helpers")
> Signed-off-by: Peter Newman <peternewman@google.com>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> Reviewed-by: Reinette Chatre <reinette.chatre@intel.com>
> Reviewed-by: Ben Horgan <ben.horgan@arm.com>
> Cc: <stable@vger.kernel.org>
> Link: https://lore.kernel.org/lkml/3a637631-c8ec-4e26-a03c-5ac80d16fab3@arm.com/

Tested-by: Fenghua Yu <fenghuay@nvidia.com>
Reviewed-by: Fenghua Yu <fenghuay@nvidia.com>

Thanks.

-Fenghua

> ---
> v6:
> - Describe the RMID index that is used while it is considered free, and
>    keep the last paragraph imperative (Reinette).
> v5:
> - Retitle as the RMID index changes, not the RMID, and a rename within
>    the same CTRL_MON group is still allowed.
> - Describe the RMID index that is freed without having been allocated,
>    and why the move cannot be fixed instead of being rejected.
> - Drop the parent and resctrl_arch_mon_capable() checks, which the RMID
>    index comparison and the MON group check already cover.
> - Use the resctrl.rst terms in the last_cmd_status message.
> - Drop the stable version range and the Link tags the changelog did not
>    refer to, and link the decision to reject the move instead.
> - Link to v2: https://lore.kernel.org/all/20261105123524.2282090-1-ruanjinjie@huawei.com/
> v2:
> - Drop the Suggested-by tag.
> - Describe the systems by whether the RMID depends on the CLOSID rather
>    than by MPAM, in both the changelog and resctrl.rst.
> - Explain that moving a monitor group is already broken on these systems
>    because the tasks are not moved, so no existing user relies on it.
> - v1: https://lore.kernel.org/all/20261104101913.586595-1-ruanjinjie@huawei.com/
> ---
>   Documentation/filesystems/resctrl.rst |  8 ++++----
>   fs/resctrl/rdtgroup.c                 | 13 +++++++++++++
>   2 files changed, 17 insertions(+), 4 deletions(-)
> 
> diff --git a/Documentation/filesystems/resctrl.rst b/Documentation/filesystems/resctrl.rst
> index 2750f2eabf70..5a4d62c55895 100644
> --- a/Documentation/filesystems/resctrl.rst
> +++ b/Documentation/filesystems/resctrl.rst
> @@ -566,10 +566,10 @@ will automatically remove all MON groups below it.
>   
>   Moving MON group directories to a new parent CTRL_MON group is supported
>   for the purpose of changing the resource allocations of a MON group
> -without impacting its monitoring data or assigned tasks. This operation
> -is not allowed for MON groups which monitor CPUs. No other move
> -operation is currently allowed other than simply renaming a CTRL_MON or
> -MON group.
> +without impacting its monitoring data or assigned tasks. This operation is
> +not allowed for MON groups which monitor CPUs, or when the monitoring data
> +or assigned tasks would be impacted. No other move operation is currently
> +allowed other than simply renaming a CTRL_MON or MON group.
>   
>   All groups contain the following files:
>   
> diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
> index 57ab090072c2..208382306bc6 100644
> --- a/fs/resctrl/rdtgroup.c
> +++ b/fs/resctrl/rdtgroup.c
> @@ -4395,6 +4395,19 @@ static int rdtgroup_rename(struct kernfs_node *kn,
>   		goto out;
>   	}
>   
> +	/*
> +	 * Moving the group to another CTRL_MON group changes its CLOSID.
> +	 * Where the RMID is only meaningful together with the CLOSID, this
> +	 * changes the RMID index and the monitor state cannot follow the
> +	 * move. A rename within the same CTRL_MON group keeps the index.
> +	 */
> +	if (resctrl_arch_rmid_idx_encode(rdtgrp->closid, rdtgrp->mon.rmid) !=
> +	    resctrl_arch_rmid_idx_encode(new_prdtgrp->closid, rdtgrp->mon.rmid)) {
> +		rdt_last_cmd_puts("Moving a MON group to a new CTRL_MON group is not supported\n");
> +		ret = -EOPNOTSUPP;
> +		goto out;
> +	}
> +
>   	/*
>   	 * If the MON group is monitoring CPUs, the CPUs must be assigned to the
>   	 * current parent CTRL_MON group and therefore cannot be assigned to

