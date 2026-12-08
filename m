Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796691542;
	b=N5JdSCeNNCTWnBiTWhUuQLPOoMdJxul5g7sOaYbUrhosv3caWRgiv2DbVjAezestbW86
	 kNfAK8WQH5+QF1Q0ughGQMXnVbxFZGFpH08xvIWXlXQQSaFOGLfD+9rtKzRCOL4fCzNRz
	 EksUxpBLWKK7DprcC5TMcxDsXEFo0+Vl7/WWaKRn8BRNXWuiS/ZLvWdpqHMlWMxPgaPvY
	 NABSBIuIcbnshf2UCHcns0e056iDsI29ZwMiSCM2OM1qxpL8d5oF7tLwGLD69NnTXG0fa
	 uxFAvlL4+qLPG+pErUCRiyCBu6wgzaEWYCF5fA3eoMZ2gT+S5qxJHZjpq993lryG8DQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691542;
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
	bh=/MI59SiWD92vdo88ikP2FNpSU9Pu5rjCuhpwLEGNLVs=;
	b=FqWXUqDgIOKo8O7mqSbWX8+xMg1ig13cFkj5r+o0Ph5pXW5LkkTVXrksiLrkQ6wrPVto
	 K8WKU2rkj33ZIfdrXxHvY8SVbfA+X3CLPDSMmBlwT8JegWvtpnWgXl5wTTzlJxRTULjht
	 amDXsvSTJyJIeymLkbJX5rEV0qSAELsKlYyLk76s+0k9crZLO5rBP94AQZ6oqXM/uNmDN
	 QJamzkL3um4Zjh21o5DQPXOvKlBGCGnm0k5NlTUFLAf1o74IiwP9yIlthiPzbqdT/tUJT
	 +GThyyfWY14Sd+Qrfod/X4jksAl9V/Y45lJl1DWbE9NgnnjS6SGGMBjJ5ne2RSbb7PQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=D2IZ8cBj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.30
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010030.outbound.protection.outlook.com [52.101.85.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62AD9606A31D;
	Tue,  8 Dec 2026 00:59:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62AD9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=D2IZ8cBj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AnL3gfR1Bmo5q/vvim/RIhc6o5x7gI3J1XOvL1Rdz6WBY3beDdyKBodgOcdapzWWbki86GCjf3jsdwbX/mqz1ndepoFURshFK0qF7G8M0ija6UozNKrgh9SdZ+demjwXO1OzJGNIfeVLhgaia+TgWsEEi3MJ5qnDS5kriq8Q+/+7RtWmHSH6i4WZVmHkgkJQpeHqwh2zOr+JJaGrJKSlwhRwXL8CTngXhUzCmke8o4THr8jlafWMbZbIMTNG4CgY03tQdiW+b4vfMtX93MBVwEhJquzQwYQBJqLSqjQzkfCmrb0NeKsl1XXLNOknjQhuAkpd+NchAUTWnrBxqkYsVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/MI59SiWD92vdo88ikP2FNpSU9Pu5rjCuhpwLEGNLVs=;
 b=XVTC9+PT0EwoFxPsoOmtzj8DAAU+4WNO6b4IgkDvpClI9L2ktyW9wmee9NDAd/Fjdj9nsZ/Qx8hTPgfI4YtmXD67H3+1uXB44ys318N/2gVjX28EnUpfkYS1Pa6fgfJP//RziQgCkrv+W3z8jWZxM75hZFz1yAeep6xdrQMBjmRJeHr9ywUuD2PyZoW0tfOP5eqveMtzQQZ6MInmRchjJRm8A306LRkhY5x+cFF0N7Dt7WcMYa2mqSuqJ2M36pa/EuME2JstgNzx9wXpyBDnA4KSpvnhowN0UnXOxoWSP8Rv0ELaKvX/B4FKUeLh8gvWAXHj6OCx0Jhy0X+8BoaQCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/MI59SiWD92vdo88ikP2FNpSU9Pu5rjCuhpwLEGNLVs=;
 b=D2IZ8cBj9oM/CnBXH74PItP3D5D0WwX45MGvVKmnVFiZt62dI8yXOYct+vk4AzKZQOKcGu3d9Iuc9D76HEIHycgQJCZGvk6RKvfQkTu+JPHu4T4JtTBlRfx4/HLDeO8z9CdFotvmH/EpAAXHdz1egqNZAPFYrWF/RmqErQyD1bN8fVFoyTY6rsbwd1HKgo4wNC27pfHx//eSNWAFZeqk0LTNPPu+fAEajR+j1mHLCYtLXB+3WENIY+skxwx+m9BDE3L15FxhWCRPTDrsjWbAh/9G9iP+avu3xNtGW0VkLYJvOBEXZOGnOkhRUPiA9O3CgUJIkAfoV8SFQoCw6lMsiw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 (2603:10b6:806:4e5::21) by MN0PR12MB6002.namprd12.prod.outlook.com
 (2603:10b6:208:37e::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 00:58:58 +0000
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761]) by SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 00:58:58 +0000
Message-ID: <4b7a008e-6245-43c3-8ace-f63339513d09@nvidia.com>
Date: Tue, 8 Dec 2026 08:58:52 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: linux-next: manual merge of the net-next tree with the net tree
To: Mark Brown <broonie@kernel.org>, David Miller <davem@davemloft.net>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Networking <netdev@vger.kernel.org>
Cc: Changyul Lee <lcy8047@gmail.com>, Cosmin Ratiu <cratiu@nvidia.com>,
 Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
 Linux Next Mailing List <linux-next@vger.kernel.org>,
 Tariq Toukan <tariqt@nvidia.com>, Willem de Bruijn <willemb@google.com>
References: <axbH17Va-KXaONEb@sirena.org.uk>
Content-Language: en-US
From: Jianbo Liu <jianbol@nvidia.com>
In-Reply-To: <axbH17Va-KXaONEb@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TP0P295CA0006.TWNP295.PROD.OUTLOOK.COM (2603:1096:910:2::6)
 To SAVPR12MB999143.namprd12.prod.outlook.com (2603:10b6:806:4e5::21)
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
X-MS-TrafficTypeDiagnostic: SAVPR12MB999143:EE_|MN0PR12MB6002:EE_
X-MS-Office365-Filtering-Correlation-Id: acd479bb-c5e3-46ec-0dfe-08df54c670c1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|18002099003|22082099003|261022105027099003|261028144727099003|10067099003|56012099006|261102123227099003|261021121427099003|261021135927099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	iBrEdEKqyR+5CBZk7seRwpn2Ob85cI5VzfQX+v1cy9W7AqXkfErXCrgcfI/StDdcu9HpB8keFOVR+C4NINnQf7c4fKksZLfYkourjm3fw8Gkwl4hotFrT6tetEmTv2ZTpZ+zpuvuVHq6dJRz1R1I7FDiOhlXT70BVw6ZuWdFWx6P+6UjYPSlxdhZtlvmhIxyhODf16QrUEgYkbnCG+XqBBYiHqcKjqe/Ma1u5khNll3iaTa/xreMt1ue+wm19Dyr6Wshxvv+IeAAn53gW09pL7YYUeNJDrgWXs7tF0kWn4Fl9/wtPAC5qJJIVHXlG90bJD/oYMzlby8XC+UyoYHa1lEDreF0YT1D8Ramz9ZduCUAVLPWTZaHseQG/Z10bHCwr5U58IbxJW/dpHLVoNETC7b+caC/cesLDElgszapeL26UXGfhq2uyNFEYBgb/Pdkr6kqJ6gRn1heA4fHMGJoP04dIKA0XPs9VpuXcTXiOycMwA39J6QmakYi1iDUMsqEQ/SSfiCBjM9js7wGkqspmiUVxjmWb47QOon5upazr8XPUs7ZJtAjD5KmFjFkLHO6o470jr4quh1hEw96TMKn+SKLDAyTNQJv9M2iwSITwnCqJ4Uxx+zADz9dRJyYea8Vzepyd7yt+68GGJ66rO5WxjlLg1NX+gkHYicO1FaSLog=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAVPR12MB999143.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(22082099003)(261022105027099003)(261028144727099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261021135927099003)(261026140227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NnQ0WGFlN2Z3Z0ZiWW01amVSVlg3Y3ZIOUNWN1RlbkRiZWdqRUxoNk51MHhl?=
 =?utf-8?B?VGlTTlRKUlhKNUhPVzRiR2hMZGZjSWRjZ29EUXpFS293WVRmdjNKTThRWXM0?=
 =?utf-8?B?dEFoQ01pb3hxN252T2wvYk5iZk9handDMEk4ZDVqcjBabUllV2pKek1mUC9i?=
 =?utf-8?B?WUVWMWVQdXptc085YURzVGVqRmVJaUNUWDdxNHEyNjYxaTQvRU14UHNMWk5s?=
 =?utf-8?B?dGlLdjcxRzRYZGRta2lMZGVwaXNFWDNKV2RUL2VRcEdXNGhDSUNmTEh0RVEv?=
 =?utf-8?B?dHdxWUgzVGJsUDVzTUhzMEdGcmhHYUwyUlYyWkdFeEM3d2Y0a1B5UkFZVXZE?=
 =?utf-8?B?QnVZUDc4Vzk3UE5CbFlucXAwK3Y4NzB6M0Q5Mzkvd3dOekJjRnJJYTQyd2FI?=
 =?utf-8?B?TEU4bW1mYXIvS0J1WDNHOWpyMXBHTTNOYzFTdHVBVTRTT2ZyMFU5dXVrN2FL?=
 =?utf-8?B?cS9kWUhvNDBWU0xOR1ROWVR4ZWJubkY3MXRQSlFOS25ZcHp5ZC95bklFMVRY?=
 =?utf-8?B?TkFrR0IxMk84MVhJTklCSGxCQk1jT0x6TjlPMXVpYUw5YXNlV2JQTUlZU1NR?=
 =?utf-8?B?ZThSQ1F5OUl5V29LR3lLTDFmN0s3RHFEMGVTQS90RzlnclVVbyt0ZEJBVjF3?=
 =?utf-8?B?UVp3L2xuVGlJUjhsR2JwSFY1RkR5aFVVTDJzU0Yxb1BaYTFnV1JoUWFGZS9F?=
 =?utf-8?B?RmNaaUdMT3Z3K2ZoOUpDdXZ6TDFRaGd4bjhEYzNjaVMxMzdldGZKd1VNamxE?=
 =?utf-8?B?dDZtNVVocUxtcjVsUkdDZ0FGNXhBZDVkaGhqYnBNMUJYYzJFcXU5TmNpUUpV?=
 =?utf-8?B?MEN1OWcvbUxSamtwOWZEQmFQMWltem1PU1hZSTNGWTh4TnE3TTcyamhqbGNS?=
 =?utf-8?B?RzUxeUU1OWJFZmUyK2E4QWt6K1dWY2x2eUFUSXJoQ2xkRDg3TURzOWx0NzQ5?=
 =?utf-8?B?T2NWVDZqSlBEV2R6RHdxN0J0N1N2Z1lRL0NQY1F2eEJwOFc5L2VZRkxNbVVj?=
 =?utf-8?B?aC9TR00yK3dHRks3VU9uMHc0dGw4Z1B4dkJmVEVDcWNKYlcvcVdlMXRwRkpF?=
 =?utf-8?B?dEVhWS9QQ2dqZXhvRkpudjFvL2MvWlV4ZVRaNkJxRHVRUjZ4UERhc2lpR2tv?=
 =?utf-8?B?UFJOWHA0QWxtTWFBTlhNbTVCSFVQbXp5Mmk3NEVyQm9QQ1d5Y1E5V3prWVU1?=
 =?utf-8?B?MWNGUEM3M1VGQ3JtWFAzUW52UWRUdHlielJYbFZkdDN2YXdBaysxTlpsYkdL?=
 =?utf-8?B?K0dSSzhWUjl3SUpmdVNLOGpBM1NJOURKdDZqUVZqMExWRFo1WFMxVDVkODJP?=
 =?utf-8?B?REFCYzU3SytMRzM0ZnEwODE5K2hiRVVuYTEwY1JLeHFOVENJVjZpWThUdHZ4?=
 =?utf-8?B?SVNpbDA0UlRPRDBwdE5UVjd4QURTVWgxc2VMODFtaC9jenY4QVorMWVhbEUz?=
 =?utf-8?B?aEh1Sm9VZFMwYTVlQnUxaE1BUEFEK1F1cVh6YXpzL3MzMTJ3b0c4YkFHK3Iy?=
 =?utf-8?B?eXdFNXU5ZzdsVzFsd1RDNm00Ym5wQmhncW9kZTFsWEFKcjIrNzllNGY5bUQ1?=
 =?utf-8?B?TTJyMEJiSFZBa1h0T284WkRRTzN0cGdNT2hOaE9Wc0JqQXIvZ2gvRjc1aE40?=
 =?utf-8?B?T0JsOEZ6WHkwclRrV1VicmkwMnFad1RJM041NXZycGlPR040SXVHQmdnbzk4?=
 =?utf-8?B?blF2aExjTW9UeWFGS2hJaTh3S29KOFRDV2tPdHllL3R4OGRwKzYxcHJYYjh5?=
 =?utf-8?B?ZVhKRHFaVmM5NkFGMDJYWUMwOHB3TlNBUkN1Z2VyK2pzTnRzL2ZIYndjbWlI?=
 =?utf-8?B?emtWa09BVktzdjVnRnM5Q1FramszNVhaZkFmS1I1Y2IzbzNCQVc3ZFNoaG82?=
 =?utf-8?B?SDVSaXVWd2hvZW0zcDdaUHkwN2hFK1M2b0ppM1ZPRHJEL29OdVl5MDlObEZk?=
 =?utf-8?B?UVlSMkhCZWlUMjdVOWVIY2xBSkNlYnVHQk9aengxT0hwUDlIL1BXV1h4cnY3?=
 =?utf-8?B?TUpnS1JHL2h2K1NJVk5WR3BCZFJCU3ZJMU5JdDgwZjVJUVZ4MWlEL0laUDV1?=
 =?utf-8?B?TnpaUmp3eXdlNmp1T3dkSTU3VTU1TkFReDducVZ5c1U1UVZEK21aT1RXOFg5?=
 =?utf-8?B?UXo5bWMvYzBjeTMxa0pZakxSckV4SDJGZWFTd0F6QXI0b0R6MkpycXZmeVQz?=
 =?utf-8?B?RVdKRldBWUpBbXhIMjk2TWs1bjZiSVI1TWVyVDFuRUh0bDhCM2NJbnJhOVJP?=
 =?utf-8?B?VE55WEZsNFNINVo5cVJKcjVRaFUyY3ZIelh3VU1yQytXTUVLZmpPNStHM2tW?=
 =?utf-8?B?ZGVlN08rVFRCZy9MRjBWWjRxQnFocTVwQlpaWThXM3ZFUEV1aHRuZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: acd479bb-c5e3-46ec-0dfe-08df54c670c1
X-MS-Exchange-CrossTenant-AuthSource: SAVPR12MB999143.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 00:58:58.4239
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: a/rzys45pVJ6o2X6V9+qKhkVblhqbN7oioYAyIKHSTJ0qsL90tEH/I/Co/ROZOcma7Up+57t0TmXCJAMYa+aKw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6002



On 12/7/2026 10:51 PM, Mark Brown wrote:
> Hi all,
> 
> Today's linux-next merge of the net-next tree got a conflict in:
> 
>    drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
> 
> between commits:
> 
>    570fa491b1092 ("net/mlx5e: Create IPsec flow counters once per SA")
>    e0fc6ed750039 ("net/mlx5e: Stop counting packets dropped by IPsec RX SA rules")
> 
> from the net tree and commits:
> 
>    95a4108c07a8b ("net/mlx5e: ipsec: Move RX marker from ft_metadata to flow_tag")
>    4559350e01867 ("net/mlx5e: ipsec: Block TC offload when IPsec is enabled")
>    94000ee4029bb ("net/mlx5e: Generalize TC <-> IPsec mutual exclusion")
>    a6e391baedf30 ("net/mlx5e: IPsec, Fix RX mapped ID leak when adding a rule fails")
> 
> from the net-next tree.  This is a little nasty, I'm not super confident
> in the fixup.
> 
> I fixed it up (see below) and can carry the fix as necessary. This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.
> 
> diff --cc drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
> index df90ae327f23f,f5dd6320fc787..0000000000000
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
> @@@ -2094,24 -2100,28 +2096,31 @@@ static int rx_add_rule(struct mlx5e_ips
>    	flow_act.crypto.type = MLX5_FLOW_CONTEXT_ENCRYPT_DECRYPT_TYPE_IPSEC;
>    	flow_act.crypto.obj_id = sa_entry->ipsec_obj_id;
>    	flow_act.flags |= FLOW_ACT_NO_APPEND;
>   -	flow_act.action |= MLX5_FLOW_CONTEXT_ACTION_CRYPTO_DECRYPT |
>   -			   MLX5_FLOW_CONTEXT_ACTION_COUNT;
>   -	if (attrs->drop)
>   +	/* Keep decrypting packets even when dropped, to allow ESN state
>   +	 * updates.
>   +	 */
>   +	flow_act.action |= MLX5_FLOW_CONTEXT_ACTION_CRYPTO_DECRYPT;
>   +	if (attrs->drop) {
>    		flow_act.action |= MLX5_FLOW_CONTEXT_ACTION_DROP;
>   -	else
>   -		flow_act.action |= MLX5_FLOW_CONTEXT_ACTION_FWD_DEST;
>   -	if (!attrs->drop && rx != ipsec->rx_esw) {
>   -		spec->flow_context.flags |= FLOW_CONTEXT_HAS_TAG;
>   -		spec->flow_context.flow_tag =
>   -			FIELD_PREP(MLX5E_ACCEL_FLOW_TAG_PROTO_MASK,
>   -				   MLX5E_ACCEL_FLOW_TAG_PROTO_IPSEC);
>   +		rule = mlx5_add_flow_rules(rx->ft.sa, spec, &flow_act, NULL, 0);
>   +	} else {
>   +		struct mlx5_flow_destination dest[2];
>   +
> ++		if (rx != ipsec->rx_esw) {
> ++			spec->flow_context.flags |= FLOW_CONTEXT_HAS_TAG;
> ++			spec->flow_context.flow_tag =
> ++				FIELD_PREP(MLX5E_ACCEL_FLOW_TAG_PROTO_MASK,
> ++					   MLX5E_ACCEL_FLOW_TAG_PROTO_IPSEC);
> ++		}
> ++
>   +		flow_act.action |= MLX5_FLOW_CONTEXT_ACTION_FWD_DEST |
>   +				   MLX5_FLOW_CONTEXT_ACTION_COUNT;
>   +		dest[0].type = MLX5_FLOW_DESTINATION_TYPE_FLOW_TABLE;
>   +		dest[0].ft = rx->ft.status;
>   +		dest[1].type = MLX5_FLOW_DESTINATION_TYPE_COUNTER;
>   +		dest[1].counter = sa_entry->fcs[MLX5_IPSEC_FC_RULE];
>   +		rule = mlx5_add_flow_rules(rx->ft.sa, spec, &flow_act, dest, 2);
>    	}
>   -	dest[0].type = MLX5_FLOW_DESTINATION_TYPE_FLOW_TABLE;
>   -	dest[0].ft = rx->ft.status;
>   -	dest[1].type = MLX5_FLOW_DESTINATION_TYPE_COUNTER;
>   -	dest[1].counter = counter;
>   -	rule = mlx5_add_flow_rules(rx->ft.sa, spec, &flow_act, dest, 2);
>    	if (IS_ERR(rule)) {
>    		err = PTR_ERR(rule);
>    		mlx5_core_err(mdev, "fail to add RX ipsec rule err=%d\n", err);

Hi Mark,

Thanks, it seems correct to me. The flow tag only applies to forwarded 
packets on the NIC tables, so moving it into the non-drop branch keeps 
the same behavior, and the counter must be 
sa_entry->fcs[MLX5_IPSEC_FC_RULE] after the net change.

Jianbo

