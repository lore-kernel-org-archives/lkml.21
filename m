Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796923176;
	b=XZOkgDYr59fO/K7qPF+wRhxBWvfu/BSRugllFM6UrwXP2szL88lYTIU0xBOwk4lmliBF
	 SBpKjcpRhjnYH8MW23UG/JIhvVva8Tu+I7yktb6AeWgM7x4BzVfo+cIsXTH7ao8txa3+Q
	 VftLIPhEBnov82WDxiONT0ueA5N9hrfPCIN+fQshLDmPBKnhZOQB0IARFds5i4GJ5Fcti
	 XGGw9X5j/lhaPRqtN8tjhBLZeBQGPQNwT+ilv0XHNa/lE4RFp4g3NBMb49d4c72Ttq4sm
	 fKf8IMh1IsoyWv1Y2nfQuqsfn4EhsKy9w7UIbsliIEFkJLUzLd0ZhFQdVe6sLo6NjJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923176;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:To:
	 From:X-Mailer:References:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=MYvgQrwTfWgA4Z7l3R2il5eKc3bQ3SwXm0/I/4xddTI=;
	b=d3MSo0eUnNcJMKAr5Mr5DiuyJJ9hb0oCs6gWbTakjieBjxQ00o2sUlNbO9YIlHlgPvxp
	 D+IQ1irCcpFOr0xmSybY/M6z7t+upVuZBQa+W4jFBByeydm3BOfWUyWpfjq92/uR44Dj9
	 UIvzyQ6GHwrlZ3vvo6tR2S/uP6DeXc5oRk5JZxFY7UG3M9tXkWcD3hJwH2vr+5Ix/+Xm0
	 ZsebyyYvlR/cNd1D0C/dfA39IfM6iN/eew/8kDX6Z8IHYXrO1BeZ1o+SPZE7H2wicSRBe
	 MeE7LZzZc5b7An5DfrdyUDQ8LnpbdHXEn6Bh7tk7Rsy9MnprHM4ARdV8XTVMiInJAvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=d1dZOYWb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.33
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010033.outbound.protection.outlook.com [52.101.85.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E66D606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:19:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E66D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=d1dZOYWb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u26MbrHIFvR5TbBLtbao7j7mzC3rWmdcd2k9WQesxXJAmyLS+rydab5zt8pJHojVurSRZ2rkmQmpk2/6AiBFv2obg2bNqzeKUJUpUFjFHdPeReaMxhvqeLwQK/VIstcKjXnM2qeApV/UYhCA5LeUbuHmw8bTABNpf4r0IBpaRv05bPudJF85+MtDL6nB21bT6Vdu0LJ8cIG3/jh5M/5r5UzP9tKSlbqXT2ccwf8A0Rf3t0H3w4OpyBSwg7L36aXNRK9MYNc9/2qdktblPt8Htds7PHWvPGS6PeZ6sSH9uR2RmZsDwttx2XskivqY5XImHPvcVagikHz5i7wDRgHdUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MYvgQrwTfWgA4Z7l3R2il5eKc3bQ3SwXm0/I/4xddTI=;
 b=HurQy+DRYwz2Z8YNQ7gcM+b7o2hHacuq4wsQiEzscuw9Lg1UtPPLvAT0XaRzlE+b6nGsBuePxF63UVn8EqaiOEfsuEYN6tDmY2CbR3qJTV48xBBge/a/sfK3SXyoJNaDSBd8FfACSS3gl4ZxSPRfEg6uBMEIje2NB8D78p6A0mY5IRcuOiqOWpDkyyUsrbZrs5ipVGxMymFuSDmg4A3WZzUFruHxaxHDKvIdEO47Jh+b4VWMEeJ0nwo5FJlAZ8qYN3MF1TWe4UA6AtWb2vcJdnkWSDvnLP3X3GRUum84WUbKMM2dEFHMV+NPWqcWdZvXLFhXuWBCGZ37UMff2feyEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MYvgQrwTfWgA4Z7l3R2il5eKc3bQ3SwXm0/I/4xddTI=;
 b=d1dZOYWbwfEFQimRoEuAJdbKfYCk8+nXRqjJE4SjiwwTdopX76ESUiXyfHXiD6PtLK/A6rv57rasXsAmUxwM8jhCet5x9sL4LNdgsiRvyO8TPD3joh7XsowON4yndQ8Mq6P0IPoVvDAQnUpURN9UA1dLSCDsvi9NU5n0ynSdyL7o45Vga8IUtSfqL+X+Rs/vdBEs12GmQh9q/d0duJuokaIjifW5eDlQGZSSc5gGWhzIznoK+oKU18onxMpTEUALHTK0tEeCToML2wSbBC6lsW+u6nk7mUjqfm/ErgxL3bpT9dB8VcBfx/uWFSgop+O1/xwFUUvzeyNgv2z6emEPeQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by DM4PR12MB8474.namprd12.prod.outlook.com (2603:10b6:8:181::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 17:19:23 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 17:19:23 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 12:19:21 -0500
Message-Id: <DNH83K426X9I.33KS6PN9IK5VO@nvidia.com>
Subject: Re: [PATCH v3] mm/vmscan: don't demote in memcg limit reclaim while
 the node has room
Cc: "Johannes Weiner" <hannes@cmpxchg.org>, "Ying Huang"
 <ying.huang@linux.alibaba.com>, "Dave Hansen"
 <dave.hansen@linux.intel.com>, "Andrew Morton" <akpm@linux-foundation.org>,
 "Michal Hocko" <mhocko@kernel.org>, "Shakeel Butt"
 <shakeel.butt@linux.dev>, "Qi Zheng" <qi.zheng@linux.dev>, "David
 Hildenbrand" <david@kernel.org>, "Gregory Price" <gourry@gourry.net>,
 "Rakie Kim" <rakie.kim@sk.com>, "Kairui Song" <kasong@tencent.com>, "Barry
 Song" <baohua@kernel.org>, "Axel Rasmussen" <axelrasmussen@google.com>,
 "Yuanchu Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, "Baoquan
 He" <baoquan.he@linux.dev>, "Baolin Wang" <baolin.wang@linux.alibaba.com>,
 <linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>,
 <kernel-team@meta.com>
To: "Joshua Hahn" <joshua.hahnjy@gmail.com>
From: "Zi Yan" <ziy@nvidia.com>
X-Mailer: aerc 0.22.0
References: <20261208121446.2571154-1-joshua.hahnjy@gmail.com>
 <065F777D-EA6E-4583-A673-00F562584988@nvidia.com>
 <20261210163132.3155944-18-joshua.hahnjy@gmail.com>
In-Reply-To: <20261210163132.3155944-18-joshua.hahnjy@gmail.com>
X-ClientProxiedBy: YQBPR0101CA0148.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:e::21) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DM4PR12MB8474:EE_
X-MS-Office365-Filtering-Correlation-Id: 9cda8364-7bcb-4c40-0108-08df56e1bbc8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|7416014|1800799024|376014|22082099003|18002099003|10067099003|261021121427099003|261102123227099003|261009223027099003|261026121527099003|261022075727099003|261026140227099003|261022105027099003|261028144727099003|4143699003|11063799006|5023799004|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info:
	PJynOXqZjO1bhnUnV+MFQJERpNwTKVbALb8BJI8C+So0v/8RnfTlnVHeAzwD56x+BcQdIeImfaxEFnGdCofq75wH4eHuAeuAhk/QJ4lsbyh9yNHVNxtG9ZoaWt1fjMg7v6Ka0+D69cRUvVUz3brGpjbazxY2kdQWUAcH0p/HgVKrps5Vu3X5EHLYPpwPi1CgxA0W5iq19fmXe0q0J805h70o0aE5mK3FzACUn65Jr2Y84zZD5BBmdBALmypz85k5eCe6HWBYQ4kntuCEyyMamsbtWbjN7JPp4RaKs2AJouoDWwsEiSKt59QTHbj/uNxnZcADXpl6smy3w7H9RKhalsG/t8QECvSBVtUtMsGRfAQ2EOXuzvUPo4haxFxGoMDXC/V2Jzxt5jBltyDxiIV8Q/27y/T8OH8im+l77PR432qfKotXCDQB2NpaKbEMZkDVSCE7rmkcq0+dir0WRbxD8ONnNCh8gsgIK/ILwwUNklSy/DDMVH5RQSPLVjJJOfstq21pWaEC+bIvdNSe3vtU6KclnObL6HC5EH+w6+uWS4ioRK/P0J0AW2oBZVeNusQKsFEVKe/Kj9nrUTFusBhg81usBfdJMxD6I+4jAwi/1axN2BRDm5KzroY57YToaLTj1Mdm/5b+8aqz5OZgh9NFWseg8EOVuuF2keaaeS/qOTc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(7416014)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003)(261022075727099003)(261026140227099003)(261022105027099003)(261028144727099003)(4143699003)(11063799006)(5023799004)(56012099006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RjB4WmN4VU50R1MwQytnL3FxYW1BMTVoM1ZSbTYza3hFRjhZUXNpd3ZtQ3RL?=
 =?utf-8?B?cnR4K2VhemxjeVNwSnZ0aGRjY3JwelhUWkxGK29GRTM0d01jZmlWcGRXQ20x?=
 =?utf-8?B?bU8vOFI4Qm00YWNqRS9FUlNpNytBT0xobkp5RjM0aTQxKzdzUVlBZnFtdktq?=
 =?utf-8?B?WERxRy9CV0J0M1paU000alNaZ2s5bjVLRFNWRG05U0xPUXh2RU1Na1RXUkE5?=
 =?utf-8?B?dHY1L1Arb0t1ek9UT0U0SS9sQk4zSWJZbWdEbm4rVVQ2Tkp4MmhOSlJ1S2ln?=
 =?utf-8?B?NldFOHZOLzQweXZtNnZ0V1ZoNFJHUTUrY0tWbTNDZ0YxMlpUWFB3NS9GYlh1?=
 =?utf-8?B?ekRHNjZXNnlVZmhrTFVuc2N6eUVuanFoWDlEVmhRMndVcXQzMVN3bDNzME9Q?=
 =?utf-8?B?d2cxYlRJWnhmY252cmJta21IOVRnYTk5Y21vYkxDUFhMWi9CZDZ3UjF5Umxi?=
 =?utf-8?B?OXhRRmhIdHVGK1lzRUtWa2Fyc3o3QkNvZ091NnlVUXBJZ0t5VU5rUlg4QlFt?=
 =?utf-8?B?eHovMjVQUVR6RTlqcU1xRTFPbktRemZJTWtLeVVyd3B5U0Vza3JFRzFpb2RK?=
 =?utf-8?B?S1A2TThlc0xJcXJ1U3JoSThpRmd0MVBjMC9Rd0ZRa3VoaEk2cFRIQ2FZU0h3?=
 =?utf-8?B?TkJHcDVPK1IrQUY3RzIyL3ZOZ0NvS3FVRFJwNy9xenFzK2VlM1FHU2NETUcv?=
 =?utf-8?B?L2o3dW92VTZLVWsyZk43aFEzc2RNaHByZHlQTnRtV0xsOUtDbTFMMXFlaXJB?=
 =?utf-8?B?TmtCTTcvVnV1ZHg5MVpsSy9wTGRVYWNpckJqVFpLTlVMdG5odlo4bElua0Rs?=
 =?utf-8?B?S2tOaEJSWUljZHM2UkFqcmw5YW1uVTBpYUxTYm9tdDBOeG10NjNOWncrL2tD?=
 =?utf-8?B?MDJaWC9lNFBnTEd1QW9UdUhYYWpteDgvNzUvQWhNQi9qTklkL2ZzTnFKdlNx?=
 =?utf-8?B?b2ZjNWpWSGp3V2tIR2FGOTYvM3R1a1VCNThBV1psTThtVUxnMVFZNnpWaGRH?=
 =?utf-8?B?cU1YcDdsNzNzRVZmMHp5TWh3dHZob3p1blNSN0ZmejhJRFdGQjlocGIrYjJt?=
 =?utf-8?B?YlhTbktmZnE1Vnc0cmlDY1ovT2FpOCtWZTRCRkVFTVZOczJiS3NTV0p1a1BR?=
 =?utf-8?B?cTNXN2JyNkdQTFAwbGFEWVd2ZHl3K2RMOVpHd043L1Q0WjRudDI2WWovY0ts?=
 =?utf-8?B?NFIvVExnTnFZeTgxVGtBMTdxQ0tLNkZmYkZqT09OcllDeWFCczh0cDFyU2RM?=
 =?utf-8?B?VFlyaG9DOHUxVUpUblZ4ajlmWWRSc3llRUQ4eGJ4VzgxVzY4MDY4NSs4a0NG?=
 =?utf-8?B?Z3BzaDFpR3gvaVRaclNKbk5KTDNNZlg4MG0yMWxTZlI5N29rTUF3dmcyWHdp?=
 =?utf-8?B?K2tQakFIVW1MNnBralprcHlpUkdkZ2IzMklPenlOeHlLb1J4MjZEWFE2STl2?=
 =?utf-8?B?WG1QNkVqTzljYmVJVG5DVC9HRTgzSXVnYThlYkE3SG1DcVozb0swT1NEV1Ev?=
 =?utf-8?B?V2dWZG1OUDdCUTl6V3drd2o5U2RLbzZGdHdqN0xTaHlETFBPb3VLQytya1Bh?=
 =?utf-8?B?RmltUzVSZ291UU1UU2R1SjlhRmdpaTdPWjl5UjB6YUlaaXQ1aldLSTU0ZS9C?=
 =?utf-8?B?cWZlL0N1cmVYeWdNZ3YvbEJ4U1FSUXFyeGNlUWk1T2xUbjFBTVJZenVJOHZL?=
 =?utf-8?B?MWZrT2NXMm1qYXNTbE40N29JUXM3ZGN1U1lVL3FaTzU1eldjTDRLNHZ3MU5q?=
 =?utf-8?B?WXU3R2pWQ1ZWb2pnaDBIN0Npa0pKc2tQTksvR0RsTyt2dTI5U01GWEo3bnV1?=
 =?utf-8?B?TVo0WXZLV0ZnTGVVb05MSnZySUllZG1nK0huSFIyMlRXR0dPakdrWEVIQkx2?=
 =?utf-8?B?dExoeXdIZXBMbFpCck8rTUtVdzFla1RMZUUvcldTby9aamxhTXZlQmJnS3hC?=
 =?utf-8?B?V21BQ1N5L3hZa1hjbUtkaG1BVjJHSVVjZ0dxNXZlSFNRL1lhSklSZ1QxVU9u?=
 =?utf-8?B?K1ZtZy9BSE9GWngycEhORWYxU2Z0WGxleFJ0WklrYXBEMlRQVDVvUlR4RnZh?=
 =?utf-8?B?Tmdla3V6eGdZRCtndFZoOTRYdUFKRDBvVEl5YVZPakJxSWxiZ1ZKQkxLNUtm?=
 =?utf-8?B?bFJtNDBTRTNxN1dURHpqbU95WGpVZmt5OXk0VW55ZTZHR085MlFQYlhMUkdX?=
 =?utf-8?B?aXdtZDlzMG94S0dmd0JuTmFaaTBwdTJVR1l0NXdTNk51S3A1SHlxK054S1g5?=
 =?utf-8?B?UFc4N0NVVlZxSWJ6bUhQVmVaWEFhTSs3YnJkbkRHVW9sczFMQjZYc2JuT1Zn?=
 =?utf-8?Q?lcjtZc27u43zY8gtZD?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9cda8364-7bcb-4c40-0108-08df56e1bbc8
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 17:19:22.9322
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sxc1b7QGQcjNOwiWWIbcepGgfIGWY2xTz7fs70oqlfCJEfVL8mTNRK7X59nawkNb
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB8474

On Thu Dec 10, 2026 at 11:46 AM EST, Joshua Hahn wrote:
> On Thu, Dec 10, 2026 at 11:11:16AM -0500, Zi Yan wrote:
>> On 8 Dec 2026, at 7:14, Joshua Hahn wrote:
>>=20
>> > When a memcg hits a memory limit, reclaim demotes folios from toptier
>> > nodes and only swaps out the ones it fails to demote. This is so that
>> > limit reclaim participates in the cross-node LRU aging process.
>> >
>> > But demoted folios still stay charged, so it does not bring the memcg
>> > closer to the limit. It still counts towards reclaim progress though:
>> > - try_to_free_mem_cgroup_pages(): if demotion can satisfy nr_pages,
>> >   the pages are not swapped out.
>> > - try_charge_memcg(): Demoted pages count towards progress, so retries
>> >   are not used up.
>> >
>> > When toptier nodes have room, this is the undercommit case that commit
>> > 3f1509c57b1b ("Revert "mm/vmscan: never demote for memcg reclaim"")
>> > describes at the end. A memcg at its limit keeps demoting its own memo=
ry
>> > to the lower tier with no bound, as long as demotion target nodes have
>> > capacity to take the demotions. This leads to memcg-limit bound
>> > workloads on otherwise empty machines to run mostly out of the lower
>> > tier. If NUMA balancing tiering mode is on, the demotions constantly
>> > churn against promotion that then brings those pages back to DRAM.
>> >
>> > This has been observed in Meta production workloads, where we see
>> > pgdemote_direct taking up about 80% of pgsteal_direct, and CXL bandwid=
th
>> > continuously being hammered while DRAM still has 60% of its memory fre=
e.
>> >
>> > In can_demote(), for non-proactive cgroup reclaim, don't demote from a
>> > node whose free pages are above WMARK_PROMO plus a watermark step, as
>> > long as memcg can swap. WMARK_PROMO is where kswapd stops reclaiming i=
n
>> > tiering mode. The extra step keeps a node that kswapd has just balance=
d
>> > from immediately counting as having room.
>> >
>> > The tradeoff is that while the toptier node has room, cold pages that
>> > the memcg already has on the lower tier (e.g. from proactive reclaim
>> > or earlier pressure on the node) can stay resident while warmer toptie=
r
>> > pages get swapped out first.
>>=20
>> This approach looks like a hack to me. A proper solution should make
>> memcg memory tiering aware and use a proper policy, e.g., counting
>> lower tier memory usage as N% of the actual memory size. With that,
>> demoting actually reducing the memory usage below the memory limit.
>
> Hi Zi, thanks for your feedback!
>
> Hmm, are you suggesting that we have a weighted charging system where
> a gigabyte of real memory footprint usage in a lower tier is only
> charged a fraction of the memory footprint?

Yes.

>
> This to me seems like a pretty big change to a lot of things, most
> importantly interpretability for users in terms of their workload's
> total memory footprint, among other things.

I know, but with LLMs, a prototype is much easier than before. Based on
your patch, it is obvious that current memcg infrastructure can no
longer accommodate the memory tiering needs. Instead of adding a proper
support, it just tries to fix an incapable system.

>
>> Otherwise, someone in the future will come up with a patch trying to
>> work around this tradeoff and the code is going to be a mess.
>
> Obviously I am biased ; -) but I think the tradeoff here is bounded,
> since cold pages that are already in CXL get the same reclaim pressure
> as before (see my reply to Ying [2]) and what this patch does instead is
> just stops adding to them.

Like you said above, pages in a lower tier can be colder than the
swapped out pages. Are you sure you will not come back in several months
and present another patch that tries to squeeze more performance due to
this suboptimal choice? Why is WMARK_PROMO plus a step a good threshold?
Do you have before and after performance numbers to back it up?

Why not take a step back and think about a proper solution? The partial
charging idea might be a big change, how about adding a mechanism to
trigger swapping out pages from a lower tier when the memory limit is
reached?

I am not trying to block this, but since we have too many "I am special"
code in the kernel and that makes the code not maintainable, I just want
to reduce some of the new ones.

>
> What do you think? Thanks again for your review, I hope you have a great
> day Zi!
> Joshua
>
> [1] https://lore.kernel.org/all/20260807202059.2620949-1-joshua.hahnjy@gm=
ail.com/
> [2] https://lore.kernel.org/all/20261210133942.3155944-14-joshua.hahnjy@g=
mail.com/




--=20
Best Regards,
Yan, Zi

