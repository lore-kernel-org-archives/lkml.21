Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797155713;
	b=Qrgj87ME0lA76QePCxR/fgqBKMfqSaGXQnHC/9EbL83NG+dn5wxXwLsJxkvxmH6sx9WF
	 01jdSKDsYwL9BliTKbELS1f0fRaZuOA1zXQgUMxb7EFvBhHyBImFponjCnhBOOX0M65+2
	 tmnRPa/Vk2xl52JIaJeAviWQ9FpTmUa2okv/uK9wiS23OYuIalRGqvbaLBC3a9w1MZiM0
	 0IltVfH3346pwvh0GMJ6PmGSnulAcAV7KforaJc6bdPyYvFuXifEmBUXcIFEf+WnSpceQ
	 Uk3Qid3TniuTDiXC0Kjs4ubhrQSP4WVb1BCWmI9HzMdstXzUsfOLoM8AE0wvKtBRBJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155713;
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
	bh=hNYaHH+eRADkT6QRJ8SoeiduLvQTfj3EO/28JHf7Jsw=;
	b=lLGdjF+AAMloa63C4CzlrDRe2BEnatGJ2tY2Wj1JWRkUineRfjFTtIvhGRQlksIZtkxn
	 seOJFUb1Z3HVf0Lf5yECCRTUYEgECpAOqkY5B6hGA1Lk0bSd476lLSTWzUHC/SVknMwoP
	 tdYmW63x0CBLqfKi5nmMCotAKcEmQMOyj5h9PcyCQnkPkUb6m4UIDj/sV6fl3WMtnzJp5
	 KZ2InNu7QZ+vnauuV8Bs/IO56vQ3bL60Y3Q0hoWWzodpZMngnG2/MaQKIp0DgMklDdHH4
	 9dP6vxbFHXPWrnWqao5dX03X/bgvnFPvbKDZ0wkGubkjyqTv+kjvrOVGqh+gRZzuk5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LNC3zXTD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.2
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010002.outbound.protection.outlook.com [52.101.56.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC318606A32D;
	Sun, 13 Dec 2026 09:55:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC318606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LNC3zXTD
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=K/ZHeFqc1WZj0bXlqCvtY+uVPobfHvtGQBm1q0XBhdfNUrTMKz1vDnYPBUDSYC11yaJtzZsxNxdSBBKiSg0kzREp5OEQXW1ZLJdAZSNJZjIKNQgbGeiW2q487eZYMN3nsTq4Dpf9zHrcLRj0JSnCtuewj7CzuzbT4j+vS6uVEigiIpLQwQ5QiPQOWnPjx8Vzawy4Iob4pHfC8z56Hijt1kHDRbpd8sZy5A5VkA3ZtcTLLpF2vn++0Qx0M7lVKPiGuDiUbBwJV2gxc4ubhEnN+n8YgW/7mLQUm6U9CZXbsoWH1G97FXoYQfHmpekuVQxVmWTYsQriNT7aQfjAesp8CA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hNYaHH+eRADkT6QRJ8SoeiduLvQTfj3EO/28JHf7Jsw=;
 b=oQmTZJWB+acgRWLwET9/DkFW18P/nFiQ0g/4kG0n0qRngrmLVP5OAL7Z3n3qcgOScPF8cAzffhnhYiskB6Caws8lMc6GrLf4fHO68f9KP7gtBBsAeg6tsuC63B7DNmGgAvfFPxw1fFCb9sEjYIsJKZ5OknB7mdOHcOezg0csQkZYaF19V6nL1uBEjF5xdr2g6lddhtHFpmYglBCPHQiHvFeeKsN46owr8VUDz6HOH0gpgxvfwYhC13mR6UnyyXBtCzl2PWoFqN2txztS8apUSiVMfEcfXmzeS3kVocdjCvUe0KsjEvRZ9oFL6JZsH5XYrIcNdSqi280wFa1hpfCbAQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hNYaHH+eRADkT6QRJ8SoeiduLvQTfj3EO/28JHf7Jsw=;
 b=LNC3zXTDp+yLk5n7GUuXghY5Wc7c7RTByedMBdkluy3VHqS4XmQ7CyS8BipkLd6+WlEBDMT2fgLpK16C+kZrF3cWf0JCoCAYl08thKu0l/h5AZ9axwMWwQaQ5HIgcWZIkG73UxGcEddeWPw5RCkdsKuHev+UCormNkLonlNmBTgKg3SpB5vZIzjRXOq88STRMpWntkIyCKzMq47KnFaOFMem6t6oGHNqygMX/XorSlg+Ce6vUKaOY5Zmc3KpiKeTd+E+CEYDoRGUB3cnZ3ASJiOzjDAC0tYo1jv9EFxmevfny0gRkyNgz5+R5Zjq5gnZGB7tVdc3DdIsoHo8doKO/Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL0PR12MB5505.namprd12.prod.outlook.com (2603:10b6:208:1ce::7)
 by SJ2PR12MB8782.namprd12.prod.outlook.com (2603:10b6:a03:4d0::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Sun, 13 Dec
 2026 09:55:08 +0000
Received: from BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21]) by BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21%5]) with mapi id 15.21.0709.014; Sun, 13 Dec 2026
 09:55:08 +0000
Message-ID: <34c2f6ff-8c41-4090-b7f6-2e0eea7eee3c@nvidia.com>
Date: Sun, 13 Dec 2026 11:55:03 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next V4 5/5] net/mlx5: nodnic: Add health monitoring
To: netdev-bot+sashiko@kernel.org, tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, cjubran@nvidia.com, gal@nvidia.com,
 linux-kernel@vger.kernel.org
References: <20261203205721.4090361-6-tariqt@nvidia.com>
 <179642074964.3146.12790578096162085018@kernel.org>
Content-Language: en-US
From: Shahar Shitrit <shshitrit@nvidia.com>
In-Reply-To: <179642074964.3146.12790578096162085018@kernel.org>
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
X-MS-TrafficTypeDiagnostic: BL0PR12MB5505:EE_|SJ2PR12MB8782:EE_
X-MS-Office365-Filtering-Correlation-Id: 0149f4bf-f95a-4739-6982-08df58ff2bbc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|4143699003|56012099006|5023799004|6133799003|22082099003|18002099003|261026140227099003|261028144727099003|261021121427099003|261022075727099003|261009223027099003|261022105027099003|261021135927099003|261102123227099003|10067099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	6DbJpcYjrjlNnr42Jmq8AguCM1FuSIvYHRI8PjLt7J7DuU4gE1DG0qbAA0B8/OE27PlbXSemUtuQLn/jyGZgI8kVpjgV8ezxNbqxCaA4D4ccymmBM+XeQKJ6wW/8quQ6i7tpdsNGs4OHtJce1j6Z/8OHRGSxTEAMcsarIJN6miF/eUm1WWh3uL+vZksp6CK6ggeGxPZbeWVwbNKpuXwQK+z7W+AfZ9/znnhF+DFakp111qJjswjE79/y7q6DbvCfPqRHmnE7M3AXYL7jCf4CO8pYpmrt9wRy7ls+6CZH55lKlHLBgH5UKhR7KwDXDx/bRO2D/LoMm7jQMspTrcu3o0VrvQv9XLbRJYzaCj68xHdSHt1kOOBzFyH/f0RrwT/xl376FPpWxeotXRd7hy81q1NMIklzDAYz3OEjnDemW2qLq7OyPvg9d3sbBPadNNb7YdTZjy3390fEnYi+MgOKKUkglFFro3NP8DnlHVdVK4Bo7sof9oAKn0Q17jfR3DznGGJmhC5957aIarXYw/xvE+fNbGWu5m7xRBzygEw/J/Iy4UQfh1eci5l8TofJxgjctmkHYQhYQNwuGoOOJuDqzyLRvLnNlenqSgFDA/QJzQxqT44g4btG7AeGYLJJ/WIJLZFkOFY81BoQ29Wii5EMCP5GgW3Z1yoQQghowjH0IIs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR12MB5505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(4143699003)(56012099006)(5023799004)(6133799003)(22082099003)(18002099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022075727099003)(261009223027099003)(261022105027099003)(261021135927099003)(261102123227099003)(10067099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bGYyQkpvS3dJTGdzYU1kdHArVU04a0tkT0JVd21nd3FUbE82dk90TGlVZ01l?=
 =?utf-8?B?RVdZeEtObVQ5WHQzYXp5bUtGOVlTZFpKMVNvL2Zvc2VBcjY3OTkrZGJzaGlF?=
 =?utf-8?B?QkloK2oyMjJpd3BlSlVhalVyekZvZ2Z6VGFDVmw1M1BEMFkrWklZZFhzdC9P?=
 =?utf-8?B?RGE5VlVXMnlRZXJXQ3RKY2JLVEowbDV5dElBNkFub0N3NWdXMVVQRnE5T1lN?=
 =?utf-8?B?cVJvM0RVaDZuWGpXMHdDdEVWYytJUG9Bc1ZTOXcvNStXWHBPMnpxUUtpaS9v?=
 =?utf-8?B?ZE5aNENrSXRWcEJuUDdSRTBUcGQ3UUNRVVRBOWM5dW1LdzJVNWt2Q3dxcHpM?=
 =?utf-8?B?WGVjemhmU24yVmVjNHM4Z1R4dHJIYzF1OTQzNUJ3YmpKRVpXQlhPR2hlMmtu?=
 =?utf-8?B?SWwwdWdPblEvcjNHRVdGelA4RG8ycDNseWpvVnIwYmpkaE1vZTU5enNQamlO?=
 =?utf-8?B?V1ZXM0JDZCtyYlVjODYrelV1UlpBT2U0dk5mY2t1Wm9KUUNJWFhFMHQ5YzBv?=
 =?utf-8?B?MWlLU1lKRVRQOHZESUZENGhZaUZkL0poSVdQNi9CbTNtM0N4QXBtd3BTY3Rh?=
 =?utf-8?B?RkQ1NE9Zc3ZVZldzWkxJVGdqMkIvbk9tY25pdjlCQy9JZ1hKd2lSa3RnSS92?=
 =?utf-8?B?WEw2OTlUVTMvS2JTMGdNSTdCYzZrSDd6N0FJSlJFNUVhQVZsWmd3UFNZVEhn?=
 =?utf-8?B?a3ZxNWJ4ZzBhNVpHb1E1eWhVNU9TTmJqMzU5YldaWXZCam9BaVRRa0w4djQw?=
 =?utf-8?B?bWthV3d4cmVrZ29EbjhiUTRodExET1B6VzExS2JhclpuVXFaclR5Z0h6TnV0?=
 =?utf-8?B?R2xlamI0cFNHTjBCKzcvRXg2OEtqc25oNmN4VFY2amdRQ0tCN1hTeXQ0RUh4?=
 =?utf-8?B?dERETU9meHdOREhiSytwZE52OUI1V2VnU0k4c3h4cmNTR2RuRHRsS2diS0dG?=
 =?utf-8?B?a01iajFRdTRja25yZnFCQjZuVDZzaDNLSUE5R3FGY3lMVkJVMFNaWXNDemM4?=
 =?utf-8?B?clVRMDVScTYyTzk5Y0tZeW9zNzlGV1BVcEg3bmk2a0twUFJrVzFVU0IxNmI2?=
 =?utf-8?B?dGVNYXVIaGJ4SHprb1FTUEpQYnYwejI1b1BzdkZrT2RwbEd5bW9QMm1XbUFQ?=
 =?utf-8?B?VEE4Q3V6RmRNblFKOGp1dWlNTjNFeFI4STVTT1JKV0srOTdRNzJGYWtWbkt3?=
 =?utf-8?B?Q1dEeENORUpmYU0zRjVLV3QzcDNzVWVrbU45cGJhNy9PWWE5NE5sZStoQUxW?=
 =?utf-8?B?TnFtN2NIdXBQdmRCcEZySmkzU1dveHNxR2p0VDViU1Zzd3ovbE5MS0UxMFNa?=
 =?utf-8?B?L21USkdwYU81SUJNRmF5RjhreDRtWGNVRmdyeldhS3FGNHV6Sy8xNDBGSnh3?=
 =?utf-8?B?ZmdINm03YzJ2cTdCdUxGMEVIdnJrOEJMNVR0dGorUEw2ZEkxZys2eFRLUXhP?=
 =?utf-8?B?RG5WWFU2SVFiQ1V2cG1PZGtuTERqSGVHczNncXBHZ2ZONVRlUnprT1BnOU9E?=
 =?utf-8?B?THdsSkV4WXNlNklNbVhXVWhraUhHdFZaL0xUbVc0RjRUZTgzOEN1dEk1Nk9l?=
 =?utf-8?B?L0s1d1NHNDBjRHRvdWJ5cDJyVXozZGZxUTUxSC8zNlZHZlhQcGU0aXQvMGhM?=
 =?utf-8?B?bTNvMU4wY1czeXVUN2lKKzkxS0hzcEFXVjl6WWZ5Q1gyQUE5dU03R3dYay9n?=
 =?utf-8?B?elhaV0xsMk84dFBKZ0xmYVdEYnh5cElFUXEwaEV3MEtIRHNYQVB3NjVRSVZL?=
 =?utf-8?B?RnJQUWx6L0dOa3VhRHJKaGl4SWoyS1F6M1Zpa1dZaUpNRjJGV1RyRk1YTlFS?=
 =?utf-8?B?ZGpoWE5laTh4a0xKVHRIODVLTDAzaFNIaGxkMzdHVEgxOFk4UzVIVjg5dmF4?=
 =?utf-8?B?OG9XNkNoTlZZRDdWT2wvNXZ6Y3lHdmF6NjhmeHp5WXBvTHN3cVlQcHJNWHpi?=
 =?utf-8?B?bFBKRlc1Z25Eb0piVTl6TUM2dDdsbHNRU0FicnNCblRHS0Z3RHo1aFg3eWFs?=
 =?utf-8?B?K2JTTzA5ZmFPZ3hHUzNMZTN2WTV2STI1ODBWdXNzWk5uOFVDcTFIZGNoMXMy?=
 =?utf-8?B?NHVxbUZNZG5NbUlXRTFvOG5GeTAvcWJtVGVWRXBYTU90WGJsRitKTzdvaW5B?=
 =?utf-8?B?YWJQS1lTdHBkWk52UmE4TXpIM21GTHNMNkVaSDlPYlJudk9SOE83akw3Slo0?=
 =?utf-8?B?OGJ0RXMzMnQrTHNlVHVWbWxhdFhWU1JNU0JQeEg5Y1FNc0RoQnlOaFUxNldO?=
 =?utf-8?B?WXROS256NWtLckpiVmhSQWw1UWhRVGZJQ3ZIemtVUzhSbFRGUHR0TDdIZ1F0?=
 =?utf-8?B?MHlocjl2SFdYcWZ6TGJueHR5N1JiRVRsVlBwV0JBQ01tbjRvbmJ3UT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0149f4bf-f95a-4739-6982-08df58ff2bbc
X-MS-Exchange-CrossTenant-AuthSource: BL0PR12MB5505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 09:55:08.5904
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aLewYO3Y1M+a0rIHId5WRi1TMKFQCnbMSQSXMFtjdnpzFddW4wXGe7mAd1UaYhQEaQ562uhZfd9AQbS+n1iK4g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8782



On 04/12/2026 23:45, netdev-bot+sashiko@kernel.org wrote:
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
> - [Medium] On a fatal condition the new health monitor marks the device
>   as unhealthy, but the only thing that ever acts on that mark is the…
> 
> --
> 
> net/mlx5: nodnic: Add health monitoring
> 
> This adds a timer that polls the firmware health buffer in the
> initialization segment every two seconds. It detects fatal device
> conditions, health counter stalls and syndrome changes, logs them with
> their severity, and marks the device as being in an internal error
> state. Probe starts the polling and remove stops it.
> 
>> diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c b/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c
>> index 8eebd86e7a747..a45f651ed9ac2 100644
>> --- a/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c
>> +++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c
>> @@ -919,6 +919,12 @@ static int mlx5_nodnic_open_locked(struct net_device *netdev)
>>  	struct mlx5_nodnic_core_dev *dev = priv->core_dev;
>>  	int err;
>>  
>> +	if (READ_ONCE(dev->state) == NODNIC_DEVICE_STATE_INTERNAL_ERROR) {
>> +		netdev_err(netdev,
>> +			   "Cannot open: device is in a fatal error state\n");
>> +		return -EIO;
>> +	}
>> +
>>  	err = mlx5_nodnic_init_uar_map(dev);
>>  	if (err)
>>  		return err;
>> diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/health.c b/drivers/net/ethernet/mellanox/mlx5/nodnic/health.c
>> new file mode 100644
>> index 0000000000000..a2038eea9717f
>> --- /dev/null
>> +++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/health.c
> 
> [ ... ]
> 
>> +static void mlx5_nodnic_poll_health(struct timer_list *t)
>> +{
>> +	struct mlx5_nodnic_priv *priv = timer_container_of(priv, t,
>> +							   health.timer);
>> +	struct mlx5_nodnic_core_dev *dev = priv->core_dev;
>> +	struct mlx5_nodnic_health *health = &priv->health;
>> +	struct health_buffer __iomem *h = health->health;
>> +	u32 fatal_error, count;
>> +	u8 prev_synd;
>> +
>> +	if (READ_ONCE(dev->state) == NODNIC_DEVICE_STATE_INTERNAL_ERROR)
>> +		return;
>> +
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
> Is setting the state flag enough when the netdev is already open? Any of
> the five fatal sensors (PCI error, PCI comm error, NIC disabled, NIC SW
> reset, FW RFR) takes this branch. It logs, sets dev->state to
> NODNIC_DEVICE_STATE_INTERNAL_ERROR, and returns without re-arming the
> timer.
> 
> This branch calls none of netif_carrier_off(), netif_device_detach(),
> napi_disable() or mlx5_nodnic_deactivate_queues(). Carrier stays up, NAPI
> keeps re-arming the CQ, and ndo_start_xmit keeps ringing UAR doorbells on
> a device that is reset, disabled or unreachable.
> 
> In the nodnic directory, dev->state is written in only two places:
> mlx5_nodnic_probe_one() sets it to UP and this branch sets it to
> INTERNAL_ERROR. It is read in only two places: the early return at the
> top of mlx5_nodnic_poll_health() and the new check in
> mlx5_nodnic_open_locked().
> 
> Nothing resets the state to UP, and the timer is not re-armed after this
> branch. The pci_driver also has no err_handler or
> reset_prepare/reset_done hooks.
> 
> Given that, can a single transient trigger make every later open fail
> with -EIO until the driver is unbound and rebound? One example would be
> sensor_pci_not_working() reading fw_ver == 0xffffffff once.
> 
> The close and remove paths also ignore the new state. These calls still
> run VSC handshakes against a device already known to be dead:
> 
> mlx5_nodnic_close_locked()->mlx5_nodnic_deactivate_queues()
> mlx5_nodnic_dev_cleanup()->mlx5_nodnic_write_nic_interface()
> mlx5_nodnic_dev_cleanup()->mlx5_nodnic_wait_fw_init()
> 
> The waits are bounded by MLX5_NODNIC_FW_INIT_TIMEOUT_MS, and this
> teardown behaviour predates the patch. Should these paths skip the
> handshake once INTERNAL_ERROR is set?
> 
> For comparison, mlx5 core pairs these same sensors with
> mlx5_enter_error_state() and health recovery work.
> 
> The commit message says:
> 
>   "Report health errors together with their severity and mark the
>   device as unhealthy on fatal conditions."
> 
> Could it state that the only visible effect of the mark is a permanent
> -EIO from ndo_open? The new mlx5_nodnic_printk() and mlx5_nodnic_log()
> helpers in nodnic.h are not mentioned in the commit message either.
> 
>> +
>> +	count = ioread32be(health->health_counter);
>> +	if (count == health->prev_counter)
>> +		++health->miss_counter;
>> +	else
>> +		health->miss_counter = 0;


Same answer as in previous versions: fatal-error handling is out of
scope for this series. This patch only detects and reports the
condition. This series provides a somewhat minimal viable product, with
more complementary followups to come after proper implementation,
review, and testing.

> 
> [ ... ]
> 

