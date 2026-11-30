Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796057705;
	b=q6VpxYkLPNsi1O08jCgE1Z3N7yvaSXLD14MAqHBEZXwDY6NehbZelrOEASoWhXAonbZ3
	 wVeDRQcrQMI93sw3LK070pLP2vZl9kuKgRAGzOKEaZjUXlOaMuOBdI/+Bmow2o2ny5Y1J
	 HCRmDN/YmYV0PL09968nIyHrOXLJynOju9bVRsAmKbEqCCEA3DYYkgCcbXM5tNxDwHfkU
	 pIhuNTZIX4njOudCI55i9xrjydgP7YUVHx/ruC71sYYqUn5P5Ezv1ec4W8BQw2vSiZlGa
	 zTH1Jgulfl5C7XziZIFk9p9PtYKJMlm/+bsS9/JNchZOFaJXdw50w85bLaGNULsUY8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057705;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Cc:Subject:To:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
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
	bh=fCyRYD9GshlvrnNrHbtnr0a71Rhc/d3XwuoAymoGymE=;
	b=YwGqxgEG6Afvx/8vuNqa7cdigh9dgDEqFW4kVmP6VadTddww72nTFa86QCmfNctySGeo
	 X4nf04CP/13Fvt4SXdc8xrKv4BFd+iL9CXxRoRSANtQjBMlijdITjNj5rFSiTL+gZZHl8
	 nRNMJBbTC0cVgUHOKBTzV81AtQ26FGC+7nLz4c70yo+tsP7RpOqpZyv0b8Ed4F5Gkw+r6
	 Gb824CGHx24hCeZBr70KU7kGG6qQrlRHTZ6ujVN/SzxOiRveCkq73Xe1Ms7laE9R3UM9T
	 JUVYyjFO650Mb82A+eGjgOirKhFwnJIwTPF/+YZcR7zu3GkL5E4NURgZxBXnoGwd//g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=citrix.com;
	spf=pass smtp.mailfrom=citrix.com;
	dkim=pass header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=mCtiMnOM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.8
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013008.outbound.protection.outlook.com [40.93.196.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45560606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:55:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45560606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=citrix.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=citrix.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=mCtiMnOM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nkQ/3cXbMnjRAhP8djIxXjh/5godnUR9f0VuSZXMuoHjjMrusXqCzKPaD99BdFK6lRJWGit0Cg1t89X2cVKBwcmPDAeOPl0MDGuynSzyAW/jcjfnYJXlSzY9lhu9Pz/rklotnBueug3748J8COkcL/T7I055eSFeJI06ZL+7lr3s5YUx8vHugQWYGmlSmofJcDwsCbeLgTNBj+NTsNF+kVx97QhIellZph+2YknwmYdLjBJyQamTxFrxzplRgLnrsSMxqE4DBxcndMV9eVI65vns773W3mufAdX7o9DZMB11SXeAp/GvvFiiox3LjGAMpbZg7RtdTyz55Kq1Az4EQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fCyRYD9GshlvrnNrHbtnr0a71Rhc/d3XwuoAymoGymE=;
 b=FCO3RFLciXh2Ad0EHMThNJDb/lZj7Jrm6rUtbubgz7O7dMphUn0pvLf96STF6eX/5GHpp4SjqLmRtZlVCWaWO/TtxW2N+wkbjR8ZQfU9Zwh7OkDzWUEg53rcAdzmiSB9X0K2K/CSusYfxB1Gf/+uTom5zLWkZZsOOko0DbVW1tX8PR5MqUIlGydfw0wuX/ZYBja5ch812RccgLefu3yzuLnwq73Brqq4zGIdiC4INnm8dejJP1HKYU31be4lv+QVzN6xiTIX0YcSutWAl0fCBHNA8cJnys9ijn3IGAsU7KkZh9vP+AX/I+ffsCVnzUOIvcLaFJthMX3nzJX/AzYsEA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fCyRYD9GshlvrnNrHbtnr0a71Rhc/d3XwuoAymoGymE=;
 b=mCtiMnOMt2V7uI9htSV2ioH+chIEoxJS5Qs3BV8HvH/jvndUAIdKrxusee8QyXuqiKOkw1VxZUigrTmpP/gvDd/tlDMOz6Pc9pKoneZOS5ISu3W4Kd8qhIgwrmIhPEusV8PWBJHfPtSEfl/oMVRwq/Ttcl9V3TiXwW2fYvm4eXQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by CH2PR03MB8116.namprd03.prod.outlook.com (2603:10b6:610:27d::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 16:55:02 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 16:55:02 +0000
Message-ID: <42c5213b-6923-4c9d-b86e-6f4a94853d80@citrix.com>
Date: Mon, 30 Nov 2026 16:54:58 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>, Kees Cook <kees@kernel.org>,
 Pawan Gupta <pawan.kumar.gupta@linux.intel.com>
Subject: Re: [RFC PATCH 04/27] x86/cet: Make kernel shadow stack #CP fatal
 instead of livelocking
To: K Prateek Nayak <kprateek.nayak@amd.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner
 <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, the arch/x86 maintainers <x86@kernel.org>,
 linux-kernel@vger.kernel.org
References: <20261129222953.9124-1-kprateek.nayak@amd.com>
 <20261129222953.9124-5-kprateek.nayak@amd.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <20261129222953.9124-5-kprateek.nayak@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO6P123CA0005.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:338::10) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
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
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|CH2PR03MB8116:EE_
X-MS-Office365-Filtering-Correlation-Id: 4b8c1edb-cde2-4c05-a8db-08df4f02ad03
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022105027099003|22082099003|18002099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	sAgPvhY2h6UbV//x1Rh8OiFcVDT8skGdPcjJZhg3X5fJ7y83tumKUHz43XdzvgiF88EFB8NXa2t962a9ulxRP2V/f7rA0Ox4CkdTnmH9w71NW9RrLGwvEvhBIYaZXNfrDlVr839Gb/X0QevyUFaI5xAJVl6D/UBvh1jQeULE2pQ1F0XWT/eE/+ifToYIrSVO4470nM0/Ctm5Z51Y28PbKTbfmwSZ98lyop0xSEFWFKZc8xRXZaugcm5j/uaQjoqpDGqcjqafBsztlnc9MSwaULX8zO+Fij14oprVtl9wSCSxuaWeYQkxuaz05qDUBnnwPnaUkZwePxpfWffcVath0ike3uY9GfUlPdTn3+O1GCRbEEEwIDZip6PrHJbzQNkpa8RL4RnrNQNCCgOgYAyH1hLPgTX7GFLCHqGWGEndpinEYraK9fEINWdxeppnaHPu0d5gKsx0ipI9Xrm/RWjALhMqQKuozyZNT1/szGm8/aRsUquORJ/FBQnvZp7++i54nMUOY+Ctdz/8dKwGJRv2GHcio7QGXOr9ZxJC2/AYCQBeiryBxX809Dvt5iEjHAGX8WyH1XFndnNdxoyjBVKSytiEsQXcyblkrmNuXbFfmFx415FJCNHgf+nmMlT1pehrfVcsrlKZgucJGflW4RBxmybE83N2phFhPuSzBnFdpB4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(22082099003)(18002099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Q0hNMGxpN09XSXBXcVdQS0EwM3ZlQ25DbnpSbHdEbVFvTzErV0szdUNmdHhZ?=
 =?utf-8?B?NGFrZm9uaFVMTEozMnVPekxjbTZMWmpWcFdXUmZGMGU2YXEya3ZuY0tDRGxC?=
 =?utf-8?B?a2U5WE1Lc0VzbW9pTHJOMFpVMGlKUmVmZ2EwRzFqTUM3S0NwZlY4VXREREgr?=
 =?utf-8?B?a1VxejJENVd3c3pXOG5waEhjV0phZjhUNUJ3SGRUVVI1TzlzaERwdEoxMEJM?=
 =?utf-8?B?MEZrSUg4NGUwVGN2R2RsazcvMTd3Uy94WUE0djNiSzdzOHRBV0lzOFRlOUdy?=
 =?utf-8?B?eUhIL3RQRHRVYXl0VzJndU8xa1hJNDVaeWtZNmYwTC9JWlROdkVRUW1WbXpX?=
 =?utf-8?B?Z0x2UjlYOGtJNVR1NUd3MVorc0FvOC9jdjVWcjJ2M2dXNll0TWxRYi9NeERH?=
 =?utf-8?B?MWwvbkMwN05xMmI0TkI2aDAxZi83V1RkZHRQdGx6VHlkVG5oZVJabmM0SXNF?=
 =?utf-8?B?eWl6dXdlUU1OL01NcHhleWt1MHhaNUhQYjVqeHJJendHclNFejEzN0Y3QXJs?=
 =?utf-8?B?TjF6SUI0aG5DRlNWWSthMm0wUk9ROTJwS2FiVmxnbVlIdXI0WGVFbHU2N2dN?=
 =?utf-8?B?NWhsNWxGSExjZXAwTTRORkhwdWhGWFJFLzR6Y21TTm44Z3Q3eU8vOTVicWZO?=
 =?utf-8?B?QVVac1VmcnFmNnJySjZnb1I3VDgrSTVac0JraXhOaUtlbU84VCtKemllYXM1?=
 =?utf-8?B?dnRLalc4YVZZeVpGbEp5aFdhdUpUNXYySjNXYnpJUWlFRTJOR1lLRkg4dWNm?=
 =?utf-8?B?U2tHR3RHZ3gwTnovQWlCYnBJbytmNURDZDJvMnY3cFZ3ZHphY1M2Vkd0b3Bh?=
 =?utf-8?B?aVZsNnlGSWE3cUg2a0FJUmFxbHZCNXhVYmt0Q2Nqb3hEcEZIWmhmQnZBWFpy?=
 =?utf-8?B?WFhUNnpZUm5XU0NzTXJuQnJ4VnZUWXUybmMwc0ZJOXgvY2lRdlFmMUxnT296?=
 =?utf-8?B?bkY4VmcvdGl4aFNMa3ZlVndFMURQMEVSRjg4M2prOWMyTVQrZzg0RkNEMjFi?=
 =?utf-8?B?MzFEQ0pHKzZkdjEzRllZRzMzQnhSQlViVUkreHlTaVp6QXZPdHh4TjRZWXN5?=
 =?utf-8?B?SXYzL3BibmtoSjB0RTRIclpudFpaam45a0lSRkRUc2tIeU9SWEVQWlJ2aDRt?=
 =?utf-8?B?dEJLRTdITmI5Z2RxZGg3RW1RcitLWG5OVWs5N0pCeVZwcWVDVmNkSURBVVFi?=
 =?utf-8?B?eGNlUXYySkU0YjlnK2EyRWxyVXc3QmhYWDRqRzEyTFpMNkFCMHZYRTZBOHFW?=
 =?utf-8?B?UnpZeUpIOWVWNVRWR0N1SThGVktMeFQzQkpxRDlhUTlSck1HVkxnaFA4Wlpn?=
 =?utf-8?B?Z2plQjVDQWtoQUhmNUluZFdiNFhhWkF2VFM5VnduSkthNkFDS1phcXJWNkw4?=
 =?utf-8?B?L3RPNUgvcmZFOUlFQzRCUUtiRXl4UkdMdG00V1kxL3RSS2N0TDNyQlIyOU5X?=
 =?utf-8?B?Y0hTenJ1Z3E5Mlg4MFlMenZJMmg5Rzl6NkcwS01BTnpUYmNsZTVEVGRHSncx?=
 =?utf-8?B?bVByb0YzblJZRlBhbDc5dUoza0hia1Nrd3Y4bmwzN3VWT1FBZlMxenRaVHF6?=
 =?utf-8?B?cmNxYUNOakxqeEZjZE9USUJUMnZtcWkvbzZDeGdaQmQrWDBwZmtJZ3lwdnB5?=
 =?utf-8?B?dW5Hc2pLWjE5bUw4UFc0c0pGRFNkWXFUQ3ZVWnUrZHlLNmdxeU1TaGU5aGdR?=
 =?utf-8?B?UEpQL0ZBTVd2R1N0Wml0TmJ2eXg5UkJCa1FTR05yQWgwcVdmTGl5cTM5R2Rx?=
 =?utf-8?B?SjNlWVI0VzBRYTZzTW1qMkQ1S3FpTFM0UDByQWE0TEdyT25jSkZvVkhnMG5U?=
 =?utf-8?B?ZlUxYnVhZ0hlQ2pweTF5R2l4Y2labTFleWoxYzNGUFlCQnpFSVFkODhxOUE2?=
 =?utf-8?B?empXY0YrSXc5d2gyOXA4ZUk3Y0ErT0xRTmhvMzg0eStBNXZxbHVaRjNmWHpx?=
 =?utf-8?B?VWl2YVFiT0ZDTFZpTHd1ZHBEYnJ3Nm1BcVFOZGtvWU8valgzdG81RzMvU0NG?=
 =?utf-8?B?M1RHazBUZDc2eko3dk5KZG5VZ3BTVFB3WEsyaDYrSlJ2ZDdUcWpzK2pjaEpU?=
 =?utf-8?B?bGNVNGlQR1VEY3hTQyszSEQrNHM0dEorUjEwUlNQdEM2eWZxVjlLVDJGNDlk?=
 =?utf-8?B?Zzhrb0h1cXRSVDJaM2MzYnUvZGdmNCs3UkdQci9yK1l4YmFhb2tWeHIwdzQy?=
 =?utf-8?B?bjBBS2lDTFE0ekw4cW5ad3c2cjRBZ1NTQzlqelhteDI5VVJUb0MvYktFcW9n?=
 =?utf-8?B?QnZZczFGL1YxWnVoRFNza29OMXJjYTVVWGNndFJJL2p1ZkFjeFM4UVVmNjlq?=
 =?utf-8?B?Vk12NFBjcUQvVWIxNk92czd3YUVMcG1MQUlvazdQNm91WG5xREtPWkRaNzcx?=
 =?utf-8?Q?OpGfbW2FwW9AcC1E=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b8c1edb-cde2-4c05-a8db-08df4f02ad03
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 16:55:02.3213
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: grN1wSeofYuoKQzaB2msVzV9BYDo95TGoVVAVMb2QyGJ3RSkcc2+TuhRuvZqt8vywOoqLJsaRv0eSk85SxOUJTxQ8QouSzzyH1ZtFsoM76Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR03MB8116

On 29/11/2026 10:29 pm, K Prateek Nayak wrote:
> diff --git a/arch/x86/kernel/cet.c b/arch/x86/kernel/cet.c
> index 4033775a922c..97375a8335c8 100644
> --- a/arch/x86/kernel/cet.c
> +++ b/arch/x86/kernel/cet.c
> @@ -112,6 +114,77 @@ static void ibt_clear_fred_wfe(struct pt_regs *regs)
>  	regs->fred_cs.wfe = 0;
>  }
>  
> +/*
> + * FRED hardware pushes this frame on to the shadow stack for
> + * kernel=>kernel entry. First (lowest address) in this struct
> + * is the last entry pushed by the hardware.
> + */
> +struct fred_shstk_entry_frame {
> +	u64 ssef_ssp;
> +	u64 ssef_lip;
> +	u64 ssef_cs;
> +};

The fred_ prefix should be removed.  This is plain CET-SS, and the
format is the same in IDT mode too.

~Andrew
