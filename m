Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796668718;
	b=03tQggV6feABtU10i+OpebOykMw/SunK6NzJ0NsavqGV+6DGEn009UGtO2eouQbmwexn
	 h1WFDyWCE77qMEbbqwBHW5pwzPWiN8cxlKT9tHex+uWNhPlmIRbzz3/ROtxelnDUNIsfB
	 mItP7/axv8jlqyHsPgMyjHfL2b2sp4UcMjbjIg06FuJf3E85VHl1pfUfKZdSOURb5J2Jo
	 GV197V0XiREvwN7Xr8GQY7ma5odo2xeiYUkgB2YzQNFc4Rzv8JDjT7z1z0ylz/VP59Q9O
	 zs0DCFhxteCIGIKmT43qaZhNAcq2nELBoMch/5reWo/Eu055a48DpOA+AyaZGGgRvwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668718;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:X-Mailer:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-MS-Reactions:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=XyhjsgRFr9xGbY+qNSQcb0q1vhocyl9gVYDiYBRu+KU=;
	b=GQmrZdJop9Z44Ux5eDX84+R/IhjkwAIUNMqNfQI+Dqg9ktNddbUoPxR6KN2jOPPaIb0y
	 LYaq+GA19asG3eU4ap9e7bI78rSarbdYJ1BQIQhJmEarodUNoodP+XD8/V5FmL+zTYZAI
	 TlOaemXk0/jATQlpkSKBaqXin2qxSNf8e7Bp8hTyyXxAjuVGmIcCRcYm4JRBia24j4V9D
	 W5/XJTE/vSbm/BqXK+6J6PNa/IId9sUTn6X5ymjAGFOyOHdi0JQV35WI0YDBCcDh4PG0g
	 xTKzc9DWlRKCj8/VT4xRSS6D/0aDncBN7PaWLUfOR24v0hIdWDIIJJDHJh8YBClSunA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=QqSbFPXW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.27
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013027.outbound.protection.outlook.com [40.93.196.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3FFD606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:38:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3FFD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=QqSbFPXW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HfIuHfszCyA3jyIWshA7ueXuF0zc2R/O9ZbE2jj5geVraMo0s4C2COyMJwxnkgKuCd10PVBRlTWNk87aqAaBPTYvgKb+xDW9HSI5rz6W4qAEe8eEVINW6qTr6T27ht2HeovOWK0DUNzxmMSZAuZL0RcGQbaWzP5JwCl1cqhhYM5+FDzzeLaVbC1rCJN+v5XR7RhUc6bZI+Sji21cd02X/dFhS9NLjAuWwgpdA7gwHQTsXnMemX01tMjVhxAUDdx3vcU9arbutQ++HMNHdqfWMk9N4rNfb/ViBFPnOpfn1petkU+Q1H+tgajLvhRmTFGFApfBC91kA3CFax1I96H7gQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XyhjsgRFr9xGbY+qNSQcb0q1vhocyl9gVYDiYBRu+KU=;
 b=hWLANVfe0+NesGJ5Zqzg08wvoA3FOsuru/pLhdesNH/NTg+S/XQvua7u/Ik3RJuWnUhC6/j7quHxgGih2TQkYRIRsao6+cZGPXK6waspn5j151XLJ8CHRVqYYLPNp+ZcGYORGgxLiksW8Jtqt48fF7dUcKW4MZZwyLulvFFJrrCdOez6E5uQUj9Jp2AednURN07De64Hxc6lM7Hp50+057W4GHlrX+4ny2EklvOap4/6Ev/258JlnexSAxC4y00JQ60u9JZmS8mvK5gyYvxr67nEBD1q0XuxzSBIKulzJqqS2Lh6jU3NN5X4MPvxzwqPddAFfpqblT8jP3SplTQZTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XyhjsgRFr9xGbY+qNSQcb0q1vhocyl9gVYDiYBRu+KU=;
 b=QqSbFPXW3zBqnffxAPFIcI5eRvatuGWRQ2dsgeFGiQTVivExcqk+tp5d1Zp9SXbo+Tp2zQDurrv4iGJEhRzCL0fFJUAyM45ZJ2kyc9c72izp741Mj1gB0A393m6wq3zQaV5nyNcu3Dk56eQocXzKRyGXRf1vEm8Et9ayk0npjNtMBaJAV3slvsCZFxXAnvxSBSmc9UMZwwXphgOKyzDiiBnxKlVlp3aH1iMQfuA06vEMVIrNTBVqjdJvYokYQSIw9VjTSPRnAZv0PQ1CwGKE1l2B+lXUQ/s29gQ66d9eooP8HqaTTEZFpDB38dvp58CfxIa9B9yhdPTn+ow+yvSk2w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by SA1PR12MB6948.namprd12.prod.outlook.com (2603:10b6:806:24f::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:38:31 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 18:38:28 +0000
From: Zi Yan <ziy@nvidia.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: David Hildenbrand <david@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>,
 Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>,
 Kyle Zeng <kylebot@openai.com>, Andrew Morton <akpm@linux-foundation.org>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Andrea Arcangeli <aarcange@redhat.com>,
 Suren Baghdasaryan <surenb@google.com>, Peter Xu <peterx@redhat.com>
Subject: Re: [PATCH v2 9/9] userfaultfd: avoid transient none PMDs during
 UFFDIO_MOVE
Date: Mon, 07 Dec 2026 13:38:26 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <3D58FD8D-2F4F-454D-951B-F257640898C0@nvidia.com>
In-Reply-To: <axKxBT81SLDf5ngA@gremlin>
References: <20261203-anon_vma_uaf_fix-v2-0-3d4c746e8839@nvidia.com>
 <20261203-anon_vma_uaf_fix-v2-9-3d4c746e8839@nvidia.com>
 <axKxBT81SLDf5ngA@gremlin>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: BL1PR13CA0232.namprd13.prod.outlook.com
 (2603:10b6:208:2bf::27) To IA0PR12MB8374.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|SA1PR12MB6948:EE_
X-MS-Office365-Filtering-Correlation-Id: 6df6c34d-5ae9-4c83-9732-08df549148c3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|18002099003|22082099003|10067099003|261028144727099003|56012099006|261026121527099003|261102123227099003|261026140227099003|261021123027099003|261021135927099003|261021121427099003|261022105027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	hoCLP8IWUZ4+1iWf7Ro/SVuFnxzOtbJbfPRqmKPiMuoiDGOIv8H7D1EZSo3+2bGOyrhxWuURJVGh7QG9BVIzvEgTyfxxo41YmTAjof6iZRkOGKzwAvlQQ4/FqtIjYju4HsCUVG5zMqk1mIB7QSeWWxusTIHegwV9RJ6RkD8RUwGW2WiYHkUS3eQQt7QTcRtEUwp2KZYq4zDefe1SXO6FAO1lBxVD/hyXI2fKMFeMAMXDptdSQfH5rFUmBLlIC4bano3S7dBevp2xjkko2ixbOiHBQxVdB4XxApCe2k9tOCcDH5UW+8YUAQ/L4uoI3BIC/uqtpcMyQrbdkLr0OdL4HyfeD4Drb1t50iMp2z7U9vcOI/OnaXCDl3JAKbKK3/W72EAo6YrNOXFKg6UXMgGn3jOVAItwKzpCWPoaCfjwyI7ju179IoSDdKpCIBcuQUfYtvubYJ5OfiIixZNkOpDi8TcIsPkkuYB3gL55y67upy4GJk/CDq0tsRaNsU35rIaxyhzSzFxn+YO3xHQGO6URn3244XEvQCtR0xGJgMCQ44cQFfab65B9yMZ+koknOlIhS54Y6yN7v1I/vfpe5YPg41Jy1uQXZBdt5LryFi93aTc7XNSNb/sxKkhCRZkjpwbrx5F4s8ilICkKlGWouZeIP7ELQyaigEZcuEvoi3mms1U=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261028144727099003)(56012099006)(261026121527099003)(261102123227099003)(261026140227099003)(261021123027099003)(261021135927099003)(261021121427099003)(261022105027099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YnlMUXNEUW5sQVNSOUxINWRQUkF1aGVCa0UyUHhoT0QvTjhINmlISGpoSVht?=
 =?utf-8?B?ckc4a1ovSWZrWGF5MDNMeW5IeXFRdExzM2kyMjMvRWhFN0lOYTh2d005ZUpm?=
 =?utf-8?B?Y05NQUJUYmZQMStpSlltNU80L3diZHhRMHNZU1czSkJIS3BpdTFKUTBnaTgy?=
 =?utf-8?B?UkJUc3ZxcUpOaVdKWjBudTF3RmsrYVU0SWxvL1NwTjNDOVV2YXdydjNWUmRv?=
 =?utf-8?B?amVGSktKbDFLRzNDKzkyTmNWRHJRV25XcS9ZdWxOaW0yL0VvazMxZjcrMEhu?=
 =?utf-8?B?M21UV05ERCtRaE1mVmZyOVlqcHNCbmVBamROcHdIdVBwS1JwZFM0eU5DNUJh?=
 =?utf-8?B?ZVp2aTJkWTJ2V1RhR3BBak8xdzFTU2tuWDJNODJ1QVk5ejduK0NXdFJyMWsz?=
 =?utf-8?B?d2k3dDl2Z2ZSWXdrUytYNWFZOGlHemtaQThNdmRVaGxMMW8zeU9FYXhleDVq?=
 =?utf-8?B?b2QyQWdYYXdENjRCNEZZZW9JUytkMG5YaHhIb3lEVWxySlVKLytOc1VQYVBE?=
 =?utf-8?B?MGRrRkZ6REdYUXVvQWppOUN0aXNleXp1ZENKRHZ5UTBXRmQxcllZVWxpS2xw?=
 =?utf-8?B?QTg1Z1VLSFoxdEYwVXVtOWZNUzFUWkhoRTR6QlQ5OEhtMUNEbTlMUTdJWHRD?=
 =?utf-8?B?YUZFWFE5Q01RdUVnSllKR1JCTmZyaXNiWUh5dHJ4UGZvKzRwZUJOWGVZYndi?=
 =?utf-8?B?ZzJVbVp5MGV6Zi9UT0JIZVBWeTJWbmNCclY2dFdsQmd4b0M4UnNvMERUZmd6?=
 =?utf-8?B?elRSMHZSdXlMN3RiZHR0c1ByWkJhajZNNGt3eTBEQUwxM1VjczRSMm5PLytx?=
 =?utf-8?B?QW1JVXZWcDNjV3VCM2NwYXMxZU51QVdZcWtQb3hwbWlHWDZqMlNNMmVtY1Qx?=
 =?utf-8?B?d1RsYTd2QU93MTBuU05EdDNOeG9Idm9DNGk5dlNzR0VpQXN2OWtvZUcwTGNL?=
 =?utf-8?B?dVUwYkpQZ3hETXBBT1A2bXZkL0Z5QTVJU2kvVjhQR0F0NWd2M3BZdm90UTRV?=
 =?utf-8?B?dmNDQzlyRlVhUjkzV3pFT3FxbnBnNElOaGNkdWZmSCtVMFVCMkVyd25ycGtJ?=
 =?utf-8?B?RGVuajR6Q2h6WVZ1SjhpQjdhMW5VU1BjM0hPRzlia3Fac3d4VWNRUm9PVWFO?=
 =?utf-8?B?K1BmaVplb2pzRHoxenk0eGJ5dVNSSXJTRVZGb2FaTFE5MmZLVlJ6R3phRWJW?=
 =?utf-8?B?MzVVUWFHTldGQ3NUbmQ3TTh5MTNsQk9OZVhOcUJ2Mms5Z0RqbG84RUtJc3dz?=
 =?utf-8?B?SnNvK3M0RkhHOUttLzFZU0JFQThscldsLy9qcUpMaENvSk1ZODQ0RmZ1NXBQ?=
 =?utf-8?B?QzRONGx1aEc4dTdrQnlNb0xYaU1xTWZETWIySFZIMGVWb2RCQ24rbHp2bzFY?=
 =?utf-8?B?K3IzM1E1YUF1K041MTVmRlZENHgwQzV5UGdKNGV6aGJjNzZIRVR4ZkM0K0pr?=
 =?utf-8?B?cDZRZTJhMjNRQ2VwQ1pneTdLRUJUTGdWaTQwdFpMQi9oYStuWXpibDVjSFgw?=
 =?utf-8?B?RzRlVHM2YVdiU1pFcjJyVFVUODBvM05vRldWc2VGTWlIVk9uVGIzYTBYZjlr?=
 =?utf-8?B?VUhTQUZhWUErSTlQZDQxY3VZT3gyOTM1NmdUeFhGeVIrVTBIQUk5UkRORmFU?=
 =?utf-8?B?QWU4NTlmVGI2d1pjeVh6Z2JCNFMzam1JYmtUVTAwSmdhZFVIVGRnMG1jWkp1?=
 =?utf-8?B?RWdtQ2hzM25zZ0RpdERDNDR3M1lxU2F1cHpGaTZWSWsrZ1paSkdYTHRSWkVa?=
 =?utf-8?B?S1ozZ2pTaHh2VXBGZUFMNjJZMUd0MmRLZ0xJcEk2blIvSXFJRGF1QXdzN1Vo?=
 =?utf-8?B?NC9TeWR2azZmUks0WFQ5T3hoU0pLRHU1SzlkRGxOeVdTZk41Z0ljQzdQZkRk?=
 =?utf-8?B?UUJaK1VUMGd0RDJHWFNPZFhZOUt4VGowc203THduQkxXUklzVmczNVE4Ykkv?=
 =?utf-8?B?T0FaT05OWXhWRklQeTBMNnBsa2tOQ21aMDVYN2VlMlAvU3lBRWZySDE0Ny84?=
 =?utf-8?B?Zko5VXZGbE1qZVNCS2JFa3ZsenUrSVBTRlVld2dhL2hya3ArQUNnVzEwS2NT?=
 =?utf-8?B?TjVudFFDcFhFL1UyaVlCT1hqc2RlMS9qNnlIWjZRVEhyK0dVWndTWXZlWnpT?=
 =?utf-8?B?OFNtNisxWjY0U1RIMTNuSkdQYVRFUjZsVU1EL0JQVzdCYzVScWEwZEtKQ3h0?=
 =?utf-8?B?a2VUejdXakx1SDhHWjJ4czNlRFBXUHMwbURuNFNXNE5zLy9yWUthUFlLcnNr?=
 =?utf-8?B?VU9UNGpJOHVFblYxM0ZWbTRXMjNsRlBqWlpEK1loc2RSYm9wYWtiMFBzYnk4?=
 =?utf-8?Q?svyHRIpzUekKfHaQiZ?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6df6c34d-5ae9-4c83-9732-08df549148c3
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 18:38:27.9255
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VfnF98tJnjLJg9O3otqZrp8Us+iL06hZCC/HAwouPtqxtjJcVzGDqHlPs7QdiU4d
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6948

On 4 Dec 2026, at 7:52, Lorenzo Stoakes (ARM) wrote:

> On Thu, Dec 03, 2026 at 11:17:57PM -0500, Zi Yan wrote:
>> UFFDIO_MOVE under the page table lock clears a PMD, checks if the folio =
is
>> DMA pinned, and restores it if that is the case. A concurrent zap can sk=
ip
>> a none PMD without taking the page table lock. Since UFFDIO_MOVE holds t=
he
>> VMA or mmap read lock, those taking the read lock can race with it, e.g.=
,
>> MADV_DONTNEED. In the MADV_DONTNEED case, the affected memory can be
>> neither discarded nor zeroed.
>>
>> Fix it by invalidating the PMD with pmdp_invalidate() instead. Also add
>> smp_mb() between pmdp_invalidate() and reading folio pincount to pair wi=
th
>> GUP-fast.
>>
>> Fixes: adef440691bab ("userfaultfd: UFFDIO_MOVE uABI")
>
> No Cc: stable, on purpose?

Without it, a MADV_DONTNEED memory does not get discarded nor zeroed,
so it is not a big deal.

>
>> Signed-off-by: Zi Yan <ziy@nvidia.com>
>
> With nits addressed, LGTM, so:
>
> Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
>
>> To: David Hildenbrand <david@kernel.org>
>> To: Zi Yan <ziy@nvidia.com>
>> To: Andrew Morton <akpm@linux-foundation.org>
>> To: Andrea Arcangeli <aarcange@redhat.com>
>> To: Suren Baghdasaryan <surenb@google.com>
>> Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
>> Cc: "Liam R. Howlett" <liam@infradead.org>
>> Cc: Nico Pache <nico.pache@linux.dev>
>> Cc: Ryan Roberts <ryan.roberts@arm.com>
>> Cc: Dev Jain <dev.jain@arm.com>
>> Cc: Barry Song <baohua@kernel.org>
>> Cc: Lance Yang <lance.yang@linux.dev>
>> Cc: Usama Arif <usama.arif@linux.dev>
>> Cc: Kiryl Shutsemau <kas@kernel.org>
>> Cc: Peter Xu <peterx@redhat.com>
>> Cc: linux-mm@kvack.org
>> Cc: linux-kernel@vger.kernel.org
>> ---
>>  mm/huge_memory.c | 13 ++++++++++++-
>>  1 file changed, 12 insertions(+), 1 deletion(-)
>>
>> diff --git a/mm/huge_memory.c b/mm/huge_memory.c
>> index 72322bb86ff4f..6a9635c7e0b48 100644
>> --- a/mm/huge_memory.c
>> +++ b/mm/huge_memory.c
>> @@ -2993,7 +2993,17 @@ int move_pages_huge_pmd(struct mm_struct *mm, pmd=
_t *dst_pmd, pmd_t *src_pmd, pm
>>  			goto unlock_ptls;
>>  		}
>>
>> -		src_pmdval =3D pmdp_huge_clear_flush(src_vma, src_addr, src_pmd);
>> +		/*
>> +		 * Invalidate the PMD so that a concurrent zap does not skip it
>> +		 * in case a restore is needed afterwards.
>> +		 */
>
> OK had to read it a few times to get it - it being cleared would result i=
n zap
> skipping it (+ thus not blocking on PMD PTL) + potentially a restore woul=
d then
> leave an unzapped entry.

I might be trimming too much the context.

>
> Maybe slightly rephrase like:
>
> 	/*
> 	 * A concurrent zap skips none entries without taking the PTL, so
> 	 * invalidate rather than clear. The zap then blocks on the PTL until
> 	 * the move has either completed or been aborted and the entry restored.
> 	 */

Will use it. Thanks.

>
>> +		src_pmdval =3D pmdp_invalidate(src_vma, src_addr, src_pmd);
>> +		/*
>> +		 * Syncing against concurrent GUP-fast:
>> +		 * - invalidate PMD; barrier; read pincount
>> +		 * - inc pincount; barrier; read PMD
>
> Worth saying specifically 'pairs with' and the relevant function by conve=
ntion.

Sure, will add =E2=80=9Cpairs with try_grab_folio_fast()=E2=80=9D, although=
 this one
only pairs with FOLL_PIN path=E2=80=99s smp_mb__after_atomic(), whereas
patch 7 pairs with both FOLL_GET=E2=80=99s atomic_add_unless() and FOLL_PIN
one. That might be the excessive details we do not want to include.


>
>> +		 */
>> +		smp_mb();
>
> Real nitty but maybe newline here to highlight that you have a fence here=
 :)

Sure. I can add it. Furthermore, I am going to add a help like Lance
suggested in other email.
>
>>  		/* Folio got pinned from under us. Put it back and fail the move. */
>>  		if (folio_maybe_dma_pinned(src_folio)) {
>>  			set_pmd_at(mm, src_addr, src_pmd, src_pmdval);
>> @@ -3004,6 +3014,7 @@ int move_pages_huge_pmd(struct mm_struct *mm, pmd_=
t *dst_pmd, pmd_t *src_pmd, pm
>>  		folio_move_anon_rmap(src_folio, dst_vma);
>>  		src_folio->index =3D linear_anon_page_index(dst_vma, dst_addr);
>>
>> +		pmdp_huge_get_and_clear(mm, src_addr, src_pmd);
>>  		_dst_pmd =3D folio_mk_pmd(src_folio, dst_vma->vm_page_prot);
>>  		/* Follow mremap() behavior and treat the entry dirty after the move =
*/
>>  		_dst_pmd =3D pmd_mkwrite(pmd_mkdirty(_dst_pmd), dst_vma);
>>
>> --
>> 2.53.0
>>
>
> --
> Cheers, Lorenzo


Best Regards,
Yan, Zi
