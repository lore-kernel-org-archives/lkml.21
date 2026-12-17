Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797504807;
	b=4dLtExRjv+87qo8mHR+ahv6R44QguXyWYNUziXRf1RQ/0AEt2E8pSx+uMbRhAZ1MnhHu
	 s3AfpzvCYbbM4WXK+huquAuYmGdQc3tugJIVZeWGlyUzjH/Lh389BF4Kl/qoBByXkczy6
	 68GzrqG+Igkm17ivhyu5EXwK4/6KrPrROKSKvr7ZzFLpfJFRIOiSC+SqSKvmD6dxFSlHd
	 gGNAZIbYwxTGnmlH+EmmrLI14lQB/9R9ofZWLyv0KGWyD/FefrggDEjDX3kt6TnR3nzs4
	 CiScj5t3UzR9tmbUBBI8M9V7lOxI5STzOSPrDE8hSU1epVZ/FA2bmZ+5395YjvSabxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504807;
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
	bh=HQ504t7pQgB8axFWMfa3jz7c1J1+7WJQhE4OnUewJ+E=;
	b=YASBhULlEMxPiA4LBFQUw1Umospr0UgoOeye5OwJQr4bHGjD7kqtIMvOy5Nc70OGXyKl
	 gzY5ea6C4cOrIMU82izR0R+XtWAlYuSvYJZbM4Xk6bUNlJa3dImjYfpZh2KMPhezlYkcI
	 yxXR1D4pXIOWDi4BSJn9JPA9/u/4kkhN+4Kw88OCKEyQ4f2aG/kTQkLZxs7ZbCcILRWrN
	 aqDbIizaKRInuSxOcTBMyR3QnnzqIZVVQ/EhrpkmXJu9wPOz+2BXC0G8NAevh8Mi+xmF3
	 riZ4RD2SpQhVOIn5qh/VSuTEjzi8M7JEF/3VUpXoMQ5NPgczUEwsNVnaW/OhrKszZrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fQOpHf3A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.0
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012000.outbound.protection.outlook.com [40.93.195.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4424606A32C;
	Thu, 17 Dec 2026 10:53:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4424606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fQOpHf3A
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vfKbXjasyqz9cx0cGT58gxJemzCLrnDfFv4rm626/OQ9XXgY2lPoolyOqH2tHGUb/jm8k1J6wEylQ9YIonmerqaSpKfGexhV+hU5v1YIzKGNbH1HgOzdQOlojCUfohBd2Qjhye6+MfCacEiidBf866T+d9AJuTEc4jIzRAM4JnV6jVQRpJ6fq5frDGObqIIFrguhJsRE8zxKOixNzEMlIICr5vjTNpKxvcp38z8iierMCddAkJhracqyOiNREuNmJlH5FTTFfXNyWMTKPcCZJXJ4xtREkcLZ0PW+hQ8YrNA++lg13GufJ7dCgM2iL5LHDe3kiSfibHnL+1CiiWiI7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HQ504t7pQgB8axFWMfa3jz7c1J1+7WJQhE4OnUewJ+E=;
 b=Fnwuy9kHVhIuZXq754260D86/gPrCaJnbNt5NpyfEaza8a9wFh07PIvDef7DfyCXy7JzpMVHzY+sJPJ/8YUM+bxT86Lgyj3DudtUGCuC+nUFEeSJNFT0BtFbgpcVp5hKYSjeGUyjBjnJ+HLpdtDlvqjUeiEwrFFmVv5lxWrh4GwcID/Kzvxa2dtDvsQ/mqOA5kEt4l0RhO84sRgL+CiSH8Z0jUzi98KIS2LR4US8ltCYDl3AUHc21bExtBtqKflY0S/pfUdbQWUaAhcm7WzM5xp4MuGQ2eiZ3Xiv3eYZpjOfkBo/UW+PxKiGXiuBbrYoEoj6lSNcM5Uv8JquYGl4sQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HQ504t7pQgB8axFWMfa3jz7c1J1+7WJQhE4OnUewJ+E=;
 b=fQOpHf3Az8JHpDf6wUIGRHfWZPJCosbADZ/dWsPuLEQN02xwletrjLDg8eQqOwsDwDJ8BsqwKLhzOlQZSCN2VNMFG0PPxM47Nn3OPtYJIERanSFqTROusSJ7XhS/H6z0hQqPqYbxGtEsp6GKQPSm0YVlzgfeac+9Pa7BNcCboGO0T1Pj3o14joJwzvbuah8VO6SuP6NGpx5S7/4f8D25EKZqVKlSuj92RWxhAWUwbmSmAqDIREO9PGLiBOtK/Siu4M0sxbsbw6vPOTLYxlcEvQUBwDlm+Tg5h+FZ9HCNeLW+md2s+95hPQavFksaa+9lOJoRqlVZBHv27u9+UdjCJQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL0PR12MB5505.namprd12.prod.outlook.com (2603:10b6:208:1ce::7)
 by IA1PR12MB8520.namprd12.prod.outlook.com (2603:10b6:208:44d::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 10:53:22 +0000
Received: from BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21]) by BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21%5]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 10:53:22 +0000
Message-ID: <366c5216-bd14-4a77-83c5-385ace94f82a@nvidia.com>
Date: Thu, 17 Dec 2026 12:53:16 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next V5 3/5] net/mlx5: nodnic: Add TX/RX statistics
To: netdev-bot+sashiko@kernel.org, tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, cjubran@nvidia.com, gal@nvidia.com,
 linux-kernel@vger.kernel.org, horms@kernel.org, mbloch@nvidia.com,
 saeedm@nvidia.com, leon@kernel.org, dtatulea@nvidia.com
References: <20261214094222.264902-4-tariqt@nvidia.com>
 <179741428408.3136.18293244547457504527@kernel.org>
Content-Language: en-US
From: Shahar Shitrit <shshitrit@nvidia.com>
In-Reply-To: <179741428408.3136.18293244547457504527@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TLZP290CA0008.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::20) To BL0PR12MB5505.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL0PR12MB5505:EE_|IA1PR12MB8520:EE_
X-MS-Office365-Filtering-Correlation-Id: 613df149-c59a-4ecf-a884-08df5c2bf7ce
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|7416014|366016|376014|5023799004|11063799006|4143699003|56012099006|261009223027099003|6133799003|22082099003|18002099003|261022105027099003|261102123227099003|261026121527099003|261021121427099003|261021135927099003|261028144727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	1qQaqXLgG4x7MCWOhwwLnSiKlmU+CtvUNtcT2twUdA+9iYToOCjzeye92bAENJxH/hs4I5ftdiPZxmASEGlUYaJjdtd8c/EKTJjNq47AML2dcDkUPyUKT6NLI2/i1NisfrAtnhnDPL6W4occXRSAHq+SeWKUr1+O2jAd9DVhPQD2t9IkcL5aCrFFAPgnsrh0+nMfLY5JMIFQqhABbGgkPOomM1O3PcZ11gcOZWts1SHMg5sPtTRuZSRJu/AYlvaEShcDwb1GqWsa7NAEaU/lT+LD9OiiVWZHwG9sf8Za7n3fAGQeIwOWDNRzcQes5XK/N3zK/B92hmb1yBxjbdYAYmJvQyEbigEEmSRggKrP8Q4mBVuhyd3F47gw0Jz444B0fbs7vcuW6uyYzlxSPOA2RTMt6ucMR95s0iDCcPvm7EBd6OQG0//pHs0wZfWwAO3tWB0jzwMpOtCRVPRPO/M698YXOx08JmE81YaDrGWAmlBYRh40ecyj1ULy6UzCSQjIKjzwWSmJ2ffuHMktmrrGg2DRUh4ZR3UMmF0774oGuS2dDuLIOA5/47P6+IfNs1m5xfZF+h6UftxPzBo6PjYcQ0JR5wo8Y2xeA7cKyJMO2mgxu/FzJ1kdmEyEDILG3vtb+VNEuZGyIeMalHwuTzf9AryB7dfOfnDZNc+FRLjPSwc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR12MB5505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(7416014)(366016)(376014)(5023799004)(11063799006)(4143699003)(56012099006)(261009223027099003)(6133799003)(22082099003)(18002099003)(261022105027099003)(261102123227099003)(261026121527099003)(261021121427099003)(261021135927099003)(261028144727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dnVsRk5SKytNRDYrY3VCQ0NLZTNaN2tia0duMXRva1kyTkllTUoxc3IreWN2?=
 =?utf-8?B?ZC9PWWVuRXJtaEVuSnlRRlNmdElPay84Z2x1RmlpKzZyNEYvbmM2UHE2NEpU?=
 =?utf-8?B?VlQ4QkNPSm43elNZOTdpNEVucjFSK0VrbXNZSW11YUtmK3hpejRTTlZLUExk?=
 =?utf-8?B?YkxOOXgxSis4OVVlNERPZnlwQnQ4SmNXY2drNG5QblphRi9Fak5nQnVMRU5Q?=
 =?utf-8?B?VG5sclNVVjAwbDlCbXZGOXJpRTlQVkRTV1RxRlpGU0RuVll2Q3UrVkkyWmtu?=
 =?utf-8?B?SHVzWHduNkQxZTFKaXQ2QytobVo5UHlnUzY4ckxZM3VkbEFKWk5mSlZBOHA1?=
 =?utf-8?B?cXpGcmR4SGt4UVNwQVl2aUZsUDdHTEluN2ZKakF2MTdyOXpoc05aRTl1dExn?=
 =?utf-8?B?Vmh1cVB6dG5Sdlk5OHRVUElqZFJxS0EzckIyeEd3elA5c2ZmWExUUzRPMHF2?=
 =?utf-8?B?UEM4ZTh1Q2Rwb29NVkRtR3BjQkNIWCtrUWlDekJ2YzAvVXJnRzdaN3huVHhX?=
 =?utf-8?B?NGRMQXM1SDdWcWhvUmRTVlh0VWxIbkU4MjRaTnNUMklHckZpYkVBTms0aS9R?=
 =?utf-8?B?dS91ZUl6OEI0dGtXLzFtbWN4SlZkOEV5WUFvNnRJNlovUkhWOEt3T21Bc0lH?=
 =?utf-8?B?UytQOFAwR05NT1ZjOE9TOHFFb1U3Y1VLdXY1aktuZk5JaTVGL0w3bkxoZ1g3?=
 =?utf-8?B?OXNqNkVtWXBESUFuRUNFRHVCZUg5Nks3ZnliWVI4VWttN1hLeXRESmdqMjcz?=
 =?utf-8?B?cW1sc2l4MUlLdWh0WkRGVXN1MDVCSWw1VUhaaDhRdzVQejZUQzdPbHJBZXly?=
 =?utf-8?B?Z0lLZVR5bGM2cDlCdG5tWTJySVVjNzcwb2dTaWhucDNwdW9OQnNsZjhSdmpa?=
 =?utf-8?B?RE9HWUVtRk14KzEwdTlXNVdWM2dBeEtWamtCYVF6cGR4YzdUNG81QUZhb0Zk?=
 =?utf-8?B?SXBKRTdoZXE4VlNodHczUEpNTjU3Ri9kaWZGa3F4dGNFcGJ5c24vRGphTHho?=
 =?utf-8?B?MzdSb0ZESEwxd1E4OU9FNXdmenVPdWZXMXZOb1NERlhUeXMzMlZNVmc4d2Rx?=
 =?utf-8?B?V280b29NZUFmWTVsdjMxMWl6VnVhbExSdmE3bVM5bldQYmNsbU5jbzNmYjI3?=
 =?utf-8?B?UE1pMmFnM0Q2VjBaL2J0TU5RSGlTNDBZY1FhWmpyT2J4NG1naWJKQlArdUlV?=
 =?utf-8?B?S2VJdi9MRUswYmtzUFEzZERHTEdlaHNWYVlUVmo4MFlCbUQzQjViSEpTZFl2?=
 =?utf-8?B?MGJub1hjM2s2UDFiaXBZUVgzQ0pDZktFS1ZYOWdlT05EZjgyWWxkRDVXRFdt?=
 =?utf-8?B?R1JwL3hFZWhxMWVEOEthYUpjT1ZHR0dmN1pDdHBwWnVSOXp4b215RmNmSVcw?=
 =?utf-8?B?MDZGVlVyemZmV29yQk1XMHFrV2tFaVA5RDNMZVU5cUVhenpQYk9mWS8ya1ph?=
 =?utf-8?B?dittcUdxdm9Ca1VYaStsQXF0MTM1RS85MERSM3RvUkE4c1I0K1ZMcXgxMlFz?=
 =?utf-8?B?ZkVOczNRbHZxQWtHZ0dNclFSRnd6SVJaWXJVOXRuejBkV0JCcitKQXo2SWRw?=
 =?utf-8?B?eTNzdDF2aElsUUdKV1hrS2Y1Q3ZQUFVueFJhTHI1a3Z1QnVpQStCaEpKQURk?=
 =?utf-8?B?L2JOM1VYY2VBaGxrS3UzZ1JGVlZoaTBLTmllNUttOStTMVY1ZGFBa2Z6QTZj?=
 =?utf-8?B?cU42OGkzRWJodk1CUlFsRjlXR1BMTjlTVTdJTENHS2hvRVBocWJoSnJBaXda?=
 =?utf-8?B?M1I4T1h6TGZRc3pXMDltalR6WVdZRHk2RFpaQzI0SzUvc0tpTnZTZ3VMcEhY?=
 =?utf-8?B?dEhLWVNzbEluNHRBNldkc0tKRU9UOXlTKzBxYis3aXc4cjRmSGU1enRpYXZk?=
 =?utf-8?B?aEpaRSs1SjRCcldwd3VtZXYyL1B2SUc4c0UxZWgvamRSRnpmRWowSFRNVENE?=
 =?utf-8?B?KzBRcFRyZFZLd0JmMzN1aDNKNzA5dXJZNmVwSGthYTJJa29hdXQ4b2xNVlBx?=
 =?utf-8?B?eitxeHFxY1FTOUw4YnBPVVNPODN0OEZWSW04eUczNG12L0RNUkg5UlZ6SlRw?=
 =?utf-8?B?UU40K0EvVFNFd2Y4bEZzZHFYckJzNVB5NXZFWDd5VGRkMzF6N0lOTGxSRTVK?=
 =?utf-8?B?Z3dNdkJCajlrRzlwejl0RTZLNng1ZGZLc3ZuZXg3b1VjMjVWTFRLOUlEbStn?=
 =?utf-8?B?YUhmZjE5b2M2cXRWUzhlN3J0bEtrYUlUMk54Y2NQTW5EWFhmMzVuMjFkQlpP?=
 =?utf-8?B?WXpFVFpscDhXK0g4QlQyTDF1WnVKR1hob3dCV1RlU3VnZXdBY04rN2ZLYmNJ?=
 =?utf-8?B?UElNQUVHQjd1a24zc3NTb2hVQ1Nvd3U4OXlacURhUFo4ODd2V0NsQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 613df149-c59a-4ecf-a884-08df5c2bf7ce
X-MS-Exchange-CrossTenant-AuthSource: BL0PR12MB5505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 10:53:22.1677
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4IJW5zrt0lWrkEmZIJYWB3Suj9fMcfHyaG54xviMUJfjEDx75qg1wqdyyxvIUfFBsVAxpLxmiJ0cmbtzQnasVg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8520



On 16/12/2026 11:44, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] When the device returns a send-error completion, the driver
>   counts it as a successful transmit and reports nothing as an error.
> 
> --
> 
> net/mlx5: nodnic: Add TX/RX statistics
> 
> This commit adds TX and RX packet and byte counters to the nodnic driver,
> plus a TX drop counter. The data path updates the counters and
> ndo_get_stats64 exposes them.
> 
>> diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/en.c b/drivers/net/ethernet/mellanox/mlx5/nodnic/en.c
>> index edb30a1b80b50..d1060d3fda63e 100644
>> --- a/drivers/net/ethernet/mellanox/mlx5/nodnic/en.c
>> +++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/en.c
>> @@ -85,10 +85,15 @@ static void mlx5_nodnic_handle_err_cqe(struct mlx5_nodnic_cq *cq,
>>  
>>  	if (opcode == OPCODE_CQ_SEND_ERR) {
>>  		struct mlx5_nodnic_sq *sq = &priv->sq;
>> -		u16 sq_pi = mlx5_nodnic_sq_get_pi(sq, wqe_counter);
>> +		struct mlx5_nodnic_tx_wqe_info *wi;
>> +		u16 sq_pi;
>>  
>> -		mlx5_nodnic_complete_send_wqe(sq, &sq->wqe_info[sq_pi],
>> -					      napi_budget);
>> +		sq_pi = mlx5_nodnic_sq_get_pi(sq, wqe_counter);
>> +		wi = &sq->wqe_info[sq_pi];
>> +
>> +		mlx5_nodnic_sq_stats_inc(&priv->sq_stats, wi);
> 
> [Severity: Medium]
> Should a send-error completion be counted in tx_packets and tx_bytes
> here?
> 
> This branch handles OPCODE_CQ_SEND_ERR. The syndromes decoded for it
> (LOCAL_LENGTH_ERR, LOCAL_PROT_ERR, WR_FLUSH_ERR and others) mean the
> device did not complete the WQE.
> 
> mlx5_nodnic_handle_send_cqe() uses the same mlx5_nodnic_sq_stats_inc()
> helper on the success path. The helper does:
> 
>     u64_stats_inc(&stats->packets);
>     u64_stats_add(&stats->bytes, wi->num_bytes);
> 
> mlx5_nodnic_update_sq_stats() then reports these as tx_packets and
> tx_bytes. Nothing ever sets tx_errors.
> 
> mlx5_nodnic_tx_build_wqe_ctrl() posts every WQE with
> MLX5_NODNIC_CE_ALWAYS. Once the SQ enters the error state, each
> outstanding WQE gets its own flush-error CQE.
> 
> Could one hardware failure then add up to a full ring
> (MLX5_NODNIC_RING_ENTRIES) of packets and bytes to tx_packets and
> tx_bytes, just as transmission stops? tx_errors would stay at 0 the
> whole time.
> 
> The rtnl_link_stats64 kernel-doc in include/uapi/linux/if_link.h says
> tx_packets counts packets the host successfully handed over to the
> device, and tx_errors counts transmit problems. Would it fit better to
> add an error counter to struct mlx5_nodnic_sq_stats and report these
> completions through tx_errors?
> 
> The commit message mentions "TX drop accounting", but sq_stats.dropped
> only goes up when mlx5_nodnic_tx_write_wqe() fails in
> mlx5_nodnic_xmit(). On close, mlx5_nodnic_sq_free_pending() frees the
> outstanding TX SKBs, and those are not counted as dropped. Is that
> intended?
> 
> The later patch in this series, "net/mlx5: nodnic: Add health
> monitoring", does not change this. The SEND_ERR branch still calls
> mlx5_nodnic_sq_stats_inc() at the end of the series.

The rtnl_link_stats64 doc defines tx_packets as packets the host
successfully handed over to the device, which doesn't imply the device
later transmitted them. Completions with error are still such packets,
and mlx5e likewise counts every posted packet regardless of later
errors. I clarified this in the commit message, including that packets
still pending on close are freed uncounted, and replaced the misleading
"TX drop accounting" wording with "count TX packets dropped in the xmit
path", since dropped only counts xmit failures. I'm not adding a
separate error counter for now.


> 
>> +
>> +		mlx5_nodnic_complete_send_wqe(sq, wi, napi_budget);
>>  	} else {
> 
> [ ... ]
> 

