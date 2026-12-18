Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797574269;
	b=Ucyr72NkKaKM51gvrP5F8/5096oeB/9aDwtJR6U3atESozGo11CabzKjTHhkI+9RFLB5
	 AV0E9HBVjhCa4ly4f/XQ5uTzwYueHzysTzImNF0xH/Klz1hw/8AmEsiW348Vx1cec7ELv
	 q8lKs/Ry5qceGCzfqrD0TG8lyh2b4CawXwjU0KLVPgLG3CCC0uRulTDhY+EuPh/b6/9vf
	 lMzUpmfbvw8u+FP53lI+mpDgB6UImaxN2Gmq8gdnRmaYjHReIe1tQBEfRGpGaQQPyxvWm
	 cuyYxiZlW2Q/ugJxFPDXk2UScU0TMwj//hdghL0QBteNWpGHng5nCXJ9X9MZ1eWQGvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574269;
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
	bh=70wMrBv2YZlBKFwsYcKo7nVQyQOfcavC0l9B1dg+Fps=;
	b=N9eq7SD8JJPdouTpXRVuBZGXVz1yy7hq/Zi1/ZTH25YMoR5UeNA+s61vsJGAmnRBXJas
	 pSKvUUuTmWCAUVnyXGp3tyQ+BT5lwbd6jurtRLVEaLBknkJ+8GtaPkUmyX0HeJqfea+23
	 eZakTysoHwLxjkVwj+2AEcKCmnFx9DnmTYaqWrK5UUX2QZm2x3gIo/fnsTZOIVm2brDoA
	 iUzwMl8tP2z0+IOrQLS2nXETIQrZr+fAqUC1OOKQqRxo5WEq0MqRRiBVW3HqQUBgT1+9h
	 SPnV7Q8xuLx+fIy41rDkNM4T+h5ux+HRhN1xOrtFM2r3eX8Sbkd/uryldWVuHS3gzTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="kipkW/AU";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.13
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013013.outbound.protection.outlook.com [40.93.201.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 844FD606A681;
	Fri, 18 Dec 2026 06:11:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 844FD606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kipkW/AU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fPVaFCFyHpep/Ip2ikfsWFZOphWiLOZl8UCvYSIFfa9vwN4GifE9/JqrPunRv+lycOP8j7n9femmQT04846BHQJBLVQB1/zmbH+M9S59hRQhe7HdYz9FWRXyoHaXh1DnILSYv9asklY28F5JHnFN/CdFjaVu8I0uzl21WsZW1nhamKT3lfvrFLY34hlkxvz/Fryzxp9YJTP15n32egUiYcHV2MDrMrsrUxC8CtppFSBvNWxZ9T3d5zeDv2H880OlAm7qhz7VwL1A+uAgu/aLykl8X15g4ZtiVcntJU+VoSdLTScf2Fyhb3kgKnadpzs0bW3ijh43Lwk71dEpWeSGFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=70wMrBv2YZlBKFwsYcKo7nVQyQOfcavC0l9B1dg+Fps=;
 b=Z71YQSLP2Yv1mM9MKVykEmr0xIQ7Z2CdvhHyTef8a8Bc77F4oXlemS4jYIdvrKLflwYpYyKLiUg8Bmb/LCqztSe8rDfa18dIw4J8mS7JdY2wU/HdyWJEqnWD+GaN3SOB88mvFp27aHbMTi+P/i3GDMO3bc1GFqB9lw6mIEDOF0otp6Q3ToEbzXpMHUvfc4EXxTt9YNHFyn3HtRsvLgjjxnCaQmgrdsU2a+U5CibOcLfau40NVAgqr/K1KY5Z7IYRjXlDOwa2Gfxxb1FeYROydIfjmQAirV+pNFmWajQ9TTNcSGC3MAhUqVBYFF/LB4/2iRipTlJYYhF3pRvUb/Pfcg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=70wMrBv2YZlBKFwsYcKo7nVQyQOfcavC0l9B1dg+Fps=;
 b=kipkW/AUxsjj4y4mfi3EVk9jwgC+xndDxqqtAN0aq+teDa5Kq95Oq/IhSEAv2g5zP4qs4S86qFY5CE0bU74pRsUV+m0VNECod62xWb1Hh7/x1Kem+JomMv0diMtXdAYgju62qhcL33ip52BbkPsekGt2FBRmY+mLQ9LicP/+8zw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS6PR12MB534567.namprd12.prod.outlook.com (2603:10b6:8:498::17)
 by IA0PR12MB8745.namprd12.prod.outlook.com (2603:10b6:208:48d::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Fri, 18 Dec
 2026 06:11:05 +0000
Received: from DS6PR12MB534567.namprd12.prod.outlook.com
 ([fe80::4b0a:a4e0:694f:c2de]) by DS6PR12MB534567.namprd12.prod.outlook.com
 ([fe80::4b0a:a4e0:694f:c2de%3]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 06:11:04 +0000
Message-ID: <a9862120-e5e3-4ddc-b281-5712a256ff4a@amd.com>
Date: Fri, 18 Dec 2026 11:40:58 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 3/3] docs: amd-sbi: document TBAI trace-buffer ioctl
To: Akshay Gupta <Akshay.Gupta@amd.com>, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org
Cc: arnd@arndb.de, gregkh@linuxfoundation.org, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, linux@roeck-us.net,
 naveenkrishna.chatradhi@amd.com, Anand.Umarji@amd.com
References: <20261111054034.2453874-1-Akshay.Gupta@amd.com>
 <20261111054034.2453874-4-Akshay.Gupta@amd.com>
Content-Language: en-US
From: "L k, Prathima" <prathima.Lk@amd.com>
In-Reply-To: <20261111054034.2453874-4-Akshay.Gupta@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0179.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1af::11) To DS6PR12MB534567.namprd12.prod.outlook.com
 (2603:10b6:8:498::17)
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
X-MS-TrafficTypeDiagnostic: DS6PR12MB534567:EE_|IA0PR12MB8745:EE_
X-MS-Office365-Filtering-Correlation-Id: d1025c94-460b-4e90-4cca-08df5ccdb2bc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|22082099003|18002099003|10067099003|261022113327099003|56012099006|261028144727099003|261021130227099003|261102123227099003|261021135927099003|261021121427099003|261026130827099003|261022105027099003|261026140227099003|261026121527099003|261021123027099003|261022075727099003|261022115727099003|6133799003|261009223027099003|4143699003|11063799006|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info:
	e2UrMqzmNhkQi8JZRKAfBKKRMpePm9ieNKRVEE30RHuXIyf0FxlxMfx/s/4SABHREfwMdZ798xPqJx9xbLcXJhLvB3DnNN3goi1RnMFwL4K2AAZdiBRoOmHicD08yWZR6Wrz8XnvxnHFFkxRJKkuHDBrJo9aOVl6NB32KRQv6QSaimjamLLkM59MVpgK4lRFYup+xn6ssi/U74+qWOOoWCAT8GweEz6XVBKxzqam0BJRhvGyDIHQhYbS655AMBcuglCSGQAdOSmBW/oMkfmV6/xpl96y3N8b/4/I2kPRrpCh8DkN456QkZroTg+bramdLIybDPp1KBCCK83MxNyTMCzp+HlwzZYAhY8HUSHJ2W8SSDZRIBxm/1vhJmcnPeLwk9K/ImABEbQZ6ineGRbMSfYcqzqV8mttgV9nP2FgexzVxLr0c/nAdLElE1lF0IW7CjmKQckqE/mJhfZ/V3pFMR3ojP+danPYHNHL37jTGOdLtqcYvaBpbJ48dzcdER53v2vV5EK2eBXNR07ZcHuNNaDY3TTsD+/vjasvpJ71YtRFyFBm4yGXTikuLvZjdcmeQtXSf6V6l3atXvj/+gBjdOO43B3cG89XHqgnjCVqzp63pmsQVgaXGrs9xnqSpQgJLeTJ7yGsPzjeaUWoDi9lOU7sEKl707NlMTwqYKee53Y=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS6PR12MB534567.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(22082099003)(18002099003)(10067099003)(261022113327099003)(56012099006)(261028144727099003)(261021130227099003)(261102123227099003)(261021135927099003)(261021121427099003)(261026130827099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021123027099003)(261022075727099003)(261022115727099003)(6133799003)(261009223027099003)(4143699003)(11063799006)(5023799004)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MVJBUFI2bGwxVGVKcjZTUktBWEFoWXkvc3RuNnMzNzgzYlRrMGFYUmdtOEk1?=
 =?utf-8?B?VHhFN3d5eTI0MEx2OHc3Rmd1dVdVOVgxQzRuQzBKN3lEUnJlZmZmTExsV2FL?=
 =?utf-8?B?enEzcFB5aGU0cnlLS3AzQ29UY3Z2OXp2c2U1OVNBeTFXSVF6aWlnL3VnaG90?=
 =?utf-8?B?L24wT3RwbDFQTXg2KzRoSVBhaFpVUWtMVGdIQzM3aGcxcTJKQythREQzVGVw?=
 =?utf-8?B?ZURKY3lPSEFPM0RjZmowOTJXZ20zMU1SblU5TWFxd2ZhTXhWZVRVZzluUkZT?=
 =?utf-8?B?bnpCK01GUG1hMlkzVE1sSkRHc0RIYnNST3dJZmkwb3BNNElnRWVjSW5VVEdz?=
 =?utf-8?B?dE1pVjFkTXBUdDB5NFJGUUt0aTl2eWxwODluNlllZitCMlNZVCthVkhlb2hV?=
 =?utf-8?B?dmlZMUxnNjZmYlNJVzBNd2FraXFPSjFZSENINVZHOGJ5TGkweUluVzhxYk9V?=
 =?utf-8?B?OFZYYXJIaTVjYWQ5NVgxaFhHL3JmbitKUmduSnIveXVkNWt5Q3NaVnF1c0hU?=
 =?utf-8?B?Ti9zaGE4aHgzTmtoenArTFNqQ0Z2OU1PME9IYndPYmkvZ2VUQWpMMXZFb0NU?=
 =?utf-8?B?UGVrcXFDM1VQdUVFbTIyYWRTMDhqSHBmalpkZTJQalN4eTUrTDcyemhIeGoz?=
 =?utf-8?B?dEEvV3dWYVMzV2hCS0lpQi84YStUTzBwQVk3eWU1SUV0OFNtcjQ3NWxyL2VI?=
 =?utf-8?B?M0U1dk96b0Z3b1ZOQlBKSmxtKzd2L0JnT09UUy9Remkwc09nMjFHMENpNjlo?=
 =?utf-8?B?K3BUcDJNbzh2L1dBV2JBVi9qVlZuRHpXSHpkVGxwWDNOTjNWL2IyRUI2RjZi?=
 =?utf-8?B?M3hQMTVnak9qei9vaExwQ01kblhPS3luMXg4QmZrcURpMlpaQ0ZyR1pRWWdD?=
 =?utf-8?B?aUxPMzFyZ0NxZll6MCtveWwxWklmb1VxTDRsYm9tTjdxc3IreUNQT2pYY3cw?=
 =?utf-8?B?amEvTU91TGZTY2FyOVpqSkRnQzE5SDdUNGFZdVNTSFlnQVArSTFHOW1FYzNO?=
 =?utf-8?B?MVhMcXFCeDMvQWsrWGM2MjBkeTI2UTUwZmFGTnh2RWRnZ2R2V1lvVTJ0eXdl?=
 =?utf-8?B?aDZDWng3MUVnY1gvVlBCWEczamg4T1czem5LczQ1dk8zaFIzbG12ZHdwQUYr?=
 =?utf-8?B?ck8xRm0wamIwWXFpSTZGYURrM0pRTXlINnRSN1ZhTnJJS1dOVVMveklUMFgz?=
 =?utf-8?B?YmNlTlJkbTU4NG53cmlvSE5memQzQnhRTzlSSjNYQ1Q3SHh5ZVlKcy9HcEtZ?=
 =?utf-8?B?a0l1RGNtdHROSENzbjhGaXUwSm9RZ29MN1dRdmJTN1FjMFp3aDBmMzVITWVI?=
 =?utf-8?B?YkhwVkZNSm15ZC8xZGZjTjdwTUFlc1crckNaUTBiTlNNME5DNFpPTktEQTVy?=
 =?utf-8?B?RmVINGhzRGR2SjFYamt1SnIrMTdvbWtTUTJWQVhFaXlWRFB2T2xwRUhmSkxX?=
 =?utf-8?B?eW1EM0dSSlJzMGEzV1UxZVYzTTVOb0VJVDlFQnMzMHlGT0xZWFY1UnVHbDI2?=
 =?utf-8?B?VkdabWEzM2pFZXNWTXB1cnRpL1YySHY3WUxWdDJTdFpuclozcFMvTzdQajJJ?=
 =?utf-8?B?MnZYSTdDSmp2SkRvWDhQQjVnakJzT0ppN0xqdXFxMzQ1dnp6elNidG9DYVov?=
 =?utf-8?B?eTNOOHNycE5QVjVkejFvc09JcVlyR0Y3RFlRWktjTGpJTkRhWHEvTy9pU01E?=
 =?utf-8?B?bFpjNTFCRXhVT1paUENpWGZyVm1zaE1RUkVTTm8waFIrYXcrMUEyc2E1Yzd0?=
 =?utf-8?B?OFdLdldSV0pZWTFmMDFUa1hlUXRPNjErNi9qWFp1YVRZbW1aLzArYjFhK2lV?=
 =?utf-8?B?VkdoZ2RFcjl1YTNUc2h6NHExUnpsQUdLQWhrd25FQWZmbEV3aHhkOHNLKzhy?=
 =?utf-8?B?aDFzQmIraW8wYVlRVnRTakRiU29VQ1ZDcTNIbjI3Z3ZnSEt3T1JKc1k4WGE5?=
 =?utf-8?B?MTMrZ3IxTGlWeFFQbUg4aEo2YlN6c0EwN0lwUUFlZHRwN0xQVlM3QlVvd1Mz?=
 =?utf-8?B?ZE9iWDBZUUdBQ2NYaDZDbHJYNXZKU3pNM1NjN1RGVTIxaTNZOHpUOTl2Nzh6?=
 =?utf-8?B?c1FxZWNZYzY2RWo4T2xiUktXbkFicWlEbTRXSXdQYncwdVNnZ3hncHJRM1Fz?=
 =?utf-8?B?Z2NRNGVGbWJBTEU2MmdQTCtRR2pYT1Zob3dXREhyUXRpU0VYa3dKamFlL2Ju?=
 =?utf-8?B?OUdEV3lKdmwyb29NcHVvV1F5MEFpRHQ2bVIxZlZoWFh2NjZSMmNWSTJqUFg0?=
 =?utf-8?B?VVFsZ1JTU0N5ekFxYmw3STcreUhWbUU3eTRnd0hWU3UvS0ZjMHpFS0pMRGxn?=
 =?utf-8?Q?3dtR5w23YxLfNjIO6r?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d1025c94-460b-4e90-4cca-08df5ccdb2bc
X-MS-Exchange-CrossTenant-AuthSource: DS6PR12MB534567.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 06:11:04.8148
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yTVNMfCu5EigtKihbHmbmLMWJh0o+bNgUbqkSNXKhi5vnTqp+pffb5pTG8AboL8W
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8745


On 11-11-2026 11:10, Akshay Gupta wrote:
> From: Prathima Lk <Prathima.Lk@amd.com>
>
> This change documents the SB-TSI Trace Buffer Acquire Interface (TBAI)
> in the amd-sbi guide. It adds a prose section describing the shared
> /dev/sbtsi-* node, the I3C-only requirement, the acquire and flush
> operations, their return codes, and the serialization with register
> access under the device lock.
> It also adds the SBTBAI_IOCTL_CMD kernel-doc reference under Driver
> IOCTLs and lists the ioctl define in the user-space usage list.
> The documentation build was run locally to confirm the new section
> and kernel-doc references render without warnings or errors.
>
> Signed-off-by: Prathima Lk <Prathima.Lk@amd.com>
> Signed-off-by: Akshay Gupta <Akshay.Gupta@amd.com>
> ---
>   Documentation/misc-devices/amd-sbi.rst | 60 +++++++++++++++++++++++++-
>   1 file changed, 59 insertions(+), 1 deletion(-)
>
> diff --git a/Documentation/misc-devices/amd-sbi.rst b/Documentation/misc-devices/amd-sbi.rst
> index 648d743903b7..9cf7c003d00c 100644
> --- a/Documentation/misc-devices/amd-sbi.rst
> +++ b/Documentation/misc-devices/amd-sbi.rst
> @@ -53,7 +53,7 @@ SBTSI device
>   
>   sbtsi driver under the drivers/misc/amd-sbi creates miscdevice
>   /dev/sbtsi-* to let user space programs run APML TSI register transfer
> -commands.
> +and, on I3C targets, TBAI trace-buffer commands.
>   
>   The driver supports both I2C and I3C transports for SB-TSI targets.
>   The transport is selected by the bus where the device is enumerated.
> @@ -68,10 +68,64 @@ Misc device:
>      crw-------    1 root     root       10, 116 Apr  2 05:22 /dev/sbtsi-4c
>   
>   
> +Characteristics of the dev node:
> + * Different xfer protocols are defined:
> +     * TSI register xfer (SBTSI_IOCTL_REG_XFER_CMD)
> +     * TBAI trace-buffer access (SBTBAI_IOCTL_CMD), I3C only
> + * Requests from both ioctls are serialized under the same device lock.
> +
>   Access restrictions:
>    * Only root user is allowed to open the file.
>    * APML TSI Register transfer access is read-write.
>   
> +Trace Buffer Acquire Interface (TBAI)
> +===========================================
> +
> +Trace Buffer Acquire Interface (TBAI) is defined in the Thermal
> +Management (THM) block for the BMC(external controller) to access the
> +Microprocessor's (MP) trace data, and the interface abstracts away the
> +Trace buffer target address space for the trace buffer destination.
> +
> +Trace buffer target (TBT) refers to the on-die destination of a trace
> +buffer entry.
> +
> +The Distributed Trace Buffer feature is to have a common debug tracing
> +solution for all MPs, that is natively visible to the BMC (APML/MCTP).
> +Each MP (bootcode and off-chip FW) puts trace logs into its local buffer
> +and provides an interface called Debug Trace Buffer Acquire
> +Interface using SB-TSI registers for the BMC to fetch the debug
> +trace data through the THM out of band (OOB) I3C.
> +
> +TBAI is accessed with SBTBAI_IOCTL_CMD on the same /dev/sbtsi-* node
> +as SBTSI_IOCTL_REG_XFER_CMD. It is only supported when the SB-TSI
> +target is attached over I3C; on I2C the ioctl returns -EOPNOTSUPP.
> +TBAI requests and TSI register transfers share the device lock, so
> +they never interleave on the bus.
> +
> +Two operations are supported, selected by the command byte in the request:
> + * Trace Buffer Acquire (0x31): read 1 to 32 DWORDs of trace data from a
> +   given look-up-table (LUT) index and entry offset.
> + * Trace Buffer Flush (0x32): reset the TBAI internal logic when the trace
> +   buffer target does not respond. The 32-bit flush status (0xDEADBEEF)
> +   is returned in the first DWORD of data_out, low byte first;
> +   fw_ret_code is 0.
> +
> +The ioctl returns:
> + * 0: the request completed. All requested DWORDs are valid in the
> +   fixed data_out array of struct apml_tbai_msg.
> + * -EPROTOTYPE: the trace buffer target reported an error. fw_ret_code
> +   holds the AMD_SBI_TBAI_TBT_ERR* code and data_out is zeroed.
> + * -EMSGSIZE: the device returned less data than requested. Nothing is
> +   copied back to the message.
> + * -EOPNOTSUPP: if the SB-TSI device is attached over I2C.
> +
> +After -EPROTOTYPE or -EMSGSIZE, issue a Trace Buffer Flush before
> +retrying the acquire.
> +
> +reg_in[4] is the actual number of DWORDs to read, from 1 to
> +AMD_SBI_MAX_TBAI_DWORDS. The driver handles the hardware encoding and
> +splits requests larger than 8 DWORDs into multiple transactions.
> +
>   SBTSI hwmon interface
>   =====================
>   
> @@ -126,6 +180,9 @@ Driver IOCTLs
>   .. c:macro:: SBTSI_IOCTL_REG_XFER_CMD
>   .. kernel-doc:: include/uapi/misc/amd-apml.h
>      :doc: SBTSI_IOCTL_REG_XFER_CMD
> +.. c:macro:: SBTBAI_IOCTL_CMD
> +.. kernel-doc:: include/uapi/misc/amd-apml.h
> +   :doc: SBTBAI_IOCTL_CMD
>   
>   User-space usage
>   ================
> @@ -166,6 +223,7 @@ The following IOCTLs are defined:
>   ``#define SBRMI_IOCTL_MCAMSR_CMD	_IOWR(SB_BASE_IOCTL_NR, 2, struct apml_mcamsr_msg)``
>   ``#define SBRMI_IOCTL_REG_XFER_CMD	_IOWR(SB_BASE_IOCTL_NR, 3, struct apml_reg_xfer_msg)``
>   ``#define SBTSI_IOCTL_REG_XFER_CMD      _IOWR(SB_BASE_IOCTL_NR, 4, struct apml_tsi_xfer_msg)``
> +``#define SBTBAI_IOCTL_CMD             _IOWR(SB_BASE_IOCTL_NR, 5, struct apml_tbai_msg)``
>   
>   
>   User space C-APIs are made available by esmi_oob_library, hosted at

Hi Greg,

Gentle ping on the series. Please let me know if any changes are needed.

Thanks

