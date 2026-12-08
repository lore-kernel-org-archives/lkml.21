Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796747470;
	b=k6zgxnonXp/mt9ajQGOe/ttIkdMNiHSmCBK9A6HjJlVzwd4kjzgt8R85uEtywxTuFXfm
	 AHVglOxZtgzN3wIvCkgLINWdnEJcYAVH1gW0i1zJ5Xs9pTHJ2iK+BFOdxtFj+l0E26XJm
	 sltRv8WORf6OFMQ+2yK39vHcwcc5LZDmcSc7T5+tag6yNAPZzrYpwvGHPziwFXnpeZObk
	 qQNSmCbM65vYy7jGfAAcjZEi/ox3QeDoFLbblpw616X2FcCJwYuTu8QnQoUp3/2x6cfXl
	 ee/W06oUj+XuTKf9CssQbYv9srTluqNvWJbokr9p60Ih9qZXhdKz47xrGvvntlVcSKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747470;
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
	bh=oDavwaGFmIE16xxji82K67XiDx2S7TenycEmF0P6ib8=;
	b=GXssi6WM33XDyMESwCNnzN5ZETDRs5og+WXgn7aINXZeSgdrFilvsizlQd52mqDdEAai
	 zpNgvA0jhuUzR8QoMLxduTBB3QkK305zafHnsOvAhru0vg3KP+9M38Jf77OyeDupfgMs7
	 b0Uvl4Ny2zLiDLzR6ylQ3zqtSGW6yXdcwJliHRQlkqD8z228ZGWtmJG8ww6lM4d/5h/EN
	 EpXIHq/8RTfYJRf9nT9cHzHs6Becc+zkO1WACRC/ZedW2bIDEIxKG9a+UALfyizDv3sx5
	 V/J1XmVoGUnlza6FOGVegWWDACo2i8MMFm2LPlnAECS83CrrVWKtz+/KbrOkJZTqTJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=F5LB9jVi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.28
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012028.outbound.protection.outlook.com [40.107.209.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3390E606A31D;
	Tue,  8 Dec 2026 16:31:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3390E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=F5LB9jVi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QpuPGeY3OcAYZr2CjEm+FooKWqPa2Trdv92QTe3nQwucd9Mr+JSqtyxPIv4R7QyjT7wS/B09rgUjKy8zPKcTC1EjJ+ojnX2tGHsma+0xyzsq9c4UWpsNn67OEkpQksU+7WESKHPQPj8qljQeeHsyWb+6i/NjAHtbhIn6sXVF3RfISCnPtHOsgKGxtiNSfNiQymGNIkFF/HxffvCEnTE74gb5UZ2KozVBLjLxqQHavjA50CwpdzmloezQahfmln4w0jplYxNl77ch5nICHKRJMw2Sv4JTHSPfrunWtEqolfhocITUB60s4Rps4LwirulQ9/N7DVqFPdcyk9gCe+PZXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oDavwaGFmIE16xxji82K67XiDx2S7TenycEmF0P6ib8=;
 b=lo3ToExP/3KO5w1QB6lA4IdCcWsI+4CAoTxmy1BxmJnHkPcGGVjanJOjO6Ppyr0U4KhLejBsAtTUvLMTUsXmSSngNu+ztywg9s9QUxrsbWi9uIN9PkBZcKRGNwVUB0kgrt+b6U2SUwawpqMYbM3GRkRfyRGXIPgL6ffpgf6BQ5rGQm9fc4dKmFftau/+JGTf+yjt2Kc8M3Au02OD8ybT4COxF3fHDjAj1Og0ihxQdKLkCkn+ZM1Eb3nticVp3tVNQuBKpW1cMxE2EaEWP1xu+Yyu6f9xM6MmfnRTuXDP92gYvBemxGvUdefLQrI3o+bs4QNEQdEP3y7mE1mTzPKaIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oDavwaGFmIE16xxji82K67XiDx2S7TenycEmF0P6ib8=;
 b=F5LB9jViBp/PoHL7SftZrCE9YhG0CV/jZy3swV5saZVw9KOFvJA6HNOegLODC2ojP1NVEVCFehPfw+OA02HWPFuy5+nRXjg5XOFi5sJpYHGCi7shnNoW4gh5Q4v/mczGa1zzEjhVhK2QF4dwuqR/eXtgzevQTGEd3n27AXflC28=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5320.namprd12.prod.outlook.com (2603:10b6:208:314::17)
 by PH7PR12MB9255.namprd12.prod.outlook.com (2603:10b6:510:30c::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 16:31:01 +0000
Received: from BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1]) by BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1%3]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 16:31:01 +0000
Message-ID: <8e2aff89-0223-4f7d-b05e-f5815c1c2c5e@amd.com>
Date: Tue, 8 Dec 2026 10:30:57 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 14/19] fs/resctrl: Deactivate kernel mode when the
 group is removed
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
 <6fd68005ba028de370e1bb68058823dab1a42867.1794437052.git.babu.moger@amd.com>
 <1066de2a-d7af-432a-8b8d-c036a973668d@intel.com>
Content-Language: en-US
From: Babu Moger <babu.moger@amd.com>
In-Reply-To: <1066de2a-d7af-432a-8b8d-c036a973668d@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH0PR03CA0358.namprd03.prod.outlook.com
 (2603:10b6:610:11a::20) To BL1PR12MB5320.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5320:EE_|PH7PR12MB9255:EE_
X-MS-Office365-Filtering-Correlation-Id: e9d3fd5f-b05e-4aab-f538-08df5548a564
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|4143699003|11063799006|6133799003|261009223027099003|3023799007|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261021121427099003|261022075727099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	MhOMVwIUAZc+78et8XGM4WxDVDKFPPSsMymUT8bwqilNezgNcYhv4EmC0jWUbLow1ij4zC43MFcU1gtAMUAhdXGDmPsNh2lVrlhyh9JYrpliDIJKuwzYzdKb+MW6yntk/Zg8ylhIwv2BJdikT6VuJfDcQ8OHQrp8NT0cMyFcbSaPr4HKelTWcoJttIQn5ejWwhv+GXDugXQKfk+xX1QqycZOFK2I298xQQDJ0RwF+SoGG2yWys2QoHjX5HDaPJnqWnVKQ5FFOdgZyYDroQ8huMawvsBFDsz7Ns3uZnIabbIel8E2cXdut56eYnryNiHlTExjIqWJEVo2grjcsmomBlOgfsVK21PqlAi6ALD2o0oitr0FDBhkPmYkEpRLfVbnXSH+9E7dAzvOpYTGzLO62t1rDBriaXz8qacGkia+HjdwHCmqZqD6v5eY+c8BPXUDwqOHHJ1d+CuUm9LWfUht1SZDNsdBbTt1jH73P2eDZLAqJmRRwNWy+otnS2Mba89Zjt+VyhuZzgV/fsMmR2FzthLboyGRrnc3ojQu4Sn4o1qal7DusfYHqWVvgwUEpe/fXWhUZb45pRu4zHx2r2739ESWTIN1QRekGCjtGiV9NxTSyw2zr4qpR+X1nxMYvgyL
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5320.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(4143699003)(11063799006)(6133799003)(261009223027099003)(3023799007)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cVk2SHN3ZmlNdWV0WDJJSCsvc1ZBT1IzbkpRMzVmQjR4Q3pQRkY2NlFDRUJK?=
 =?utf-8?B?ajRkbVlhK2VlV0pZdjdRT2dTeWR4bXU0ME1uWG5rcXovTmtwTFZmMjFjcmts?=
 =?utf-8?B?RmE1Qko5WjhjQ1pJaXFncVJJUXNSZURJTHAxMEY0ZDV1YW5yb2ZxSWFRR2lz?=
 =?utf-8?B?Z012Wno1ckRZcU5YZGIrZk13L2lsVU9TVjlWcjY4ZWRPTjY2UVR6UmRybTdN?=
 =?utf-8?B?WERKczdrU1lsRzd5YzkvS1NEMGQyT0pIUVdUSGdQL1dTYmFBUlE4ckxkMnUr?=
 =?utf-8?B?L0FaUjJiWlRQdURlY3N6eUxoUDRUK0FNRHdKR1B1aVJMRDRvMmNMSlpsN0Ft?=
 =?utf-8?B?ZWRjdFlGOFR3cktMN3FPb3p6cTBPRkZWYWtEcXdQVzI3TTUrZmpadVhNMkdY?=
 =?utf-8?B?Q0RZYUV0bjNxTzE4cTZkY0crU29NaXlQdmMzV3ozNzF2K1lkZzdiRXg1TFl6?=
 =?utf-8?B?ZEZ5NVpNdkJXYW56UkJ6WnJJd0Q4VWt5VzZJemI5QlJWRVRrWDE0SkUvWWMx?=
 =?utf-8?B?Z0V0TGw2YUZWbytIK1p2MTV4cVkzTjNsbFlnL1U5WUlOeUFFcm9IbHFCRlNu?=
 =?utf-8?B?UmxaZnNpNXRta21HdWZCQ28vUGZMYUR5UHJJSmFxZjA5VVpHR0JPUGhZaE5v?=
 =?utf-8?B?YXZxQTFPN09DVXU2b3pYQXN2eWFCa2FOMnJURnNuSDJXcVJaRmI1MWVxN1kx?=
 =?utf-8?B?S3RDOWRwcmkxOUxhbjlaaDF3NWFtNndRbFZyamlWSHRabDBkVDZuUlArNGNE?=
 =?utf-8?B?SER5bVZrZ3dTWlROdXBNSW1Ud2xMWnVUaUczaDkwZ1R5T3RnTUZGZmxNdDZQ?=
 =?utf-8?B?eUxGajJZY0U5bFh5Vlc5WDRVRVFKdTY0Q0lZYUd0RG45Z2gvYVZJUkZOZGpS?=
 =?utf-8?B?MVN1a200a1Qzd0JVRTJDT0ExdWFiTnJlejZCK1czZWlNQUd4M1VQaklZNXdH?=
 =?utf-8?B?L2U1dXpBNUxUV2Q4QVRhdG1rTXBhbklkRnkzU3o4eFpXS1RweFRNdFpzRVR3?=
 =?utf-8?B?Ky9CdlJIL3RGZkJDK1l4SjY2NjU5NGFGNmNWNFAvcGU5SmhpSjY0L1ZHUVJq?=
 =?utf-8?B?bFNQZnduWm51Mk9kc25LeU9VaUVpb0U4dGd1d3Z2UG1KalIrMStydE1TZ2JG?=
 =?utf-8?B?NHlOcGJsaXRTeE15ZkJVV0h6ZXQ3dGVpZWxCVXhhei9TcTlSZjJyNCt1akZv?=
 =?utf-8?B?TTRhcW8vTUNrOThSTktvcy9rMWlCRHJ0RXdFTXRqcEZiTjErdUZ5Y2N0djJa?=
 =?utf-8?B?b0NUNUlnSjBzYmtSR3NrVCtqeTJydDE5TGxVZ01YMjhUYU1oRXZJaHlRWUlL?=
 =?utf-8?B?bzhkKzBvR3NYeFdVelF0bzMzVk11eU9pN1NFZHFsQmFjbkdSOXdHcEdCT281?=
 =?utf-8?B?WVNPT3Z3cU92Z1FKREhVRFd5MEV6bjJKeTN0TXZlY0JxSkJNWlVqRVg4WERa?=
 =?utf-8?B?SnpEaVZlQTRyMlhIVXIvTmlORkUydGJvbXB1RnlWTTgyN3pCcXo4alQvK3E0?=
 =?utf-8?B?dS8yZnRzNnQyRnpjZk9KbXVhd2d5bWZZa01peU9Za3cvNXJsRktGODVzUkRS?=
 =?utf-8?B?K3dyOTBvbnp6ZWZneTNuQUM4bEc5a2N6eHZhamJhaUgvc2JYSGxuV2pzYXNy?=
 =?utf-8?B?Zkd2d3JJUnBhSVFOa0FSRzdCWkJneDl3Q3FRclQ4ZExhY1BqdTl4NWZsUFA5?=
 =?utf-8?B?NnJ2OXZWektZMnVsbnNHVHA5VEhBdE1XNVNaQ09qS2JxYmFIMHlWQUM1SXNL?=
 =?utf-8?B?Q2NtU2tKcEFmV0YrRW5SbGJoa0ZkVHNjY0hROWNDRXhzemwyZzh3ellrdTdk?=
 =?utf-8?B?QTZNVUpoL1dicWtYZmN1dDNXM2RNL2pBa3hxemYvU1ljczZFSXlFQ21ySWFM?=
 =?utf-8?B?SGVoY21DMTZSc25adHZvVkxaZE5NZDQ4OG5UOVd1M1NMbjh4cmplcTZPczhv?=
 =?utf-8?B?MzFTbWNDVHNSTDAxYWYramxMOEJ6V0Q0TjdhaXRjMThrYU5aRlp1KzlJVlM4?=
 =?utf-8?B?S09WSU1UQXRBNVoyR1NRMDhiRTlzektLbFVoVXUwZG5LYjh0cit1dUl1dnV6?=
 =?utf-8?B?T2hNMmJQODEyOVMzbUV2MGdNbEdwM1d2am9DZXpMblliQStRcnN3aGtUbWpq?=
 =?utf-8?B?TDM0TWp4ZklDVEdMR2dBSFJGWU1MVzY0a0t0OExoU3hHVkRrZzJzUC82VWkw?=
 =?utf-8?B?LzBoeUZhYVhKenhsWEVpd1FxTHgyekhzUHhKamUzRnVMdHpaZDNRSnA4QjNj?=
 =?utf-8?B?Nk9OUTAvVG56NnIwYmZ6eUVZOGZpd2w1ZGlMbHg3YWNGTkxvajVoL1lIcEtZ?=
 =?utf-8?Q?iGemUm7rL5Gejk5y2t?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e9d3fd5f-b05e-4aab-f538-08df5548a564
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5320.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:31:01.4251
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: w3R0vE88Q7QLGMe9kP0mg4VkEwKSc6Gdl2vP1U1W4ZWv95iQUt3VxvUlExjE4gNa
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB9255

Hi Reinette,

On 12/1/26 23:03, Reinette Chatre wrote:
> Hi Babu,
> 
> On 11/11/26 2:44 PM, Babu Moger wrote:
>> The RESCTRL_GLOBAL_ENABLE_PER_CPU allows CPUs to use different CLOSID
> 
> (missing kernel mode)

ack.

> 
>> and/or RMID association when transitioning from user mode to kernel mode.
>> When active, the mode is enabled or disabled on a per-CPU basis as part a
>> backing resource group.
> 
> "as part a backing" -> "as part of a backing"
> 
> (above is mostly repeated copy&paste - please make context unique to patch)
> 

Sure.

>>
>> When the backing group is removed, the configured kernel mode settings are
>> no longer valid. Deactivate the kernel mode and restore it to
>> RESCTRL_INHERIT_USER, the default mode in which kernel work inherits the
>> user task's CLOSID and/or RMID.
> 
> I am not able to find the explanation you planned to add about *why* this
> behavior is different from other typical resctrl flows that move a removed
> resource group's assignment to the default resource group:
> 
> 	https://lore.kernel.org/lkml/71285fd5-6094-4114-a0f0-7d55c049edd9@amd.com/
> 

How about this?

"fs/resctrl: Deactivate kernel mode when the backing group is removed

The RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode runs kernel work using
the CLOSID and/or RMID of its backing group on the CPUs where the mode
is enabled.

The backing group can be removed, and resctrl can be unmounted. The
mode can remain active only while it refers to a valid group. Once the
group is removed, kernel work must use the allocation and monitoring
settings of the user task, as it does with RESCTRL_INHERIT_USER.

When the backing group is removed or resctrl is unmounted, reset the
configuration on all online CPUs to the default state. Resetting all
online CPUs is necessary to keep the kernel mode state consistent
across the system. Then make RESCTRL_INHERIT_USER the active mode with
the default group as its backing group.

The mode is not moved to the default group because the user selected
the configuration for the removed group, not for the default group."


>>
>> Signed-off-by: Babu Moger <babu.moger@amd.com>
>> ---
> 
> ...
> 
>> ---
>>   Documentation/filesystems/resctrl.rst |  3 +++
>>   fs/resctrl/rdtgroup.c                 | 30 +++++++++++++++++++++++++++
>>   2 files changed, 33 insertions(+)
>>
>> diff --git a/Documentation/filesystems/resctrl.rst b/Documentation/filesystems/resctrl.rst
>> index 033d405338c0..e57361dd342e 100644
>> --- a/Documentation/filesystems/resctrl.rst
>> +++ b/Documentation/filesystems/resctrl.rst
>> @@ -594,6 +594,9 @@ The top level of the "info" directory contains the following file(s):
>>   			When "mon=inherit", or monitoring is unsupported, a CTRL_MON group
>>   			is shown as "<CTRL_MON>/".
>>   
>> +			Removing the backing group deactivates the current kernel mode and
>> +			restores to "inherit_user".
> 
> This is the "global_enable_per_cpu" section so no need to be vague with "the current kernel mode".
> 
> "restores to "inherit_user"" ? restores what?

Sure.


> 
>> +
>>   		When the mode is not active, the output lists the supported parameters
>>   		and their default values, which are used if the mode is activated
>>   		without new values.
>> diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
>> index af4c929d7ed4..97d99406de00 100644
>> --- a/fs/resctrl/rdtgroup.c
>> +++ b/fs/resctrl/rdtgroup.c
>> @@ -1178,6 +1178,29 @@ static void resctrl_kmode_global_offline_cpu(unsigned int cpu)
>>   	resctrl_configure_kmode_global(cpumask_of(cpu), rdtgrp, false);
>>   }
>>   
>> +/*
>> + * rdtgroup_kmode_global_deactivate() - Deactivate global kernel mode
>> + * @rdtgrp: Resctrl group backing the active kernel mode.
>> + *
>> + * If @rdtgrp backs the active RESCTRL_GLOBAL_ENABLE_PER_CPU mode, disable
>> + * the mode, clear kernel mode state, and restore the default
>> + * RESCTRL_INHERIT_USER configuration.
>> + */
>> +static void rdtgroup_kmode_global_deactivate(struct rdtgroup *rdtgrp)
>> +{
>> +	if (resctrl_kmode.active != RESCTRL_GLOBAL_ENABLE_PER_CPU ||
>> +	    resctrl_kmode.rdtgrp != rdtgrp)
>> +		return;
>> +
>> +	resctrl_configure_kmode_global(&rdtgrp->kmode_cpu_mask, rdtgrp, false);
>> +	cpumask_clear(&rdtgrp->kmode_cpu_mask);
>> +
>> +	resctrl_kmode.rdtgrp = NULL;
>> +	resctrl_kmode.active = RESCTRL_INHERIT_USER;
>> +	resctrl_kmode.ctrl = KMODE_ASSIGN;
>> +	resctrl_kmode.mon = KMODE_ASSIGN;
> 
> Please see response to patch #13 about this function.
> 
Yes. Taken care of that.

Thanks
Babu
