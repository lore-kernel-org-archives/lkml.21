Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797241407;
	b=HujKK4Eg6llKh7hfsXXDtjYp95j5jcIYbDLdRQ9QD70v0tBcFb5OlQ/yrgDwegKH71Y1
	 BCELwc9jlq7f8g3MyD9STIuMCgjNRlHmk5kB2DSv/3tOegG/33lRqiRpa8s9PaUEZMZD/
	 rfX9gg2y5ezdT2lT9bCXo3/+0e41tf/1ni+732kVsmWAszDGuNhsQTZNQCPnjnyPIYtCP
	 GJGNp2F30O9GzUbunLlhGa2mHC1okUZmtvM/tYNYehO8uo0qcUPKUrhbrAlPit13WCXSl
	 43LmCOwxgHvN3n/0j0971n+BDts9LnquW+lf6qNh0Xf7QeLpfeQW6tH5czmSbZqFlhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241407;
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
	bh=gzJEpSLpm90To+n71WfJQBP2YXl6yrBeWTkBfebv3R8=;
	b=MpqCLjlGUGatPDsDy5TBjSiAhfR1Xjtht2GZqFfaG3wID0T8Hy9nUFSjDG5g00Iu2evB
	 pxJjdGPNHUeIe4QoAV+rcyXEYbzcMfBdkTLQImNYzePIb/di1X1+nZySfJFQ9697EXeyq
	 48zT301w97Yt2xYzVeDH11iTdX5rZfPe08LeYc4C38FYUHxgewDoFDQmwLPBg7KHeBW37
	 za86vnZNMOQydhsXvMyfsqzKJsn321qQ7FRjHSJU5UTZ8/o/o6DlfHwjLcDPo+j9gK0wr
	 RVpDzqDKd+6+htzGLwFeoE7kUAYhL3xHZjPU//cWx8ioOCzYKqyq4u6CYL5AkDVaX4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=o9Cl0mzk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.47
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013047.outbound.protection.outlook.com [40.93.196.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A70D606A32C;
	Mon, 14 Dec 2026 09:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A70D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=o9Cl0mzk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=thrSOAN2ogk8KIw1dUMqmXzlqVS2xR+cJlyaDWYwgNMMjWyFT6FnXCHCX4c5vezHGh6vrPlqtZND3z0r096o1v6Ol323wTzGntFP+rPQFc28WzvObuGcLnRbUZ13lyjixlKFtUZBSAAHTvKV9bFq/Bzt0Dvi4QuzSCtQlQPySdehM8DNqc+WdINHrewdjpYkPtL3l0kdXNov8s2dd+X4mEsBTEvk6LPcbIhbp41KR2tnlm/BrbmyP52aFJ9y6F1QiJy1Kh3hmFQeGQUV1DBfbxCtcUiFnthc/QZeDdBRSq/SLO0YIQYG6bnVNPlnAgRoG7XgrdRqhPNrfoJhyO90xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gzJEpSLpm90To+n71WfJQBP2YXl6yrBeWTkBfebv3R8=;
 b=B40AlAlItQBJsyElVKMikgCMt9m++Rko3B76CSm1RemdfaGIUGLhq1ohgz5uhhBKyOtjG6xgmCOBJUgGsdD8G/+XwULSKe1reAIHyF8XJyNVlMgOaZ4lwnuLW07OsjI9AYmgCFXYfH40fAPpTc6w2VSlnsNVtqU85/HXqSF6YUKfX0OGjwWBOnvs2YF2ixO6id6eKVqRJw9uVVzdOk1b+HitB+A2Rs4SDQjGrZD62dkTAldqPO17vFJCcjbvdnIJYBdtWpiFn2qjoexrnBCwKRnoKp7KWIwOCB/rQfQwHQIh+vOdJfsE5Bu5Iw00G99bf23FNGyMFCU8v1DtRwGUBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gzJEpSLpm90To+n71WfJQBP2YXl6yrBeWTkBfebv3R8=;
 b=o9Cl0mzk5yB+lm0GixjPIASW7pbz+GZiC7zYX8RPZ3L+M6FChB1AvjcyvYkfBju9Idho/bWn9GDgR1ASQ0OgomX+3bWM3lyL5LcV62uOKtEAA8Lx4lCeKXkBuzciEFFuK6nYYNEqV/032RP0Nug7dXv61etZRrcm993XKnv7ZrotH6kJfFNd3qfRgunfFI1pb4lmjnvzS/752aw96npmen8kCrtw734rrs/kdWbRtZCe+utQnnct5/gtsx6cN9vqzfSymIXG/Rsy/EFOBhVPiegGguWx7IkEflKFdj9LN8C8Obddl8W6c3oQSDIGp0moEtu//KxepJI6gZHuEjQx9Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS4PR12MB033229.namprd12.prod.outlook.com (2603:10b6:8:50c::24)
 by SA3PR12MB626779.namprd12.prod.outlook.com (2603:10b6:806:590::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 09:43:25 +0000
Received: from DS4PR12MB033229.namprd12.prod.outlook.com
 ([fe80::d666:2f16:7d21:b7f0]) by DS4PR12MB033229.namprd12.prod.outlook.com
 ([fe80::d666:2f16:7d21:b7f0%4]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 09:43:25 +0000
Message-ID: <786ddd7b-9ef5-4a8e-b90d-91982e431e51@nvidia.com>
Date: Mon, 14 Dec 2026 01:43:23 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 1/8] fs/resctrl: Report a temporary RMID shortage per
 CLOSID
To: Jinjie Ruan <ruanjinjie@huawei.com>, tony.luck@intel.com,
 reinette.chatre@intel.com, ben.horgan@arm.com, Dave.Martin@arm.com,
 james.morse@arm.com, babu.moger@amd.com, fustini@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, bp@alien8.de,
 tan.shaopeng@fujitsu.com, jic23@kernel.org, zengheng4@huawei.com,
 gshan@redhat.com, x86@kernel.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org
References: <20261210034738.4151622-1-ruanjinjie@huawei.com>
 <20261210034738.4151622-2-ruanjinjie@huawei.com>
Content-Language: en-US
From: Fenghua Yu <fenghuay@nvidia.com>
In-Reply-To: <20261210034738.4151622-2-ruanjinjie@huawei.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BY5PR20CA0016.namprd20.prod.outlook.com
 (2603:10b6:a03:1f4::43) To DS4PR12MB033229.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: fdca157f-0811-4407-2229-08df59c6b2f5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|4143699003|11063799006|261021121427099003|261021123027099003|261022105027099003|261026140227099003|921020|18002099003|22082099003|56012099006|261009223027099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	mx9ZS+CUqP5StKf9pQXHIk3cHQDa/JULksB7TlD1sTNbBHmKMHjsyv/Q8O6qd2pvgxy4KK2ZKY661/IejWnPCK+q8BQ5JZ2OjzKXbrHkcQY9Hkiwy2eF1ric8oOXf/vmiGmoM+/OebGHyaEvdb7LqtMiq1jEYu80h6Jwygq+bnIcTmP2DQszTM8OG4pecDEUYMDP9nVA/4XKscQ93jTPGGopK42npQG4av8uhA7FOYbslOGj1pAQLEVdMtU+sDO0IB87jvfLiud+GzKNER50WTu7L2W7nhQho3+yv8NBA5AIrzjh9y0LFGwj92O+0XuKgtHW2DFySqZiXEB3ofTNsmMky8B98OM1qvbi3DNgIrJO4OAntMM4swEuaazfL6fdDx5lNcuf7cqXum1SE4beUs6BnidTsMSNKiYj/ZSNQMPzoZCfUeurxszHNAUaK2FR+6nsj9+ZaZr49ph2oRn9E0ghzIf3quSpZjVazjCQ0NGiWiVSDJhMQ/MlmyRgbVNjjA+jRvAwKkPzWlHCiMhout5RbXl8Zv/Qnc9tutgMC2Z6QVsZkSYGojYa4M7BseEFvpW+aUfT/UEpefw+/55Z6rUSVWMKzCn9MAqSvJ02Jmi8ztsonT360jjgAjv8xOiOeheWRZWmXQ5IcG/wt3DUs8TjhDLh3iVLZuevVv9ZMWSDu0cbr1DvEIsWhcNZT9YlYis1Lbwh8DInqgyXB0P3xg==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR12MB033229.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(4143699003)(11063799006)(261021121427099003)(261021123027099003)(261022105027099003)(261026140227099003)(921020)(18002099003)(22082099003)(56012099006)(261009223027099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NDE0ajN1SkxWQUI5U0FqRVc4a1FWVUFJbFVBM0xwdXAwZXJXZVA4dVJFZ0JI?=
 =?utf-8?B?MmpEV2k3NXYzV1JUZ2JCbnNwUnEwREZyMk5XeVJjUVlTbHEzTWlyS05ia1lJ?=
 =?utf-8?B?RWhnU1lrZWpaUzgzaVd6ekVOOFlGL01jVDN4VTFOSHV3WnErV0preVF2Si9S?=
 =?utf-8?B?WUdubEs4a01kS21vWEdqT1pRR1V2VWs4eXVHTkgzZ25LQnpWZytrcTd4V1o0?=
 =?utf-8?B?aVdSc1lXekdRM1MwVTA1Q28raTRhRy8rajExY1Jpd3VtcVVwazNXYWFrVG9h?=
 =?utf-8?B?YWhVRytDZTNWaXQwL0FPdHo2am5Qek1Ta1hsQ09BYUNGN0JGcWh3aEJwTWRX?=
 =?utf-8?B?dGorQTJuMndaM1duWHlkRGNXVlZHNTBqTmNxdnFlQnF4alg0UWFjbkExYUg0?=
 =?utf-8?B?MzNSaVhncTczcmhyeXg5am44VWZHbEo0cmhPeFh3SXVyK1N4V3hUNTYwU3JO?=
 =?utf-8?B?WlpQTEV2bUthODY3OFVtd3F2czU3ZVgzL3ZUdVI2cWQ0UWlIMnU3MVlId1Js?=
 =?utf-8?B?N0s4VVNhbjJpUWdDRXYvdXdiaENNU1VHaGxBV3E4cVg3L0MveDNKaWlSdThM?=
 =?utf-8?B?bEhjSjRacng2VGhkYm1WMDVSd0pvTHgwdzdFZ1dXM0lmcWY5OE1mQWVSNXNn?=
 =?utf-8?B?MUFNdGhyays1VUJrRzd6VVVUUGp6TFp0R3ZhQ1Q4MURpMm1SeXR1UnhrV01O?=
 =?utf-8?B?aG1ST1htQzNRd0Q5K1BHTkNFUTZpNzBEVENCWXdxeGRZS1UvOHg5YWR3MDNL?=
 =?utf-8?B?aW0vYndTcVpTaklhK05NYk1NRFFoOWMrZTk4SGM1WmdRa05VbjVyaU9ueXRL?=
 =?utf-8?B?c3FCL0xCY2paOHhkbnkrSkR5aUNNMWdSU1FQbFdhOVZObDBYTDd0Nkh5MnNP?=
 =?utf-8?B?Vk1EUGxVUXhKTzRRSzlHZCtFaGh1ZjV2elY3UHJHdy9RWDhHcWVFZG03a0Zi?=
 =?utf-8?B?MEtLOWxWcHJTRHhvMmVkb2QxN2VGdEk1b3R3NXlndWZ0dC9RYTJmWVl0SzFO?=
 =?utf-8?B?MVl1YkUwbzlHWFJVVGw3cSs4NmdyRFpoMjVOalZISmFFeGJtV2dNeHU4K2s0?=
 =?utf-8?B?TmtaL21XOEhVa0VjSEhVOXZiZWhZZUdQeTBQaXJKU1hwMHViWXV2RkZJVE44?=
 =?utf-8?B?M1A3UEJBVEdKUGFTRGFzanhqS1NDdXd1TkNDSjN6ZjlaTkNpYTMrOFJJaXVB?=
 =?utf-8?B?aFZvY1BEa05FZyt3OUZ1Z0llTC9UY3Vwc0sySy9GZHYwNk0rV25HbVNOQzdY?=
 =?utf-8?B?TjY2cG1COHJEVmlPeVlJWUlaVWNxZ0NKYmpqaGMxa0t2ZmdDQkxrWm5mZGtS?=
 =?utf-8?B?ZHI3VVhRbTkxMjhraTF0dXBNdi9EaEkrQk5GOElnNlNYQkhOOEZVM2p3d3J1?=
 =?utf-8?B?dU4xRHlieC9LYUk2NWQxa0VlSDNjaldkVnRyRXZ2Q0VpREhCaE1ibmxtbUli?=
 =?utf-8?B?aGxqNXdwOXBZWGNxUGZwYUZKWE8xUWg2QVhhZHVydk5HN1lnbXVuNFBLSlcx?=
 =?utf-8?B?citEczlMU2lmZU85dTN6cXJRWDlUU0xnUTFHUHRiYjdpZUxLSFg0UTJZczhu?=
 =?utf-8?B?SnhYZTJUeUgrU3E0Y01vYjhHUjR4TmdvRnpLWjh3Zjh1d3JpVkZRbjlkRWRh?=
 =?utf-8?B?RmYzMm91dGNmaFBYMSszNTVHNzFaL2hBVU52N3FWNnhvRzNWNTRrekxXTHlM?=
 =?utf-8?B?eTFQMzdMb0xVMTVleHRITTUwUDNjK1NSVmJTZkYzTXR1VyswWUk0Z0tuLzFn?=
 =?utf-8?B?V0VqaW5qWDh3SFM2V0dTRjJDUW10UmFvVnpxZ1RXS3dLbDFzS1AyTjZsaHRW?=
 =?utf-8?B?TUpBbm96enhJVXNYWWIvNEJrZFhmOTlrMFhub0hSRGtnc0trRUhhSjd5NDJJ?=
 =?utf-8?B?RTFlTlJ6eWI4TWcweGNQL3UwQTRVVllvaE1BdU5Ydk95TlBCem5MYXIvWWZF?=
 =?utf-8?B?S0sxclh3b0t4dzdpQ1RSNWsvV09QajJtdXA5YTdOeUFEZVEycnk4TVRNcnZo?=
 =?utf-8?B?ZWxLamdCRnNPV09YUzI0S2h5T0pUNE1tV0J2RG1wR09EVUZwZEhXeU5uTk9o?=
 =?utf-8?B?VVNVeXd2OXJvWHZWbE93aFc4NGFtZHp0QzRubmdaaFVLcjRxQk53VGY0ek83?=
 =?utf-8?B?NTJqU2lmc2ZTWE5lK1VMc3BrZUlnTGhzRjY5bmhFdCtkYjZKK2hCQU1Kb3cz?=
 =?utf-8?B?MjNJVWhRcXh1WlpKOGNrQUk3M2JQUnJrNjNXWjdZVnJBZnlWNHVVUzU0REtK?=
 =?utf-8?B?Y2FveGl1TStiZVhxc3ozd1JSWE80dzh6Y01VMitWVjVsRTQwM0NyRUMrQThx?=
 =?utf-8?B?c2FWbi9vNUN4a29IMlJjNHg4ZEd0TVpVdm1NVHB4QnZJNy9MMnQxZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fdca157f-0811-4407-2229-08df59c6b2f5
X-MS-Exchange-CrossTenant-AuthSource: DS4PR12MB033229.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 09:43:25.1839
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VIuSNp2lMQbuBU65MztYoUJWanhrVmIZbXiCNIrUlCURBZved+GVx6Ol5iapt7kepyTmicKzf8BBNwSb4Ptrcg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB626779



On 12/9/26 19:47, Jinjie Ruan wrote:
> An RMID that is freed is held in limbo until its cache occupancy drops
> below the threshold, after which it returns to the free list. A request
> that fails because of limbo is thus temporary and worth retrying, which
> resctrl reports to userspace as -EBUSY. A request that fails because
> every RMID is in use is permanent and reported as -ENOSPC.
> 
> Where an RMID is only meaningful together with a CLOSID, a request can
> only be satisfied by an RMID belonging to the requested CLOSID, so the
> distinction has to be drawn per CLOSID. Instead it is drawn system wide.
> -ENOSPC is reported when the free list holds no RMID for the requested
> CLOSID, even when that CLOSID has RMIDs in limbo. -EBUSY is reported
> when the free list is empty and another CLOSID has an RMID in limbo,
> even when the requested CLOSID has none. Userspace is thus told to give
> up on a shortage that may clear on its own, and to retry one that cannot
> clear until it removes a group itself.
> 
> Architectures where the RMID is independent of the CLOSID always match
> the first entry on the free list, so neither case arises there and only
> MPAM systems are affected.
> 
> Draw the distinction from the number of RMIDs the requested CLOSID has
> in limbo where the RMID depends on the CLOSID, and from the system wide
> count otherwise. Drop the separate test for an empty free list, which
> the search handles on its own.
> 
> Fixes: c4c0376eefe1 ("x86/resctrl: Allow RMID allocation to be scoped by CLOSID")
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> Reviewed-by: Reinette Chatre <reinette.chatre@intel.com>
> Reviewed-by: Ben Horgan <ben.horgan@arm.com>
> Cc: James Morse <james.morse@arm.com>
> Cc: Reinette Chatre <reinette.chatre@intel.com>
> Cc: Babu Moger <babu.moger@amd.com>
> Cc: <stable@vger.kernel.org> # 7.1.x

Tested-by: Fenghua Yu <fenghuay@nvidia.com>
Reviewed-by: Fenghua Yu <fenghuay@nvidia.com>

Thanks.

-Fenghua

> ---
>   fs/resctrl/monitor.c | 15 +++++++++++----
>   1 file changed, 11 insertions(+), 4 deletions(-)
> 
> diff --git a/fs/resctrl/monitor.c b/fs/resctrl/monitor.c
> index b9336464cc53..7fe0e32a916f 100644
> --- a/fs/resctrl/monitor.c
> +++ b/fs/resctrl/monitor.c
> @@ -207,9 +207,6 @@ static struct rmid_entry *resctrl_find_free_rmid(u32 closid)
>   	struct rmid_entry *itr;
>   	u32 itr_idx, cmp_idx;
>   
> -	if (list_empty(&rmid_free_lru))
> -		return rmid_limbo_count ? ERR_PTR(-EBUSY) : ERR_PTR(-ENOSPC);
> -
>   	list_for_each_entry(itr, &rmid_free_lru, list) {
>   		/*
>   		 * Get the index of this free RMID, and the index it would need
> @@ -225,7 +222,17 @@ static struct rmid_entry *resctrl_find_free_rmid(u32 closid)
>   			return itr;
>   	}
>   
> -	return ERR_PTR(-ENOSPC);
> +	/*
> +	 * No free RMID matched. If this CLOSID has RMIDs in limbo, return
> +	 * -EBUSY so userspace can retry. Otherwise, the CLOSID is genuinely
> +	 * out of RMIDs. When RMIDs are not per-CLOSID, any RMID in limbo
> +	 * delays the allocation.
> +	 */
> +	if (IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID))
> +		return closid_num_dirty_rmid[closid] ? ERR_PTR(-EBUSY) :
> +						       ERR_PTR(-ENOSPC);
> +
> +	return rmid_limbo_count ? ERR_PTR(-EBUSY) : ERR_PTR(-ENOSPC);
>   }
>   
>   /**

