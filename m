Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796935611;
	b=fIQiyqIEBh3q8zlk14TEvBTotiG4LWsC9mFLvUKwQ9M1kXWhyEz7UIh8/aU0lNKTcaSy
	 ZQryHRU2X7IspxurUrDE8LRB0vLs3TpFbrEFSOwg85dpQa1e49p4Vlil2LyrnRbzpfN6X
	 cbfY6qSK4HtaEaIdzE4LtoaA73LGX+hFH71DhO0T5SCWM8yHykuryNYeBvh42DLwm6a/3
	 oIMj/PLW7vjnk3y2LSN9JU2x7LbEczNI6cYiGbt+n5F/UiQDn17xo5VU6jn1rzlKcc7BV
	 OH5yLH/Gqk/wIkSWvXWCfAXkW0to46oX+ryrDUz4Au3SwLnPd4xI/vTPjuSkvNHEx5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935611;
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
	bh=tknb7karMjx9Uc+vQflcIizloxVmZD8gFlHLy++td58=;
	b=h/S8uk40OQAJGhubheNjLiesme144LtSEq2uvZW8mZD/JjjaJaYOfETDKBe9QGYx0nLg
	 Wy+cfo9D15LwCqHy64xeDnwl0f7wXyFROk4azs5KY5J6ej113a2mBkMsMblTkDtMBqKq7
	 90gv1jVtkylnxLxb5tdHREjOqVtD6+f78yafVnCQVQKEzLTbv9n1LptQQv0Zi0pjf5WKW
	 O4PpU5LLjM9gtlgphDZfCXQluNJcv3zrCbV+vbtd9+abaoOEsT6Y0zBHgfM+RL/t6YSBn
	 6540dreEFI3RQ5J4drukvrF/9PM+1W9+DD66ey1SBA/IAMpAk1QBu6MMzjlxuDGeFNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=bZnYCbkE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.62
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012062.outbound.protection.outlook.com [52.101.43.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C1CF606A31A;
	Thu, 10 Dec 2026 20:46:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C1CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=bZnYCbkE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v1KPFfDcmiKVWyDGQPpQ8hTH4hoGkFbmxySbmOkM63Dk3jc7Z6n0IglZAAHtepNg09aHFrf7XQMyxn6GdEPpUnzxsnwV+CIVRNF1NPP128g6AQFn6enfmhxxQaEb0OPI32Ws/cLjtCjJQ9v3g2iWFIzzBp3ei0CMUSRA+96X7appXDgWGUUaZI2/I49V9wmLbJ8K+iut2Hyl5yA7esDYHa9ArqyK54lEphUmW9ZuP3FNIseMdUy1lzyCp0zn909cZ6J5z/u0sO5zd97VWMB1fPeC9Ij13ubXN965iT8Y95xNRhIZ3plOx20NgZ1lWne6Pzvc7uy/4ijRt43x8CnZrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tknb7karMjx9Uc+vQflcIizloxVmZD8gFlHLy++td58=;
 b=RyrMyfGhXmJgO9AH+YdwrVCiF9jUfsq7REols8yySIjqXIGEWcKgJ70z9B5HDtFV4/W3HEAAKwTdf6fFatvszNb8QNjk2YcST7R6kViP+Q5BREfANCL1eFtI44tWq17xVIeKp5V47m/W6RewF1iXzZ1vaTyS+tp5AW0EtZCQytafq+v6o+KjuBdRRaUstQJi/oUIOiJzBzJsPAe0oLdNdcDQebfUxyxlx1sCsNLNZ8bvNp78zjFIVn+nDdJoEGJR+gDZCwRojIacRYDiEOZ0WWJ829L9DGVa9eBGHWVDXnhzod4hsrxgl47Iqx38w1/udyX7YNVkQYcbp8pU42THrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tknb7karMjx9Uc+vQflcIizloxVmZD8gFlHLy++td58=;
 b=bZnYCbkENSiJ4N9xFHCehe7sW9qtLMwsu+mLLuoKqEd7JDvwq2i9YfSe80RcmOpoNDwTTz5p1xcNWplMDTz3ouzUwb82F4DPDntpbyKAkHeFiWnSAnXwkIrMLc4TLnwMpFKfeTKdg5SmFI5ZDHj9t+e/1Q+H4WZlHwT8KlQYIyg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5320.namprd12.prod.outlook.com (2603:10b6:208:314::17)
 by BL3PR12MB6571.namprd12.prod.outlook.com (2603:10b6:208:38e::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 20:46:32 +0000
Received: from BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1]) by BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1%3]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 20:46:31 +0000
Message-ID: <ba280cc4-c465-4196-b144-cf9c6b08ced6@amd.com>
Date: Thu, 10 Dec 2026 14:46:28 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 14/19] fs/resctrl: Deactivate kernel mode when the
 group is removed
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
 <6fd68005ba028de370e1bb68058823dab1a42867.1794437052.git.babu.moger@amd.com>
 <1066de2a-d7af-432a-8b8d-c036a973668d@intel.com>
 <8e2aff89-0223-4f7d-b05e-f5815c1c2c5e@amd.com>
 <31f73110-39ba-4069-bc2f-3ab1a352b28d@intel.com>
Content-Language: en-US
From: "Moger, Babu" <bmoger@amd.com>
In-Reply-To: <31f73110-39ba-4069-bc2f-3ab1a352b28d@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SA9PR13CA0065.namprd13.prod.outlook.com
 (2603:10b6:806:23::10) To BL1PR12MB5320.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5320:EE_|BL3PR12MB6571:EE_
X-MS-Office365-Filtering-Correlation-Id: c47d02e0-2378-44c9-fd77-08df56feabe3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|366016|11063799006|4143699003|6133799003|261009223027099003|3023799007|18002099003|22082099003|261102123227099003|56012099006|261021121427099003|261022105027099003|261026121527099003|261026140227099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	qqPES07mLa8bVt0AppNXRljk4N+6fZaqGywHykWyvw00ScWEgOk3ttUgdIqawRjEBrpEvUXxdjMvdbPfwmQd32Nlr5eHMzKlXUGSVI7/RzKn4B+7gR5pY6i5cLgfph32vPFY9EKUs49RQ7HxovKvKE07oU/ermWaTyTBooBIvCeFWKue8Oj7KnKZyLZVDJhDhylIiNADdgHZjRruU77Oc8YQFhSxBKQyIke09e6LjqrT8P+z9ClBnqbYavqIOaoeiGMkZ7spmCt9y7IPBwmW3YvuUJjZCY5Q0/OI8EC8CjlFFt3tB/k31MtE85ezT1N2F62usDnREIsl9qxyacaCNEoT7xFZgVG9m5Ki/LD36l1YScyn0sMBnnNnWp48QLCSHFZy+OgFBqloJKLRCJvHrqzcBozSOlQNTCV72Z7FygNa1udCBy/CUeNALIuV6QH6id7ZTQLDl5T9CFn15gGMiz/a58uPncfxGyB7D3HLYRSkkwX4z8f1mXZa/w83ZfsjxCk0i6XnvLcu0lClCgBDLW+AwND/Ype9WV57HIEWdcf9bgtmDNGws8LJJJZKmkVADssxdJlln6u+uhiI8AB3z+nVqIQlS+YqUyuo70CeXFyHcZpU/YJpWcNS9tx3SdJi
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5320.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(11063799006)(4143699003)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(261102123227099003)(56012099006)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?K1JQYTlvTjZ0QkFMTEYxNDJ4TVJrUE5aRS9mSXdKR3REZGR3U3BkM2d1aDdk?=
 =?utf-8?B?WCt4aWEyNVRCQVQwbjViS3VqNlBXRWs4M05ITUtDMWRkSDJLMEcxR002L1hi?=
 =?utf-8?B?UVc4UVVzdlZ0bGRLR3krZUZKbVE5UmNLTFlmek9DaFlRR1ltTDkyV1JtNTdO?=
 =?utf-8?B?OUxTK1gwWko5d2dxZjJ1WFZMMSt5TUZnTi9QKzRwWlVkR2RxblZBTDhGMXVG?=
 =?utf-8?B?Vm9KSDlqN1ErM1diL2ROYnl3WEc0aHV0ZFI0Ny9YTk5pOGUvaWdNaCtNd1RH?=
 =?utf-8?B?c1RjMUx3aTlYWkVtUk9KZkV5UmtERENLUXhxUDNVU3Y0TDRqU09PdkRwbUE0?=
 =?utf-8?B?VDNsUEcyQVlpNksrREhHVUVSNXdueUZIV2J3VVh5RzBzT3ZuZmVVRTA5Njdp?=
 =?utf-8?B?Z3YzUGQ0aFdLNk5FdGk5MEFtd1dDbUlybDR5ZkxBVWs5SzhKOFc2TkI0L1c3?=
 =?utf-8?B?ZHFzek5NMG9meXV6SVU4bzlsRFdOS0RuSWlja1lxRUg4T3dsU2ZPL1AwdkZG?=
 =?utf-8?B?WC93Rm1ueWxEcUlEaEUvam9sZ2VabFlVOUlzdzZCVjE0ZFJsYlhnUHB5UlRZ?=
 =?utf-8?B?Z0hyWXNNSjBEbitseTZNc1hHUXl6TUxURis3czJXYVNyVEE3YmRwYS9sdi9S?=
 =?utf-8?B?QjVwN1Z2L2lCcTJnclpFeUVBOVJCd21JZmlQRUNWeTlUd0xSOGFjdVc1cmxn?=
 =?utf-8?B?c1RHeGpadm5hSTM4VTZxRnV1aWlCSE1GRmJNNElIb2prMTE0aDFvTFNIK3Qw?=
 =?utf-8?B?WGZhSy9DN2NrM2pGd0hRYk9KamxNRDF6bzhKVCtRQmhhMlJ1RDgwU01BUk4z?=
 =?utf-8?B?ei95MVlCSW1QT0d5S2RBcC9SNUtzZUNFSW1wTTFwYWVGZTVNL3JQZmtLZTkv?=
 =?utf-8?B?aW13TmFaNysvZVRIQmt5dk9aaU5kYlBlcVRTU0ltdStWQXNkRURIVDJuSUEw?=
 =?utf-8?B?dlNRemdWQkE2Y1VjY1M4YWVFbFl1T3hFVTBGR01QY012YnZ6dHFVSlR2MUZ3?=
 =?utf-8?B?anlQL2tJa2thWTV4UTdXTUdhTktyTnBVV0RGQVNQN3dkTmUvWE5DdlpsTXNK?=
 =?utf-8?B?d2FuWm0rOEx3NGI0TzIzaHBPSmFOSEhXQ0dXb09hUnp0Vm5vbG1JM3BidzZE?=
 =?utf-8?B?Uk5oQlJXb2V5TWxxOFU5VGdFYURudnpNWE9sdjlQQ3RZbnpadVE4b2FFK0pR?=
 =?utf-8?B?ZmhoVk9OS3J0c1U2d2o2SXZ3VXhnVllMdGEyVWNXVEJSSk1Va0x4RnNVVVZI?=
 =?utf-8?B?b2lBajduNXg3SXJmR092Q3JLYTJpY0k0MTJ6TEQrRm1SaW5QVUwrZjNNRDdw?=
 =?utf-8?B?Qis0ZTI2ZzZkMDZjM3pZRWFsdVlBRkYydXlPWFNTSzQzZ2V0TEFLZTJPREIz?=
 =?utf-8?B?UnJmcEtMaVovU2Zxdk03VG0wVHorNmxuNUJVamZjU3YvL1pUVW5va3Y2Q09r?=
 =?utf-8?B?OFc2Q0RTZlRiRzRNVytWTmRzREkvNThJNk1zWjlUSVF4ZGFkR1BCQTRpVCtq?=
 =?utf-8?B?R21nS29YdjZGaXlFQmJ2TElGdlBDbW1rQUtKVWo3ZjBsdUcxdkdaWGtyZ3ZW?=
 =?utf-8?B?UWpOZStXajNvWENqWlA0bDVia3V3L2wxSVNqN3NMT25vUnJvQ2NLajJjTTVI?=
 =?utf-8?B?c3NsOWRPZ2ZsSHJRRGt5cUdYaXozNUtCYWE0YVNrNUJ1WUFvQWY0WmFiZURV?=
 =?utf-8?B?ZmhidngxUzVCdTVJWmlaUTdiZUNIQllSZE5ybEs0ZVAwalV6RDhQM1NNZk9k?=
 =?utf-8?B?eUt4UGFCcXFHUG54T1I3UHQxOXFXd0p0aXNNU2J4VjZtT1hsWjlib2wrR092?=
 =?utf-8?B?cVp1VnVpUUJFcUtEaFVLdlR1WmYvRGdqWUtDcjQvUm00UmxnbDBTM1VBWEsr?=
 =?utf-8?B?d1h2MnVPV3A4UGpQT2wzaFJLVnZyOEpBa2p6UzJURUEwKzJBVmxVcUNBYS9i?=
 =?utf-8?B?SXRRdGpDeFNuUkJCOVdld3h1MmYzVE55LzFjSXVPTTJhalJEOUQ2WkdCMUcz?=
 =?utf-8?B?YnQ4bDRER01OTmNjTlA4Uld0dTNMSU0ybFEzK1pEYjBGZlcvdDlWNno5aXM1?=
 =?utf-8?B?Ylc2UnlrZEdVZ1ZMSldaVkt4NGwzZ281Q3NlazNBeEpQWVRJbEV1TWs1VUpy?=
 =?utf-8?B?YzcvQ2pmYU1NU2RRSG00cU5jWkVHMFRVdWl5Umt3R2V0V0puQXhBTHpmSS9L?=
 =?utf-8?B?UjZmcU1GRmFJckZrL09YaEZ6diswWkUyckJVZ3o5RW9MNWF0eFk1dlhMdVRM?=
 =?utf-8?B?RzlhZTJqbythVU83Q2tjMTI3U1RyM0s0cWVLTzBEZ2RxSWNOcE1XWGFqYXZY?=
 =?utf-8?Q?SSNBnJt8/2OYUBwlNW?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c47d02e0-2378-44c9-fd77-08df56feabe3
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5320.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 20:46:31.6971
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hMbjLZenJzsc/S3Hv5EArCZ5GyEgH9uLvwrQHoZFXJ7Nda1UBUVYuobniM4e/1ho
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6571

Hi Reinette,

On 12/8/2026 11:31 AM, Reinette Chatre wrote:
> Hi Babu,
> 
> On 12/8/26 8:30 AM, Babu Moger wrote:
>> On 12/1/26 23:03, Reinette Chatre wrote:
>>> On 11/11/26 2:44 PM, Babu Moger wrote:
> 
>>>> When the backing group is removed, the configured kernel mode settings are
>>>> no longer valid. Deactivate the kernel mode and restore it to
>>>> RESCTRL_INHERIT_USER, the default mode in which kernel work inherits the
>>>> user task's CLOSID and/or RMID.
>>>
>>> I am not able to find the explanation you planned to add about *why* this
>>> behavior is different from other typical resctrl flows that move a removed
>>> resource group's assignment to the default resource group:
>>>
>>>      https://lore.kernel.org/lkml/71285fd5-6094-4114-a0f0-7d55c049edd9@amd.com/
>>>
>>
>> How about this?
>>
>> "fs/resctrl: Deactivate kernel mode when the backing group is removed
>>
>> The RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode runs kernel work using
>> the CLOSID and/or RMID of its backing group on the CPUs where the mode
>> is enabled.
>>
>> The backing group can be removed, and resctrl can be unmounted. The
>> mode can remain active only while it refers to a valid group. Once the
>> group is removed, kernel work must use the allocation and monitoring
>> settings of the user task, as it does with RESCTRL_INHERIT_USER.
> 
> Missed opportunity here to highlight the contract:
> "can remain active only while it refers to a valid group" leads straight
> to "so it must be deactivated", which by definition means RESCTRL_INHERIT_USER.
> 
> instead this is a vague "must use ... settings of the user task".

Ack.

> 
>>
>> When the backing group is removed or resctrl is unmounted, reset the
> 
> It can help to highlight why "unmounted" is the same case (since unmounting
> tears down resource groups).

Ack.

> 
>> configuration on all online CPUs to the default state. Resetting all
>> online CPUs is necessary to keep the kernel mode state consistent
>> across the system. Then make RESCTRL_INHERIT_USER the active mode with
> 
> "Resetting all online CPUs ..." is very vague. This can be specific to
> highlight the problem being solved here, which is that CPUs on which the mode
> was disabled through kmode_cpus still hold the removed group's CLOSID and RMID,
> and those IDs can be reused by a new group?

Yes.

> 
>> the default group as its backing group.
> 
> RESCTRL_INHERIT_USER has no backing group.
> 

Ack.

>>
>> The mode is not moved to the default group because the user selected
> 
> Babu, please, imperative ... always.

My bad again :)

> 
>> the configuration for the removed group, not for the default group."
> 
> Final paragraph just re-states the decision without actually motivating it.
> 

Ack.

>>
> 
> Example changelog, please improve:
> 
>    The RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode runs kernel work with the
>    CLOSID and/or RMID of its backing resource group, and can thus only be
>    active while that group exists. The user can remove the backing group, and
>    unmounting resctrl tears down all resource groups. The mode must be
>    deactivated when its backing group is removed, which makes
>    RESCTRL_INHERIT_USER the active kernel mode.
> 
>    Deactivate the RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode when its backing group
>    is removed or resctrl is unmounted, and restore the defaults of its parameters.
>    Reset the kernel mode on all online CPUs, including those on which the mode was
>    disabled, so that no CPU keeps the CLOSID or RMID of the removed group.
> 
>    Do not assign the default resource group to the mode instead. A task must
>    belong to a resource group and is thus moved to the default group when its
>    group is removed, but kernel work does not need a resource group:
>    RESCTRL_INHERIT_USER is how kernel work runs without one, and is how the
>    system behaves before any kernel mode is activated. Assigning the default
>    group would make kernel work use allocations and monitoring that the user
>    never selected for it.
> 

Thank you.
Babu
