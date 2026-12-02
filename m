Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.74.86
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796183529;
	b=Yh/9Nmfu1RVO7sWtuIu3Rlv5QE0mYo8Sn1cJk9RRtjzhyB1wRntiBTD2tBRTqwMjGejM
	 lB71KcHbMsOZUT7ogQZHcG775RznveiIMmmwqurbkct0ChnFpFKVUYqse3GSdZA8Q4LXE
	 LDmyeWmmfUqbzpQzGY8+X5+J/MrbN+5iVUc3GgpibnFYK7R2iSzgwwQMw4rAyagar062+
	 Mj5j36HW1rNTAEzoyhxIRb4tWqbzIlYScm0I0PdGD4VjJcy64mCiChfkBwJOm1Ys21SN1
	 CBpKHKRbPY83R9t5HFiNGW2ZWvJg+UprHUafXcksRMN2ZsFjqhl8J59MP7O1hZVFs9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183529;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=G/VtLHqlDnkVWjGdgs7TWKVGaeIDMgSPafYg3V8Cadc=;
	b=rwAjf3v8GieWNPj7ZoSeZ3aqG1d/Kfs3Mgjn59uQ1c4i5nW8Je4tY5WWrnUOTATS1Csn
	 bAjM0ompcVOs2t2WxbCckbhp+SevzzJEuHBSD3Q3z6yWe8vsNPirG4QY4dTKD27EpR6RP
	 xxx8ud8/xkCGt2riOJAwmAKGIF2aAlp7nuFQusAfO2w/H279lla1k7YgugpGKxq2EzF5w
	 kFEgUnZYF5hFVEfdqhexSUZT509aJEa5BGgMZPw4Znsz0tPcw4Unakwj5olSfnU3oVTdm
	 r+KIGFuGfqhjS1wLM/HZlRv0i3SUSO7RQelkE56OcsAqftrHcN8x0LHH/W+7yAEXyUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.in;
	spf=pass smtp.mailfrom=outlook.in;
	dkim=pass header.d=OUTLOOK.IN header.i=@OUTLOOK.IN header.a=rsa-sha256 header.s=selector1 header.b=rRdMhpV8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.74.86
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazolkn19013086.outbound.protection.outlook.com [52.103.74.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9263606A31A;
	Wed,  2 Dec 2026 03:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9263606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.IN header.i=@OUTLOOK.IN header.a=rsa-sha256 header.s=selector1 header.b=rRdMhpV8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tF3cBarSGSyS7oLNqK03QzUXu2cCw17FkQTI8ghZCNDCOnjwUFcU5igKtaXX2J7q4ibS4eavSBMeXuxdJ0/2fffOoT+AZJazNSFPnAVh7XLJgn3kjV0fOv7x2HMmYaIqxRTHJmtTWJobybTcSKdb5mHYM15rqYLZodgVgx3DVh9XCV+3AICqraFPTKJYjI7tNkMsYKuEnhYN+s04XwcjmZ+q59/Mjf6ljpTPwlk72IQATRqK/1Rys+c5prnUknC3ewRaCdwoTRnrP7KlUvPCEs0EwJUQDqup6W+GdsWZZEw21iMRdUU6JWa67jtbvrzW9FVunMFkLCeRH0aE1wT56g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=G/VtLHqlDnkVWjGdgs7TWKVGaeIDMgSPafYg3V8Cadc=;
 b=Mpf70gDYnlmpNb+APbJ8RvzfGpvAk/Ad6x3r2R19aFpwmUy4fahWGDJHvSPBEfAgf/EXIYnmcEddPTUu6rYy2JswzcHYeNmIzBxvg1WU+L63GYW19ilaz5ahVrfgUJS79CBeVVJMacTqFoMGmNzDk2j2Zg+xfFhrHcDBMTQHG5i+qniqDobeMNl85BEUQg06O3AJLDPKE47cWEQrPXa1v0N09OPii1ntJBjvfSQlz1xrxZvIlNu2Um7ZpsTAe4EhflY3rwZCe9bI+ISPDrZQ0nM6JxshZUVCG2zrmugpn7LsFdngAWuOCjHvRWy5wJzWehOynbbFtOzBVlXLa+PhxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.IN;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=G/VtLHqlDnkVWjGdgs7TWKVGaeIDMgSPafYg3V8Cadc=;
 b=rRdMhpV8rnMOjA3vrJBdH76c3LyyIo8duqMJb9kp8JetkuzVeYGnQ+mCAlmnnemExCX8lLe+iWxGMtHa0w2/bn1rqK4oP+mKVkluXr4sQxSwzPONr1RwrWwOe4pvjTdvjjR8qj4v2f3k6RgPxSsCBthfQ9nPwumROpF8Z9I4wB2VyhPzLmIiLNbczh30mrHr9je90jt6dgyjm4BbsA7BwYIjrLcBqIEKZViS3FqgV7/50sMxa3sDh6BU4rFhDRINxKOAG5FGl0IyqHVgC52f0o05XCNEJa65FFYIe7+6ubkGY9Jc7wSpbN85IRwXrfME+01YR/85D4S1T3Jvb2oN1Q==
Received: from TYSPR01MB6204.apcprd01.prod.exchangelabs.com
 (2603:1096:405:53::14) by TYZPR01MB7955.apcprd01.prod.exchangelabs.com with
 HTTP via P2P; Wed, 2 Dec 2026 03:52:01 +0000
Received: from TYSPR01MB6204.apcprd01.prod.exchangelabs.com
 ([fe80::fb31:bf3b:597e:24e3]) by TYSPR01MB6204.apcprd01.prod.exchangelabs.com
 ([fe80::fb31:bf3b:597e:24e3%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 03:52:01 +0000
From: Shujath Mohd <shujath@outlook.in>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sdm845-tama: Enable RGB and flash LEDs
Date: Wed,  2 Dec 2026 09:21:51 +0530
Message-ID:
 <TYSPR01MB62049BC8228CACFE531931F0C34C2@TYSPR01MB6204.apcprd01.prod.exchangelabs.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20260911-topic-tama_leds-v1-1-863badcf5ac5@oss.qualcomm.com>
References: <20260911-topic-tama_leds-v1-1-863badcf5ac5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0301.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:220::15) To TYSPR01MB6204.apcprd01.prod.exchangelabs.com
 (2603:1096:405:53::14)
X-Microsoft-Original-Message-ID: <20261202035152.161906-1-shujath@outlook.in>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: TYSPR01MB6204:EE_|TYZPR01MB7955:EE_
X-MS-PublicTrafficType: Email
client-request-id: 6d26edc0-f236-47d4-beec-bf54d6e88b1b
request-id: 15b2fb24-c43a-4c1d-d217-08df50279ef2
X-MS-Office365-Filtering-Correlation-Id: 15b2fb24-c43a-4c1d-d217-08df50279ef2
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|55001999006|260925184616899003|24021099003|25010399006|6090799003|23021999003|19110799012|8060799015|5072599009|15080799012|51005399006|40105399003|440099028|26104999009|3412199025;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?dWRNaDVqUU5KZXZ0cktPd1lHd29SSSt6SjYwZDR4L2NHM1N2RVpuNjJJQUE3?=
 =?utf-8?B?UkowNmp2c0tvK1JpdFJJa2tBdEV4WUVLWmJRUSthTlFSaHhmQmVGM2JzRjhI?=
 =?utf-8?B?dnE1eWJKbm9meFpmU2hrVm0ya2ViVlVMcjZmNGJrN0x3SlhtcWxrcHRqVVFF?=
 =?utf-8?B?WEQ4eTY2d0ZaaVRONG9HRXZkVmEzV0JRbU5vQlQ5TmwvVG5ZdUV5YlFuT0tV?=
 =?utf-8?B?ZHVmRFB3dXhuTXViaXJWOEZwd2pNeEpsQnRqSWkxWGpiUktWY1FIdDhTaEdG?=
 =?utf-8?B?RERkc01tbis2Q3hXK1VGVGpFQk9ldHQ0eDkwNHkxS1RQd0szQ3pqS3MrMW9z?=
 =?utf-8?B?WmZDNElQQzNiYi8ydjN3ek5RTUtTbEJkb1dtNFVKWEF3KzRuQnBZcVpXMmpL?=
 =?utf-8?B?aXI4d2hlcUpkY2lBLytJWHBubjRsa3huOFNWRFN4NTB1amxpUjNFNU5HRWUz?=
 =?utf-8?B?MmtVbTFrYjliVlg1QjZ5Z2hhNmI3a3ZCUG1BUjVMdW1iRTdja3JmanBsQllF?=
 =?utf-8?B?bHduYXRmV0ZteStTMUVnd0V5Q1B4Z1VlMXBUYjR4bWpEcGRONkdzNUprajRO?=
 =?utf-8?B?SUJnaHdwR05xOGRtWlFHZ2t5NUt3dU5OUC9QalQvblFrS0ZDb2JCOGxHRnFI?=
 =?utf-8?B?MDV1Q0QzWkw1VFpmWGVsbXJtTG5oNFVwamV3b2U5U0FUWE5va0dDYXJWaVFo?=
 =?utf-8?B?dDlWL1h0NmNrTm04eEk0QUZtV2dnaUNLblh6bm9xODhjaENob3ZXVFBGNkdn?=
 =?utf-8?B?aDJFYVVlVEJUR3hlK3lta1JHak1MQmpOVSt0UmE3TlYybmNLRUN3akVHa1c5?=
 =?utf-8?B?SG9xL0R1dGFpcmJsdlNFWVVMdzhrMFF5Sy9mMUsrbWtMTXVCdlZvRkNQcnlj?=
 =?utf-8?B?a2JKdDlHbnRvWjRPZGVDVWkwUjJSZHU1RnBFcjJTSUh4LzNaWmMzRlh5MmVl?=
 =?utf-8?B?MGdVdHdXM2tQYlJVc1QwMmp5UkR1M3JGeSs0L0dHS1h2anZxbzlRWGNYTFNJ?=
 =?utf-8?B?Q0ZHVi9FeHMxZzNXaTdwMXBUMGJTUVFqbGdTdUJ3Y1E4UzdUMUxoSFZmcmty?=
 =?utf-8?B?RjRzb2dSSTR0RDc0K3lwdFJzbEVpcW8rOVNBWXJuUzJUemlCZDFKRFJ0SWE0?=
 =?utf-8?B?TWp3RFdvaktNQ2ZPVDJydHk3cTAyOEs3Z0JCNUFmdSs5aTFhRWh4KzlIWmoy?=
 =?utf-8?B?Qm1nemx2aFpwVVNFT3J1bHAzU0FTQkdJU0VPcXlRS1J3SUhmTDNWOE02UkpY?=
 =?utf-8?B?NnNoTnYrZ0JwZURPMHBwcSt3aUtFMzgwTHprY29lRUFwSnlBcUJzdlIySXNS?=
 =?utf-8?Q?SFClbjkmQ+peRA4ve5QVS7RIWuq/Pj7r92?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?STB0alF2c21DVU9TclpHVm1xajZWQVNnYlE5Si9iN21JQ3BTd0JhOWpNRzNy?=
 =?utf-8?B?R1I4OGpwSHBWMWp0WkxZaU1od3hSUkV0MWNxK0JwbnJDNzh4ektNVTJ2NEhs?=
 =?utf-8?B?MDVCNGh4ZDVmOEl0VHdDcHJpVm5IMHJicGQxcHE2OVd4bmFVOFhGVXlxNFla?=
 =?utf-8?B?dHR2MVVFU21qU0hKSlEvRnZaNzlYR1YxdHBmMTRFNzBML2RWVXBqTmxVV0Fs?=
 =?utf-8?B?Rm5NSmFtZXY1L1BYckJSMnFGSS9PcEVybnNBM1l2NU5TQUZZblhyOTBNaXZK?=
 =?utf-8?B?WUg3L3pobTM3ZDkyYlZYQnN3bFB2bEVBUVNybks4L082VCtFVXYwK1J2dWxu?=
 =?utf-8?B?TlFaMkFXK0F0N2xtS3BYdFNtQUU2WEJ5Lys0ZGJHNlI0cXZMWHIxNjB3RVlK?=
 =?utf-8?B?bmRkd0VtR0R0L0VkY2NvNUU3NDh5THlWZVYxM2dvbUdBaUJ6ZG42dzByTFJk?=
 =?utf-8?B?c1VkTVQyRVFTYm1DM3Y2OXZiTmVkY3RkcXpMeEVNb3FFSSsra0JhMFc2QWVD?=
 =?utf-8?B?M3BER1JXaFY5Wjk3THg5aHRWRUJpSUpwNWs3aml3TUgvT0hHOUt2K1ByQW9Z?=
 =?utf-8?B?Tm1DRjZsekZ5ZUMzVDloalBYbGhTSHZxeVY0d1I4bUgyeGxWckxCSW95ZnpV?=
 =?utf-8?B?SktWOWgxRE5neHg5bUJnb251eUhFU0t4blhsdFdtdlFQZERUbmhmemV6NmhE?=
 =?utf-8?B?cWtjTGh6OWhDc1QyQnlKNmI2ZDlVc3UvOElKZEpmRWU1YTVlUEE3dzlJWGgv?=
 =?utf-8?B?SlJNTWR6NTNQVGJ1MG1Fck50b3Y1WHZUTUZyZFlla0hWN2tScUZqOFJzbUZT?=
 =?utf-8?B?bFBhQkdNb25rSGU4YVV3QWYrUHMwZW1waG1IWjhLZXZwc3ltSlN1aDFtV1dW?=
 =?utf-8?B?cXFXc2lTZW9lMzFDdlBsMy9KQzVMS2x4WW5JL0RNL0s1aFl5L1BDS2UvZFpI?=
 =?utf-8?B?TTZMNzVNcElRSU53d3dxTlQrRitmY2lSdDhBQVJFWmxYVjJBbE9pVmlRTTdv?=
 =?utf-8?B?Zk1LVW5HZmF1czNjdGJ6Q0dNUFNnQXBCQWxOY2tHd2tJSkYzZHdwY045QWVZ?=
 =?utf-8?B?VTRKTVAvcDRCMzNHT0YyTXhOVE52RjgyTFNGS2dYLytac05hdW5XRkFSKy9C?=
 =?utf-8?B?V3lzMWlWcnVOWGExVGt0L1pXUlB2U2dJZm53YlI2c2RGSTQ0OUkvYUtSaUVV?=
 =?utf-8?B?WkRIY1JyL0tYcnhGMGtJRzRqSCtsY3ZWRURuQ3hiUllLYnhseVNBN1ZqTGF0?=
 =?utf-8?B?S3BSc2VsYUZQTXcrRmd5VlNkUzcvWFBOSm5wUjUxdnZLS0FyTUtNenI2VUtt?=
 =?utf-8?B?RkE3aXFlSnJpS0Y5bjhpUCt5d0lFL2FhR001dFdWdWZhNmhuUU9VdVoxZG5H?=
 =?utf-8?B?V0tBaXlqUXpGWXFvTzNyakU1WXFJTU5MTDNMUE1lN3dlWlJjSXFtUkRvQXor?=
 =?utf-8?B?azIzM1lXMHRwYk9UMVlJbXEzc0VVcFhNeXBOYWFGZ2VldW54cEY2TXl5K0hP?=
 =?utf-8?B?bFMvSlFWSS8rdnNET3RCZ0hQdEhQM3NvRk1WOG9GUytnWU1QTExuaThTU2g0?=
 =?utf-8?B?YmlTZS9tZTdjTVk3RnZIYkVpTDdFeTdvVzVrMHZaS3pQSTZrTCtTaGVpTUI3?=
 =?utf-8?B?U0dkVFNRQVVEbmk1OHFnZFRobTNSdzY2Qk1CRXNGQzUrbm1sMDlId05YYXZ1?=
 =?utf-8?B?RFhOUzJjZEJoL3RIWkR6WjVjbDN3aE1LQ3BWMXV4TXBIcldXYlJseENkZ3hi?=
 =?utf-8?B?cXJhcDlJK25ETmRHT3dZeHBxaW0zd0ZsTjZUS2FRS0lIbjFRSU1sWk42UWZp?=
 =?utf-8?B?UHBGd0ZqckFIRmhrekwvZ05tdGdjVDhoMkZPa0N5cyt0c29SdndUNnZUMW9I?=
 =?utf-8?Q?EknVHQXnFwusI?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-3e488.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 15b2fb24-c43a-4c1d-d217-08df50279ef2
X-MS-Exchange-CrossTenant-AuthSource: TYSPR01MB6204.apcprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 03:52:01.4778
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYZPR01MB7955

Hi Konrad,

I carried this patch on top of v7.4-rc5 for postmarketOS on Sony Xperia
XZ2 Compact (apollo / sdm845-sony-xperia-tama-apollo).

With pmi8998_lpg and pmi8998_flash enabled as in the patch:
- leds_qcom_lpg / leds_qcom_flash probe
- /sys/class/leds exposes rgb:status (blue/green/red) and white:flash
- brightness sysfs read/write works on both

Noting Bjorn already applied it as f94de513c6ee ("arm64: dts: qcom:
sdm845-tama: Enable RGB and flash LEDs"); this is just a Tested-by from
apollo for the record.

Tested-by: Shujath Mohd <shujath@outlook.in>
