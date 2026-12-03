Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.111
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796291067;
	b=j6IeCOBhiQ2BfNz1QAVYelcmwQ1MvHiTDCnIBkLqEQAzTqYp3JlDJs34s+m8gZGrxIo9
	 Dx+D+WHR0NcezaeOtRrJLOnoyZeWLGEMiWVz7H3Sf2LomyKvZrqQeWsPazjeGFpqfRWUN
	 oqeyzNEUElAWEI9y0OejOWwPR6MZ/rHa8Lc1lwvW3XBbyAo92WvMCz17/z6dxBxBxVyhS
	 MnC9f+Qi7JM6zQ1lGj4zcAkta/QxHbe+Pl7dvvBrn2EkwsBtPCKR7S8+T/a1tLy1qvzmm
	 2rKBntjSE22riDX+G6iJ/b/VGYJhsrgyyGKlEHzumkV+cPiy6OyaDs73qRLpJ1iaUYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291067;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=uYyi8EKDimkcJjsrDO1Ia9/eaXSL9JUx3N7u48Iso7Q=;
	b=Vu6kWNNX0EfKDTcHuqNhTkFR0rlsTlNfgms6A337seljkVcCffOsabqM3ZArabs44zRk
	 V4e3SdOrWwC2VkIP0eFgF+q/NTiB2OmFIKwL4JvJBbMJnVevIsimyl4ld86HxWb1HWX1V
	 B8OXE7f+0ln+Nm3G3Ub0/FXiOwjePltLuJyoM5lNLSQ75Lh3ldhsBmX1J2LS1bsh0tqlz
	 oVvF66ksF6rl+9uYeMm8zqc2ysJzk+1SKvQDgcgTox0ixGSumdl6IBbwYvGWytHrKvknc
	 NT+DRZfBy4a7xPxBSu7Uv2zdxhTkBknG0h1YmcebSRINPAM/IkLKPwNCLwtENBOMohw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=OqlAZtps;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.111
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11023111.outbound.protection.outlook.com [52.101.83.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D45606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11D45606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=selector2 header.b=OqlAZtps
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A8CunyNCyZdnY7mIkmkxOI1hSL8y8VHreJEvnyr//e9exg+ISFh/dgzkm34PUKtU63wBcl8TWAptazZEgrnOxLhbsBbeaoF1SXjTTvxoxN47s+cedu+6eB4fQ/+PJAYa7XnipSHLR3yBvc4xjXAfoOwvOzygsfap19XKboXK2lncpGnvpYqiGNP3gC5oM64OQQTb+ZY1yuE5DYWJkxfoYOZ2YRuiloUYQ1k8kFHLzH7vy9DjL58MGiZPCC2ArKP3MC0hAOgMXeJzvmRm1oWQB1EfCyDcR+0VvQ/ucV98aehoktefbpCkpuzzEAnwOpbe58Jpueg7YHP6bz7Kj+Fz1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uYyi8EKDimkcJjsrDO1Ia9/eaXSL9JUx3N7u48Iso7Q=;
 b=Oc7qvPALEvngaaVz3uaiMmH5LykuaIFPBgMuDa0uxsjNsv/qUm2Zeu2ZUf53EtmaWDSRCxPi9DiFvZW9QhNOJYknX3f59tguwdw3XLlxRa5L40u2xoYKbNIzh1v9lKX2K/FnJxTAQklrYPAKfTCDQwUKLMduPOko/cTXw7v8vfwsxnlnBnn9dw69uR4TGCcCwT+buw1c4xEp3Q4IVc/sbX8BuLi3gXcQaMGdcEVfMD39YlQZZRtfs7g/vCn0+f7Cc7yewKDfUWLoBfjVRwezBNZ9imnx3/OxoSFK99uZmLKt1hU5L4gpqzdt+qnZctzKKL4hpz+VpWrd2jRuJwEPRA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=virtuozzo.com; dmarc=pass action=none
 header.from=virtuozzo.com; dkim=pass header.d=virtuozzo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=virtuozzo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uYyi8EKDimkcJjsrDO1Ia9/eaXSL9JUx3N7u48Iso7Q=;
 b=OqlAZtpsqtyDvOVMTeYdymM+raVWy6XRc0CAP3ebfYnRCAZFFLP5W1cRvIGx95m5Rku9/5+/3eFWmf8xl+AaYOSdGy7MCJG7RAn0we8keKhQU/11rJVEodeqRgk2OtXZGQHVqSljgrpzzRZOnkpo3ZWMwME/VfrESZYqO2+ngpQCeDE+fBB0hhfpUC/xfty+sKaU7ISdK+opNLMRJA6DzZVEqbO1VCyyk3qa1NJ/Fpqje6oNUoTnhf+iodC7dGIRqOrHkTqdmiDLUsDUBWBIvHZBfPzDbj0T44uNMPPltnMUNQoM/aPOMqYCLHh0kyO6o2uaoKrkWHTQ+1fGuZI/ZQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=virtuozzo.com;
Received: from AM0PR08MB11804.eurprd08.prod.outlook.com
 (2603:10a6:20b:747::14) by DBAPR08MB5750.eurprd08.prod.outlook.com
 (2603:10a6:10:1a6::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 09:44:23 +0000
Received: from AM0PR08MB11804.eurprd08.prod.outlook.com
 ([fe80::bf46:f137:f6d2:5b3a]) by AM0PR08MB11804.eurprd08.prod.outlook.com
 ([fe80::bf46:f137:f6d2:5b3a%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 09:44:23 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] pid: use READ_ONCE() and WRITE_ONCE() for
 pid_namespace::pid_allocated
From: Pavel Tikhomirov <ptikhomirov@virtuozzo.com>
To: Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, Oleg Nesterov <oleg@redhat.com>, 
 Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, 
 Jiayuan Chen <jiayuan.chen@linux.dev>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 linux-kernel@vger.kernel.org, 
 syzbot+0718f65353d72efaac1e@syzkaller.appspotmail.com, 
 syzbot+fab52e3459fa2f95df57@syzkaller.appspotmail.com, 
 syzkaller-bugs@googlegroups.com
In-Reply-To: <20261202175542.4130656-1-zhangjiayi1014@gmail.com>
References: <20261202175542.4130656-1-zhangjiayi1014@gmail.com>
Date: Thu, 03 Dec 2026 10:44:19 +0100
Message-Id: <179629105991.1193194.16791944549698122437.b4-review@b4>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: BE1P281CA0027.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:b10:15::18) To AM0PR08MB11804.eurprd08.prod.outlook.com
 (2603:10a6:20b:747::14)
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
X-MS-TrafficTypeDiagnostic: AM0PR08MB11804:EE_|DBAPR08MB5750:EE_
X-MS-Office365-Filtering-Correlation-Id: fb648682-2e72-4b1d-cd1e-08df512202e5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|10070799003|52116014|376014|7416014|260925022911599003|10067099003|56012099006|260925021911599003|260925021311599003|261026140227099003|261022075727099003|261028144727099003|261022105027099003|261026121527099003|261009223027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	GMKWQbczvF6h7AVxeEHdHtVm/Dj5NkSy/DricUtnXCpFNgAknMuuYeKrlLKa0Ay9b1b0q9Us+8/YUzVTLJfDghPFIunKmzINQo8BERslyPd5Joq9kGSOhFYzCpcBUoNvbWkLHffUQ78mdI2oKkeFu7I48rOMODBzeOqPdWacqAy20R75AdhzfJrwVLggztgZH91fhTO4AEvAsZwN5yTo8pkGB+m4G4/EOURGUPjNKf4qninY3TdimIuldufQkooKb1W5WnYYy9D1gKKDjR0sJrVLaSbfW6zbYqvzjxXkicuT5aF89Dlw4qpoUt2L07XeyPlHMxrMdaYO8njZviX9xO4bP+uNziIy+rNGtS9iXAaQgXY8gpXyg2sn0vDUsumVG4EKTvL4nDlwec9f7Tyq2uJX/kktf56KVfTxhGIHErEG/0gduvLJRogxPwb16x0+dRJTRxCIWz/kHe8fU8VDkkR3mvBPHvv0mHNgpmr0ldn26jRAwIdx4AOFgEPNNBQIA++vW481SlOgRcSCYGn4X3TaA9qMDqn4zdAy+Jl3XpeRkxN/zWnLkN8JKJLMyKjfg0eK20JRbrO3bRIfqN4rMVAk54ssklfpGyZrs6FaHamGXmtypBdEXKyJT1ydH5Lt
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM0PR08MB11804.eurprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(52116014)(376014)(7416014)(260925022911599003)(10067099003)(56012099006)(260925021911599003)(260925021311599003)(261026140227099003)(261022075727099003)(261028144727099003)(261022105027099003)(261026121527099003)(261009223027099003)(22082099003)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TndqNVZoZXorYTFlWTFEN0NER2dPMHQrU3hHN0JGeVhneWs3NEFkZXQwand6?=
 =?utf-8?B?Sk1OeEJpNDh6R0k1cnplUkJXRUtodUZucDNNd1hMZitTSFIrc09JT2d0V21z?=
 =?utf-8?B?azdHajZ5QWttVkJ5TklsNk5jcllBSzRhc0NEUDFzYU4zdXh3c2ZiTU45VUpu?=
 =?utf-8?B?UUtqelc1SkVjZkcreVZ5NC9kM25IVDJ5KytNbzV4UHlaUGVBeFdmYTBoWmRt?=
 =?utf-8?B?L014ZHkxVU9kUVFaWG5sdXN4RElrb2tWMHdaKyt4T0FlUjJRdUpOaG15Y1JN?=
 =?utf-8?B?aVJYUW1xUWVFanhuL2g3TGxXZTVaWExYNXZYbmZBQVNwS3dab3FMeGRkbmlq?=
 =?utf-8?B?VlV4Vk5EZ3J6bVRTemM2TmtqeUN1bWxNWFlFTTlyQ2RJeExDbW9uVXp4WEpC?=
 =?utf-8?B?d0JZZ3BnZW1LeVhzQVRZUlhwUWl1YVBwMVBiOHJTRVE2TGs3R2QvTmUrdlFo?=
 =?utf-8?B?VUpnSUhSNWxPSDBsMzBUUVJuWDdlU3VLVmxMSWVVTnBWNTdSZVRvUDAwTjNX?=
 =?utf-8?B?ejRjQTk3aGJLTDlkKytsTXRXVEZRZnBuZHQyQkxPMHBpM0lyd05SMXoyQ0tP?=
 =?utf-8?B?Q0Z0amR4SHlQYjRUNENkZFpLOHlMNDlsRFREeW43ZC8vb0lVaDBsYlc1ZVBz?=
 =?utf-8?B?L2tHaDh6ZjVqYmhDMkxyaHdGRVpDOU1iSThYOUQ2cnRDSnQvOXFQbG1wMGdi?=
 =?utf-8?B?MnpwcVlXQTFobXRzekNkMldPQnpmTFRjUEpMMjRBTmFGWEFWT1F4dTNpT3JX?=
 =?utf-8?B?elVDVlJzaXZKeUk2VGtDQkJPNmpVMnJiNTZUN1VnOXF1aC9ibURTQVdVNWNr?=
 =?utf-8?B?S3RRU2tsdjFxVkVGQnBqemhvQVc5NG14bUEvR0l6R0E5NEd3YlF0aXRtMThw?=
 =?utf-8?B?SERPNFIxa1Nya2E4TXpqdWtPdG9ndzZlTDBoZjhBTysycGlzeU1EYnZ4bUhZ?=
 =?utf-8?B?U3J6eHdHbkY5LytKTDNUbEdJZ3JEZllveGYzQnFFa1lndy8rZnRPUFF6SlJM?=
 =?utf-8?B?OWdNSmxQNE45TWNHYkRFQUhEVUIvZkdNOGZDSUs4YW5RT24yZ3lQV1gvaGl2?=
 =?utf-8?B?cEFndEVXc011UUk0SVBmcklnS3ZLY3h1WEYrUmZiL3J2a3k0Nmh3OWloS0p2?=
 =?utf-8?B?VFVaOUhMaUc1N3JMZzlsaUIzOHNTdUJpVGFXWkZWZXFhaisvM08wdWVYUlpm?=
 =?utf-8?B?Uk15MW54bTVxdTJsR09ndmIzTFJsL3djQnhWL3pqbTZFYnVMRE9PY2wzTFRD?=
 =?utf-8?B?aTNpSU1TcVVFTk0yWFRvRllDYXhKbExQOWFWL3E1NW9DMjRsZ2dkN0tZSlN1?=
 =?utf-8?B?b051VHpyNk9DU1ZFN25MTFYwR2JoZ0lHRTVoN2c2bG5qQ1lYWUhCQUhJaWNn?=
 =?utf-8?B?bUFWamF6bktOVTJLRE5NUGVTRzZPeDZXZUhpaWUrTEhWbGZ1RmFOOEtUdzdR?=
 =?utf-8?B?dGNhN1hCU3phd1k5c0FZcDhNa3grbU1VbkJseHhGVjJ0UzhQNzZVQTZwZEVu?=
 =?utf-8?B?OWNjWG1ZSXdWamNIZFdMcDhSR2Q1TDNDaEtMMk4wRFRhUjF5TlNMeE9OQUl6?=
 =?utf-8?B?TGg3L3lLUWh4cHFJT0U1WEZvUThyVVpaWHZiTFhIQ3ZBaHVSVFIybUg2SGV1?=
 =?utf-8?B?UEFIaWtUaml3ZFM3ZW1sVFpNaXFkdnUzellaQmRJKzF5b1ozNnlkdXlPTEZl?=
 =?utf-8?B?SFhNTUMvUUNZNG9vSUVxbEdKRG5JdDY1OWlBMG5SelFNUm5jL09DSk1aVTBX?=
 =?utf-8?B?QTlvNkxWblVKTHE1Y0hUZUJpOVBoUStuOHFkR1FhYU5GRWJEY0tDakVnZUVK?=
 =?utf-8?B?RTlBOTQxaW52aWlxMldLaVZURmFqeG5ZdFRkcElXbFIrRG9qWlFsUmNrZkpT?=
 =?utf-8?B?eVR1a2RlUnpucVFkblFEckg5MllqaTRaSXJHZzVmOUZpQjQ0NjRRSEV4YndM?=
 =?utf-8?B?VjlTTU5QZlMwT1JtdE4wY1RtK3NMK2hkbW02V3RYQkdoNElmL0laWUowR2pZ?=
 =?utf-8?B?VkJ0V1p3eFgwUklmQmVGamVnckNXWTQ5NjJRUEdWaU43MSs1c2J1eUpnSjZn?=
 =?utf-8?B?djMxREZJVEt5YTg4NWVkWWhNNU9nbi9YOHNIbmp3WStPQ0tFN3ZUMVE1TDhv?=
 =?utf-8?B?SmZrS1V6Mzd1NmkwYmh0bE9jQXdiNmtCQ1VVZU9RUFhHWEZiNTdSNmowWTZx?=
 =?utf-8?B?SzJ2cDRoZ05UM3BhOGhPWkFFdmg2dkFIZklXWWhXYm10SUlMcE9WcS9YZDFE?=
 =?utf-8?B?aFVicWs5dWluem8yQlg0NVNCU09pMTl6VFA1Ym9VdW4xeFJwMnhUbmpLQ2Nm?=
 =?utf-8?B?SUdETWZ1SzBubE1hcTF4S25XK2o4MDFWVEo1Yy8ybFhlRlRHY0dqRjV1Qzhq?=
 =?utf-8?Q?c64u6DfKMPEg1kARCCUsa8uGehtOr3P7FHaWk607fTh+7?=
X-MS-Exchange-AntiSpam-MessageData-1: 0vOSOtnU1KslnQ==
X-OriginatorOrg: virtuozzo.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fb648682-2e72-4b1d-cd1e-08df512202e5
X-MS-Exchange-CrossTenant-AuthSource: AM0PR08MB11804.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 09:44:23.0422
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0bc7f26d-0264-416e-a6fc-8352af79c58f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VpC+AxgJnPgaOq9L1EFbo5352WwZn94/qo6NlVMz7hOh61760OSjPJJJajZkBQfgtzaijYcmFCWoF4tdKjpVAOmtt8f7DUVUtPWcFfTjjaY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAPR08MB5750

> pid_allocated is changed under pidmap_lock in alloc_pid(), free_pid()
> and disable_pid_allocation(). Two places read it without the lock:
> copy_process() checks PIDNS_ADDING before it attaches the new task, and
> zap_pid_ns_processes() waits for the count to drop to init_pids. KCSAN
> reports the lockless read in copy_process():
> 
>   BUG: KCSAN: data-race in alloc_pid / copy_process
> 
>   read-write to 0xffffffff8705b7a8 of 4 bytes by task 33 on cpu 1:
>    alloc_pid+0x6f9/0x980 kernel/pid.c:334
>    copy_process+0x119e/0x2350 kernel/fork.c:2347
>    kernel_clone+0x1c6/0x640 kernel/fork.c:2813
> 
>   read to 0xffffffff8705b7a8 of 4 bytes by task 115 on cpu 0:
>    copy_process+0x1725/0x2350 kernel/fork.c:2510
>    kernel_clone+0x1c6/0x640 kernel/fork.c:2813
> 
> and the same read against the decrement in free_pid().
> 
> The races do not cause a functional problem. copy_process() makes its
> check under tasklist_lock, and zap_pid_ns_processes() clears
> PIDNS_ADDING before it takes tasklist_lock to send SIGKILL, so a new
> child either sees the cleared bit or is visible to the SIGKILL loop.
> zap_pid_ns_processes() reads the count again after each wakeup from
> free_pid(). The plain accesses still let the compiler tear or reload
> the value, and KCSAN reports them.

Maybe worth adding

 Cc: <stable+noautosel@kernel.org> # KCSAN annotation only, no functional change

> 
> Use READ_ONCE() for the two lockless reads and WRITE_ONCE() for the
> three writes, as Oleg suggested in the review of an earlier version
> that used data_race(). The reads under pidmap_lock stay plain.
> 
> Fixes: 3fd372262166 ("pid_ns: Fix race between setns'ed fork() and zap_pid_ns_processes()")
> Fixes: af4b8a83add9 ("pidns: Wait in zap_pid_ns_processes until pid_ns->nr_hashed == 1")
> Reported-by: syzbot+0718f65353d72efaac1e@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=0718f65353d72efaac1e
> Reported-by: syzbot+fab52e3459fa2f95df57@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=fab52e3459fa2f95df57
> Suggested-by: Oleg Nesterov <oleg@redhat.com>
> Link: https://lore.kernel.org/all/20250425100707.GA8093@redhat.com/
> Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
>
> diff --git a/kernel/fork.c b/kernel/fork.c
> index d55a7d21a8fb2..2814065b2e765 100644
> --- a/kernel/fork.c
> +++ b/kernel/fork.c
> @@ -2507,7 +2507,7 @@ __latent_entropy struct task_struct *copy_process(
>  	 * child missed SIGKILL.  If current is not in the same namespace,
>  	 * we can't rely on fatal_signal_pending() below.
>  	 */
> -	if (unlikely(!(ns_of_pid(pid)->pid_allocated & PIDNS_ADDING))) {
> +	if (unlikely(!(READ_ONCE(ns_of_pid(pid)->pid_allocated) & PIDNS_ADDING))) {
>  		retval = -ENOMEM;
>  		goto bad_fork_core_free;
>  	}
> diff --git a/kernel/pid.c b/kernel/pid.c
> index adf7216067684..7b31ec75d8728 100644
> --- a/kernel/pid.c
> +++ b/kernel/pid.c
> @@ -121,7 +121,10 @@ void free_pid(struct pid *pid)
>  	for (i = 0; i <= pid->level; i++) {
>  		struct upid *upid = pid->numbers + i;
>  		struct pid_namespace *ns = upid->ns;
> -		switch (--ns->pid_allocated) {
> +		unsigned int nr_allocated = ns->pid_allocated - 1;
> +
> +		WRITE_ONCE(ns->pid_allocated, nr_allocated);
> +		switch (nr_allocated) {
>  		case 2:
>  		case 1:
>  			/* When all that is left in the pid namespace
> @@ -331,7 +334,8 @@ struct pid *alloc_pid(struct pid_namespace *ns, pid_t *arg_set_tid,
>  	for (upid = pid->numbers + ns->level; upid >= pid->numbers; --upid) {
>  		/* Make the PID visible to find_pid_ns. */
>  		idr_replace(&upid->ns->idr, pid, upid->nr);
> -		upid->ns->pid_allocated++;
> +		WRITE_ONCE(upid->ns->pid_allocated,
> +			   upid->ns->pid_allocated + 1);
>  	}
>  	spin_unlock(&pidmap_lock);
>  	idr_preload_end();
> @@ -363,7 +367,7 @@ struct pid *alloc_pid(struct pid_namespace *ns, pid_t *arg_set_tid,
>  void disable_pid_allocation(struct pid_namespace *ns)
>  {
>  	spin_lock(&pidmap_lock);
> -	ns->pid_allocated &= ~PIDNS_ADDING;
> +	WRITE_ONCE(ns->pid_allocated, ns->pid_allocated & ~PIDNS_ADDING);
>  	spin_unlock(&pidmap_lock);
>  }
>  
> diff --git a/kernel/pid_namespace.c b/kernel/pid_namespace.c
> index 127a5fd23e704..53b0793eeed24 100644
> --- a/kernel/pid_namespace.c
> +++ b/kernel/pid_namespace.c
> @@ -270,7 +270,7 @@ void zap_pid_ns_processes(struct pid_namespace *pid_ns)
>  	 */
>  	for (;;) {
>  		set_current_state(TASK_IDLE | TASK_FREEZABLE);
> -		if (pid_ns->pid_allocated == init_pids)
> +		if (READ_ONCE(pid_ns->pid_allocated) == init_pids)
>  			break;
>  		schedule();
>  	}

Reviewed-by: Pavel Tikhomirov <ptikhomirov@virtuozzo.com>

-- 
Pavel Tikhomirov <ptikhomirov@virtuozzo.com>
