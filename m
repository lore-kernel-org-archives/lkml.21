Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798005655;
	b=ZexZ0xDGgVVPrKOY12N6Co6x3j1TyL7sQ2H577prZ8ArxQ4ovRerdE2W3IGmXCUM8vjT
	 +BoPKgblsd9Jyxvb/zMtXSKRVt7dCB1BMLEwTiEF44gOQ0g5rkRjvSmAq6dBjj2tq2OQs
	 h5Zf1+CCiPFnaHMCHXVUQRew5fj/DvD0H7hKmaS9QV30btcCcNVGKMnUgygJ3z0eImXCM
	 mXiYzY5JoccSncy7YmoRDWbhMATIno9CCBejjM2yNQ12QIjMedgItNICUnJdo1FkJYa4g
	 4ItyEWl1WZ9dJtRDew35GoAerxNJZ+wn2FiIMzIXOjJOd850nVijflbJ7kvgmYH9tJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005655;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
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
	bh=wJgquLQtL7kRmEtPcQpWPVhfP04sn42POgyv99nUNL4=;
	b=xgVB+vVlnMcWcn/RaDCHDtHmSt8yMYyq4bEuUYzxsSHWK+TJmOlO4toKfedQ3qnkwVZB
	 kE9uf3dZJAvDmHRUOIYr1K14o3xFHs3NG97ch++tTKlT3Gx2OjpnRqd1psVHi2TwuAQyc
	 PbIpcHcQ0CholBaA7XDBjGlSfGeAK7WNIecRr1V16SmomfvIl2wHYqEzhaNE82w6mHgs8
	 X/33KuMrwjxHfHkqGJPOgRM46GevLCjK480Xqwr5svWdZsSfKBb3nUN3fkmRu3uKrEr42
	 bGXAfP9pyONdL6xcEjs9Zcr+JmeRSq13Ndx+kdRR0YWyhv8ydED/aO7yQMn420+nXUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DaMq2zMh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.35
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010035.outbound.protection.outlook.com [52.101.61.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2388606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2388606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DaMq2zMh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tjlBlZwda3I+T8J2Ud525kEKJ9bPkhmgpTSGOhTD34T3WJFPIBj6gwOGgusC/FVAl+ehe4oJizUJycAPyPRPjkHYGikgs2C5hDUzhzJwXkqZBlsRGxkOvFcfhdayeDuje8ZCaF47f063s6/xEbRU8XXBFGAYar4R543R74FyB/djisjQVlZeccrgpP4rbV2ABPT7nbk5+g9aiDVs9gVC651StjZ01bNkT3/57CZm5y5JQaj44XH4g6N4rXgh0FfmlfSljuGKbzXB/R2++Elc3K7bG/m8eLKMkdxNL005SYno2beSdr3/W+6iw3FcVnTcE/xyt6cZ/jwZ5nJn+VcSjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wJgquLQtL7kRmEtPcQpWPVhfP04sn42POgyv99nUNL4=;
 b=gkxokjqkHoSYI54bGeMviWOOkYn5z3HhHK80hYUXbFvsUVWEnXygDU7oCVe7NXubECmHd69dIEzLrqCtZhQirMpUMAie9Wh3klMAPp5Ht4Ijh+weEsktgLaF4CnDmVgZGNyWclT6uIAViSRt557bVVffionpHBLhmuRXmfUL6prjsxgmie0UYFT0HZMf1jnSm16403rVUSFRi6Y68DOMqnBxp2dGGbR0QuwqXFUjHG4To3l9JJLAK4x2y8q7oEYERpP160qKp6Z+k1CeWBfkDvMNWHcZL3tbaexfPpe5ggz517Rzpn5fvxSxudDlFWOAEm/n8X68yUzC/92nCPrMvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wJgquLQtL7kRmEtPcQpWPVhfP04sn42POgyv99nUNL4=;
 b=DaMq2zMhaUScGOb96tuZPFoKuGRXHD3BnIDwDJLfPndgUZuvD7LV3g0XQQrCz8hcs55Vd+AbsweUeR88uGiSAQEMpmSYmvPXoJyHqD6/wDxDxPIdr2AZYp+QmhtANF7ftoTv8wKQf4OPh8MYVOisj2JZDaP7P7B9LztwULEgUFo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY1PR12MB9697.namprd12.prod.outlook.com (2603:10b6:930:107::6)
 by CH9PR12MB952423.namprd12.prod.outlook.com (2603:10b6:610:353::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 06:00:52 +0000
Received: from CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d]) by CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d%6]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 06:00:51 +0000
Message-ID: <3deebf48-39a2-4885-8f88-fce53863e7ce@amd.com>
Date: Wed, 23 Dec 2026 11:30:23 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 5/5] soc: xilinx: Remove redundant percpu IRQ disable
To: Prasanna Kumar T S M <ptsm@linux.microsoft.com>,
 jassisinghbrar@gmail.com, michal.simek@amd.com, tanmay.shah@amd.com,
 saeed.nowshadi@amd.com, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, ssengar@linux.microsoft.com,
 tgopinath@linux.microsoft.com, srivatsa@csail.mit.edu,
 jay.buddhabhatti@amd.com, gregkh@linuxfoundation.org
References: <20261204050453.18005-1-ptsm@linux.microsoft.com>
 <20261204050453.18005-6-ptsm@linux.microsoft.com>
Content-Language: en-US
From: "Pandey, Radhey Shyam" <radheys@amd.com>
In-Reply-To: <20261204050453.18005-6-ptsm@linux.microsoft.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PNYP287CA0003.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:23d::7) To CY1PR12MB9697.namprd12.prod.outlook.com
 (2603:10b6:930:107::6)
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
X-MS-TrafficTypeDiagnostic: CY1PR12MB9697:EE_|CH9PR12MB952423:EE_
X-MS-Office365-Filtering-Correlation-Id: 8d9557ad-da6c-41e1-ddc1-08df60ba197f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|22082099003|921020|18002099003|10067099003|261022075727099003|261021123027099003|261009223027099003|261102123227099003|261021121427099003|261026121527099003|6133799003|4143699003|11063799006|56012099006|5023799004;
X-Microsoft-Antispam-Message-Info:
	mT5SjlsRi179UdDbylSM1txINXpKQKj+uRhPcvkSOlwqOXUe19W69h5W8PK9gMlB2sftn2FWy1YhnC5vZqUgXXmkRzDSOlRVAVLuuyKmQyCqCSCafxtLGhpkyOPGITUweCpueUMx0eJZhY2sKronRQvxpLiwGP3ZgZP66wMQ9i6WXl2tvoEo2F0Xb2BOZOT34tyfpUAvvdBaIFZ073bymcjnqqYV+xAsBQeUuc0ypgXTYfOjqgVuJtCGYlNPZYeszxOVg/4Cz/ZA4lQHHhDghtgcSa75wF37bNGLQQ+IbqblcEIX0Nw0mVJSuY1cIxqQWCeAeXuhxhWTgj/XsQyqGaQ0Kxh16ts7Ad3iLLYwHWJOcPb+uOVkrr7ePZtCWM4iLnQaNphrYbFa50Bds62LQ/IjgwNXttIlMLY2Ez1kWGvUQC9D7ruuo5I96KH/sTAatEiea63waqPX+m/onjD8Knb8Lm5TAGq6xcK2hWfDzFCdLoBvanT8Xpx2XDRfcc83rFpnDInIKFtiFvixay6vNZcnOuskDkrXiCtT2srVrwny/S31BkIv3MpoG0AwahriD56v22T/LEq0ba0Jrz36Vj3ysX2uLyE7YhFcwt7SiNBvoAmjF5kB1p3t5VX48jeGiUBKXb8SdiRoU9DAyL/WQhY/g9+vjsLXT5PFPl9m0m011r5+FyR+AQGcQPBaXmQ2AFRcRmYH+DUzVic7eWhGvA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY1PR12MB9697.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(921020)(18002099003)(10067099003)(261022075727099003)(261021123027099003)(261009223027099003)(261102123227099003)(261021121427099003)(261026121527099003)(6133799003)(4143699003)(11063799006)(56012099006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eEpReXR2Yk1hSWQydkxsbXA5MURhSmlZd2kxUGRQWXZBeWVKazQ3elFLdW1L?=
 =?utf-8?B?eGN2UGRLN29ucHpFWW1iVXhaY0FCVFdzR2JrczFjdHNrZVJtd0FrV0RpMksw?=
 =?utf-8?B?VXVGYXE4WGRjRlFEcFozR044K2NhaDRINmNRK0ltbzA4bUZhY09rQ200RFd2?=
 =?utf-8?B?Z05NaEorTFVSNEIvY2g0bEJRSDczVUR4RlJMQWJuQ3BRbmJJcFhNa3hsMkMv?=
 =?utf-8?B?dzJTMmN5aVJUTHV0TXBjb3FKZXRKQnU3c2lBYVF0WnlFOVZDUks3VTl2VUtR?=
 =?utf-8?B?aGJiNDNIREVsYTV0c0tLeTdsN25PdVdYMU9mUlpsY1dVRHVPY3FKSUxNOWVK?=
 =?utf-8?B?d1k0ZkExc3pPNjV0R25RMFRZWGtpVTVpcGhrc0RYWFRXNnpkeUR4cEtmb1dV?=
 =?utf-8?B?N09MM2NZNlo0ZDQyTkRHQU1Ya0dDdjVucUtwZ2dvZktDYm5JLzBvNnVQRlJn?=
 =?utf-8?B?eHBGY21adldhTXIxcklITWNvYjRwaHM3eWZPZUxFQWN2S1kxSkRpWFN3cjk2?=
 =?utf-8?B?MXgyRlJ2ODlYZHFDSHdpYU4vTFJnSWxCSUdqU1F6ZGRGQXl2UVVXbHpWZGRG?=
 =?utf-8?B?MzcybkJScjVIUHFDZG5YWHNUeHV1YitwZWtJQzg4OEg4UmtjR2dlSFpUbFN6?=
 =?utf-8?B?OGZ3bFdHNkdoUUd4WkJiQ3lKK1VkaC9wVmlJT2Y4cktXM25YTFQyWEdyUlBj?=
 =?utf-8?B?SFNDUmQrSThhU1FXdDhaL200WmRKRVRaR1gzMElmd1l2OWtlYlNCRXlCTnJY?=
 =?utf-8?B?MDJxUXB4MC9MTVllQ1Q5V0F0WFgvUDBjOHdiVGYrSUd5QlVVa3YyVE1QWTZm?=
 =?utf-8?B?bmhQbHlocUVwazJ3UUJpU2s3THFOZlJnNlhsbHNmdWNabGdrT2U5THExbVFx?=
 =?utf-8?B?VGhwbTVOazdob2J4elg1RFFnVlhOUVBrLzg4bVpCaGJBRFQrd1puQ29YaGZn?=
 =?utf-8?B?c3RZQXAreTVQQzMyNnVMaUhjanM1VlFBc2s0S1NWT2VlbWw4SlVaL3BId2lZ?=
 =?utf-8?B?RWhvK21tNG9xNW1Fdmo0bVN6WStIQWJYbmVsaC8zaU5XWDlkZGpWZThlaXhv?=
 =?utf-8?B?ZFVRL0lEdkVPTnd4Y0p3dE52blNneG5uL0o3U2dLM0JZNENhOEUvay9xQkVw?=
 =?utf-8?B?cWhFUWltRlRRTGE2dmFxYTlTOG96Nk54M0M1ZzhHaVZ5WWFwSjZBanNGRTZv?=
 =?utf-8?B?K1ozMW1pN2pWeGhwWVFJaEd3MFdxV3ArajdIbW1EaGFmMUN2YXY5WU96MlR4?=
 =?utf-8?B?OGwrQlpLRWVmeDU5M01hRzFWQmdsUDlVUVRMNk9PeWx4NE94d2h1eFdvTEN4?=
 =?utf-8?B?ek5XeU5tWTFvdjYvY1I5WHRsTkhPYndiMlNGYVZvZ1kzR002U0dPbUJ0YU5q?=
 =?utf-8?B?a3E3RXRGaUFwZXA5cFZyWDIrdVc4SittVWZZMkhRYWYrOFBUUVh6VUtEaGIz?=
 =?utf-8?B?dTBLMU55N1N0ZTIwVVRqRWxOMXpTQkR6OUVMYW1CWG5SWUQrY3RuaXhHOW12?=
 =?utf-8?B?UXRPSzF1dmNJY1ZjZVJNS3BlTFZEanZtSjRPdXFSWG9EanI3RW43UDhlQkJS?=
 =?utf-8?B?MEo2c3ZibUNFMHNsUlVGZnZuNGVVOXZYQ3hXQUpjUkxwQkt3NkJ1Zk10V3ZG?=
 =?utf-8?B?cFJnWkU5UEdFa0h6ZytjQkpaWjB3Q1duVzNnS1Bia2VQa0tqNWs1RUhjMEc2?=
 =?utf-8?B?VFIyMjJDbUhRbzVDL3JSeFlpZHRXQ2xOKytlWk9iMm1taktrWFQvcmc4Zk9N?=
 =?utf-8?B?bEw4N0EwY3VoT1V5NzlVS3hUcHVjWWFJS3hLZkk3ZElPS1N6eWVYTkdXT2hY?=
 =?utf-8?B?MDJ0eXZ1aUJWS3Nsa3AwNlJyY3ptZER1VmVuWUNid3J2SHdpSjVoMUx1a3hY?=
 =?utf-8?B?Vzc5akVMWEF3OXpET3lTUlU3VVdPYlN6Rjd3Mjg3bDFFTExHUlRDSk93NXRH?=
 =?utf-8?B?RTY1UjdsQnIzSnpsWG56Yi9rejlvdUZDc24rbjNzZ1JjeGluSXAzNm16Ky96?=
 =?utf-8?B?c2lkb0lTblVqL2hKbU1tVXpiYnhDcjFQcDcxWCtMSVd4NUEwT0k0QXJ0OHhN?=
 =?utf-8?B?V3ZHcTBIekNkb2FwcWxERjFkUjh4N0QwN2JtNGRLSGlERmphUWhGTFRwNjZY?=
 =?utf-8?B?bmxsSU4vNmk5NFNQQXF6c2tGM2c3RnRESVZ2Zjc1WXNuWlJqVmRLSUdMNmJm?=
 =?utf-8?B?bFlWVjRnSHh0WERIa0tmV1loY1hJM3lPQU5ubHZPNnhYL0JyQnpvVW50UG1D?=
 =?utf-8?B?Z1Fzc01rZ0xRNUpzUU5TWHJhSTRrRU40elFwbzcvVC93UlVINlo1MHM2N3NJ?=
 =?utf-8?Q?HRXMq0BqMIYh2KdU0N?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d9557ad-da6c-41e1-ddc1-08df60ba197f
X-MS-Exchange-CrossTenant-AuthSource: CY1PR12MB9697.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 06:00:51.9125
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hXPPhA42/pN7sjeSkltPZKzm32LhmHl3AU5ZUrfcNjHbxd1MjrQDTsnZEcTUMLoQ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH9PR12MB952423

On 12/4/2026 10:34 AM, Prasanna Kumar T S M wrote:
> Removing the registered CPU hotplug state already invokes the teardown
> callback on every online CPU disabling the SGI percpu interrupt. The
> additional on_each_cpu() is redundant.
> 
> Remove xlnx_disable_percpu_irq() and its on_each_cpu() call.
> 
> Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>

Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Thanks!

> ---
>   drivers/soc/xilinx/xlnx_event_manager.c | 7 -------
>   1 file changed, 7 deletions(-)
> 
> diff --git a/drivers/soc/xilinx/xlnx_event_manager.c b/drivers/soc/xilinx/xlnx_event_manager.c
> index e09a315b65a6..42ec6149d870 100644
> --- a/drivers/soc/xilinx/xlnx_event_manager.c
> +++ b/drivers/soc/xilinx/xlnx_event_manager.c
> @@ -565,11 +565,6 @@ static int xlnx_event_cpuhp_down(unsigned int cpu)
>   	return 0;
>   }
>   
> -static void xlnx_disable_percpu_irq(void *data)
> -{
> -	disable_percpu_irq(virq_sgi);
> -}
> -
>   static int xlnx_event_init_sgi(struct platform_device *pdev)
>   {
>   	int ret = 0;
> @@ -626,8 +621,6 @@ static int xlnx_event_init_sgi(struct platform_device *pdev)
>   
>   static void xlnx_event_cleanup_sgi(struct platform_device *pdev)
>   {
> -	on_each_cpu(xlnx_disable_percpu_irq, NULL, 1);
> -
>   	irq_clear_status_flags(virq_sgi, IRQ_PER_CPU);
>   	free_percpu_irq(virq_sgi, &dummy_cpu_number);
>   	irq_dispose_mapping(virq_sgi);

