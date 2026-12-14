Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797270587;
	b=Hq9GP30SoOTwTNXjJzfTYa+S16p+0a+51kkgsgtfWOhe3NOIg2COkUzTfBxu/TIAsWoP
	 6J9iMohvjBAlOXA1RcV0YXheWvT4NZKRc09TqDmN2iZwWfIsWpkaUH2EXQRbNCUsz+bT6
	 eXc7vTZCmNaaZ/6qy4l/hCidCzfgWXiAIbn6VW8VKlpG1TzEo+y9+SRfnu73iULn0kYYm
	 pZH3s+GS28nCoLFZUyIJ9baUD6cA9SSIGJlY1VVzsYzRYYlLBljoKMCeeX3lJElLW2Puc
	 qaayamJcnk9J2zu8PQgWSTN1EFwaBwQIn5dg9xODax4j3MKIKQPQvxhDIAS3JOQy89w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270587;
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
	bh=9a2YouWEAn1Cfa9OUbK+sJhvlhqsstdowlkwBOfR48g=;
	b=rumRTZ487UhS+yZT0FWXgW2asWnTOCoonHjd+a79m5l8yXcdfzk8uakmxNdU9ajKJi+j
	 GTxKl5Iu22Lq852iujutAe4kjs/I+mgNDw+dB8L4l9RlanCJVr6owhSLNQyS3+tK2CSQU
	 5tEIRtCaTq87hVU3bkq91j7AtRtVgCcWGJ1MfW6DGwR2UV3oRU8Cvx3DJnXBsk+C9UVNI
	 zjU4EXgU39Fk1MbyquASm7Osty6/+aPxqFGRr+wUQHukF3jkOP/w6oFtKJn9MaMLW9RIY
	 ShzbiJQhpAE3oGkoxwQk1pDxwl99/040p0+i4c544k/epvsEwqOlcRKHIiZEMfbnNHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XPoP6bSR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.54
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012054.outbound.protection.outlook.com [40.93.195.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01FC0606A31D;
	Mon, 14 Dec 2026 17:49:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01FC0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XPoP6bSR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IHu3ZWYWGskpg2HjI0johdIFqhx3GkiCQJAcSZdY2LSnwp6plGxrYrBozLLj1sc0jlBbeApTlLHnqr5hlJ79n1vlsWM1hkpg8YmN2AVp48io6/Xn6Vyv4tvJjZ8yb5a4ShQMu3uhp0IReZ4p2TkIpKa5r4L3W4/aOUUIE/0phKTGNVPVzZgEvVQF64zFvo2d4+/uWUMHLKresaqbCaR5AOgYisF1x3iHCXjA6dbpQMwa3PrEEcy5TotssxBrIlO4NoOb4bERITUmyIqyE6DrAje0Tnsh/BhG1qC6TS1d7g4Ump43+EizQ2VTEYa5yB866v0dlE43EAkFX9LQzEStuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9a2YouWEAn1Cfa9OUbK+sJhvlhqsstdowlkwBOfR48g=;
 b=WeiSvMBJ9SvSjM/F0xkJWRL63W2HOZb4ID77VzNRRH31fodSP4XZZGEjltiy1cxc9EaBv8CUsCVwHV0SgK2aX3LXHIYzFTjQerM8Vk+JystT2uwrlMNS9xoz/WTihABQVEjBKjhOzYesbTV7NVtaz0UBXz5aJ/6wdUX5XHMv3j9KW7TrZgf+qom3Nb+cLnxZ3b7lorE5wan3oMZ206TUnjBMu5s3PWoTf3nM0zwcGE9oh1G2llN7B7rv6XmH2vmzRaAPX8X7PbqvyCn1ZxqsTMidc7/2DiFHebD5qxSsTedm3L/ll4caZGGEZivQDcDgCeW8nnoZ5W9Gfgj7TzpErg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9a2YouWEAn1Cfa9OUbK+sJhvlhqsstdowlkwBOfR48g=;
 b=XPoP6bSRjrjUX251nXPD1nFQX1Lpnna/tZ4YhofJcxIwWppqNzl4VqtwY1/pnyrOlkDCKkZJgXmaXpfNH4XW/E+2Bdk6yoOk0ektk1wen2Ca/vuWerRMYCaa6XXIGodOHvWayJKiHEZNNTZhK3ZTm/Ny4gT24UF8z9/x8YDShkE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from IA1PR12MB292992.namprd12.prod.outlook.com
 (2603:10b6:208:5a1::21) by DM4PR12MB6638.namprd12.prod.outlook.com
 (2603:10b6:8:b5::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Mon, 14 Dec
 2026 17:49:43 +0000
Received: from IA1PR12MB292992.namprd12.prod.outlook.com
 ([fe80::4b88:460d:65c0:def1]) by IA1PR12MB292992.namprd12.prod.outlook.com
 ([fe80::4b88:460d:65c0:def1%6]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 17:49:43 +0000
Message-ID: <edc6bb4d-36ee-4749-a9e6-2882bd8502a0@amd.com>
Date: Mon, 14 Dec 2026 09:49:40 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 5/5] ionic: fix DIM work racing the queue teardown
To: netdev-bot+sashiko@kernel.org
Cc: brett.creeley@amd.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 richardcochran@gmail.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, eric.joyner@amd.com, abhijit.gangurde@amd.com,
 allen.hubbe@amd.com, nikhil.rao@amd.com
References: <20261204-b4-pr60-v2-5-9e0b5408a68e@amd.com>
 <179651196901.3148.6541276687307414833@kernel.org>
Content-Language: en-US
From: "Rao, Nikhil" <nikhirao@amd.com>
In-Reply-To: <179651196901.3148.6541276687307414833@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0300.namprd03.prod.outlook.com
 (2603:10b6:a03:39e::35) To IA1PR12MB292992.namprd12.prod.outlook.com
 (2603:10b6:208:5a1::21)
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
X-MS-TrafficTypeDiagnostic: IA1PR12MB292992:EE_|DM4PR12MB6638:EE_
X-MS-Office365-Filtering-Correlation-Id: ca27f419-8324-49b3-a060-08df5a0aa29d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261021135927099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261022075727099003|5023799004|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	vN6l3Z/Xt1XmGY4FpDK+8uzQ7piJe/PH1k4LAxUeFB0VCZUsn6gp820vOIae+bbMt7KFeLDoyyVomgSrzspH+tjom4sHE3goVDe2smpIDD3ZitqvzFsq0rSnxs2NVnE4iXZCwKqWV5mHdBY4fbq1WN+Ml6kW4LG2ouioaPiY3EdJ2WhZw/a1xeY84K9Tq0/JmMak4Ux6yTLvdNqxkhnyYo0OMUYmmNpjQIx9V3S5KSCY8vDxqtpPr/1CZeIqtGOTkZk4p1AuK/QreHY7KHcsqFoWYWgr9t7OLdaB8uzvcQqkWMbxjtVVzAc7+AeaeehPoz3VT6eCET6+d1koIXBDyJM1AQJ/k2ezIDsUYvXU7DooQ6rL7Eu1N4l2EOneHFBSVtG/nPQ92LC7eRj6uEvjmYwqh3rKqQ/2zaPMheYRo55rIBTuvnEp304ZPmxUPq/gPFc91bRXpZ8oy2huJTWR6refOPIaW4qDRtb/MnLYfrdBlwX72kneNv4qZQsk+27ywlMpvmPpntwD2TJPeKkdM4PPoW/R11z3cQDkGTOwap7UR1coX4WUQ3xy3/cFK17qQGBjOu1RODCRJLO3eBcgf/fb4P4xuGyf5guXg/Welqci6XiPvvTOsyAUnneLjL/tSd5vzIK6Jby+GojYqO0xYWQmZQCjfcQ00Z2gZXUn5fk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR12MB292992.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261021135927099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261022075727099003)(5023799004)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eHZvZEtucjY4WUtoR09SYW10bGsrOERSMWJnOHFXNUhPYllOMWMySUZtY2Vl?=
 =?utf-8?B?RVB6d1MxSXhzK0NZaThhcXluQXBTYzFmeU9tTjJQNk1CUXdiek5EV2ZJOXZL?=
 =?utf-8?B?ejJlclZCbmdZM1JwZ2lobU13U3VpeWJwUXluT3BsbDZrdFVSZFphUnZPVnJV?=
 =?utf-8?B?QWd4NHZkblJhbjNHMFNLSG9IRE54aFFuU0hRNUtvN1pOTENNVXZUb2tKNE5X?=
 =?utf-8?B?YmFLdmtLc2FrVjNrVmVSTGpvWnhrNmtFZU1zSUg4QkNjKzc1N2wwMWlUSFQ1?=
 =?utf-8?B?ZVN1emJiWmpsVkNTcjVHYmtkWDJTV0VPQjcrSnJ1T2MwQjVlYUpKaDN2MlM0?=
 =?utf-8?B?QWNWYlErSk5mVk9Jc2ZxN2dPUFJkTUtWTEdBZ2U3TVFKZXdGUm16VXFTZk9T?=
 =?utf-8?B?djVGU2VPblhtYlFYQjJzc3hKMTJ3RXU1Vi91cGxRbTEvbHViUkN0ck4zbHYv?=
 =?utf-8?B?TWlzMDNPVWhUSjhRSFcrZ2FtK3BjeDBuZFJKN1djaXU4UkhhZDkzN2hnUFdD?=
 =?utf-8?B?dm1jZ0FHVjc4a0FYdEZnNWlmMitZUmU2REcybitmRnBIQ2EvZFpuZVdTS1Fy?=
 =?utf-8?B?VGdOWDJuSitaU0VIMjB4d1JoNGJHV2lCdXBhSk9BVVlzVEhlSEdjdm9JVjRD?=
 =?utf-8?B?M3JNR05jREZ3YkZvWnNXcmthYlJQQnpxblRMRzV1a2RQTHN0RHN6L0N6ZEdl?=
 =?utf-8?B?c3JHWVg3bXAyNmlncG16dDZOMDhGN3lNeG8rTHlSRzlWZ1lXS01RckFXN1VP?=
 =?utf-8?B?Vko0cVF1ZUY5bVFPdnRSZWtqTzhvQUVCU29YWExNc1AwTTdIdzkrSjNaUmNT?=
 =?utf-8?B?ZUJ1cDBHVzVWeTdpSUxEVXMwQUNBTnpSOS9NeDNZSFBFck02ckdpSHl0YXha?=
 =?utf-8?B?aTcyaGVzK081eGc2NzJaRGxIZDQ4ckhienlnclJlRkMvSzFSYUdBRkFDMktj?=
 =?utf-8?B?TXhvTnBVSnpOWVZDS1ZQSEFGejh2L1FlUmR6VkwvZEhxRGpOcDc4WmJMdnF6?=
 =?utf-8?B?TXNEenVlajllVTNKN0dHMjZkcjBndVlybFNLaERzQ04zcno1cmV5N2crQzNZ?=
 =?utf-8?B?eHFGWFEyMC9UTzFLUzJHK0tLcDlJOUZHZXFENjJkK01SN1lMK1N1NllBU0k0?=
 =?utf-8?B?Y1BYUFZ3OW5OOXRHR3VwbUozdjh0ZHgzSU1IQXQvMzh6OWxwRzdVeWZicXVY?=
 =?utf-8?B?WmxzUU9neTdpbXl1L3dmazlyWFlnM0I3YkNZVHdWcFNjTExJRU1lZVhYZFNX?=
 =?utf-8?B?Uk1HZlJKcnkyNDMvQ2x2c1ZvaUtPbmlJWVkyTDl5RVFmeG5PUCtmaGtGdXZ0?=
 =?utf-8?B?ZDk1RDJmdmNINjV5c2EzcW0rTVJ2UXhXa0wxU3QrN054N2s3MG9obmlYUUlK?=
 =?utf-8?B?U1ZwdytsRGhKU1VBczVrQy9iUEI1ZnNYQThSai9tZ3RmMEF6cjhvQndUVXNa?=
 =?utf-8?B?OUxVUkpvc1AvZmNBN3JkVGdQcmpxYmNRTG5wc2toYnZWMkQ1emx5enBrNjFI?=
 =?utf-8?B?SHhwY0pGSVRwS3orSVpSbksrK1gzd1J5aEh1azJjR2JTcHFId2tDV1N1K3Rz?=
 =?utf-8?B?WVpobGIvdEdCY0RtK3dHZXZTV0hYdHE0eHRQTlY2aUV5WG5BQnZDUlR5Sk1n?=
 =?utf-8?B?M0pJdjljcXJpbTdkWUJ1OWhIVkhvZUoxK3R5cjRHTjVEQmc1Yi9MbFZKSmZM?=
 =?utf-8?B?VDdSaUt2S3FPMSsxeWU2emVmNGxqelMyY2ZneVBoSk41VTlOMFRKc2F2aTVu?=
 =?utf-8?B?RUh6bHE5amhZZ3hsRXVocTRBQW9OY3pQOTBOU0h0VFRBODJXTGlCeXhXVVZF?=
 =?utf-8?B?elpsUzhzL2JCeVZmY1QwblZBdkN2bW9rcEhvUXNCVDZDeU5WRk92RXZtMkIv?=
 =?utf-8?B?VkVPMUI5OUlCeE0yTllEVXFBeDkyVXd6Q2pyMkZOdlcrcTIvU25HYkZsaW9q?=
 =?utf-8?B?Ri9qckJSR2QzM3VucUorWXdidjBOSjVBV29QTy80aGQ2ajRZMVlyM2ZBbHl3?=
 =?utf-8?B?OS9LMEg2Vm96aE12NzdHRStMSVFDU24waDIzUWE0bDkvSmVwckVCRXQ5MzdQ?=
 =?utf-8?B?YkNqQWcwa0pNcTgvTzZPVXV6MEo2bDJQdlJ5SXRFSnhHc2w0Y2tZbkJ0STdN?=
 =?utf-8?B?TzRHMHRyQXlVeG9SQ3VPVlFubWt2Q2Qrb2xmVXJudFNmWDFwelBzYXEwcXZJ?=
 =?utf-8?B?TlFVU2FyRmJRWWVVUi9lcWFRLzZ5RjMyUnIyUWR1SWhjeitxS1c4aGxBTmx5?=
 =?utf-8?B?eWJEeHRNOWxWTHlaTUJWNGY3MFIzUHRWeGVsUUttczhzTHlwaTdLZExNWnla?=
 =?utf-8?B?RVgzTjVNVjBrbkZBK2k0eHQrYVM3OGpCbHhsV1hlL2RudjhKT2JLZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ca27f419-8324-49b3-a060-08df5a0aa29d
X-MS-Exchange-CrossTenant-AuthSource: IA1PR12MB292992.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:49:43.6154
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Uul6T1/BwD12AgXdN6Rs7ltrUK0dWEDYjSGGA2mcEIjHmpnHI7V2R0nRhXm1B0hrKZkGI4R0hOb6JwF2AgDuJQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6638



On 12/5/2026 3:06 PM, netdev-bot+sashiko@kernel.org wrote:
[...]
> [Severity: High]
> The commit message says:
> 
>    Cancel the work once NAPI is disabled, when no poll can queue it again.
> 
> Does that hold for ionic? In ionic_tx_napi(), ionic_rx_napi() and
> ionic_txrx_napi(), ionic_dim_update() is only called after
> napi_complete_done() has returned true:
> 
> drivers/net/ethernet/pensando/ionic/ionic_txrx.c:ionic_tx_napi() {
>      ...
>          if (work_done < budget && napi_complete_done(napi, work_done)) {
>                  ionic_dim_update(qcq, IONIC_LIF_F_TX_DIM_INTR);
>      ...
> }
> 
> At that point napi_complete_done() has already cleared NAPIF_STATE_SCHED.
> napi_disable_locked() only waits while NAPIF_STATE_SCHED or
> NAPIF_STATE_NPSVC is set.
> 
> So napi_disable() can return while the poll is still running on another
> CPU. That poll may not yet have reached ionic_dim_update()->net_dim(),
> which calls schedule_work(&dim->work).
> 
The response to this finding is combined with the finding below.

> 
> [Severity: Low]
> When cancel_work_sync() drops a pending ionic_dim_work(), this line copies
> only the handler's last step. Is resetting dim.state alone enough to keep
> DIM consistent with the hardware?
> 
> net_dim_decision() has already moved dim->profile_ix forward before
> net_dim() sets DIM_APPLY_NEW_PROFILE and queues the work.
> ionic_dim_work() is the only place where profile_ix is written to the
> hardware:
> 
> drivers/net/ethernet/pensando/ionic/ionic_lif.c:ionic_dim_work() {
>      ...
>          intr = &qcq->intr;
>          if (intr->dim_coal_hw != new_coal) {
>                  intr->dim_coal_hw = new_coal;
> 
>                  ionic_intr_coal_init(lif->ionic->idev.intr_ctrl,
>                                       intr->index, intr->dim_coal_hw);
>          }
> 
>          dim->state = DIM_START_MEASURE;
> }
> 
> [ ... ]
> 

Both are right: napi_disable() does not wait for a poll that is past
napi_complete_done(), and resetting dim.state leaves the coalesce 
register on the old profile.

Flushing the work after netif_napi_del(), fixes both.

Removing the cancel from the disable path also keeps DIM from getting
stuck after a link flap, which has nothing to do with the BAR unmap this
series is about, so I'll drop this patch from the series and post it on
its own.

Thanks,
Nikhil

pw-bot: cr
