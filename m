Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796029382;
	b=TOQrCP5BWalLyKOsOEPiwlcg/EKdSswn0V6LlAJnZyIKgJbvfqzKYglzyCE12NTXjy3l
	 8UwpW/0Ahe3IHq3yZkuQYR10D/cfSC2o0wARuVanuUqNivRVcc9WNabW8Re3rt65nBIX8
	 8yxAbQVX2RyoiBdCpgsElOHXyqjTtzXLDNwrRuoxAV+9yG7syDIRfy92d+rGKJdOa9pLU
	 c3EjZ2rxDzr0p9ZfBXeG4477L88j6cWyz+Xe0XjPUCApLGAYXoYGNgUiZGC4qo73nL5XS
	 QywZpzUzv8Zt+RiW9eeIqVkB0mh9KmnHtNUOGp5UCn6lujRYCvRurqjpWoDRbJnkHlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029382;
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
	bh=U6BCP2dobNPGoUYsLQG5BuriLlpK0wIyY2akCInuUl0=;
	b=PCMRoWfyup8gc4HweARvZEVyaSULwg7OYjdpjCsmwYrjjO6ijxNx0RrLg0YN7y/rHjIE
	 /CQzcs50zcQceWmv4YV20gfAUPHzQNeEKhLr/+0/nsMiI6YwBWORAROYeqSxyParOGq8+
	 SkhdL0v4YHppplJGgX/YPzcrthnFE8/fL4FltikiVaCH046OAUR6fCYCDe5sOgBVSSSm9
	 TxyvDdMjzH66M9EWrwbnATlcmQxHq4jPvJVHsdVbKUj0Y2GK3s4ZpIKraFxoJblL/uBmS
	 Ef44Zyn5e6f1NDFfmqluGW72RXLIntiKr1IoE8FGpZvcg6rL8Ss/9FuY4NFP2yGDQpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jOHkCEoF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.13
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011013.outbound.protection.outlook.com [52.101.57.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD623606A682;
	Mon, 30 Nov 2026 09:03:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD623606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=jOHkCEoF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BBGhWNcv7x+UjRcz6L9bcPbZJF6yl2rgO0RhQe4jFSuyTu7OEnU5+ok8Er6knxIwTC0SJUvxBKTlMj0eSAzXY6iz/2wLT4jebmbCPvqr2teOluCfjNL7TGNi6B/WPWoOqIkERcv/g/gOqX/tqpJOPBFBjW0pFlXejD5Rucx7uwiOVFgOKTZRoK/zzqOwxcSx41yC3jops1GPTY5ZZ/kY1VYWYkRTLs16PGK2sRumKfdt+pla3JUfZ70hpd1cXL/kgRORnQp2B/2km+M5fBN9SyNVlAmwhXfb4pyuh4cRYuZbAkdlKdGnasfAXsDqMmeK0oS5VEICLkdeRUhOXU/Chw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U6BCP2dobNPGoUYsLQG5BuriLlpK0wIyY2akCInuUl0=;
 b=h1XmVH1tKVGZYMHXuiFRpbHJKlznDXb0lD4RsoksG5/VyUKMnXzKAmWay8NStga6/8gYhtMcko8rumxG/qMVgOI0oX478bYXpfRstiO6TRBbyPUnTC38Ie3kWRl+cSTCKRS22BzpxMzXTeUDRVyUOFpLW/sUAwGk7bs9vZcpvFrlgyYPoLNzeMnLxEBkDPM2vGzHPfJI4nlZjVmjqTEzcIxozJ0FNpWMrkFTQVUctkUZVAj9SHpBycMkWThhDvdJYCVcQA+X2LNhRTVkQDsVVFTDNxPz5eMILY5VWGq8/NA/eDWlncsLqJ6W05l9vF2QlBwqZMyUIjpptQXDYiEX4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=U6BCP2dobNPGoUYsLQG5BuriLlpK0wIyY2akCInuUl0=;
 b=jOHkCEoFPuKJd1CN6eNh1JLK0ZLOKbBGMcMgldwW9syErnRNOlnCIbJtscgtTtm2eliWXJmu8pK4A3d+oQ0qdFz9x/Fisr5kHgYwscdPKmKWbrmja4NU8yFQvWVAdMfF+ogapF5GzZmi83JYxMi+Yc5zTF2h4KAg4Aw+QpYTOg1f2xNRLIK8eHN3QtsyMEOWCvL223rubMu++7PHLf8Z8ar0QDAXs6dkkNIO6pS5xOAVBMN5Z0V1xDbrn7warCgYyUP/AfWirdC7id6JefFWDf1R8A597eGLZ3D9rnBXEO+/ZlgSGNyLgrh+sr0fT030hZkbaqSDBRWSSDE3HTB5Lw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL0PR12MB5505.namprd12.prod.outlook.com (2603:10b6:208:1ce::7)
 by IA1PR12MB7567.namprd12.prod.outlook.com (2603:10b6:208:42d::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 09:02:58 +0000
Received: from BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21]) by BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 09:02:58 +0000
Message-ID: <80b77196-800e-4663-8ded-85d340b4fdef@nvidia.com>
Date: Mon, 30 Nov 2026 11:02:54 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next V3 1/5] net/mlx5: nodnic: Introduce the
 mlx5_nodnic driver
To: Paolo Abeni <pabeni@redhat.com>, Tariq Toukan <tariqt@nvidia.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org
Cc: Carolina Jubran <cjubran@nvidia.com>, Gal Pressman <gal@nvidia.com>,
 open list <linux-kernel@vger.kernel.org>, Simon Horman <horms@kernel.org>
References: <20261126182448.707782-1-tariqt@nvidia.com>
 <20261126182448.707782-2-tariqt@nvidia.com>
 <1536daff-bfb1-47fa-9f77-cefc1c32df37@redhat.com>
Content-Language: en-US
From: Shahar Shitrit <shshitrit@nvidia.com>
In-Reply-To: <1536daff-bfb1-47fa-9f77-cefc1c32df37@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TL2P290CA0014.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::17) To BL0PR12MB5505.namprd12.prod.outlook.com
 (2603:10b6:208:1ce::7)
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
X-MS-TrafficTypeDiagnostic: BL0PR12MB5505:EE_|IA1PR12MB7567:EE_
X-MS-Office365-Filtering-Correlation-Id: 295d0ed5-78dc-4b14-03db-08df4ec0ba55
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261026121527099003|261021135927099003|261021121427099003|261102123227099003|261009223027099003|22082099003|18002099003|4143699003|11063799006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	otYbv/YzCS+5ucRInHLWKR/w95WYj3laSGYOTSPxBAwbZBQIZCkcwIhc5NHmZqpkOhVFv6ev9p/hNfOoQkzaLT1x/If06Qdqza+QZ2ZtBoOcgiCv4VI27ufEITu/eqhWMULyJMC2/jS9tOFzh0LYhglUFmNmFOtmmZvg0sWxMJuP/nP7AyYmpIK5vOyGI0V/6TtrNsYazeZC0sbcjNfMTECkKqTQnl8JgUxP1VEt6rVPOO8qfQSg9Akh6THFSFa0wQXwZJ80cnVaD3mQ5CwmPiUQkMS+e/Si9iKtYc6m04dFtx7Yusa9acrP3KBXPp20K0i1TN4IEcWyOC1KAzCcfVh+SmbIxSGAZZVNO6KziPzDF27ZRphWAQe/QXx/jdhcQcw1miarz2h/c9D9zSMb5jz9Hxn4g57bq9+RH5XoJVmEEp1mtrH8Sau54qufUPmMZOeuGFvaX8tvwc2NcCVM4Xa5uOfnkedaFFYm5IJGFJPZk8n1MiCbfJEC6Ak27M2Wpclrnf2k6aOxeHtVv7doQ1ehryvWv4cPy033PxJMcTOVdmXuyDUUAvkmQacGYmoNtlNh0KaV191ri1ejO96Jo/vf3sPP9jwMwCF2rOPQ1vCrsWkfKoEEX8UNIdIt3SAjRd8gI6ZJ+s7puE+hvH+XCxmDKx0QsCzYDpItO1ppD24=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR12MB5505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261026121527099003)(261021135927099003)(261021121427099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZGhDeUtHSlFkemtMYUpGcllTYzFSMUlJVitVVkl6Vi9LY3JvN3E4YnJqU3ZY?=
 =?utf-8?B?Z3JnRVdMQTR2STNtZUFXVVpsZklTaG4xZ3pxM1d5OVhieGE3b2E2MmdTMWR6?=
 =?utf-8?B?UGlJaUdBOHl0WWlOZDAvY0hZTjMrM3lSelhEVDdJOWlnNVdPSzNiamxFb1h4?=
 =?utf-8?B?TjY3bXhITVhCWGpFb0NRTFIwc1lObU1jYS9LaUFUaXBaamlxb0pkRmRtT25n?=
 =?utf-8?B?T1pPVTBsU3V2Z29KMTZKM01tbzQ3MHlFTVVWQ2FIT2hkOG1TTmNmckR3MFFU?=
 =?utf-8?B?Z0p4TVZpQzdMZFhrTWJMRDg4WlJ2NnlsTmdsbm9kcURtR3ZxU2JWR3dVTHpL?=
 =?utf-8?B?VGNqQVY1Q1FJb1dua0VyclN3NTRqNTVWaVNvbENLbXEyZVFFZVdlSitCVmZW?=
 =?utf-8?B?OVNpb1VVb3J3RDlTOU9CZ0wwU202UWlLRkx3TkFxOEVBWXByVzJwRkNSSGxM?=
 =?utf-8?B?WUlaeXpqby8wS2lIR1VYZ2NhdEtWWkk3Qk52Z3kzaERJcGtCWks5cDUwanhv?=
 =?utf-8?B?UTFCSjBXSlUwWnJWY2pJYUZPaVN3YmVWeHc4RVdlZDVNMmRjNm51alE3dFlY?=
 =?utf-8?B?VmVsdVRqYlhtMU96ekgvdVJVeUg0eHVXcnIveFZaamVxWkJ3Uy9EbFltdHFL?=
 =?utf-8?B?S2U4ejN3RGJpUUlCd3RvbS9qTnNxOG1qTTdEcGdoSE8yQnhQQ25DRXVuc1cz?=
 =?utf-8?B?MXppOTZwQkVwR0x3d2VWczNjSytja2FuaEJoU3EwWTljaGdaMWxjbzFXOUdp?=
 =?utf-8?B?Wmc4THRQb2x2Z2dpQ2gxNVJpTnRzM21LUno4SGkwYzNzWGVYU1FORFZzenhh?=
 =?utf-8?B?emd2WHVJWUg0bGp5NnBmNDlQYXd3TVMrS2RvLzNaejgzVW8zQ1dJTS9ncjFq?=
 =?utf-8?B?ajVMcGlDdS9zeFkwbmw2aTZaWnVINjBCRi83b2JOMmFWMU5FYjBOV2NqYkNF?=
 =?utf-8?B?aC9vNlhPMFd2RmhnZGdrRDhJQm10NWk4clNOUGpnYWZ0VXpML2pHSURTSUlL?=
 =?utf-8?B?ZzZ5RG1DL0JXMDFWd1JXZHU0aGViYXdJb2lHc2ZPL3BnQ2VJSVlMcnBlMUdG?=
 =?utf-8?B?M1luSGNkTm8wY1V0Q1lIKzlDbUU5d1MxR0xUR05nYjVJVXcwUDJkd2RIT241?=
 =?utf-8?B?a0RZUmJWQkg0QXgrNE96bHR6SjV3cG0veXhJL3hWQ2NzbzJlSGJoNnh6Q2dm?=
 =?utf-8?B?MTYrajN3WTJPZjFSa3lZeUhuMk5HcmNKbklzdjQ5WFFKTEtZOGlrQk9OblY0?=
 =?utf-8?B?SGdMREl5aE1yVTlxV2llVExIdTFaMitidmxqbS90S2tMeXNnMHpEQ2hYYTd0?=
 =?utf-8?B?SEt2Y1lZSU1hZDhjcjhOUXhscHBZNmJJTU9kM1RsdzIxdFgrcEFNbVhodXFy?=
 =?utf-8?B?TkozVWhzNjJhZkd0UFUzcXAzUEZtQ0QzK1AzNGlUTEdFcWxwbDRkR1l2dlVz?=
 =?utf-8?B?MVVCNlQ0UnBWSE9hM2pjVSswM3hlZCtNSzdnUDRiNXNHY1lzTU8vbCtwNTJX?=
 =?utf-8?B?WUhGWWtTSjEvK1ZBZDhVdS80L1BERUpVanFCZDNHVTkxcjFoMW1qY2VkM1Nj?=
 =?utf-8?B?YkVsRE9CL29tRnNieFREYUEyMnVWcjRtRVZ4N1h4NzJOTVNoWHJHSHcrc0ly?=
 =?utf-8?B?QkoxNXJuK2IveUxJd0RMM1VUMFY1em9WZWJyU2FMMXluUlJ3QTFxZENQbk1u?=
 =?utf-8?B?T0RFYXc0NjJVcVFUeS9ZVk9VbHhRbk1yQzhCRXNQd1JOcHZINk1LSzllcm1G?=
 =?utf-8?B?b1lMblArazh6eWo0NjFYK2NxR1VrRUZzNTI4am4wcGFtWm01bUc2Nm1XazN0?=
 =?utf-8?B?T2hxcXlTWG1BN1NoVnVKV09yN0dkWU1sNThhK2FZcFRtQm5xMFVCQlhCZ2Jx?=
 =?utf-8?B?ZVdDY0dtOGx5eXBFWFFNVXJxaFV4aDNjTGowR2NHeVppVG1XM1BrTG1KUVVo?=
 =?utf-8?B?R2FUWEk5Tmc5Q3RxUFBuaWMrbUVMMW8zcWYvYUxlQ1A1aFVBOFg2d0dlaTdM?=
 =?utf-8?B?Nk1IVTNaYjF6U1NESDBVSUtwRVM2aHVyVldUT2xhTENaU3hodVJxOERWYmQ0?=
 =?utf-8?B?V3c0angwNk9MbklpbGZqR1V4MEcrQno3ZUsxamI5RFFLaUNLUmVHV3A1emZT?=
 =?utf-8?B?WGppT29JaDVuMmFPdGZ6aXgwOUJ5ZG5naUl3d3JBQzZEYUpERlY0ZEpVRWE0?=
 =?utf-8?B?bzZvQW05UVBncGNmY0J3dkdsaUZ4c0dJQlpTZU51UjNoYUdDSHV6Tk9qb2hz?=
 =?utf-8?B?cUhsajZSc1NMY3FHR2I0NjkvaDRQMnFNNXFHM3JNSDdkVG5HWmVkaWhka2xM?=
 =?utf-8?B?cFBSRXFaQlF2WWJaZjZkZEg2RlhndVlCWjBScFBkQlZpcDBRVjAxUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 295d0ed5-78dc-4b14-03db-08df4ec0ba55
X-MS-Exchange-CrossTenant-AuthSource: BL0PR12MB5505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 09:02:57.8532
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HWvsUd4v9mqT3oIWcQGpUNA94gzt2jhFPqE8KgtHSq3riLqhqEpCvYqi8tqt3oSR8SmGt+tT+t3W+AE+94rxRw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7567



On 27/11/2026 10:58, Paolo Abeni wrote:
> On 11/26/26 19:24, Tariq Toukan wrote:
>> +struct mlx5_ifc_nodnic_clear_int_bits {
>> +    u8 reserved_at_0[0x1f];
>> +    u8 clear_int[0x1];
> 
> For some reason coccinelle is not happy here:
> 
> +/srv/nipa-builds-contest/testing/wt-cocci/drivers/net/ethernet/
> mellanox/mlx5/nodnic/nodnic_ifc.h:140:4-13: WARNING use flexible-array
> member instead (https://www.kernel.org/doc/html/latest/process/
> deprecated.html#zero-length-and-one-element-arrays)
> 
> [...]> +struct mlx5_ifc_nodnic_gen_cfg_caps_bits  {
>> +    u8 revision[0x8];
>> +    u8 hardware_format[0x8];
>> +    u8 support_receive_filter[0x1];
>> +    u8 support_promisc_filter[0x1];
>> +    u8 support_promisc_multicast[0x1];
>> +    u8 support_protocol_filter[0x1];
>> +    u8 reserved_at_13[0x1];
>> +    u8 log_working_buffer_size[0x3];
>> +    u8 log_pkey_table_size[0x4]; /* IB */
>> +    u8 reserved_at_1a[0x3];
>> +    u8 num_ports[0x1];
> 
> and here:
> 
> +/srv/nipa-builds-contest/testing/wt-cocci/drivers/net/ethernet/
> mellanox/mlx5/nodnic/nodnic_ifc.h:271:4-13: WARNING use flexible-array
> member instead (https://www.kernel.org/doc/html/latest/process/
> deprecated.html#zero-length-and-one-element-arrays)
> 
> Both look like false positive, but could you please have a look?
> 
> I removing the series from PW, we want clean CI output, otherwise
> patch validation becomes more expensive.
> 
> Thanks,
> 
> Paolo

Neither clear_int nor num_ports is used by the driver, so in V4 these
two layouts will no longer end with a 1-bit field, and the cocci check
should be clean.
> 

