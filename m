Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.104
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796547499;
	b=GztHMbaNNc7LYSbmeVhMHlj7raK/dkx1i71qCGeO/265mAaN2pCJOQORiecl231lgP0P
	 XSV+ngxihh7Y+F8ewcDJ5GM+/m0cjhPKEzPjrA//6vyr9cmqlPAIesOcwS5GpfNmG/6QN
	 +TQS7kcqTUtvkilQClmxZjeHtshCh8FzFefsYRfGWP+Nr0HhDdmPPSy+8jFcrt4/D7ZFB
	 AjntIjCnqLah0snwWLAkjHLiAhBodmdlymA73K8RCjVA/az4vZWapQmL28Acay7xEG9zJ
	 OC3m56uAD6itdej6tBLxZN+tfguWkSwLpaKRIaYffNS5YXT0X0LWJGA/KIKlEW4skSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796547499;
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
	bh=K7tQlRabaKsJUf9cT9ltNXtEajM2+aXa8bRQHqML6ag=;
	b=LWQkMX0IGypSO1wdw6/gtbm6R0Sr2RQZe5kQ1rDu6b4NIOj0pIqPHPTw4iLsBU48JPtJ
	 /rOQo9S5o/rcV9haf0saLbjjbqugOTYDldGcI1yhr/X5arttTKUBsB3UJslVDuAzHXcbG
	 AB3pxRVsYloTBdTmsn6HGDztSEMm6BcfCCZ/iTTVL3w7OUP38UbmzBHzyD4jTuZ25WBUj
	 2FLy+NezHKHklQuf7fEG/u1EeAJWZuSlpv2kdQmxuPwUc8GIjRgvOnPksocpCGBTIl3yQ
	 esbXptU1M/t1dKe/ap5WZ9i7abmvGYCd2ay4KJxXxw8c4RfGOss3YnmUf1dQCrN0NOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vaisala.com;
	spf=pass smtp.mailfrom=vaisala.com;
	dkim=pass header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=jIzxvuKc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.104
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11020104.outbound.protection.outlook.com [52.101.84.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 945DE606A31F;
	Sun,  6 Dec 2026 08:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 945DE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vaisala.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vaisala.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=jIzxvuKc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VnctYLxr3of/gNrf1E1h062amBhxwDBkniCrIW8kIYwT+Mqi+FBTAqIhdheaTEnIDJRW1geaS0u1wAZcig1quB0kR+MBKVzX2QUzO8DXfqwJBvvEPB4L2UNovnevDB5mKh9XjVPXEXFqWVcSKGIYeGeoteG6lZKxm68QVTM+e+HF0ARscm/ZfWWf68w0lNfUqGgyMmKuTJREkqCFV0YlABqfeXigkznPQDuu3+lqNqPyBO6zHjhLLluojvZiNcIhdMUsn5zqvl4M2dhtKXpk7+R9+3eEntkjGMKfArC2/MZeP8g8Nk8EzezSScP+5UHa3yVkzBMaENQb2vdBwuTGvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=K7tQlRabaKsJUf9cT9ltNXtEajM2+aXa8bRQHqML6ag=;
 b=G/+yrnYh0DM3wY0aG8AEW22S2fuJAjRIIM/mFldNhLzB4wyf39HszbgsSh7AHabL6TRWJBKavGji8On2eKGJ6aE3qS1rAsygn+l89M1PNBpOU/DVHB2XEhcf/E/+gayoWTO65+I09sWHodvsjraI/P1q/qBm/JNQGSt8CnjWsmgRz+nzTWh7QeMZFZTXrpcRjhcviq2gMOqpjY3YTMYfesH9BZtUYmDimQKLhXejzjIAdEyA4qJePDTY3VAroHpA0Yoy0bUNQ8uoIGQinoQUgFOD0VyHS5n2vss3FFg+DJk9EmL1TETAp/ONwOZtZqox6siJSPJ8GTnMikLwbMWLdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vaisala.com; dmarc=pass action=none header.from=vaisala.com;
 dkim=pass header.d=vaisala.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vaisala.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=K7tQlRabaKsJUf9cT9ltNXtEajM2+aXa8bRQHqML6ag=;
 b=jIzxvuKcouT6koqOya47I3sX/vdzKmA0ZdJEaEHoz87M80bTVHsIPLjvkFgmVpFoyT6f4omHSA85C+2vsjECj2LXjKOEgBcSUngnkTXMArvAIJRVnkL2mX+e52bvz87+0jArwaYF3QoK8Wr4xD9F1toG/MHlIgwLm1NGpvQ9O5VqRW9AuX1I/OWKJfGeyJzsGeUb0jYP2hmDB3LFpB2I/YNjkkQCgtaFYCqtY7gaE3l5mm3T/o6guk3c4Bcz9YmBxuRTQylOyPFPkkJB3sd4xKpJeZD3fWWuzXqghH8mRASZf1YywVmTDdP6vGH3cF0Be+rXS0cI18Oz6o3HRA1zJg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vaisala.com;
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 (2603:10a6:20b:819::9) by AS8PR06MB8101.eurprd06.prod.outlook.com
 (2603:10a6:20b:3cb::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 08:58:14 +0000
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583]) by AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583%5]) with mapi id 15.21.0662.004; Sun, 6 Dec 2026
 08:58:14 +0000
Message-ID: <5e599725-2623-4123-933b-c53c277bd7e9@vaisala.com>
Date: Sun, 6 Dec 2026 10:58:12 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v5 0/2] mux: gpio: Add optional enable gpio
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Peter Rosin <peda@lysator.liu.se>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 =?UTF-8?Q?Alvin_=C5=A0ipraga?= <alvin.sipraga@analog.com>,
 Conor Dooley <conor.dooley@microchip.com>
References: <20261120-add-external-mux-enable-gpio-v5-0-0b622c1a76f7@vaisala.com>
Content-Language: en-US
From: Tapio Reijonen <tapio.reijonen@vaisala.com>
In-Reply-To: <20261120-add-external-mux-enable-gpio-v5-0-0b622c1a76f7@vaisala.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: GVX0EPF000982A7.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:401::3d8) To AMBPR06MB107719.eurprd06.prod.outlook.com
 (2603:10a6:20b:819::9)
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
X-MS-TrafficTypeDiagnostic: AMBPR06MB107719:EE_|AS8PR06MB8101:EE_
X-MS-Office365-Filtering-Correlation-Id: c7333430-b6e4-4d8d-b965-08df53770fd0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|10067099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261028144727099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	jMiSr6nsg74jsbfI60m1InVTfSzdd+7cOWgzo7bvVo3sli+tDr5l18rE3R7KAgo7bIq1AFcYSlcluqA8Jj5Pkqs+BU7AJrZmHXlxoSqTOLmQ0BLcRiQaVK2H0MhdE/oREm5wueyv5dNefrrV3c/F0OcXZM0VrKz8zUYFAlosh4Trp3Y1KRGuhEYN/wPrUYQupKqqipvLYgYj+PVPkG8eYnBcNOoajqQWvGXl9vlG6mUKxJ0X7SOtW6OTy6ecjWmTQcLKtBeLTbPEDLodhzQp3XW83D9qV82PDEemNuXPZrdGSesSFAFT/ozcQm30uYT9zUL0uZWuBnscR44L8KsPvdujDmGDDdaPuOzumhPMHYx6C8Pi1xUS9H7SFx9FNCZB2T58kFMzdJK6Tvh0x3ZHJvv7g4O8jKdGvnj5KdbutGzISe/Htn+i0OCPO/R33r9tL3j4N4Z4+H5nYbtrd/nWNQbmi06OfHOpN+70eEuJp4SmH18+lx3hJMpY52ZIr2WR1mw69au3jXr4FWi/mcLqcu4/txy4THj6D7gMLiETOYQiBJU99n/b4hN9q3P3DmCOzV0UhF6BL5ZL0a5/tTRW7YAMEkWgFe8IPm7zBChRI1tx6ZXpVcypgZKn5q9urxuYXWDSAOxXzgvpsV8WT52u3q2jQjZjykrsUvYfeeY7kqY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AMBPR06MB107719.eurprd06.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VWFmWElpNW92a2FNS1ZTZDhVK253YmIrdTI3MU5hK0dCQ0xPaVY3LzlDSnU4?=
 =?utf-8?B?KzlaTUFBSDl3Q1NNYzVMT3MyUXB6Yk1KblVxNDB3MVc1ZS83bzUrYk1KbGpu?=
 =?utf-8?B?Vk5RNGhHVW9XUjRBYytmZEVpOHFoVGRlYTFiOHI1L3d3bXRQeS9pUlpjNkxZ?=
 =?utf-8?B?LzVEUi9oaHJhTEM4NFM5ZXpwOUl5alFoNXlpWWdkMVN2Z0RFb3lydERoaDFm?=
 =?utf-8?B?YVdiMWtaTGRnZkx6TXFOYm9walR6bVBzK0NSSUU2dUx1NXk3RlJLakwzNkdU?=
 =?utf-8?B?Y1ZQSUI1RGk1ZFhjZVg3WEpRNG9NU2E1b09UNDlkMCtmenBqVFJnbFNlVWRX?=
 =?utf-8?B?UnFuSENFRGFVa0JTQ1A3aVY1WFhpbXJGc3ZMK3NFd0Q2NnV4c2xpUEhMWCtI?=
 =?utf-8?B?OWFOR1JlMFFSNU53SEI3MlNITmJFQXA4QU1NSmxrS1Y0OVVranUwMTd0K2Vq?=
 =?utf-8?B?bklwMk9YOEFnTVNGUGc5TlFLa1REa3J0dDdHUE5adHY4cnJRUnpoeWxtRldG?=
 =?utf-8?B?WGo2TithazN0Y0FZeFBIWkRveGs5TkRYeUJHckovQ296UDFkU3JnL0JKdzJ6?=
 =?utf-8?B?S2pPU3Zod0lkTFVGdmVZY3JuVEZ4RzdIL0UxV1dRb3daRW5wSjcxakV5ZEJ6?=
 =?utf-8?B?UGRlYkEwbUc4dmxXWVk5RkxOUlZkWE81SktHbk5RQ1hRQ1crWXErdmw4cTZo?=
 =?utf-8?B?aGRwRm1RSDNXNU5VMXYyMERGL3lEYUlsY3VHYnZXY3lEWHRGMW0rOUJaL3ox?=
 =?utf-8?B?UUFScllodlJRY1cwaVJEa1hBQkdHb1VRZk5VOEZkWktRMW9yZkJRT0kzMExC?=
 =?utf-8?B?WGl1enUweGQvYk1sbks0dkkvT0hoT1ZNUHdnYncwUi9JZ1ZIUzROTndqSW16?=
 =?utf-8?B?RWM2cUhyYlQxRzkxb2owS2k1MlFvQTgzWFBrZC9uQklUQVlIOHprMGU5K3Ur?=
 =?utf-8?B?WUg1UEhXemFUSTdTeTZBL0RhZUFuTzVEbzRRdWZ0Vy9nWkQzTDdnQjIvYTVO?=
 =?utf-8?B?dG1Ga04ycE52SXJqeEk5a2FyZFRrQlpTS0s5V1kzNHo4aHNTazhnRHRZUk1y?=
 =?utf-8?B?SUVSdHFPdWNBSkZpYlRPeU1wTkdWNlpBRXZkQ21oOXBPL21SckN4V09kbXRS?=
 =?utf-8?B?TFpoT0thYlVpUmxReWF2djJyMWlld3V6ZXdiKzVaNlpQak4zNWtnM0dDOEJq?=
 =?utf-8?B?ejI5SEYrYjB6ODJMRkJJMUN5NXB3MVpBOVE5YURScmFlWkdrWWhycWtFZU9L?=
 =?utf-8?B?RkphdU9jeDNiSTgwSkRjTWxvK0c5dk1Wa3NHN3JnQVBTR3ZzYmNjeDUwRkdx?=
 =?utf-8?B?czdHYktFNzNZQzB1dnhia0tPSFkzSHNJRUZIVzVnMThQQ1g3SmkzMXB4M0lV?=
 =?utf-8?B?NmJPS2pVaFcwMC9WN2k1eUZLTHcrb3BlVysveDhIa3d4QklYbDJjNGhrd1ZB?=
 =?utf-8?B?Nm44VllrQWc1eWg4NlhhN2tQOExSTTBtbis1eHQzSzBHUVFIMUQveVM0MUFx?=
 =?utf-8?B?R1Q2MFVHd0pjZTVqYzhVcnB6Vm1wTms5Nk8vcGdoNVlwYk1NenZidDFmRS90?=
 =?utf-8?B?RDZaNUp2c0ZqR3JSUSt2dVVNQ3BHYmFVYlNTTmZEN0ZSM1RvVjlDZWh2c0Z2?=
 =?utf-8?B?UDdOZVM2WHFkRHBPY1NXRkpibWZxSHFWbUV3VHozSTlWYkRwTzVJeGlwZGFH?=
 =?utf-8?B?MUZxMk00dnNvaStiUmg2blc5UlQ1dit6bld1ZEM5Tmh1SCsvWTJOeGRKbHhM?=
 =?utf-8?B?YkVRNS9YYTFONVBucTZ0QU1wMCtHdzU1SUxTa0ZBekJsVWQvV2MvdEwrdzdB?=
 =?utf-8?B?MXJlOEVvbU9Ub0JtMmJLbFpYazUwTnlFelRUd0lVSG1hdFI4WlVzT3BiUlRR?=
 =?utf-8?B?MDdxc3NuL2FONm9VNTdRU09TL3grZjBLWTJSV09KYk83RE5zcmlJaUNqcDIz?=
 =?utf-8?B?bnhiMUlUZENSK1ZkTG9nYmRUNUxub1RkNk5KOUt4cXpLcU44cTBBY1B5bllw?=
 =?utf-8?B?NVBLTWVZTmRISWpOa255VzNZTE5KREdXSkoxZ1NFU2VqNEo5R20wd0ZoT2dL?=
 =?utf-8?B?Qmx2dUtreEhVMXgvSGxaTVRUY3dDK2w0MVU5ZGxKTlE2VWFJQXFacTYwSjhw?=
 =?utf-8?B?Z3k5RUJYTVE0ajByalIrb3FaS2swQ0ZPRnhrWG0vZEdRN2NrOU9PM3h4VXo4?=
 =?utf-8?B?MTR0N2JnZmFhRm96QnBGYmlmQ3ZUWnhqcER4cGdncDJKT0tRYy9qL1dneXNr?=
 =?utf-8?B?NjNXYkU3REU1NDZxcCttOGRZa21odDROa1c1b09RRmNsclhNUnpuSnhST3Vw?=
 =?utf-8?B?SDFnNTh3L3NDZ20vT05RTkVrV0Z2TFVMa0kvNjdvNkFVOFp1aGpIS2dHVU9a?=
 =?utf-8?Q?Nlkcn1AtNBdEUV9A=3D?=
X-OriginatorOrg: vaisala.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c7333430-b6e4-4d8d-b965-08df53770fd0
X-MS-Exchange-CrossTenant-AuthSource: AMBPR06MB107719.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 08:58:14.2951
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 6d7393e0-41f5-4c2e-9b12-4c2be5da5c57
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ykeKH8zF3QonpXJbVfmdCM56VdtZYn8EcpClveE2xRr9ZpblLyEGIut5tFPix0xFnrU6onoN9psCNbE3xDMeg2Mlr6ZZXc3JzmDR4QUCdM4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR06MB8101

Hi Greg,

A gentle ping on this series. The binding patch has Conor Dooley's
Acked-by and both patches have Alvin Šipraga's Reviewed-by; there has
been no reply since the resend of 2026-11-20.

Peter has not replied to any of the five versions, which is why I sent
it to you. Can you take it through char-misc, or should it go another
way?

It still applies to char-misc-next as of today.

Thanks,
Tapio
