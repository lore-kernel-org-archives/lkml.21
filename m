Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797504861;
	b=tqybaCxibfbA8VsdP8xiIJiZkkKXH7sz807P1z8+nEKhcZbNwYfJdKTIv30WhR/qzlB/
	 DR/DQOi23Xqt82bIVRgle/Dp/n6QWtV+mVknQAZ1M/y/RXFyXWoaXHRJbo3ov/mdONlIj
	 BQvxKDfG+F89Ys/mqin1XwjtekrpC5meKoZ9hTue7eUbrVoLW2LrgFNIEnQzb6i+HBfQH
	 4IXfejchsHnU8H1aqMqAwaiwsn7/dX5j5ll7pH4+o3sVaLsM14Ybelvt6qcuKDQn6sJ3q
	 ycGruMgV6PXiN3rVX0TDPHBsEeTQ02aiDW8y5OqVzlvgDi01G0QAIV6xS1KwlX4CdPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504861;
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
	bh=MJ0j7oiCuDI0OlU8nSVkDSldjM2EhtGs420iGHT/o/c=;
	b=CKl6huAnj1A1Xqd9Z5wCGcUWjLVEGyxusgnnYjiSkszP+egc8uqvlMNAw35fwv0I1wrL
	 plQVIBCPVMCmqynGvVnzu9xukSKq++y3+KmQIGsH61WKGkMDxy8LmBGoTu7edqcdNV+Fn
	 OGwjY0OFj2EJwObjoXXS27+BgdClS5zR8sFQl+IrUi6LCTdpyGb0SjlIERzZCq+4pl4NU
	 2UIkWsrXTQOmZKtmvC6GuesuhAi3K1CdVX96W4KbW4MATW1XIRmPIUrkmPMrYLGGKr1e8
	 xWt5dlhhr4PVcgdlwF906mvokNI0x76024B5iv2nRupyOZbA6P/g7AZT6B847K/SZGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gW33N2CW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.70
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011070.outbound.protection.outlook.com [40.107.208.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BD50606A31D;
	Thu, 17 Dec 2026 10:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BD50606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gW33N2CW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ENm07fu6MrNC36LjN/wyokcIgz5srNL/VnhgZqU47zPxxH06U6DaWxe85jdmSaNmPQoOXW4rIbeA0fMazc+XOXmkPwOOPv/TdBYJ2IirZbVpUSfsDdk3gH8tzxZvpOQ+Pxk7DNrTqB0JNQH1zAEKfw7Xwrc3HMTfLrpP4RultqLin1G2zFotpgEjeGEETBiJj67XSkyh9OQAHXrgoicdp+k+bYUeh1/0FjE3c65is0/2vANh6ut0BbtfmXDKtTADSLdJiH0wWvzGRu5ERIMUkAnLo6mseBoA5a8kOraMqT7xWCJSc0V6gW0SArefE42eUblmABCD4FIEPzxrQmh/CA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MJ0j7oiCuDI0OlU8nSVkDSldjM2EhtGs420iGHT/o/c=;
 b=FPmPtvm0uB7BosTFIMSi3Yh9R50o3CV5LRCiJhoGlkFqlPsGlJBaLr4+tXPu7bdQJNwxaudHpEC5epI7DtqyQRrb5Wee1+KwvABjFwU+bQ/YNUzKH32BfEUa3iR9G2fFl1rfKj5nsH7Z4TXwQLKH21OBmyZigy0mgIy2+AS0nXDPhp20qz0UWZCG8CpPSXCoAhRAMUm9ylBxdi6r0Nw2/jBMuNn1UzAM3dVY2LvA0GH8nXQBalvVQMV6NcRpHGDTHH67eW5mSpu7pD+SBMuZGEXq4K26mpXuhchQTQXfPuqex2dxcHj885GCEQljFhMVsX7JeY+VanxjixjQ9E3n9A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MJ0j7oiCuDI0OlU8nSVkDSldjM2EhtGs420iGHT/o/c=;
 b=gW33N2CWVOBKTYQC9aAKy8YUuAbizudNVOEWf8db2HNJYcaJlG98Ttrz6APy0leeKq8VYgif9vxeLvkr1ZU82msrX9QkbvD/Rso56bBrtuAFbAmObX6qBOmqcv0XDmt13MTPU/k5QggPMBToPyBo77II2/ZFjtlScGnS05DOOHqO6v1GM4cJ8KRNK92CcNLLu1RuQrcCS8FrNnlBnUtX7fnsyZ/65/zU4pcnfoumClTJ/bXzHyaHj2ggnXlB9P63QTXVEop1WSph8A3gXQDzPbyS5WDGlqC0XNXAc21yDAtFK0QZLmW3b2lb2TIE0/de0ET8Hc/gXkmEf/xPolbh6w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL0PR12MB5505.namprd12.prod.outlook.com (2603:10b6:208:1ce::7)
 by IA1PR12MB8520.namprd12.prod.outlook.com (2603:10b6:208:44d::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 10:54:17 +0000
Received: from BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21]) by BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21%5]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 10:54:17 +0000
Message-ID: <57814ccb-93d3-457d-993a-66f9d9838a94@nvidia.com>
Date: Thu, 17 Dec 2026 12:54:12 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next V5 5/5] net/mlx5: nodnic: Add health monitoring
To: netdev-bot+sashiko@kernel.org, tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, cjubran@nvidia.com, gal@nvidia.com,
 linux-kernel@vger.kernel.org, horms@kernel.org, mbloch@nvidia.com,
 saeedm@nvidia.com, leon@kernel.org, dtatulea@nvidia.com
References: <20261214094222.264902-6-tariqt@nvidia.com>
 <179741428574.3136.7245570161047477687@kernel.org>
Content-Language: en-US
From: Shahar Shitrit <shshitrit@nvidia.com>
In-Reply-To: <179741428574.3136.7245570161047477687@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TLZP290CA0006.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::16) To BL0PR12MB5505.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: f937902b-510e-4ad3-222a-08df5c2c1894
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|7416014|22082099003|18002099003|10067099003|261022105027099003|261021121427099003|261026140227099003|261021135927099003|261028144727099003|261022075727099003|261026121527099003|261102123227099003|261009223027099003|6133799003|11063799006|4143699003|5023799004|56012099006;
X-Microsoft-Antispam-Message-Info:
	G4o1CX39aCt5ewVUl7EgAGDL4nSiN08+qQUgPxS0xSYk7mKGdOwGrDXH9fKvJbXpzidNH3Bcyuzqev6vafeGi5SV3giO7HJJy698771ERqV3WYHl3Q3ecOvzgum97aBGcMysKQ0z/TBbG6oFcfEp3vAZWpKZc3P1iGU/9d12Xf30IsoCDMRuhbLafOIaU0IpI0a858GNxsn+GMbbcF3gx3TUqjbE2k+uLh83NC/ygbwMXai2ORAQuiUr9MDj9hJa3Gf0QzNig2UGzQUBCaRkZA+1fPG1oHL4DNjJTVikHHvVzXfZGzyQyli2Z1ZLZ5Njdb2dy3VTD/Rk+r8Hb/8gYG6SDnXDRpcRvLz1KrfUiUAwhrUvH/gdO7lx33h4E4eIQAeKwveVjQPs5Qk9G+iAke1HP0REXHqR5beLWOGPvaUGd4HuNYkGJonEM7+MdcA6WU3mJX6LQI8cJlzzQAI3dofqE4IbebqrQ3nyc7LUhwJPO35xv/D522ruQ0V4lxkbgKLM2S8b2MCnpq5VlK8mBl58G+V4QRQmk7tbko/USwq+bJQJj+4ya36uk7F8Nf8oha63F738IvaFvoLwmrazNiLt7e0l675peckAPqYR6E8JCxbaJEDddJNHQGZRdTk128PK5VdgWA3Y/PGhtZOtrPBGIZPpDnEOouNJlt6SB4E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR12MB5505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(7416014)(22082099003)(18002099003)(10067099003)(261022105027099003)(261021121427099003)(261026140227099003)(261021135927099003)(261028144727099003)(261022075727099003)(261026121527099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(4143699003)(5023799004)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TlljQVptK25wUnhRcXQ4aWNWMGFSTWVqcExwSk1la1QzNWVEbGxYY2Q5anNm?=
 =?utf-8?B?d25aRW1RYXRDQmx6c1JpWVRyNkcydFF4VC8vZnNRSWg4SUovZVY4Q0VtNkYw?=
 =?utf-8?B?NGZ2WGhMWno2QlNyZ3VOTjJueTlXSlh5QkNIMExURjZtSXVPYUI3OWRxaEtE?=
 =?utf-8?B?OWFsVVI3WERsUy9NRStTWmlRM2Z6N0VnSFNpN3ltY3NDY2ZDOE5iVGlVMHk0?=
 =?utf-8?B?cDdXTVhHRHdCNXp4NExwUG0vMWVCRXFscU8yWW00ZW45WlBhbXRxTUlnUjVq?=
 =?utf-8?B?V1FpY2xmWFI0ODJVTG1IeFdXSmh4QjZhS0k1czY5SEd6dk5BM3RRTHZ5OWdP?=
 =?utf-8?B?a2lkdkJkcWcwTncvN1U0NGlrWVlTZUEyK1ZIRkZSMzhvR2VMYmFBd3NUSG1x?=
 =?utf-8?B?MmQ2QTdRR1U5bkR0Z3RCT0tDL0thM1FlRjdEQWkwUzNVWEVXNjZUVWlRb2p2?=
 =?utf-8?B?YlFlZDJyL2Qwc20yeWVVSWJaQXlzUFIyYkdBQlR1SVlialhWOXlFU09QNExl?=
 =?utf-8?B?dW12c2xiYzlDU1NRRGdJU0hRS2w3cFA1RkpxWENyajh2SUc4dVY4bzQ2K25v?=
 =?utf-8?B?ZHc2NjdORHNWbWx4NmEvWGpqN094NzVINi9KM1paMVcxdEVMRjloQlMxQ040?=
 =?utf-8?B?U25OTE10c1d2QmVoY1hBRWl5RXUyQnFibWhrREc0YXlKRytPK04vd2c0V05I?=
 =?utf-8?B?ZGJJemdsdDFMYUNUR3VJeWhxMTd2Z3NiV3FrY2N3dnpFWnVhV0V2cytXU2NQ?=
 =?utf-8?B?K216ZFBmV1lVeVZQRVRyUmFtZTFEdDJaSldvdFp1a1VHNW5CU0l5WFVoTW5v?=
 =?utf-8?B?c2xrdUhaeFBDYlAvc1VubFphSTJSaVZwK3BnSVZiZSt1QmkxejNhTzlSV1dI?=
 =?utf-8?B?NUdsOXlPODRHNEdpSmVZVklsU3ZsR1ZrMUNvTHI2eXhjVVhrRE5rWDJyS0Zm?=
 =?utf-8?B?V3NMM1UxdElFenc3S1hlSTZnbFo3akpabk5xem90Mi9USkF0VUFDbDhsSlpw?=
 =?utf-8?B?ei9IQ1VJZG9LdlVCS3NwUkFTN0FmaEprcG13NFlIeHhaeTBmZ1F2R1k3ZEhD?=
 =?utf-8?B?UmE5RDVEb043NGJtLzJxZjRBSDBuKzVaYmVrSVBTKzlBd3U4UEs0dDI4RWgy?=
 =?utf-8?B?N3hXRjJ6Y0RmZzZ3UnlwL3RuREZKWGxONUtUVjUxN1JlZjVCaEVuV1N4bmJM?=
 =?utf-8?B?UFhGTlFtZWpmV1BpRm0zbW5kb1FTWWw5bmpiblgxM2N3bnFvQm1NMGR0VDRD?=
 =?utf-8?B?RzZka2NqdzdHZ1A5MGhDSlJRSkIrNDBWVkxoV0ZLUTVxRmNYRThIc3JvOXFL?=
 =?utf-8?B?NmFWYm5yQWdPZytWekxvR0dnWmVtZm9sRGM3aDBJc3ZKcmJZNUJvNEs3V1d4?=
 =?utf-8?B?eU9HdjVucDlMZWZHZ1VGZXcrZ0xMNU5CUlpzYlc5dHFDanViblphdkl1MTU3?=
 =?utf-8?B?NVAydFpRQXp3NXRmN1hrSHk5R25XeTVPL1MvYU5Sd3hVenpZTFc0ZlhtV3N2?=
 =?utf-8?B?K3R5dW04OFNsdzF5QldOZ1ZUeXRaMDhrenY0eXU2dk5JRldjVmZxNC8wdmxD?=
 =?utf-8?B?d2ovZmV3cXlUWko2Kzc2QVhVaktialVobEpESmNWMUhKQUdIcnM0MFQrK0l1?=
 =?utf-8?B?RjUvVVV6ZzJLa3JsUlNIMWNiZWowN2lNQ3lsVkw0bmRMaE1GN2d1anRXOHBh?=
 =?utf-8?B?dFhMRmt6WThZS1BsRU1Vc1VHcHQ3eFlkWVNTTndvVG9OUlhUZ3hONjFCL3Nl?=
 =?utf-8?B?N05WaGlndzJiYTNiZi9rNnhPY253S2picDA1WndSV1JGaFN6Z2d5eGRFSytS?=
 =?utf-8?B?dVVLV3lVWTlVMEE4RGZabjk1b05LcXZjVUFYZy92eSsrNVlhUFVTY09PWHFC?=
 =?utf-8?B?NksyR1REM1QvWTlNdnN6UG4zTDlUMWkrckJpbm1OYzc0OE0xN3VzdjR6SzJs?=
 =?utf-8?B?Y0RSaDc2NjBhakJlbGwvOW9aOVVZVVFyZ2pBVzhyeHh6ckJzK2QyWEdPYWxw?=
 =?utf-8?B?eGpPek91dGVGWmVPbENvMktkWFNIY2cvN216L1VnazJmNmNZVS9vRUVWVDc4?=
 =?utf-8?B?MGRjMUs1Z0hRWVQ1dXQxYndJUTJMUEViK1VISzBoVExHUUszbC9JN3BqaWVj?=
 =?utf-8?B?a1lEbjNMS1NDYlhYK3h5dXhseUtsQTVJQ1VDS2FtRU9yQ2NnVnZGSlBqNlE0?=
 =?utf-8?B?SDNQdG5XclNROXJwWjNmdTNoam1sN2x6V2EvSkQ1c0JkVWFpZ0lmVUhqbS9q?=
 =?utf-8?B?U2hjdXkzMlJFYkN4ZGhWUU5iNnVQSnMyZWkvcjh4Y2UxRmdsV2pZVXNBOWlN?=
 =?utf-8?B?dXZMWGovbnpMcFo5WE9zOG1CaHMxZHFRUnRtcjNybFpQZEQxdGpjQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f937902b-510e-4ad3-222a-08df5c2c1894
X-MS-Exchange-CrossTenant-AuthSource: BL0PR12MB5505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 10:54:17.2703
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PCrzD7vVhBA3V32t41FYZMAsDoJHnxNkAfCIrpIXpT1RbsmmTnSR43Dt5zmtqnA38erkvXG+ssM0PhsKp8p0SQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8520



On 16/12/2026 11:44, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 3
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] When the new health poller finds a fatal condition, it only
>   latches a software flag.
> - [Low] The stall detector reads a register that the driver's own NODNIC
>   init-segment definition does not describe.
> - [Low] mlx5_nodnic_print_health_info() in
>   drivers/net/ethernet/mellanox/mlx5/nodnic/health.c dumps six dwords…
> - [Low] net/mlx5: nodnic: data race on dev->state in
>   mlx5_nodnic_probe_one()
> 
> --
> 
> net/mlx5: nodnic: Add health monitoring
> 
> This adds a timer that polls the firmware health buffer in the NODNIC
> init segment every couple of seconds. It looks for fatal sensors, health
> counter stalls and syndrome changes, and logs the health buffer when one
> is found. On a fatal condition it marks the device as being in an
> internal error state, and mlx5_nodnic_open_locked() then refuses to open.
> 
>> diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/health.c b/drivers/net/ethernet/mellanox/mlx5/nodnic/health.c
>> new file mode 100644
>> index 0000000000000..a2038eea9717f
>> --- /dev/null
>> +++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/health.c
>> @@ -0,0 +1,303 @@
> 
> [ ... ]
> 
>> +static void mlx5_nodnic_print_health_info(struct mlx5_nodnic_core_dev *dev)
>> +{
> 
> [ ... ]
> 
>> +	mlx5_nodnic_log(dev, severity,
>> +			"Health issue observed, %s, severity(%d) %s:\n",
>> +			mlx5_nodnic_hsynd_str(synd), severity,
>> +			mlx5_nodnic_loglevel_str(severity));
>> +
>> +	for (i = 0; i < ARRAY_SIZE(h->assert_var); i++)
>> +		mlx5_nodnic_log(dev, severity, "assert_var[%d] 0x%08x\n", i,
>> +				ioread32be(h->assert_var + i));
> 
> [Severity: Low]
> This loop prints six dwords as assert_var[0..5], using the full mlx5
> struct health_buffer layout. The driver's own NODNIC definition marks the
> first 0x100 bits of the health buffer as reserved:
> 
> drivers/net/ethernet/mellanox/mlx5/nodnic/nodnic_ifc.h:
> struct mlx5_ifc_nodnic_iseg_health_buffer_bits {
> 	u8 reserved_at_0[0x100];
> 	u8 assert_existptr[0x20];
> 	...
> 
> Every other field in this dump is at the same offset in both layouts.
> 
> Do these bytes hold firmware assert state in NODNIC mode? If they do,
> should nodnic_ifc.h describe them? If they don't, should the dump skip
> them so that reserved bytes are not shown as assert_var[]?
> 
> [ ... ]
> 
>> +static void mlx5_nodnic_poll_health(struct timer_list *t)
>> +{
> 
> [ ... ]
> 
>> +	fatal_error = mlx5_nodnic_health_check_fatal_sensors(dev);
>> +
>> +	if (fatal_error && !health->fatal_error) {
>> +		mlx5_nodnic_core_err(dev, "fatal error detected: %s (%u)\n",
>> +				     mlx5_nodnic_fatal_error_str(fatal_error),
>> +				     fatal_error);
>> +		priv->health.fatal_error = fatal_error;
>> +		WRITE_ONCE(dev->state, NODNIC_DEVICE_STATE_INTERNAL_ERROR);
>> +		if (fatal_error != MLX5_NODNIC_SENSOR_PCI_COMM_ERR &&
>> +		    fatal_error != MLX5_NODNIC_SENSOR_PCI_ERR)
>> +			mlx5_nodnic_print_health_info(dev);
>> +		return;
>> +	}
> 
> [Severity: Medium]
> When a fatal sensor trips, this branch sets dev->state to INTERNAL_ERROR
> and returns without re-arming the timer. Is anything else meant to act on
> that state?
> 
> The only place that reads it seems to be the new check in
> mlx5_nodnic_open_locked():
> 
> 	if (READ_ONCE(dev->state) == NODNIC_DEVICE_STATE_INTERNAL_ERROR) {
> 		netdev_err(netdev,
> 			   "Cannot open: device is in a fatal error state\n");
> 		return -EIO;
> 	}
> 
> Polling starts after register_netdev(), so the interface is usually
> already open when this fires. In that case:
> 
> - the carrier stays on;
> - the TX queue is not stopped and NAPI stays enabled;
> - dma_en/network_en and bus mastering stay set, and the ring addresses
>   are still programmed.
> 
> The driver has no ndo_tx_timeout. Would traffic just stall without any
> report?

This series only reports fatal errors and does not recover from them.
The one behavioral effect is that open fails with -EIO afterwards, so I
described that in the commit message, including that an already-open
interface is left as is and the state is permanent until unbind.

> 
> mlx5_nodnic_close_locked() and
> mlx5_nodnic_remove_one()->mlx5_nodnic_dev_cleanup() do not check the
> state either. They still do the VSC disable_port handshake, write
> nic_interface=DISABLED, and call mlx5_nodnic_wait_fw_init(dev,
> "teardown"). That call can poll for up to MLX5_NODNIC_FW_INIT_TIMEOUT_MS
> (120 s). The wait was already there before this patch. Could the new
> fatal state be used to skip it?
> 
> Nothing clears INTERNAL_ERROR once it is set. mlx5_nodnic_core_driver has
> no .err_handler, there is no recovery work, and
> mlx5_nodnic_start_health_poll() only runs at probe. After a fatal event,
> ifdown/ifup keeps returning -EIO until the driver is unbound and rebound.
> Is that intended?
> 
> The commit message only says "mark the device as unhealthy on fatal
> conditions". Could it also say that ndo_open now fails with -EIO, that an
> interface which is already open keeps running, and that the state is
> permanent?
> 
>> +
>> +	count = ioread32be(health->health_counter);
>> +	if (count == health->prev_counter)
>> +		++health->miss_counter;
>> +	else
>> +		health->miss_counter = 0;
>> +
>> +	health->prev_counter = count;
>> +	if (health->miss_counter == MLX5_NODNIC_MAX_MISSES) {
>> +		mlx5_nodnic_core_err(dev,
>> +				     "device's health compromised - reached miss count\n");
> 
> [Severity: Low]
> This patch adds the first reader of dev->state, the READ_ONCE() check
> in mlx5_nodnic_open_locked(). The store to dev->state in
> mlx5_nodnic_probe_one() is still a plain assignment, though, and it
> only runs after register_netdev() has already published the netdev.
> 
> Once register_netdev() returns, userspace or a NETDEV_REGISTER notifier
> can bring the interface up. mlx5_nodnic_open_locked() then reads
> dev->state under rtnl_lock, the netdev lock and priv->state_lock. Probe
> holds none of those when it writes dev->state, so the two accesses are
> unsynchronized and KCSAN will report a data race here.
> 
> In that window dev->state is also still 0 from kzalloc_obj(), which is
> not a valid enum mlx5_nodnic_device_state value since
> NODNIC_DEVICE_STATE_UP is 1. Open only compares against
> NODNIC_DEVICE_STATE_INTERNAL_ERROR, so nothing breaks today. Any
> later check for NODNIC_DEVICE_STATE_UP would see a registered netdev
> in an undefined state.
> 
> Could the assignment be moved before register_netdev(), so the netdev
> is never visible without a valid state? If it has to stay here, should
> it at least be a WRITE_ONCE() to pair with the new READ_ONCE() readers?
> 
> [Severity: Low]
> mlx5_nodnic_start_health_poll() takes this register from the full mlx5
> init segment layout:
> 
> 	health->health_counter = &dev->iseg->health_counter;
> 
> In struct mlx5_init_seg (include/linux/mlx5/device.h) that field is at
> byte offset 0x1010. The NODNIC init segment layout,
> struct mlx5_ifc_nodnic_iseg_bits in nodnic_ifc.h, ends exactly at byte
> 0x1010 and does not define a health counter:
> 
> 	struct mlx5_ifc_nodnic_iseg_health_buffer_bits health_buffer;
> 	u8 no_dram_nic_offset[0x20];
> 	u8 reserved_at_1220[0x6e60];
> };
> 
> Does NODNIC firmware advance this dword? If it does not, miss_counter
> reaches MLX5_NODNIC_MAX_MISSES about 6-9 seconds after probe on a healthy
> device, and this error is logged. The counter stall detection described
> in the commit message would also not work.
> 
> [ ... ]
> 

