Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796408291;
	b=qJ7DfcYISLCciFNzaeJeDT/b3jEmy/FaxLw41bipIyhw3zlgLoo++AqABhJVP15wSHAw
	 NDO+CZ0vcaPN7ZaORttaeCyVTMBZugUkygPRz/nlWsYmHV0gKccHvpBhbnsOdAVYNrT2t
	 mvgKIc+JA4SdepzyC4cYg5wsetrewXMlcT4porHQfHbLJNvep+raDaNfxLbR8mndBgYm4
	 91Y+pncoZCIh/ynXJjvfkuomSuopRXUC0oAv9OXhOWihcoBo4VXLHasU5+wSvuem8PKJg
	 7t6Qg2VCpHJ9SPY/j1LhanaqVKi+9XqF5GWUnwwxosyKRpvI5xcm+NQF/1qRhDcc2dA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408291;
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
	bh=wimX9/XZ8oyA0GJNZ3ZXJON2KnB/nJwYbYPiKHzGOQg=;
	b=Div0UnuP9ZaTnK9+paCyFTRuNjwTeNvCs2wZVBD8sdPP10gCj4K0XgIzH5gQFgwWNkw6
	 +NYvQnESqh+by2lEnTuDvdZNk4Et4+rqTUBXBR5kPdfRlF1kEKKm2Ex/n9MJTkVWfIvHF
	 Ix3Dk6aUQD+DiZY/4OdU36ZG7NJYJee2Tw8IcmhFRxL18K5Re1wg3xKHoknGH27NZbcgA
	 LzBCIpqYgTddVWr5S1PAOEJ0emiBP9T5dF5NVyta1BLIcv4MN1kVZapbl5TMVJuncPp8m
	 7mwGEDtfNZ/ntAq9ZRlzmbTwgwkz2pJUywg6RytVZ3VBev3ej4Rq5Zr7GX1rOYNmq+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DQWNASEj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.53
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010053.outbound.protection.outlook.com [52.101.85.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB0E606A32C;
	Fri,  4 Dec 2026 18:18:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAB0E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DQWNASEj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SWWLoE/ZjowyhOLDsRbg1kco8X+V1EjEjXsxxB2ubdOmA7Xg/IT8MnRRol1RFKSyvqe5frARqIW427wA+QxtqA9MXaa2mCKz8xsKEmTy3VrIMpPt0cTYsmZmZigh+/ycRKjP30e8bvZJMVBDciaWwjkQf7d25K/KzzZ4F4y4TAfYanptKDchQvmXtF3InqneVDoXVmItQG5D8biAh8GaTwRiZPO7nU5U6ILx78edPerrqRwz0N++jORBSyIzUaZ1FPX0iX5R6UcVL6+5XNzdhtdLH6TFMhCITWiLcPxsHXehUhTzTh5HeEh2xaDT3yhXFoPsmJHoT06YzC/Xg3XMWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wimX9/XZ8oyA0GJNZ3ZXJON2KnB/nJwYbYPiKHzGOQg=;
 b=XyssWJG5wybbpy/jYBnBOoqhhrjE+FvyGD6LbPIbqZtO8FGxjoSHSpzvHB+G1qrFV1xt0VGpqVR9MeLxzuRtH8WVV2Ywzpzc90tnM+BzyB97WwXkfZV43kMYlWpWnpuGuc2wRGE2tcMlEjs5QIqiHZa2BIXp2ZS79tD0U0zrEt9ewmFmK4/tVBdscOjhLPfA7hV23czz4a1Lb8qdN2jCNreMmpZmAWd8Gp8ejiu34YOltwIrqrMzwB7ovevJhQKmEQYkaiGbM7h4FrF33znKgnkx+CjoFB0S3cSVQhpMe/RsHm1zp/5dAWcz06uRecDf+goqCp2r8w3heOUyhdZefw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wimX9/XZ8oyA0GJNZ3ZXJON2KnB/nJwYbYPiKHzGOQg=;
 b=DQWNASEjR/dgsdhmP4/VMrT+ADhFa+1H4h00P0iWn3UoaEnLjYwWR2+Ug3VfPwan+bPUOLQ2e6OpQpxrkP5HLZL4ulQqtAYJylMFN6H+vqil6jJMSO++PBtHNm+D7ONiDk//bkV3r6s3Ao5wAaRyFSjbPP76XvDwYmoARXAhrqY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5320.namprd12.prod.outlook.com (2603:10b6:208:314::17)
 by IA0PPF64A94D5DF.namprd12.prod.outlook.com (2603:10b6:20f:fc04::bd0) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Fri, 4 Dec
 2026 18:18:03 +0000
Received: from BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1]) by BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 18:18:03 +0000
Message-ID: <57a546ec-dee0-48a0-9f9e-74bb9c8bd979@amd.com>
Date: Fri, 4 Dec 2026 12:18:00 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 07/19] fs/resctrl: Introduce
 resctrl_set_kmode_support() to register supported modes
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
 <e56839aa69cb287fb92a814403ac9b88ee35c6f0.1794437052.git.babu.moger@amd.com>
 <1552a999-ed6d-459a-ada4-635dd90dfcad@intel.com>
Content-Language: en-US
From: "Moger, Babu" <bmoger@amd.com>
In-Reply-To: <1552a999-ed6d-459a-ada4-635dd90dfcad@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SA9PR03CA0026.namprd03.prod.outlook.com
 (2603:10b6:806:20::31) To BL1PR12MB5320.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5320:EE_|IA0PPF64A94D5DF:EE_
X-MS-Office365-Filtering-Correlation-Id: 14f68146-aad1-496d-11da-08df5232ef8b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|7416014|366016|376014|261102123227099003|10067099003|5023799004|11063799006|3023799007|261022075727099003|261009223027099003|261021121427099003|56012099006|261026121527099003|22082099003|18002099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	Dvz7BlsSvhiAo+lWiBpfMOg6aK6DU1+1cnz0eMbbkkpHWA3YdqODHN3yIsRd3z4NW1EqBZJRh1X/vi6c1CsL3dBolEzkLgYOL6BZzsaH7qJx0k24/mW75keXPqApnH6NuQA6sCDjG4n9n1Yiyxln1vC9d2x9m5+dMp3/XGHBJnEH8f7mnnpR8nQlNUG/NuTySLTDk8sJ7ABUNkzUOGkhMTsINUkTcFr0YkGU1BQNO7QDWuFpUnkOvls+rGTAbnj0PYc631Q21Og9qaRWnYc8uilB4r43icAJ0UqzkHI3BHe0urW0otE1DDmW7FkKTirN9ZsLccpb8gG26MK3v9jlUPYUb0ogJeXOgA1iscSanAgZD8KdcSBarDb4B0tRp2LMWLoP1rgh2b4uO2xHo6LlmG/XK/A+bYFf63h/MbJfvUe+kxMhI7en85yQF6RHp7Cqib3WZW0Zs9NzgwU3zPLWZ+w9Myv0qCfr2wQnqouOaSrf5xkZskhSL23xDh3gcDQxHUK0RQitr/pALcfCaFXzQb7V/l9tONl5Qw6G5vaJw8cmcLvHR7pI/sQdnIuCnX+Ng5IA+KfNPc+T8bnrBqCAtTsZTL4VzSoDg8XRZpvmUmvoKrErkSSyOksDo838H8mKo1S8wPML7Ouq2FoE3wApakCfwNCSJuqIfj/5HWGtDGQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5320.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(7416014)(366016)(376014)(261102123227099003)(10067099003)(5023799004)(11063799006)(3023799007)(261022075727099003)(261009223027099003)(261021121427099003)(56012099006)(261026121527099003)(22082099003)(18002099003)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cXJWUnJqNSt3Y0tjUFdSVzdrY2NqbTlCQzZMS3Nxb0kxejlJdGVzTEo2SzR5?=
 =?utf-8?B?WUNkUlZCTkJiWmtzMm9WNzRTcFkzUTVpYUpMM2J1bDNJZzZyWEtzOGo0WTJ3?=
 =?utf-8?B?K1VJaFJGajBKYlBlOUtJRXJGamxEdmRzOGxxaVkySWZWSFVJRjFVUDBVWGJ6?=
 =?utf-8?B?anZ2NEsydGh4ekZpNTluOTVXZ3Y1WTNJclV5eSs0RkFocUhUWVZVUmVKR3Vm?=
 =?utf-8?B?bEVCZGl1VDRpbkZTcTh0b2V6dlgvRFhiNUZFYmJhRjJ1OUxZdUlFNWN1Z0lu?=
 =?utf-8?B?TktVb0I0K1Q3Nk5zeG8xeTE0RUlCaFVoNW4zVTkzU21BamtxV0UveFJoaHFz?=
 =?utf-8?B?RDY4ZHpOdmFSR0FUaklPekRoUjhIN2NYSmFCeHo2REFkdHlaVkx6ajE4TGx3?=
 =?utf-8?B?NzJUYmxha1VlSjNoWmQ4TWkxWHpwK1pPWnM4TzhBWi93QVA3WVJHQWgycjFZ?=
 =?utf-8?B?NHJ6R1RIRVNpOW9ITGd2Wm5XWXkxcnA1TjJtWGxpYlBXTnlZdHovMWEvTTBL?=
 =?utf-8?B?L0VyZEZ5WU5KWDBER0NUS242ejlrV0VBa3BqV0NpTUc2eGtHVnl2UkM1bFhP?=
 =?utf-8?B?T2JFWWdBVVlFbXJHYkxIMG00dGg3T2F0WTFxWThlSnFTN2hNaTUzaVRlS3cv?=
 =?utf-8?B?cGhoOU41MVlMaEhkM3FMRitSdk85SnM1MjFTL2Z1bm1PQmxqYzIxYkZ1ZVdP?=
 =?utf-8?B?Y2JhbDBzeWgrNzJUdVl2Wko5N3VVdVdrZy9iWnQ1eEplUjdQUk5PNUZLWFI1?=
 =?utf-8?B?bXFQdWRHRzk1VExDQXk3K1dTWldjZlIzMm5BcVY1U0Z0WUV2T1dqOTZ5Mjhw?=
 =?utf-8?B?N0tkYUxoY2pVU013M1MrVlRqUzFsRVVVWm5sWTQ1eVArUHQyOStUd3dTRXFm?=
 =?utf-8?B?OTFNODYxUmZNbVMxTXFLNFpYRm1hVlVrOE9nOVpRYUIvQ2laV0tSRGdwOEFC?=
 =?utf-8?B?U2svVUc0QmdhWGNka28zMm1vaDRWQk9XUnZEUE9LQmVmT1RaalNLOUJ5dlQ3?=
 =?utf-8?B?ZVZPT1dQRHFpR1ExNkJ4cmU4QU9EMmxBU3cvSkswTktqWXloT0hKSUxBS0tT?=
 =?utf-8?B?NGlCRDdQNWE1bHdXclp0dzE1d2hvOHZQSzhEMDFUZXQ5UmlqQ3hvT2lWUEdq?=
 =?utf-8?B?Wndkd2NLcHBpb2ZDampLanM2bStkemNNaHdod3o1Vkthc0ZCcUhTeEtTNzFC?=
 =?utf-8?B?eHpYZk5FK1ZFMVkzM0ZkMVhab0hwTkZKVndLYTJ4TUdMUExjSkVkOXFvcC9x?=
 =?utf-8?B?MmdBTDRkODVhSUNDbS82NUdMa1ZMOTFWWEpuaUgwZ0RpeC9OenRXT2I4R1dm?=
 =?utf-8?B?VExXaW80azgrYWkxQWhzRFlTeTQxYWVtREZ1dzc3TVd2eHU2VklQSVhocUlz?=
 =?utf-8?B?b0wvL3lCUk1DNTFZdlgwQkxkcGdRbXBadU1ENFlocXBQMmRER0Nlcm5nQzRy?=
 =?utf-8?B?U0p0TnQrWk1ZdWhVQkFKTjB0MVltcHVsY056UXBuRkpRRG5lOE5UZXZYU1Nh?=
 =?utf-8?B?Vm1uemNPYytqTjFsRjl1Yk5adEN2MGhlaDVsWGdIMTBlMGN1ZXA5YkF3N3NX?=
 =?utf-8?B?VUsvRXFEQkUrV3hUbFRXWlVBLzFrK291cHQzcFo2QmVKZnBLN3hUUDR1UGtn?=
 =?utf-8?B?UDRxcGNoSDZ3aXVYOEw1QjBIaWhMdEdiNEdaNE12SEl0MjkrRncyaFhSSWxY?=
 =?utf-8?B?QXBFaVBvSEhoNXZGNDdQcERjQ0I1QnVVdEt1cExaeFoyRlpyeGtKcUxsMTVa?=
 =?utf-8?B?SzVuZVBKQWpxOHhLbkRlS2dqMHM0d2FYSzRqY1ZMbmVJUDByNU55TnhuR3BF?=
 =?utf-8?B?RWozWjVkMmZFRkl4SjdMeEdpTW1TdTA2bG9OSFJ1bTJkc3FuNytvU3JwODVz?=
 =?utf-8?B?Sk9oRm1XMGxFOVBpTHhvaUQ5OHdxQk1KaUoyUThOMmkwRVFIU1hwMTJ5Mnpp?=
 =?utf-8?B?R1BLbURaQ3VWa0l2M2FEaUszd3lpV0NiKzloc3V6WWFOQnd5emlCWndXbzY4?=
 =?utf-8?B?Qk1nUDNtbGRjWEJvNTJMQlpvb1UxU0tLeUVmVG0vcVUvNEljaG5yYnpOYktJ?=
 =?utf-8?B?RVpzYnhUcjNGZUx0ZkNyRE5iREdMY1phRmcvbFlBWG41bElReU1JZGxnWG5p?=
 =?utf-8?B?bkwzTURkb2xxcGU3Yk1rYWxTM1BXK2VtTXBkZ0krQmtjdWg5bXJ4d2VVVlFr?=
 =?utf-8?B?YU5sMDl2YlNFR3RlOFVZOEU1SThIUWEyWmRxdHI3QVVrdktPcXBPd1RKRWhE?=
 =?utf-8?B?MWlVVXVGNmhROUdxek5wcWFtZ1pCek1MSldHY0EyVE5qRCswUWYrWE8zSm1Z?=
 =?utf-8?Q?CAvWCoPT5si1yCb7KJ?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 14f68146-aad1-496d-11da-08df5232ef8b
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5320.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 18:18:03.3583
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QOEH57+Ht2MYl+ReLsgeyrcI7BVeNvu3+CcoaSSfRn69G9qkEkv4UJs4pAreC6cJ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PPF64A94D5DF

Hi Reinette,

On 12/1/2026 10:52 PM, Reinette Chatre wrote:
> Hi Babu,
> 
> On 11/11/26 2:44 PM, Babu Moger wrote:
>> Architectures may support different kernel modes that need to be exposed to
>> user space via resctrl filesystem.
>>
>> Initialize the resctrl_kmode data structure and add
> 
> Could this please motivate why it is initialized with the particular values?
> On its own it is a contradiction since this simultaneously state that it allows
> an architecture to register supported modes but then proceeds to hardcode a
> supported mode. Apart from the supported mode there is also the other hardcoded
> values without any explanation.

How about?

fs/resctrl: Introduce resctrl_set_kmode_support() to register supported 
modes

Architectures may support different kernel modes that need to be exposed 
to user space via resctrl filesystem.

Introduce the resctrl_kmode data structure that tracks the supported 
kernel modes and the configuration of the active mode, and add
resctrl_set_kmode_support() to allow an architecture to register the 
modes it supports.

resctrl_kmode is statically initialized with the state resctrl starts 
with before any architecture registers support:

- RESCTRL_INHERIT_USER, where kernel work uses the CLOSID and RMID of 
the user task, is how every architecture behaves without kernel mode
support. It is thus always supported and active until the user selects
another mode.

- ctrl and mon are the defaults user space sees for the parameters of
RESCTRL_GLOBAL_ENABLE_PER_CPU: the CLOSID and RMID of the backing group
are assigned to kernel work. They only take effect once that mode is
selected.

- rdtgrp is the group that backs RESCTRL_GLOBAL_ENABLE_PER_CPU. It 
always points to a valid group, the default resource group until the 
user selects another one.


> 
>> resctrl_set_kmode_support() to allow architecture to register its supported
>> kernel modes. This is preparatory infrastructure for future kernel mode
>> support in resctrl.
>>
>> Signed-off-by: Babu Moger <babu.moger@amd.com>
>> ---
> 
> ...
> 
>> ---
>>   fs/resctrl/rdtgroup.c   | 14 ++++++++++++++
>>   include/linux/resctrl.h | 12 ++++++++++++
>>   2 files changed, 26 insertions(+)
>>
>> diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
>> index 443b41a4d467..28bd4c4d98f2 100644
>> --- a/fs/resctrl/rdtgroup.c
>> +++ b/fs/resctrl/rdtgroup.c
>> @@ -76,6 +76,14 @@ static void rdtgroup_destroy_root(void);
>>   
>>   struct dentry *debugfs_resctrl;
>>   
>> +static struct resctrl_kmode_cfg resctrl_kmode = {
>> +	.supported = { BIT(RESCTRL_INHERIT_USER) },
>> +	.active = RESCTRL_INHERIT_USER,
>> +	.ctrl = KMODE_ASSIGN,
>> +	.mon = KMODE_ASSIGN,
>> +	.rdtgrp = NULL,
>> +};
>> +
>>   /*
>>    * Memory bandwidth monitoring event to use for the default CTRL_MON group
>>    * and each new CTRL_MON group created by the user.  Only relevant when
>> @@ -2297,6 +2305,12 @@ static void io_alloc_init(void)
>>   	}
>>   }
>>   
>> +void resctrl_set_kmode_support(enum resctrl_kernel_mode kmode)
>> +{
>> +	if (kmode < RESCTRL_NUM_KERNEL_MODES)
>> +		__set_bit(kmode, resctrl_kmode.supported);
>> +}
>> +
>>   void resctrl_file_fflags_init(const char *config, unsigned long fflags)
>>   {
>>   	struct rftype *rft;
>> diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
>> index e43415ae6e0e..519c28c63bc7 100644
>> --- a/include/linux/resctrl.h
>> +++ b/include/linux/resctrl.h
>> @@ -741,6 +741,18 @@ enum resctrl_kernel_mode {
>>   
>>   #define RESCTRL_NUM_KERNEL_MODES (RESCTRL_KMODE_LAST + 1)
>>   
>> +/**
>> + * resctrl_set_kmode_support() - Register a supported kernel mode
>> + * @kmode:	Kernel mode supported by the architecture.
>> + *
>> + * %RESCTRL_INHERIT_USER is a default mode and does not need to be
> 
> "a" -> "the"?

Sure.

> 
>> + * registered.
>> + *
>> + * Architectures use this interface during resctrl initialization to
>> + * advertise supportqed kernel modes.
> 
> Architecture should call this *before* resctrl fs initialization (resctrl_init()), no?

Will change it to:

Architectures must call this before resctrl_init() so that the supported
kernel modes are known when the resctrl filesystem is initialized.

Thanks
Babu


