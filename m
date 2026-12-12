Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797097797;
	b=kpz6ibS6AfGdJ/n2Xy1b8T6mUnh1nzyyCIjrNNpVIhQKLlZ9SEeIb31Rd+p5OiOMW071
	 RyEn9SpGPMYK4Ls6CcGdqdoVKUT1LPrMxpojQXwhZ4ZlthA1MSwLB0rJAF1SRHVTMnWwc
	 RUgypvyYTawfUhgWjj8JIaBrKEzUx0jWmsTfAevIirPeBXogfwCFa9qJBMKK11HTwmd4e
	 s8Q59uXSfSaGZje+QKAWLvq4r9MQ8zG2fnlet+uSmeklrNj9mAYrbhwCDoeZhqQIyTZ7Y
	 NUaDfBtrRNMGX0FyRYLjBCrMenjkOjm0gc8gXkbtRXmFxLMtpygh5c9NR7AFQIb2ySg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097797;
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
	bh=oJKq2pr5L7FW8Yb8W1if9TYMURzd6tIcMNqnmXT0W34=;
	b=Cszyd2dYjiUf7Nl1XioiMaVUpbAwhwlUzBI3wIFxejHw1XQJqPmNAVU9cFftnU2w1qon
	 aErjkb9tSg9laqwzPGbqp9fHTm2iYAqkztBLZIa2s3NWh9p+4KJBmCVmRj7jYGd4RhPKp
	 8rOaZaJa00HUqIxnR38oDYuXwDSRW/qv3BaMC6NZ+80DqdGPIhK7oLzdpW+dyLQ6T9fb4
	 ogSuP7JWAjMTX+J8yV35WzjW/DHwt1jHNQqxyorqb/DaV3uMP1bBi7gT8dOcqvAZIo7RZ
	 paWXADDZt9uhaVPhajKlTVWvXy2Y2iCyV6pDja/fhyt46d1WfdmEj8cSCYqabEiVp9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KOiAFC8i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.40
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012040.outbound.protection.outlook.com [40.93.195.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EBA4606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:49:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EBA4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=KOiAFC8i
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nuYivrtyhbUXM/gWQCWWjB2fyTA3nkBpjjmxw7DmCMjZOJgc92vh0zBryPXK0PbJkD3gR9En1zRiXcRzaVmEoIKGkfnGOe52Wsy8hEc1NOvdg1OGKn+g1GaBFINHAmJ7RDy0FcGpyLR8GY9y4V5dIj9hEGbMNO2Sm3BcSVOuo3cP+FtnoS0bjVIJDIjAT+t/+5sF3c1GIN9rRO2Ywze+J7xXoS64maJ7ys9kqe+6dNtaftsfgDhjtwosjlJay3Q1SuTsQpA2Wln0b9Jj+vtGQ0UzCG4xQpuV/R9rYMcN6EUO5t9L8M0aZWLxHCD/pdEHPM4qH0BUGDh3KeuXgvAhRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oJKq2pr5L7FW8Yb8W1if9TYMURzd6tIcMNqnmXT0W34=;
 b=hEsvglM9Vv1na4AfLgS6uI3s+DwOBHgnjx9Ou1AyWfC8aCx3p/+vFX5ZUhLVoM2ue28efdSFTTFcl92yT7OwtMyzUSrx2/027LafwWiYk++tLQacMxVvfPfKW9Q2L/jIs14yxu7c8+wUzQ/qv+MiSudbUF55uUj3CynnpdAGpPJc0OilHMgfh8FNsc+I7ZxKbsb+1lfLdG/PkBdm5FAggJjTJhQz2vSlAO6PLBJSoLpqRaQxKzidL7ZY5ct5wpKl2Iej3LIGz/Y2aVlErtwF2bBhBN2nfZCz2rhUWuhnZNTOaDi7LeocvYSNYAhmH7sCjHyRpr9jn4Thb70PM/6pJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oJKq2pr5L7FW8Yb8W1if9TYMURzd6tIcMNqnmXT0W34=;
 b=KOiAFC8iPW2GK7OisNbo7MoVid8jnyTsMibwvUhYmYXWPOnNjAKm/kTu8t2N8gJTGQSAYPH17RyL2YYcdjt2X10dEYW+i/yPDoHTXjIG2io84eg3pu/mjux7CFipVAgW6ADgHTa2sQDf33LWzs8EIGFQlpU1CEm/nz5FenFyYkI7+7BEpGUyKK7cMHW9lD1m1UyIqKv1m1YPbwbwhoSTKSDhF/J2YyzKyQr9Vw55LMRMXjhFSJaB97jxxH9E5AteL2Mg0If4eIxnopW/MNf5OfknNKHBX1krOTv88URCj98OFooIM5AOORRk7htianWnsWiWkYOg1UizClGOX2rWzw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SA5PPF530AE3851.namprd12.prod.outlook.com (2603:10b6:80f:fc04::8c9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sat, 12 Dec
 2026 17:49:51 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0709.009; Sat, 12 Dec 2026
 17:49:51 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 12 Dec 2026 12:49:48 -0500
Message-Id: <DNIXZYYOEYI6.22YF4E0D77T2P@nvidia.com>
Subject: Re: [PATCH] mailmap: map old mail addresses of active MM
 contributors
Cc: <linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>, "Dave Hansen"
 <daveh@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>, "Alistair Popple"
 <apopple@nvidia.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Andrey
 Ryabinin" <ryabinin.a.a@gmail.com>, "Anshuman Khandual"
 <anshuman.khandual@arm.com>, "Balbir Singh" <balbirs@nvidia.com>, "Brendan
 Jackman" <brendan.jackman@linux.dev>, "Breno Leitao" <leitao@debian.org>,
 "Chengming Zhou" <chengming.zhou@linux.dev>, "Chris Mason"
 <mason@kernel.org>, "Christoph Hellwig" <hch@lst.de>, "Christoph Lameter"
 <cl@gentwo.org>, "Dave Hansen" <dave.hansen@linux.intel.com>, "Davidlohr
 Bueso" <dave@stgolabs.net>, "Dennis Zhou" <dennis@kernel.org>, "Gregory
 Price" <gourry@gourry.net>, "Harry Yoo" <harry@kernel.org>, "Hugh Dickins"
 <hughd@google.com>, "Hui Zhu" <zhuhui@kylinos.cn>, "Ingo Molnar"
 <mingo@kernel.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Josef Bacik"
 <josef@toxicpanda.com>, "Kairui Song" <kasong@tencent.com>, "Luiz
 Capitulino" <luiz.capitulino@linux.dev>, "Michal Hocko" <mhocko@suse.com>,
 "Mike Rapoport" <rppt@kernel.org>, "Muhammad Usama Anjum"
 <usama.anjum@arm.com>, "Oscar Salvador" <osalvador@suse.de>, "Pedro
 Falcato" <pfalcato@suse.de>, "Peter Zijlstra" <peterz@infradead.org>, "Rik
 van Riel" <riel@surriel.com>, "Ritesh Harjani" <ritesh.list@gmail.com>,
 "Usama Arif" <usama.arif@linux.dev>, "Wei Yang"
 <richard.weiyang@gmail.com>, "Pasha Tatashin" <tatashin@kernel.org>
From: "Zi Yan" <ziy@nvidia.com>
X-Mailer: aerc 0.22.0
References: <20261212-b4-mailmap_mm-v1-1-b055c6e0c1c3@kernel.org>
In-Reply-To: <20261212-b4-mailmap_mm-v1-1-b055c6e0c1c3@kernel.org>
X-ClientProxiedBy: YQZPR01CA0151.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:8c::12) To IA0PR12MB8374.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SA5PPF530AE3851:EE_
X-MS-Office365-Filtering-Correlation-Id: 4e883387-f0ce-4fb3-ab83-08df58785250
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|7416014|376014|1800799024|366016|18002099003|22082099003|921020|10067099003|261022105027099003|261021123027099003|261026140227099003|261021121427099003|261009223027099003|261022075727099003|261102123227099003|261028144727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	PF6O3SJDaHAL4oGwW5lYgeSmwJ0nYsrFsQJfMsxOEIGVZt9uc4e17uDmZ3shzuLXQ2V87ObmF/pvSw6cAiN7UPe+r59mQdq9AHBTr9k1FlvzOcPwnAwbn3Wsvc3bdpZkLQcaCg1tqdYro62kPCHRmnkWdM3He9o8rsC+yd4TIjEnEojDdgF7PE1ZvfUM+1/CdolUuYWIgOZYqTW9OJ6m9bkSPBwjLoh+FzHWiYOt242IZ62aRIcYUo2Vi4A64z8i0Lo2lmJ537qNOF4XrjCJem+X+ZpFEKw25xzK/8sT9DFCIpBd78NY2Jp5p8NTsXj3G5GUK+uxYP1bReRnXiXB1jHtYoWhNB02bxLnLSTQGQ1m/8MpE1aOeceAyGaAqAGKZCyvNbrU8ZDfeGsjiKxTq5Rdyx1Ofa1IMF7quvEZ7GfRXypj3j34uDnDsM1st+ITY2uyDf2bRHUSF8OsYxCzrUCB6jvZzgVWoV2LcMvsM0BxIg2aeOOFzI8NHMtSOG8jPF5n8Kg5KGZFVulwbKbLjvaEb0gRkzxVVUgYxULINCyBcDi/ekEQ1u+nsmfwxC6AdGrB3uKauSPzkCTacU52myAldIIcBvQQ/IYZ85fpk5SJmSM3+Kslj6kcxcs8ifY2K6ksHPOVJPrYGM6BTKCiuG5pRi/VvQN/o9Nv9m0sNrOOS48q27yPp1jJ3WKg32RRjSXm5o0YWCYZvtIPyM2rRA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(376014)(1800799024)(366016)(18002099003)(22082099003)(921020)(10067099003)(261022105027099003)(261021123027099003)(261026140227099003)(261021121427099003)(261009223027099003)(261022075727099003)(261102123227099003)(261028144727099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZmJBeHhqdmJUS2pxMG9RM1FZV1FOMWJsNEI2azB5ZlpzdUl1enU0TDRjS1RL?=
 =?utf-8?B?S09kazVVR2dFUXlITStGR0ExR2U2dzd4ZlFHWHN3Z0h5RHIvY3BoUTFpcHlD?=
 =?utf-8?B?MFZBbnFTV0tMa0hObjVRNTFINERiNGpsdHhGdDZTVzB1TjFDN2pvc3VwTHlX?=
 =?utf-8?B?QUh5bzFUcFZubzhLUWt6eGZjbXYxcVljWU0yaGViSWxpYUlIYlAzN1o4QmVk?=
 =?utf-8?B?Z21zTUFvUVpGTW0ySkR1MHpXaU9oV084MjNodlhpSFArYkhNNTgzc3lXVk9K?=
 =?utf-8?B?aGdqK00rN29PS2N5dHVFeFYzQis1Ty9CQVFISWloeCtVWDJ3NFNYcldjOXg0?=
 =?utf-8?B?ZmJSbks1SFdOYmV4QVhoVlladStHcHdRM0tTTmhQZnNFb3lxK2pFZDF6TU9t?=
 =?utf-8?B?eDdUODRtSElhU2UxelBJbDg5eFBEZCszTmxCQ0U4UGsydzAraFJ0Z2ROU1Iy?=
 =?utf-8?B?TURYc1NZNVRlRUExSTczUll5eElFUk5WVEluN2hLak8venM3MTExRUdIMWI4?=
 =?utf-8?B?R3FnSlRndUordlBMbVZoLzMxQWY3TUtCM3NVMkVuNXBpMmRxcDZYd0lmMDNR?=
 =?utf-8?B?NFpoQ1RjWmdrakhiMXc5enFoRHIwT0w2QlYxV3RvalJ1VjRjNW9rdHpwV1dS?=
 =?utf-8?B?VWZPbGVHZEpYTEd2K1hJaitUQUVhN3lEZlY3cDRWTVNCOTlwN2dTbWdsdkph?=
 =?utf-8?B?ZzB5dDcra3JEN0ljbzd1ZzhlT0kvaFpVQ0JZUTVIOVlLTXY4dC9rKzZVVU1z?=
 =?utf-8?B?MDBvektTTUJUTXBEUjNDZ2UwcEhhRlYwRGszcWZIeHJJYng4QnZ0RmJKK0NG?=
 =?utf-8?B?Ry9tdFNoTWtoNTRRSi9valVwNkdidDBMd3k2RWE4dkxZV0VXTkhNTzdRblZo?=
 =?utf-8?B?djV6c0JsaExlUHY1TWFtRzJ3YXNJYTNwL2IyTTR6ZTZzQTZHRFNhS21MS0lC?=
 =?utf-8?B?dVJGYTJQZWRKaklERUpXMmdmMlMrQjExUldLTmd6NVl0bi9EZEdJT1l1TnY3?=
 =?utf-8?B?eG1pWEp0WTkrNXNVOEltZTkvWjB6Q3JLRkNMR044ZG1VNld5Qmx6TDVEcDFH?=
 =?utf-8?B?aEpmd2JWeU9EQzdaRGxOOE1DaHFEUXBkUndIR045UlB4QWdwSmtMMGtwUEdJ?=
 =?utf-8?B?bFBQemZzNDkyTnVlZlZzajI4bWM2Vk9wS1BkUEVvRisxM3dMNkgrK2Y3QnhW?=
 =?utf-8?B?VE9EQVN2SG1Rak1SQW5tT0w1dmM4c1I5S2o2U1JaV3Q2QWNOK21UK3ptbkF2?=
 =?utf-8?B?TzVDV1E3S2ZselY1djNmL0NCZEVKZ2ZFeHFDOGF1ZXY1Snh1cy9tWDdDZklG?=
 =?utf-8?B?V0Z3UUE1YkQ5R3FZTmZKRk1QVjFPbndBZkZHRy91K21xR083T3pqa1BMeXJN?=
 =?utf-8?B?dEhRZUp1bUNqTkV5WmlpeU1IRUdmQytlVi9aK1JVYy91RGtGVW5UNU1uSW1y?=
 =?utf-8?B?Y0hZTE5oNTBYNi93Vkd5aGg4bXZUQ0dkd2JreFRIWG9QQS93Mk83OE00QXE4?=
 =?utf-8?B?ZXM5UE92eE9IMlIwVVVpSlRTdUlXOXZkMjVFckowQlVQRlJaL1V6QURUSDNt?=
 =?utf-8?B?YXRuT0VnNE1JS2JVeWdxemxtQjhLOEc3bU5XOG1MVlM4dVlhdjJhUHcyenhL?=
 =?utf-8?B?Tjc1WUVnM3BqdHBuY2l5VzZiVGxlNVhmL21MdUROYUY0Nkd1amdYeWlhZ3FX?=
 =?utf-8?B?bWh4RHRYd2ZRbm9WbS9DSGh3djNKUTJ2cnJhMTVxOWhPbjFjS2FyZ2wrREtz?=
 =?utf-8?B?VmFDZTBhV0JaazBXblM4S0p4ODhOU0dJbG83Y0dzazJ0VEhicWRqd0IrQmNj?=
 =?utf-8?B?WjJEQ00zRXh5YTJ6cWg1TG5DTTBzQUtLaHRRTzFnc2FkNHFrRjZYWFU3eXdq?=
 =?utf-8?B?cGJpeUkza2Y5QTlyNzIwRFVnY0VRb1JISFo5dHQ3MjlTZUJTL0ZBZ0ErOStW?=
 =?utf-8?B?K2F3eXg0MkhFOUtyY01RNXYvVjRQSDlCUjZhTlVqZ3ZhMVZnQU45Rm85OGR6?=
 =?utf-8?B?QnFrYm1HNUhQT1BCUHp4dmx4anlCc3U0TFpXVmZLUUxzTEJOSGhqZWFvUm5v?=
 =?utf-8?B?NlVnUmRQZHI0VUJKbndTRHJLRExoR3RQTzYvWGw5NFJ6bzFEM05mRGM0V3Zt?=
 =?utf-8?B?dDZ1TVQ4RGd3ZlRDOEg4ZEVwMTdsZ3h6MU94QXlaVklhcERKU0trWlErT0xM?=
 =?utf-8?B?VmFnS2Y1Ni8wdnd5YzJGbDNjR3FkSmVyNEQ1KzExbEQ2VDNtNlBEZDlvcWRR?=
 =?utf-8?B?Z0pWTHNWdTIwSlhGYmtKVjN0NkZRWFVFVXNDaFNBSWd4Nk5SQ3ZBUVp2ODF3?=
 =?utf-8?Q?+hkxQm8muWv6mAuz3o?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4e883387-f0ce-4fb3-ab83-08df58785250
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 17:49:51.1692
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3w9Yu5pp7/Y/7qaBFpAcrBqMrRejah719emaMtp8LfcJb9OiUrI0CJZ/bHm2kRiX
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA5PPF530AE3851

On Sat Dec 12, 2026 at 12:47 PM EST, David Hildenbrand (Arm) wrote:
> We are missing a bunch of old mail addresses from active MM
> contributors. So people get "surprises" when just using "b4 prep
> --auto-to-cc"/get_maintainer.pl to get the initial set of people to CC.
>
> This seems to be especially relevant when fixing decade old bugs ;)
>
> So let's try to improve things and add some more translations.
>
> While at it, fix up one of Harry's entries, which still maps to the old
> Oracle address.
>
> Acked-by: Dave Hansen <daveh@kernel.org>
> Acked-by: Balbir Singh <balbirs@nvidia.com>
> Acked-by: Alistair Popple <apopple@nvidia.com>
> Acked-by: Luiz Capitulino (Red Hat) <luiz.capitulino@linux.dev>
> Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>
> Acked-by: Usama Arif <usama.arif@linux.dev>
> Acked-by: Harry Yoo (Meta) <harry@kernel.org>
> Reviewed-by: Hui Zhu <zhuhui@kylinos.cn>
> Reviewed-by: Pedro Falcato <pfalcato@suse.de>
> Reviewed-by: Ritesh Harjani <ritesh.list@gmail.com>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
> Hi,
>
> I sent this beforehand in private to most (not all) affected people. If
> anybody affected disagrees or wants to handle this independently,
> please shout :)
> ---
>  .mailmap | 78 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++=
+++++-
>  1 file changed, 77 insertions(+), 1 deletion(-)
>

> @@ -1063,6 +1138,7 @@ Yu-Chun Lin <eleanor.lin@realtek.com> <eleanor15x@g=
mail.com>
>  Yusuke Goda <goda.yusuke@renesas.com>
>  Zack Rusin <zack.rusin@broadcom.com> <zackr@vmware.com>
>  Zhu Yanjun <zyjzyj2000@gmail.com> <yanjunz@nvidia.com>
> +Zi Yan <ziy@nvidia.com> <zi.yan@cs.rutgers.edu>
>  Zijun Hu <zijun.hu@oss.qualcomm.com> <quic_zijuhu@quicinc.com>
>  Zijun Hu <zijun.hu@oss.qualcomm.com> <zijuhu@codeaurora.org>
>  Zijun Hu <zijun_hu@htc.com>

Acked-by: Zi Yan <ziy@nvidia.com>



--=20
Best Regards,
Yan, Zi

