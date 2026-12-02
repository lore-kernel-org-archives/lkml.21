Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796179486;
	b=5dCSwkBpygwc4zWRiVxc4LrdflGXItr34OaO1isDimmnpXATEktI/Q9XlkrZ4/y98vBs
	 43oLnlDFplKylyWyCAdDgZkYw9UyNHK4o5Fb1+ejTT3T0ICjiJrcexgje+MoNdQYK5T9g
	 I6wTxpQxIAm1jSSyoY/zxmGIH64MxfsZmZVLZ6h6pd2jHpmml4gEbwgeZtnQOu6bNHlmn
	 GTwp87oiRhmvXyFTTk90t1dH+ktG5i7D8opwHDKKH+WTdsHCCVgH1L1qWUhVYMWN7gx4u
	 bEue5gFtBo/N+0XcD0YENijI6aHqQsUNFZ8kqnak3SVFvvkLwX0IExTzEmOkbt7X0yw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179486;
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
	bh=lleLScuUPiH0q8XiAUNrcP8wcsc927+xw9QKZqCRW6c=;
	b=AZG2flHC0nef58yA2EEo3hX4lIPQe5zuJmWT1tdHdh8aKdxJUMSNt5PDKKJoDT3c9R+4
	 BLhossoS2Cc417agYtAsRghUg0ujquIHWQ1rhUR3RxB+c7sgQuKodBlk3vcEE47tSqmpJ
	 YNylA0+Wk+Pjy5cHfkxcRSKFTFRzrb9xpF3tnaR+2BUOkcBzzx7pWeo8uBGFH087Jy0j+
	 MGZnVwbIPImKnbSzzvfgh6C3Jz1DCL5kbz3yoyfT+s612tJ18//6uLhEQJTQsQPI4uh//
	 IdMEILQ7RzHQbjexOQhE38q4JYYnUxcaO0qUkZQZllGR0W4IrACB0n1RgR0bMmfimOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DjDrcfyK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.15
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013015.outbound.protection.outlook.com [40.107.201.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53579606A32E
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 02:44:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53579606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=DjDrcfyK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A1WJ8wOf1hHv5n+MgRJKdIR0IB9d29rPrjbXfYr9bKnPCb6MOcjABC4Jzvmy710aCEzyf9EKT/Iviq4ZomxxlJM2PaMUj8QpDWPoiUkYnVpBMjBNalyCOk7HSmW+SNQpxesp/HL8bpJJMPVTSp4RxPW7IG3jlK1lyS9N/WEYpRMWbJHUNhRrzIpzIaGzdEJeGLN3EPriZvDO1xEOR7wLpeyiprQejTTR4SQhpzgIbG7m4y8MZgCRMZJN3/IIkgu1Pr0N2ONUD2ZLMhj8IeR6pOl5gOS3hbOiS1SOfgYL5vq5EqHcZNOxOOWcWNhbLQCMQTTRuVV+IUHl9rlt1/KTaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lleLScuUPiH0q8XiAUNrcP8wcsc927+xw9QKZqCRW6c=;
 b=fJUz1fkuzY8j1keucc7uIZB0LfYL3o1l+2/0f7CB1E2v4hqwUzq0P7fxWlFV8LL0lFbsK0UMTVKwMfyW0ebykUPgU2PMfqYCaprP6gkuJS0C4tJDsI+bGQZQZoLO9w4dpq/j4nMHHkrmQCvYB8DGMWLHqm3PrbYknj5i3ojFIATFScJxPBvvYByy0PT5/mqw50Z4GoyM1YSgILtH79EdLHBXdEDwJEGzrZEVr/ho01ykQ2why+5NzozDJn/IgmD9QGwVFvhbCp6SnrC2ZQzV4Egtl+nTxE8tZjH3uybCn6o6sliyex/ZcgSmzoMMRRwGweI426QH7mLE8bm4qokPbA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lleLScuUPiH0q8XiAUNrcP8wcsc927+xw9QKZqCRW6c=;
 b=DjDrcfyKvXrvXHD0syBqd4jBOeZlz3OjqJaiwBL10Ipb7BJSdVw7rJvBU576h+MO8svx5FwL+aQ3Uc6fIXv2xUgQt19oQl03X37qRV+bG4udM9nvbYe/7CdunjnIb2g00OrcIMcSpmhILOpgQpooGkRXrmPQqEW3pyqxADRtaSnOZs7zS49ywdEl7UraycxDl5MO5oALvrhUrMF5vDkegBrYv2Q1gfz435hzfbc+gOdDVsyWlfyP+xTMxrAGW/bkB6ZcmHOaN6kIR73AJVlNA8j1FvBWnZ8Jtvhheu5jUBQhSt+BxFiqEDufKlvl6yRy51Qu6iiJSOz5C5USSVM5pw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by PH0PR12MB8032.namprd12.prod.outlook.com (2603:10b6:510:26f::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Wed, 2 Dec
 2026 02:44:38 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 02:44:38 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 21:44:36 -0500
Message-Id: <DN9WHG80MLZY.2HFZVDIXN2STE@nvidia.com>
Subject: Re: [PATCH v3 1/3] mm/rmap: factor out migration PTE construction
Cc: "Karim Manaouil" <kmanaouil.dev@gmail.com>, "Frank van der Linden"
 <fvdl@google.com>, "Kinsey Ho" <kinseyho@google.com>, "Wei Xu"
 <weixugc@google.com>, "Bharata B Rao" <bharata@amd.com>, "David Rientjes"
 <rientjes@google.com>, "Dev Jain" <dev.jain@arm.com>, "Usama Arif"
 <usama.arif@linux.dev>, "Miaohe Lin" <linmiaohe@huawei.com>,
 <linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>
To: "Shivank Garg" <shivankg@amd.com>, "Andrew Morton"
 <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>,
 "Lorenzo Stoakes" <ljs@kernel.org>, "Rik van Riel" <riel@surriel.com>,
 "Liam R. Howlett" <liam@infradead.org>, "Vlastimil Babka"
 <vbabka@kernel.org>, "Harry Yoo" <harry@kernel.org>, "Jann Horn"
 <jannh@google.com>, "Lance Yang" <lance.yang@linux.dev>, "Mike Rapoport"
 <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal Hocko"
 <mhocko@suse.com>, "Matthew Brost" <matthew.brost@intel.com>, "Joshua Hahn"
 <joshua.hahnjy@gmail.com>, "Rakie Kim" <rakie.kim@sk.com>, "Byungchul Park"
 <byungchul@sk.com>, "Gregory Price" <gourry@gourry.net>, "Ying Huang"
 <ying.huang@linux.alibaba.com>, "Alistair Popple" <apopple@nvidia.com>,
 "Joanne Koong" <joannelkoong@gmail.com>
From: "Zi Yan" <ziy@nvidia.com>
X-Mailer: aerc 0.22.0
References: <20261126-migrate-rmap-batch-v3-0-4112998fb472@amd.com>
 <20261126-migrate-rmap-batch-v3-1-4112998fb472@amd.com>
In-Reply-To: <20261126-migrate-rmap-batch-v3-1-4112998fb472@amd.com>
X-ClientProxiedBy: BLAPR03CA0049.namprd03.prod.outlook.com
 (2603:10b6:208:32d::24) To IA0PR12MB8374.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|PH0PR12MB8032:EE_
X-MS-Office365-Filtering-Correlation-Id: ef045036-04b5-49a7-f06b-08df501e350d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|4143699003|11063799006|261009223027099003|22082099003|18002099003|921020|10067099003|56012099006|261021121427099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	WhYV7JWikUc4GLR1UGolhue7TzgWEEgNr7skohouVy6Q6idagFEx2NdbSN6Na/2fE0ooowIw8D3CMSz4tGOrwZG5QVGD1goRA180BXTmeAT+zUM3QIixUZwuu2f+qPVZvOkwVAmTBtSskhLrxIDgVqwCAu31rPyPvf5sj21P/teUs49UwRPKuAYwCrHSvsmxBlmyCIkisOmwYxxZfTo7GhqJNvrvMGOm4fkFS9ICjBaozIUe/j3e3xm2TTWTWXP79xQ36p+RuJuPD78aU+658k2MhtQMQWhE+yt527zha+vpesUkRav5IzRwvhtw+sxg8IQ7wWkgAGTyeDKye5J+g0+atprOnc7t55TNjrfOyVzj3SqQNn6jCDfACZCe0c61ZvjBE/kk8ryC/WjV2h5b+8KdfPGnVGMFOvBwizei7l3LJfjoWDcf2U7xkAGJ9wosWc+0KEoJ2dKoJHw0ZGUsyVGiRfxFsDxKD+fThGJs3Oj7twTyDBQWzy5c4QZYnwHf9vfbWtRosA8ZFAkoM8Df9194rZERr3oTpeh088I9fG/oC4dui7UuWegjKBgUk9d32S62YBMWkye8bRHxnNBJ16GNyaePrswvimzYjOC5rUlirLvbnU257es5l5EZXEeLYMUfaZK7vi/kJJroVLMdJ56RePYoX6mFZPmLIfQFWxXAXyFUPVI15evSttkQ3lfzRWFuLHRS1Gne/TsRWSMuCQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dnUvRFdEc1JIaEc4UVpDZW5iakpGY2F3NG1JUkw1dVZQVXUrTWVWOFVIKzQ3?=
 =?utf-8?B?RWpPRExLOGh6ZjFDOEVvb29vdDYvMjBwd1R3YVBCaWZiYWEwZTU2amdGS3pH?=
 =?utf-8?B?MmtvazU2UW96WElSMVhTTEhFSFp0ZFUvakt1cTR6NXhhb2VYMmtnS0RGaGQv?=
 =?utf-8?B?M2M1YjhZVk1lMUI4Y25iMEZSUVY0ZWlqZTl4MHhxZ3RXSENuRnYyL0g4cFh3?=
 =?utf-8?B?Mi96YTJNS2RWVFpVTmpqa1ArSGpMWk9Pd1RNNlh5NHFsYk1uYXNRcDR3MzVE?=
 =?utf-8?B?bmhRb2RvT1pDS2ZWM2YwYkJmcnRoZXRydkZTUTRidlM0akdZQ3EvbUdwYnY5?=
 =?utf-8?B?T1FvdmErZC9KVGtvRk1hVG1DNVhKMDZOSXV5VnhIZit4VkJ1cHhtR1dtTkhq?=
 =?utf-8?B?cG1PQkNPNnplTGNBaUUyU3NyMmxlTkZmcnhwNnIvMHdHWE85b1V2TUVPUlk1?=
 =?utf-8?B?aFRrUnZZNlVYeVo2TUh6c0V4dEdMMzZEVzRmNmg2YjhyZUloMlROL0NoVzhr?=
 =?utf-8?B?K1dPZ0F0bktXNVpBZnNEdXlZdGl5TG0xWXhKbG5TMmw1QmxVTFk5ZllzQXpB?=
 =?utf-8?B?MXdLaGdyVzVRT0Z5M2V2VXJBNXNjL0U2cFRRSUMrcEh2SjdIZ0pPYjh4MnFp?=
 =?utf-8?B?dDlzYnFMUFhYbDY1b204aUhUQW9MRmwrR0g2dkE0d2tSMjNuT244aVV3dW4v?=
 =?utf-8?B?ZElJaUFCUlE3Y2s4d0E3NWs5c0dnd0R5TlExalJ3bXE3aCsrN3ptQ2FGVkhW?=
 =?utf-8?B?MUQ4OE0wdTdVZVcxM2FnODVzbzUyVUhIWHk5U0dFZlUzc3Fic3psTGI1bDRR?=
 =?utf-8?B?alk3RHk2OEJuOTFiOHF6MWhiUHdEWjNPeUNBVFVFZ09NVWdVbjZlR3VZMndD?=
 =?utf-8?B?RkdkUUh0UHJlTkpOc1B5RVdqYm5KMDZoYmd3b2Z3VjUrNTJzVGNxQ2dkeU8r?=
 =?utf-8?B?OEdhUkFMQ1Z5REw2cXFlMjdFSk83REJBQTJKOHQ4TVV5RFh3TzJwcHBxeGRO?=
 =?utf-8?B?Q0xKZVF0UW9mRjRLWTdVaVBqT1k3bkk3Vm85OVBLakplc3ZVTW4rQkxoM1ZP?=
 =?utf-8?B?T1JEbjRaS0FrbWJhTFJuZkZCYlo2YW9wMXhrdmxOZFVOb2wyN2ZhaXdXdjNp?=
 =?utf-8?B?YWpaK3E4ZWFtODh4YkVWTHd6MUZGbGkxaVNLbnl3VUdnOTFTbWtBR3VmNit3?=
 =?utf-8?B?OHUrZGlacmp0Z1BOTHE2R0tVeTJENEVNTUZMNDdlbDRwUHZOQjVxTjZYaWFO?=
 =?utf-8?B?YmZHZ0ozY0YwU05hbUVVUlZlZzh5K0FtNlhFb0RXYjdRUXVwZFZYemVlYURv?=
 =?utf-8?B?R1dXRTdkVjExOEdiSnVUOXduR3hKOU1FMkk5by9kVHFOciswSm5vT1h6Zm8y?=
 =?utf-8?B?b05vM3h1VEtSYnZHMkZpamZrVy9UNjJ0TndlWG5obE9mUmxEclh6Y1ZNK2kv?=
 =?utf-8?B?L25md2d2Z2g4ZzBKaTZGRUM2RkFwQTQ5akVrVURmVHJlanVqdlpDWWFJTExh?=
 =?utf-8?B?cTlnR0lEcWpsRHRRL1ZncWpqc2lXUUd2WDhUdE5ZbGU3TXpTUEQ0ZGFLQnFN?=
 =?utf-8?B?TXgycU5VVER1blZRbEFZak1zYm5WRnZVMkVrektuZTR3RzUrTE1GMW5saStq?=
 =?utf-8?B?WWFLMDdFWFZaVzFwN1UxZ0VVbHd4d1R4YzllY1VBQVkzaVdPOXZod25ZK25m?=
 =?utf-8?B?KzJBU1pzaUQyaGkyN09XcUNaU2QzS1FPL21HeTB1N2tlUENKaTUxcFVXZHJr?=
 =?utf-8?B?SXZTUStQSy9Lc09mUHlmKzRjVTZhaTd6blJySFY4cnBoWk9TNUIzRUNMeCtS?=
 =?utf-8?B?ZlRKbjZET20zbFpQbjc0bVh6QXZjNCtSc0dYWWRYdXVOdmJUTkVwZnFsWVlm?=
 =?utf-8?B?V3VBeC8raGM5V2krRm92SW4yNGd2NmVLbHhxUFFPY1NkUFB6dG9zWHloWlNZ?=
 =?utf-8?B?bXpLZ3VSYmdQMmZ0K1hMQ1RFVlRvTnRPeE1qNFlPTVhKeUlPTlNyMDNibllQ?=
 =?utf-8?B?bXdKOFUxMGVTYW9YS0xlaHNRaTFBZmNORG1jdzkwMHZ1NVNiaysyVGljVFZ1?=
 =?utf-8?B?ME10cXY4R3VONGJHUllWR0tENnhjMVVLeGlXMXlLaXY1MERSU2xLSkZLeStR?=
 =?utf-8?B?d2xqL2JVYm9GYTM2dHFoWUZIZmtvdnpBS3RTdlNzUFk4TEZmSVZRZ3lDa2RW?=
 =?utf-8?B?bFE0UFBmaGFUakk1VlpCckg0WW5yQmZSTzhkYlpOTUU2Y0s2SnBoQy92TnAr?=
 =?utf-8?B?UWpXVHlRRUFWRXZlUkhPWDBhY2ZnVWFJa1VvaUpJdHB0Q3djQ2hhcU16QUNJ?=
 =?utf-8?Q?eOJ0VMrQze0dl8bqHt?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ef045036-04b5-49a7-f06b-08df501e350d
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 02:44:38.0271
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: N1bWUOUvwE++4Bk1tziCZ6qeCQvydJbU5iS/JfRbrkhiuKUVY18dYwYrm4rjvOwn
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB8032

On Thu Nov 26, 2026 at 4:53 AM EST, Shivank Garg wrote:
> try_to_migrate_one() constructs the migration PTE that replaces a
> present PTE or non-present swap PTE.
>
> Factor it into make_migration_pte() which can be shared when the
> hugetlb migration path is separated.
>
> No functional change intended.
>
> Signed-off-by: Shivank Garg <shivankg@amd.com>
> ---
>  mm/rmap.c | 65 +++++++++++++++++++++++++++++++++++++--------------------=
------
>  1 file changed, 38 insertions(+), 27 deletions(-)
>

LGTM.

Reviewed-by: Zi Yan <ziy@nvidia.com>

--=20
Best Regards,
Yan, Zi

