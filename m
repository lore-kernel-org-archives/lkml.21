Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797327057;
	b=F49HsKmgoMxB2v4WxX9BKCDMUOm3ShRX6bb/8sj7hcsyUxQCZ8T3Q187R+MTlwRvGZKN
	 wWGpMGcUJenoTx7JQPteqZUJnvCveN9eWfF+lcB1nuwk/6MAxoXv4qWQ8JOrhNQrikxu2
	 nC6m3vaK/idwtdE0AbpsxdrfMYIWiq1SrrCOVYCZ3RZI3vKLQ+0q23FDYCqstD5IrmOUo
	 PEwmJMGcYeBygDKAxfEDNRlRG3qhrxHAkXnRb7IT9h5DoL4vwDQaxrdFY4+I2/HJ22U8R
	 uV9H8AdlICp3P9d13EFOgU1XlCfUAATwfaCYiZfOpTuAjmKoC33xydJGtiNL+6USU/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327057;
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
	bh=BBoe/6blpONDwhoLVTv0PCUGj3i/Zfo1SPA6i+sNMBg=;
	b=whrx6AYdYKs0qfy+RYA5MpqmfsUV9bGtcWQTyNdsE1EuianRw84We3xOr8ElbUuIKRCA
	 CDLHa14Tw6Gp0PP8C0HRhTFei+bzVJlyVFggNtPzKzVFtfU0jJLUS2lnWPWThj5KyKiAA
	 lO44ThiY0hCrJ9IrsFqX03sEUOgL6F4IYOx0PUSho2H1mUL3K1r9hZSuZvucTeQLH0qVc
	 RMMbmy/gygib0qPRbVpfUCJ86++QqVZ8vmQpkOvf/kWT6yM1pqiyVAx8ym0oKa4xGPQgU
	 QDfL1Hr0Sl4tir2zHsCFvxDrPtT75C8L2bSOPvzd0gjNVRjBOfxqgeIuqwfLnZy01hw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ONBaKshe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.44
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012044.outbound.protection.outlook.com [40.107.209.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D654A606A32E;
	Tue, 15 Dec 2026 09:30:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D654A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ONBaKshe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dfQBjodUk8IZaXOJ5e0A6oMOseQYD/LGdJg7n/8xV2wBDYN5N9tSr9erznjGJjWmKSmoGDOCDAbwbd/foBckxfy/VQOD+Pf4dyL9/CXxxNhRueimXyNU0Cihv1DVIv2gEYD3o/MUryGaxl1xr7Dhe6EVLGXX82l3yV2NmIM4sy7DqhOkeIYXSJhLRU/mB+Ib4RMptrRjFmB/J9Yhg2bp+BQ/nMRaNchwqxR/aHVjvyg75k5xaysgdJ1eDhLW8Pi01AiKmKXY2q5jYEixC79fdUof9ZU4fSq4Udf5UKwOmGarC/vikdEYCX6t0SP0fmzBHreEfLx7/ZM1RgHdrBVjiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BBoe/6blpONDwhoLVTv0PCUGj3i/Zfo1SPA6i+sNMBg=;
 b=KPKwPhq77l1ZNBYgrEiXWkeHTcPPbGkxqZ1SXvB9ESUFjjj+C1RnsVd+HZwe/7jSZZCXTyLUyL6OMbh8jAac9hjOUtSSIz5lexeHE/5MWdypgdfNbIepL1kLmtj8VoT3GjXwtXkXrq69gJuuWnN8D0u3fk2jO+TsD9ZEQHaCHKcj1e09KPULPpERTctHUxvnfvRlvptZ5ciTxibsgHH0dFhiit3feQQsglmszfvL32QJU9PJH0BexKRpxjsTOS04FHypHl7FLidGKrZaTIJ6jQn37DCgQ0S57ofNYcOdaQH9RLbNF0WS1ElbEtCPwxJQj0PGdvsf8PTCRhBGCQlMVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BBoe/6blpONDwhoLVTv0PCUGj3i/Zfo1SPA6i+sNMBg=;
 b=ONBaKshegT7SinfQoLMkANhOAFhZ1IciI/nz/4A8+YpWPJFEJy3N4pV+a5BlPEciA5Px7XS/UaNSMLTsT7Emll44cnrkPJpIj0IV173lIMs9UQ3Nx1ScCuw8VWhZJexOk1zcSizrAW9qVj9UfR2uXXdFw+SMN7LHh9BtzMOf0ZQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SN7PR12MB8817.namprd12.prod.outlook.com (2603:10b6:806:347::8)
 by PH7PR12MB7794.namprd12.prod.outlook.com (2603:10b6:510:276::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Tue, 15 Dec
 2026 09:30:53 +0000
Received: from SN7PR12MB8817.namprd12.prod.outlook.com
 ([fe80::2315:726d:7ec3:416e]) by SN7PR12MB8817.namprd12.prod.outlook.com
 ([fe80::2315:726d:7ec3:416e%6]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 09:30:53 +0000
Message-ID: <5acf91cb-b581-4f37-8669-6c4190cc530d@amd.com>
Date: Tue, 15 Dec 2026 09:30:48 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] sfc: falcon: Fix potential stale NAPI thread
 references on channel copy
To: Willem de Bruijn <willemb@google.com>,
 Guangshuo Li <liguangshuo@mail.sdu.edu.cn>, alex.austin@amd.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, alexanderduyck@fb.com,
 weiwan@google.com, hannes@stressinduktion.org, netdev@vger.kernel.org,
 linux-net-drivers@amd.com, linux-kernel@vger.kernel.org
References: <20261204130610.2419077-1-liguangshuo@mail.sdu.edu.cn>
 <willemb.230e033ee01c6@google.com>
Content-Language: en-US
From: Andy Moreton <andy.moreton@amd.com>
In-Reply-To: <willemb.230e033ee01c6@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO0P265CA0009.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:355::20) To SN7PR12MB8817.namprd12.prod.outlook.com
 (2603:10b6:806:347::8)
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
X-MS-TrafficTypeDiagnostic: SN7PR12MB8817:EE_|PH7PR12MB7794:EE_
X-MS-Office365-Filtering-Correlation-Id: ce7a7e9a-b8cc-4326-1f5e-08df5a8e1d0d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|56012099006|4143699003|11063799006|261009223027099003|6133799003|22082099003|18002099003|261026140227099003|261102123227099003|261028144727099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Yq5W4SrH6uDTKfVSNmr1YiPeU66Fi66E5s2W4d75hKqXpdatSe/OfvWPWgnSCONs5/fnQImDhTOoDkEEGCO9n29xhJEW9EklXJkrlHrjSHFVJRrz/PGJDYETzMhXg2rHqrkcK84rPovPZuGTp2E5QPkvrBcw/5UHyqr64oSD/QWpe530NSyJNddNFhy5dn8A2Y8onE8d6wbVOnJ8REnjB/nlaN73p/xuEyXSt8urNNjk2Lxd9uXK4qExY8/hp9JIMrgVc5j+40sVhaqOEZi9nzsg0V816Na0xqLazGVRw17+VudUbkgTFdwV3Vdk+t7B1ypZ1pKIZ62nVLNuCFNsnbXtiTwiedNkrJiAWYAcwkNWiIQ33aa8lvgDAmDjK2UqcBV1CHjvNahDynILrxhvVHRG6fv/H/CiT9aSVSU8v5MSRsPibyI3uLc9okvOHflAqozO9V64/He+AvJvWlwidqw00kFzFUjqb6ChZ1qdMICWISRMLr4i3496LntR08Usmo5qQPCBKqy/ipiv/DjmJEjw+Am7Bsqd5FvkVBY59fgn+8uyWIWmzYk1sp840WvuuqHrkUDWMlw0m5dx5fJN9moV6za/S6jhygA6tLtcLa2JPGR6KKSZDhTGfMezXg2H
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN7PR12MB8817.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(56012099006)(4143699003)(11063799006)(261009223027099003)(6133799003)(22082099003)(18002099003)(261026140227099003)(261102123227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aVZrWTBVTGhVR2pDRmRMem5YQ3lxTkJUYkdaYUlmZnhSTCttZnh0OGJHQ1Nv?=
 =?utf-8?B?Y2FDaG5kSDdHZDVULzZIakJsMEFBbk5WQ1B6OVVKUDVXaDRRdHE5Yk56dnJD?=
 =?utf-8?B?K0N4RWFxdFlwSmNVN2tSTElNeHI0ZmE5b0gyVUc1emVHZE1pNTlhT09KZlRv?=
 =?utf-8?B?S0hCbGErU3dNKzd1aGtzUVJqLzdRK1FkTTBQTnFZeHo2RG80QXJucjJmRWRY?=
 =?utf-8?B?d2VjZWU2ZkFkNTFCQVh5VGhQUlZUTk93TmlrTmY1K1IwTTNPbyt1TDl5dzZn?=
 =?utf-8?B?YnRBaEhqaGZHREJpOUlscm5OWCsyMnF3dHVHZnFxNjR0TWo3bnlXbkRKNmNU?=
 =?utf-8?B?bWtJeEdnR0JzcWo5QzVocGcyQVRFY09EcWZmb2hINW5xa1NDOTV0c0FYMWFl?=
 =?utf-8?B?Ni9ydkw1MzdxT1dNSURFbys0OGhxRFJFRXVEdzlKV09oeTVTNVNmREFkaGhY?=
 =?utf-8?B?STBkTXlCTkJSOGtRMmFyRTNOZVM3T2lvQ1RNeXBRTW9lVStFZWVGc2RNcDQr?=
 =?utf-8?B?eExHTUxZRUwyQUlvVUF5NXg3L3dQS1lQSkRlQ1ZkMkhXR3FQdndIQ05Qakh1?=
 =?utf-8?B?TTVZcnN3QU8vRHpHWnRsU2t1UTROTkpaeTlZT3NhZG9UTUsveVlpNnBjT2ho?=
 =?utf-8?B?UHpPR3Y2VFdGWDlKWmVBakcrOTB4R295bWlyM3RYVU8xaXRsK2tBTkl2cHp2?=
 =?utf-8?B?cUhDeC92SnRGVjI1NFU5dDBXbTdkYXNiWnBhQjhJY2M2RWtXUjFpUEI4WUZm?=
 =?utf-8?B?N2l2d0RZMzQvNlgzY2h5bU5jT3k3ajdGOW5MYnlmcGMvbWNheXN3NmRHdnlY?=
 =?utf-8?B?azlmeVMyUkRoQ0xWdGpJYXYvcVJHVnVzeDdiTkl4NnNYYlFjQWdKWWNqZDN6?=
 =?utf-8?B?d0Jndk5tNkZxUHdGc2FNTnlMMWFxcDZiU29RdUZ6aDFVaW1KNmhwNjh0emZl?=
 =?utf-8?B?SHRBSG1Qclc4UWVBWnhrQWhLY2wyWVRYRU5hMmtsMjNZQzFZc0VWVUgwa2pk?=
 =?utf-8?B?QW01ckNoZmN4ZVQyUmdlc1ByRWtyMk9xV0hndWt4WlE4RmJyelpkR291Y0tw?=
 =?utf-8?B?ZjdXS0tDVkpKeVJLa3AyN0VGeWh4U2NVUHFoTkZRS3M1VFU4YmhGaWtFVnFT?=
 =?utf-8?B?SGt3T0xvcWhwY1ArM1RBMThYcXFFQktwb2thV1dtRCszRElSM29DN2dISHEx?=
 =?utf-8?B?cURvakxlWjRPNngyek9MbVpIUUlQd3pDSEx0N2h2YlpSTllNMW1obS95cUJY?=
 =?utf-8?B?Ni8vQ2o2eG5SMGl6cWZrOW1BdE1KODY1clVuenM0eS9XdnZoQVJDQ2xVSGQz?=
 =?utf-8?B?T3V5RThVbE1iK0UxV2RIZldDRXZidVlJcC9QaWY5VDQ2MHFVc3lNL2RhNlVH?=
 =?utf-8?B?Yk02Z0ZJMy9udytCczA5TkVFZUVzZlc3aFRqQ3pwcE9Wald5YXRIaVRHQ291?=
 =?utf-8?B?c0U4dUk2R2owTDVOT0VzTzMxaUxxc1hQeHNXaUE1dmg0eU43WlJWYkNwZzFD?=
 =?utf-8?B?QU5IcEJVTysvT0pBbHJPeXA2MFlkM3Nvb3dXNzFxUU1uUnpYMlNCUU16ZHVU?=
 =?utf-8?B?b0FBbFUrS3ZObklsaTA5WThid0ExVGhDRVp5dFdWZStDL0toY2VSdXNlajNq?=
 =?utf-8?B?dy9uVmt2SitraEpBMmR6M1g1VWRJUjFWYXVNeWtUazU0UHdOY2N5YUl5cFFm?=
 =?utf-8?B?ejB2c1Qyam1ZSzdLS0QzcVQxZDJ2ZWlmZlJwUTFvRkVJeW5hUGMwQk1CcElH?=
 =?utf-8?B?Q252ZFR4SHp5Y0ZSN1YzUkIxajVlbkVMODBBYlpla1FPcW9zSHJrdUlmVVEy?=
 =?utf-8?B?L0l2STNsVHRlRVcrMTlFWFFuUDRKbUFCMm9Cb0E4LzRVQ1YzYTR6RzJtdDR2?=
 =?utf-8?B?bTlTYWwrYW8zSXBMbi9sNGpmbmFqZTBlR2tRK3hKWmgvQy8xZ1ZHdmVXekFH?=
 =?utf-8?B?S2JRVjdKUEdXWmhLaEJ4YXZidnk2MEhiNGdOMkRxRVdhcU1iTUlLVWhhaTNX?=
 =?utf-8?B?TTM2Q1NZOVRvSVpkRVlHY01ObUtJTGc1UEROYWxyWDVrelZCSjhvYnUydlhn?=
 =?utf-8?B?S1hpaTg4K25GRm9UajBGcjdFQTBuU2JHMkdtZmtIdVFMWGxLMlprNjVZZ3h4?=
 =?utf-8?B?eXNFNW55ZHdrdlJHaVF2cTR6VWxCZ1ZkQ09WVzVUcGdJbERSbm5QWWQzcDFO?=
 =?utf-8?B?NDdlT0x3aENHMmZyZE5NRlp1V083UzMrUUdZa2dFMCt1cUVGdVl3bmwyYjFj?=
 =?utf-8?B?ZUJCRWc0RU9OczlpNmxyajUrYlVyTi9GTXZxS3lSWFFNdXdoS3hkSldQeDgr?=
 =?utf-8?B?RTFXUVVUZTdnVzZqU1h3UjhFZkE1RFNrdmVQRTcraXUzdXB5ZUhnQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ce7a7e9a-b8cc-4326-1f5e-08df5a8e1d0d
X-MS-Exchange-CrossTenant-AuthSource: SN7PR12MB8817.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:30:53.1984
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 37DtnVEYNJQRx6TbwUEPOurq0p+r2yRESbdSENNB4DfAvIwpvXb/Un+tJto/L/H8I2wFhmfv6M8PJFowSm/0Tg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7794

On 12/11/26 21:33, Willem de Bruijn wrote:
> Guangshuo Li wrote:
>> Channel cloning copies the NAPI thread pointer without acquiring a
>> reference. If threaded NAPI is disabled by an earlier thread creation
>> failure, a later cloned channel can retain that old pointer. Removing
>> the old channels then leaves it pointing to a stopped thread.
>>
>> Clear the thread pointer before initializing the copied NAPI context.
>>
>> This issue was found by our static analysis tool under development.
>>
>> Fixes: 29863d41bb6e ("net: implement threaded-able napi poll loop support")
>> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
>> ---
>>  drivers/net/ethernet/sfc/falcon/efx.c | 1 +
>>  1 file changed, 1 insertion(+)
>>
>> diff --git a/drivers/net/ethernet/sfc/falcon/efx.c b/drivers/net/ethernet/sfc/falcon/efx.c
>> index 0c197b448645..d4431b706475 100644
>> --- a/drivers/net/ethernet/sfc/falcon/efx.c
>> +++ b/drivers/net/ethernet/sfc/falcon/efx.c
>> @@ -466,6 +466,7 @@ ef4_copy_channel(const struct ef4_channel *old_channel)
>>  	INIT_HLIST_NODE(&channel->napi_str.napi_hash_node);
>>  	channel->napi_str.napi_id = 0;
>>  	channel->napi_str.state = 0;
>> +	channel->napi_str.thread = NULL;
>>  	memset(&channel->eventq, 0, sizeof(channel->eventq));
>>  
>>  	for (j = 0; j < EF4_TXQ_TYPES; j++) {
>>
>> base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
> 
> Please address Sashiko's High finding: the same stale napi_str.thread
> copy bug exists in efx_copy_channel() in sfc/efx_channels.c and
> sfc/siena/efx_channels.c (sharing the same Fixes commit), and the commit
> message understates the netlink napi-set + ethtool -G UAF trigger. In v2,
> please cover all three helpers, note the lack of hardware testing in the
> commit message, and target [PATCH net-next] (currently open).

Please also note that this pending patch set deletes the Falcon driver:

https://lore.kernel.org/netdev/20261209-drop-falcon-siena-v1-0-a3b0aeaa04e0@amd.com/

    AndyM



