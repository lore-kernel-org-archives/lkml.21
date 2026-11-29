Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795963572;
	b=ch1iMSqTdSSvjv40mvSru03QDTjpHD4VwILSluAD1UpL0fg+zJl+P9/Duc6bLW7esV+S
	 0AszM/eiONnW0BWHV3+El2wvCnq7t0rCwXkxy6pWAl+67ZyYLvgzK1OFM+WVQ1RE0vEzg
	 WoyjAKMDJFui6WcihVOR+SR2i338PipPGEaBx/Z3gHQE5vDyHV53/b6vpCAMgsvKJ/1LS
	 8Z1eR+Hr7g+8/oJQbqFmmGtTKBJ+F39lpNgFjuYfIjGD5scqEGvmAk+ImJkk4AQXIVxKS
	 BaSe6D8t4GDzfo64+7LP8Pyh3sNbkX59BkpyWilayFicCnXFb32A+Wb7yD7JBjFw4Rw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963572;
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
	bh=sZWdA9X/gmU0KxdlhS1OxqTk1HxwYpZkz79wF8pP7so=;
	b=2OCNLrlDODwKzDVp22z9ktEsvY7KG9UcKze3qeHv1VZH3o3SGAM/W4Psi9PZtUCuHbrj
	 exsh2+itN0+a5o/5VMDR+hm4smaoBzMZEppZZvP3+RvuTzZdkl2J1Av3wo96qzNCj+eYS
	 ooPJ7BKddKTy7X25hM5ByK/Rj2a/76ipl3VeWCpP8CouhFn4+cSS0cN723AZw1tVNIaIV
	 SW4bBaFNQHbD2lXZeBZ1MZmrpZ1mNtw0K+7D/RgBB1g8wXuIktIoIujy7nVW3xo6GVOl+
	 IiwJKQVNWI+GFlKk9jqwteIk6MDgn14nHrGVPMcdyllXU3Qvm/V0yj63zWYrOcn1PXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=udLrJ5I0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.15
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012015.outbound.protection.outlook.com [52.101.53.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5187606A31C;
	Sun, 29 Nov 2026 14:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5187606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=udLrJ5I0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nK+AycDZX1b8S1MhiY2A1z8e+tj9eyYCTy/IGCVyobW7E6QCVucOmK3WVKaI7GbaTenEmevyT1hNl5uZdwrW7PvLSiLwOi6DDmVPY0yg9Ev3XynVIPAIBG1CTQDTDgO5Br46xivyVd7TGUzi/MtFNEz6vPXbcM5+/AnvnZo4c9aLUXG4Zz3Wq59fUcoDk5tf+VBUUqdaTjwPUFJac4OtH9c9H02mtA3nFpbwjpa7hd1Uop8hH54aQO90OS0yJ+x09f9aOsIKiSTHCWXsNfs/xDrwyR9xFmSjdMfo25+RGstWKj7YFuVEKcK8k+2EwrljEgB59tUagPdtZGWma0TOhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sZWdA9X/gmU0KxdlhS1OxqTk1HxwYpZkz79wF8pP7so=;
 b=VrQ2UBmXXflLECxg/u4RI/o+AuJDGVwd8yV7+1D9t4Ln9YN/XWHtYFLQ23jwnjQ7fbLUjribPEP4b8o/12H12kIoUdXlrfcJClH0JAaf7ZojvNOF77izwJ788PBScGnJRCPWhVF/eA8B0Rbl6wgCJPgDKmSLsn4StZQFBARnjbPHp4CEM66wNm/lZ2bak4DgF6WjuynjZHzsNZaGAa0wX7VzKV5GEFaTyBhu3jx3Fmpuo6qtT1T7h55Xw8SNidxtelEX7hMBPLI21h6Wefi25vCfZQ3oCH8WVzDtOuYJAoT9TlvC4IoPln1OTiBYFed9Zs2ivY9wKhO5iupkHt3Qww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sZWdA9X/gmU0KxdlhS1OxqTk1HxwYpZkz79wF8pP7so=;
 b=udLrJ5I0HfhRXBRNuvowVuAo011UKVDT65GkGn3rSW9SoarWJ3j8JzbsitO9IK+YWvo/LvOAFcD8KUqxV3ACo5E1lB145gHrJUSCyKd/8Hdgw9EUDORLuGIwsqEUzXG1LpfkrwJ9CgQGjc9oUs6Gqmggjp+XcwgT7BrdP12CiJglR4vGisg2006SJOgKQIlHeSXTwzZquknPKTAk6GDWrYJq2/vHnB1WZMHfmj0tGH49UftM63Up8qRJJ8zVkcrr2hUNOkVP0uZTC2eT0xvOazW+sTAH6qrh2/9tpAZdywAYmwoLVKIo7KoF8s0mMHISO/F0w5bW3TQECMG3PyiVmA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL0PR12MB5505.namprd12.prod.outlook.com (2603:10b6:208:1ce::7)
 by LV5PR12MB9828.namprd12.prod.outlook.com (2603:10b6:408:304::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sun, 29 Nov
 2026 14:46:08 +0000
Received: from BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21]) by BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21%5]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 14:46:08 +0000
Message-ID: <bfa48961-6e39-4e99-a2dd-881e8f971e6d@nvidia.com>
Date: Sun, 29 Nov 2026 16:46:03 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next V3 3/5] net/mlx5: nodnic: Add TX/RX statistics
To: netdev-bot+sashiko@kernel.org, tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 cjubran@nvidia.com, gal@nvidia.com, linux-kernel@vger.kernel.org,
 horms@kernel.org
References: <20261126182448.707782-4-tariqt@nvidia.com>
 <179580622240.3135.9305281980559404975@kernel.org>
Content-Language: en-US
From: Shahar Shitrit <shshitrit@nvidia.com>
In-Reply-To: <179580622240.3135.9305281980559404975@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TLZP290CA0011.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::19) To BL0PR12MB5505.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL0PR12MB5505:EE_|LV5PR12MB9828:EE_
X-MS-Office365-Filtering-Correlation-Id: 6b07972b-a084-4cd2-4848-08df4e2780be
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|10067099003|56012099006|11063799006|261021135927099003|261026121527099003|261026140227099003|261022105027099003|261009223027099003|261021121427099003|261028144727099003|261102123227099003|18002099003|22082099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	F/9Nj1ZrV90ESwKteu9dQt5KnrnFVt5MSOdt3pr1JqgHrXGgrMxASls+nti6fmHj6PZktbzrlOos90tJUL5ffhg8SUrwFtGXSUAQxJEp9IwKsl1qUOlKZDiyz7wLSaIAtCe1ESw1ah5+D7xWTbpcGZ5EjMhWhrJYEix5y4dGJmIe3Xe9v3Q2VMvzxEtYfoK9g9AQna/iOw1/mrNdDhZ3uR3SncJ6wh79d+Tt+huLE0pisQs9VC2i/Qyb/KYrIPq0TeAHL68JlG3nPBoM0ZLse+nyeHIqWfRSNlvVdybl2oKQV3rXdKT9xWxI0k1xwjALgJwnL73xdvHy9DymuVkqsYze7a3B3oz/2wlv1AYP6E+JtoOWGJR3NKhn17iV4pfJq7IyvSfM2QxMMYwNM8qg6JDBI4ICBBvpOpfuRhexyr1AE/DSIiYK+Kq/KnDK4GO3E/5Fw2cebZVY1m8vT6UrLrE+vbY/Qy/Mcbgk4thYEcxjH2pfvDrYoK0I25D50FDDpoGTlyAZ/R1ZrEFfurzIsK58DOiKdvfGBA3rS9Wy05wH1TS2Bdjjg0e/2+vfeVnaovms0goZIYDOLvhWVEcXMk7poObsB4FPw9XojtylL1XYzJqWZFFY5LCLiv1blKT1IqDMYVwJ7n2MVmB/Ms6UvbMLdZOAyx5XkCQ0gEHr9IY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR12MB5505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(10067099003)(56012099006)(11063799006)(261021135927099003)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(261021121427099003)(261028144727099003)(261102123227099003)(18002099003)(22082099003)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Rm1uMVlYb0tyT0dib0ZZWmE2SFdFL0tSdWdhd3ZadmJNeFk3WFRETmdmR3hi?=
 =?utf-8?B?dWdURytPQUwrcW5MMUZiS21wbWpGTEVHTWFoR3FJVC83bVVKVTlzWEt6cnBv?=
 =?utf-8?B?bEZSWGdGK2ZXcEN4NksxVGRVNkIxTksxTWFFSGZTYWlLbjdJNzNINnk2dExG?=
 =?utf-8?B?c3ZjMjZFRU1VTmZiYVBkNTlONDd2QVdPU0R1MitNODVXdkpqVlJ5SkcwMnpR?=
 =?utf-8?B?eVV5akY3NWdhWTZhTGFKdzd1QmlreC9ONjRsM3FLTlBMWWdzTm91OUdMZE1r?=
 =?utf-8?B?UnVnZnEvTElFT0lMZW1OTUhXNmFCTGpGeWIxVEJ1UG1ZUFNZTzZvR3Jib0ow?=
 =?utf-8?B?czlmUUFnakJSKzNrM0hpanYxM0RMWm9sbjJ1Q29FdDM4LzBKdStvbjBXMi9J?=
 =?utf-8?B?UEdnS0tXVC9JLzNnd2tod1c4UnlSZVdXWmU4bEJQUHlYY1g4WWxlZ3RSNUN1?=
 =?utf-8?B?dlJSYm4ydzNDV1BTa2FHdWJ5Z0cxZUhnZk9TazZjRUs4M3ZLc0djWkRmalZx?=
 =?utf-8?B?K2JEYmZxamY1bmtTL1VjUGNiZkw0UEgzd3ZUakNtOHlGaWwwYmw0SWdTdUhE?=
 =?utf-8?B?ZlB3Y3dJeWFIRW9jenliaGhmZ0ZzMnczUHJlSWlUUjFEdFpUOTRkRkk0dC91?=
 =?utf-8?B?dkVjUnhzcExQRlZjZ1dzNXZDeUE2ZjFtakYzMGdPekFJVEpkWUM5RDdxWHN3?=
 =?utf-8?B?Q285T1p0V0lBbzU1eWsvbmpkMjJNZjIydmQxQmVLNEFmSnBsSktxWEZJL0VZ?=
 =?utf-8?B?UTdKUG0rdXhjZVliRTQ3WG9mKzBnUmR0OWk1eDlGRlhwRkxPbCszQ2NnYmRy?=
 =?utf-8?B?Kzd6dUpYclIzRGdIR1p0SUY5N1FBUE4yUm0yd3BUZk02aXJpWWluTnM2czJP?=
 =?utf-8?B?SDNvcnRsbzc4RHRiSDUzZXpWNExIaTVuc1BiSFpzb01YUUkycm5hU0s0MGZs?=
 =?utf-8?B?czVObjFLZWdIdUoxK3JBVDZJYjQ4YndSRmFmeFlBSG9ySFh0dHhaZkZvWHBa?=
 =?utf-8?B?djJrMThacGdMQlR0SDNEZHFmbStQRHBqNlpnWTVVek5FZ05UdVBsTjMzZFUr?=
 =?utf-8?B?dmhHV1dkVzhDVDNJVnVLQWhNVC9xSnl5SllqUjJaZXA5YkprYTN1Mm9pWCsx?=
 =?utf-8?B?MGtsQ0ZjWUFRRWhuVThqaEkxYXQvTy9abWh1Q3gwN3RJWTE3SXBDZndTeFRU?=
 =?utf-8?B?bWw0R0xQODFmMS82WElFOGU3MnR2cWZ0Zm96bTVXMUtJYUVFTTNxdVpwY1BD?=
 =?utf-8?B?b2ZBZEd3TVA5QVpnL2JBYkd2YUU1STFlNnVCTTY3eTV3V0VZYTN5Q3NiQ2Vw?=
 =?utf-8?B?ZFY1YTEzaStFSnhhTE0xeDhPQzBKUXRqdmpsdjVKS0xtNXVTNGt5Z3YrdWxD?=
 =?utf-8?B?OG5ZRURUMUZhNFduZU9wZ3ZMOXdoN3lyMVphYlEvZ0xNajBOVlllRGFVSk10?=
 =?utf-8?B?eDgvS0FML21mbHNnc0Y5ZzRudGVsVlhxMFJRbVRUSjY1YUVqTkk2NFlOOVNE?=
 =?utf-8?B?UGNjQW1IOW1DeldYZzV1ZVdNZUVscUQrM3RuYWZkekJSMXFNZ3h3SjBXR1FW?=
 =?utf-8?B?blRERDluQi9peW5aS2RqODlaeisyTlFHSnFIeFZmMXB6eklsVjFzVlV6Z0NS?=
 =?utf-8?B?SmgwS2hTS0dJdVorTFlCeDd3QVRHMTc2Szc2TU8yaGNnWkdpWXA1SHRBYUdt?=
 =?utf-8?B?czA2ZGh1b0xOd3U5T1RuaXJQWjZtakljNXQ3SVZTUVowZGpXVVJwa3c3NFAy?=
 =?utf-8?B?NUV2MFVxY3RQZFZMcmJYTVlOWVZHZFlFWGI1TDcyUWNOQ3h0YjhQUW9VL1Fh?=
 =?utf-8?B?SlllZW54d3VrblhKOGRHZGJMTzQzckhYYTE4THZsamZpcUxYeHN0d2FYRVhR?=
 =?utf-8?B?Y0lVNzZtSmJGaXh6bWQyd1lEdTM0UmEzT2tNM0ducTNhamYvd1Y0dDFHeU1s?=
 =?utf-8?B?Mm5FcGcvYTVWeXlDMFFlSHZDQ2pDSHlVK01vOUVFb2VSTWdVOUdXcmdwWGo2?=
 =?utf-8?B?bVVGTERBV2tjZnI1ZnNzMnJPTDFmUHh5U1F6RS9nT25GampwaHhGdWhGeEpu?=
 =?utf-8?B?YUNsSVNpNE50SWNKTlZQTkZBN09WenJUYkN5MzBvdGJIQ0JMeXltZXlwa0U0?=
 =?utf-8?B?dFNQbVBWVC8wSkExdVk5STJXemtMMnJVc2s2S0piOFFPbzZPeUtmVEx2SVAv?=
 =?utf-8?B?RGt2T0RVeVNmNHBHTTlDQUc3d2g2S0hQNUlVVGpXdmhRRFZ1TGZkenpsVWNR?=
 =?utf-8?B?ZlJYeEFnK0RWZFJGL09kWGJyY21tTDZISllNZVNZYW5RWjZqSHZzazVpMm54?=
 =?utf-8?B?MC8yK0dEQnpYS05uOE5WYXhJMVVjcm5vK1R5RjV2dXREU2MxQnR0dz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b07972b-a084-4cd2-4848-08df4e2780be
X-MS-Exchange-CrossTenant-AuthSource: BL0PR12MB5505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 14:46:08.2790
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QloTdprH+h22To0vSSz7kLutaEi7DUKrExiET/2nQt4V/PbmzKf0GygKj/j+2pZy4MZO5fN1enj831vbkTEGmA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV5PR12MB9828



On 27/11/2026 21:03, netdev-bot+sashiko@kernel.org wrote:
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
> - [Medium] mlx5_nodnic_handle_err_cqe() in
>   drivers/net/ethernet/mellanox/mlx5/nodnic/en.c counts failed send…
> 
> --
> 
> net/mlx5: nodnic: Add TX/RX statistics
> 
> This commit adds TX and RX packet and byte counters to the nodnic
> driver, plus a TX drop counter. The counters are updated from the xmit,
> send completion, error completion and receive paths. They are exposed
> through ndo_get_stats64.
> 
>> diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/en.c b/drivers/net/ethernet/mellanox/mlx5/nodnic/en.c
>> index 6400e100bcb10..38dd7498568e2 100644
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
> Should an error completion count as a successful transmit here?
> 
> The normal path in mlx5_nodnic_handle_send_cqe() uses the same helper,
> mlx5_nodnic_sq_stats_inc(). It increments sq_stats.packets and adds
> wi->num_bytes to sq_stats.bytes. mlx5_nodnic_get_stats64() then reports
> those values as tx_packets and tx_bytes.
> 
> An OPCODE_CQ_SEND_ERR CQE means the device did not complete the WQE,
> for example LOCAL_LENGTH_ERR, LOCAL_PROT_ERR or WR_FLUSH_ERR. After the
> SQ enters the error state, every outstanding WQE completes with
> WR_FLUSH_ERR, and each of those would be counted as transmitted.
> 
> The rtnl_link_stats64 kernel-doc in include/uapi/linux/if_link.h defines
> tx_packets as packets the device "acknowledged it copied them out of
> host memory". Flushed or rejected WQEs don't meet that definition.
> 
> These failures are also not reported anywhere else.
> mlx5_nodnic_update_sq_stats() never sets tx_errors, and tx_dropped only
> counts WQE build failures in mlx5_nodnic_xmit():
> 
>     do {
>         start = u64_stats_fetch_begin(&sq->xmit_syncp);
>         s->tx_dropped = u64_stats_read(&sq->dropped);
>     } while (u64_stats_fetch_retry(&sq->xmit_syncp, start));
> 
> As a result, after an SQ error, ip -s link would show every flushed
> packet and byte as transmitted, with zero errors.
> 
> The slot still has to be released through
> mlx5_nodnic_complete_send_wqe(). Could this branch increment a separate
> error counter instead, and report it as tx_errors (or tx_dropped)?
> 
>> +
>> +		mlx5_nodnic_complete_send_wqe(sq, wi, napi_budget);
>>  	} else {
>>  		struct mlx5_nodnic_rq *rq = &priv->rq;
>>  		u16 ci = wqe_counter & (rq->ring.num_entries - 1);
> 
> [ ... ]
> 
TX error CQEs should be counted for tx_packets and bytes, like mlx5
count them. The doc says "Number of packets successfully transmitted.
For hardware interfaces counts packets which host was able to
successfully hand over to the device, whichdoes not necessarily mean
that packets had been successfully transmitted out of the device…".


