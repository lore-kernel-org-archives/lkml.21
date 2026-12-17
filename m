Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797504770;
	b=L3LRKO7hebghD1ubLfeB1+HNgmAP/xBc4UYzwwOBo2MGk4BF6ts+ARrKr9CJpDAkjr+W
	 SS/t9/DBrXrrZaaOsxzml1452g/MtHoSPNZccy2j1SGDPOajuWsRtAJ6ihlXzJ9dIlMoF
	 xxQvxrlfT1uc23/llAgXaFdCO9Sh9YIx1XyDz4frKJsrRz6FkTzQPf9G8moV3oMd3HHU+
	 F479BhMrE7KSmuJo7PC5hU7rjseVrII+C5cGyy5V9udBWVIpcCSlJNR1PxLoIywnI4KgE
	 XxsFdSSacXpbFHJgMV4lY7bVnCqCju2ludj6Ssmj+BUSLowO9ueEvaxJo+WM0uEWVLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504770;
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
	bh=elwMMSPmOWJ0pFE4J2HG1ZjQuyRBUqNAexmBH/Fp0OM=;
	b=kDddgmNiZpmjyYcBfa4RYBYlb0atutE0hEBZ/ETBlKr/jRFjcCaO5WWMpAaZYYi88J8V
	 Mh/oZuDE0c0OWb7LopyD/GkCYDxO8Ds/XVTwWaaDHpxRt2B00GI1Jo0LHxSidpwokQHXe
	 VR4ks3BnRUqachIC8lanGLUVio7tOSIMAXMdCoU5cJv58YKZqzoiBeLGKhyE+r1FP31O7
	 /TcaA1jsdturY8QxF9wq464sPk8WcYPvMtkW+N/uxjZ77eL/mX7R6u1Xeij81oqfGrLxZ
	 9W3/APYynuEdpvH1JI5OmdAQheK7bYvCtmT8L3TLLPoTelhvngkn1Lv/t85lvF1zknA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oV3y0ibl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.71
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010071.outbound.protection.outlook.com [52.101.46.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C92C606A31D;
	Thu, 17 Dec 2026 10:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C92C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=oV3y0ibl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mv4T1x/Ym2PZBfLGgmlG9q/6f/oQSNiuG9DEOyr9qhKkrq4lQsTiC+iozgjZ2WD1PKIbq4MazKgJa/hWsVBkw7Xfg09uMwG91qpH+36CeSy3PN+Uqkw/ijx2+FxZYN8hxzflxHfXNcreHxIdzEQcl/gXVLdD8zwZChbDMadYaV9c98oy6tekLlbEr1H5iATabu4YiFx4KHZHWX3s29AM7/v0NxQnra/k3/xQFbTvmYPl2tsmyjYiQvj7YMpvywHGwOrEwUobMeDMUJGNw1NH6IsGNnZtwK686w/MCNaPCz/0HmXZM/tTl97CT15/gyOHO8A8VYWXLa3DwZsNoF84WQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=elwMMSPmOWJ0pFE4J2HG1ZjQuyRBUqNAexmBH/Fp0OM=;
 b=c+jCOduSCOafxXXhS4acWdEHJSQhoVYI0yJ/FqVsIC5kFRWNItYCZRNgDD8S1WsJEcKcliIgqXeWmxh6YXGTM/EOqLbvWxG2KkkDXsPyxVJlfd1r/oIa0CQTBMUOTvNG0TCvrW6WpuP9wMIMMPSbqUnmhUPK96HrbJDfmY+6lO9E5MAxQhZOE8WaH0PvztreIxZFQUeZQDGT0kNjoi66fv43uaYCbtJ4Pl677V05xbcaTXDYRGcCPLN5PwO+utCVdabKxXnY7QNR3S1PM86Rr1aULzV+Xo5W5PHI0FE0Ucqr25jhabrOOrGV5lTzTGBzVnab/YqbJ6JZKJHyAxn1GA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=elwMMSPmOWJ0pFE4J2HG1ZjQuyRBUqNAexmBH/Fp0OM=;
 b=oV3y0iblOOJjl+IO30Xc5MC1SzZqsLOuoLs9s/j+4x+KM4+l+k3IAnAviAlmKt/jNFuRIMSaKBdifIhFawyvFpNfe3MEXTokXPLGR9WSKfJgbZEk5PkYpRTZn9+jSyiEietC9noh8S2ptASr+1LgtnItqeiEeUN+K2VZ00fq2hQtbMlxVyV0JpKHukoGQXOq/05bmnIpjRlByd61Pm8x/e5XKYGZExAyAdn/Sn6iQUOegYA1JukMaRtfslhxHabWn0Na0cpchVX2Pj6RLEiJZvUW/c6RLsUwdO+61l9MXtsDnyLoUj3X25alNZMEfaVbKRY8F8h2guRQYU+qLyOpzA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL0PR12MB5505.namprd12.prod.outlook.com (2603:10b6:208:1ce::7)
 by IA1PR12MB8520.namprd12.prod.outlook.com (2603:10b6:208:44d::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 10:52:42 +0000
Received: from BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21]) by BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21%5]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 10:52:42 +0000
Message-ID: <fa3d939a-6817-461d-b4ff-cf6c3b94619f@nvidia.com>
Date: Thu, 17 Dec 2026 12:52:35 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next V5 2/5] net/mlx5: nodnic: Implement data path
To: netdev-bot+sashiko@kernel.org, tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, cjubran@nvidia.com, gal@nvidia.com,
 linux-kernel@vger.kernel.org, horms@kernel.org, mbloch@nvidia.com,
 saeedm@nvidia.com, leon@kernel.org, dtatulea@nvidia.com
References: <20261214094222.264902-3-tariqt@nvidia.com>
 <179741428238.3136.12859882341126375529@kernel.org>
Content-Language: en-US
From: Shahar Shitrit <shshitrit@nvidia.com>
In-Reply-To: <179741428238.3136.12859882341126375529@kernel.org>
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
X-MS-Office365-Filtering-Correlation-Id: a2aa8e80-d8c1-4c21-81dc-08df5c2bdfbe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|7416014|366016|376014|5023799004|11063799006|4143699003|56012099006|261009223027099003|3023799007|22082099003|18002099003|261022105027099003|261102123227099003|261022075727099003|261026121527099003|261021121427099003|261021135927099003|261028144727099003|261022113327099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	tgBK1nmVADMaUIwm4NJ33WKHpY3xKkf0uLKa+7Tv8eW1p4A6Xn8Fl+aR2kmcoRVvjmAAS+wrsGuDhZd8uQMLgHqi+r/ElhOTSy50GzLI51CNgMhqEv2YC4QU+KdEqUE+bL8cRjswJOGxlCg8B886vYOut3u5UqBRbwurxrJpaHmRgCMkkzaDWXc5EoMEfaTv8OclPtmn2ulvZ8CCrL7UD6lnPAA42T45K0rKoslIQhbA2Jsd5ytdIM/DldwHWIQJOBCI07oxTxgBxWMELvX6h7qiSDNl/ZWLIfBeQuMkLyWU1sKINLaqY0FIyQsNGTYaVGjWaOVMWRq03Mad8I/1Kuu+mVO9n2iqGSDo20PC6KRf9waY4UGPaJdciSsY2iccYv8TNoDBhwbIKlXcsg3thV5472xuQcubWlruUGiV7QctcK2vsVxYKIP7LAp2hvfrKqimwpfun0pJGaBUDPARuK0vXTNCwYY4SFZGD/z4WxnUeI71r8eefxA1uqZW1qWoHFErg93NI0NY3Qr7J+OSSA9FFGrq0mC1onApD1HHXPO2LHPcZMeYK/Gp1QshX4YdKIwnRr+UpthlP+8YJHq3C8vNP5zfJ1WQVtzzjq17/zDnY6k22ygkVf+7JEgL0bupzDqKhbY6GG9P+E1VGGHyeiogCI2eY0mnrnT2467OyY0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR12MB5505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(7416014)(366016)(376014)(5023799004)(11063799006)(4143699003)(56012099006)(261009223027099003)(3023799007)(22082099003)(18002099003)(261022105027099003)(261102123227099003)(261022075727099003)(261026121527099003)(261021121427099003)(261021135927099003)(261028144727099003)(261022113327099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QWh4U1ZQK2FwcXBsUmZXcTFhTGl5UXJBUDZKVjZ1bGNuSXczeHBDbjViOGIx?=
 =?utf-8?B?aFJLbXROUVVHRnpOWHpDV2RwdW0ya3hyNHJITnRTQzlCMTMzQjlkcGhwdWZG?=
 =?utf-8?B?RGhuZUNkMnNEMzR0NmtOMVJ0c3M0TEFHbnE2bDBBelMvL3piRTRZQTNjQVg0?=
 =?utf-8?B?M0tHbDVBbnZNblRoZWdNdUdEWjZIY242VmU0SEswOVphaGFaZGhCUWpVa0tC?=
 =?utf-8?B?VXljSHlXSEEzTlVVYTVRZDRDQWREd2dWcFJQK0pYMk1OMzFDRGJrYTBRbGsx?=
 =?utf-8?B?aHpVdkx6ZGhaTjkxK2VzTFRRNkVrdFl6dFc5MHpWZ2hzVlluL0NkejFoT0Mr?=
 =?utf-8?B?cjh6SG0yOFdGNG9PTzloSTdYdERMM0hHQXlMTzBMd1oxdW1MOUY3RmR1R0tC?=
 =?utf-8?B?OUVoSmJsVm0yYXVpdllsanhFN1hmZXZuUGw5U3VIR0Q2bGZyRVFTWFdSYk04?=
 =?utf-8?B?bVBucnBlZmxMSU5pNnlrcC9ibDRSbDFtMEVoblVBUmV4Y3lnbExpeGZwOC9S?=
 =?utf-8?B?VnlOSXI2UmJoQWgyb1VsemFkTkliWXVxUldVNnArM2lhbzVSc0dUTnVzRWZ3?=
 =?utf-8?B?WmpMUDE1Yy9Qc0x2NFdYMWdRUyttYWpORVhSZ3lWSkVuejVsbWVGRkxnOU9m?=
 =?utf-8?B?b0UvQlpGdzJ4Y1pjUFBONVR2citJUGh1NVBrdHBhLzJ6aEdQQ1IvM1F5eklT?=
 =?utf-8?B?aWdoV2JrRitnTnMyTDMzSS90TjVqUTh6ZEhkUEs0dGFkbXllVWZVcnBUeHBW?=
 =?utf-8?B?T3B2dUY5bVVtYzBNdlJFYlpyRWRQN2c2cGdqcTFVM0xLTmZvSWlNQ0pKYkY4?=
 =?utf-8?B?YjF1c2lGSFBJemdEUWE1N1FMVEg4NTdNekxvSTZxdWJLMGZDK1lvMS9IUVJK?=
 =?utf-8?B?d2E0ZUJOcThnOXM0SVVaR3BDNUpZZnFiajNrRy85TXZVdmIzN1kzRFYzSlJw?=
 =?utf-8?B?aEpTRFprWU01VHFIYTF1czB0T3BjYStVbDhJZWMxMGcydWsrUEUvNnpVN0hV?=
 =?utf-8?B?TGlvOHhxWjB5N1BrMzNFeXBQdGpIeVM0cytKek5XNGVVbGVWTWsyR2FKbDY5?=
 =?utf-8?B?TDNGOEdoQjZMenZicVA2dFBGUm14Q2RpK1B2bUJKUDliaWt0UnlBNFIvZzVs?=
 =?utf-8?B?SDB1emJrY2pFaDVLcFdnQ3dtVEFmS0kwRzg5cDdPeFN0elNNTUJpbW50Q3p0?=
 =?utf-8?B?Z0c2U0JUWXl4V2JPN2pzaGRXajhnU3BRZHdJZFN5eXZKRDRTLzlIL2hMWk52?=
 =?utf-8?B?bjd6elQ0Y3ozRmlqOVJaeXcvek5GM0t3TVpaSGp0SW1tdUw1Wmx5N0Y2WGtI?=
 =?utf-8?B?ckdzdmNtdDQ3Y0tQOWZXMmtKbyt4ZUR5N0lEMEtIZnBkSXJsRTU0RkFaL3Iy?=
 =?utf-8?B?UGpvNzcyQmYwaTg3NVBzV0tCbFl0ZjBzQlVjamxMU1FiU2hlZE1mOTBadVlW?=
 =?utf-8?B?SEtWaTRtSnU2aHJHUi85b2xLQWFvWUF0OFY5TXR3UGdTd2lzWXUvZndVbmRt?=
 =?utf-8?B?cnlxQ3BwOUlkKzdCdFo0OHdwTkpFZWFDQ29nbXU1WitqSWJpVlJ5T1kvaXpl?=
 =?utf-8?B?VU9venhMWVBNRitiNStkZUpJYlZjN20weVhFNm5sY2oyMG53U2lHejNSUEgx?=
 =?utf-8?B?dEV5NlQ4VExnVTRwZnpTVDV6cW1wMkZkVHUrNXhpM0JWclF0MEt2dDN6b05h?=
 =?utf-8?B?bDl2SWliMGJTc0RPZUtIM0JGekZDOTJtQTNiOEI5RDR6UlU1RWRxeTgvbWFV?=
 =?utf-8?B?eUoramZIMm82UjMvcWJMbWkxNmVEZmFESkJVZUl3T01DVkRBR240Ym9QR2M0?=
 =?utf-8?B?ZkhRWDhxRnZTM1dDUXFROTNNcGNsVFFMdjlqaG4wcVg2SjFqTnkrYnJ2Y3d6?=
 =?utf-8?B?QjBsMGtmSzJWNkdnOUtRTXZmZUFKOStJa25DbGphZWgyT0U0aHg0R2RzUkxU?=
 =?utf-8?B?QmNybHNENlBodmIxMEduYWFXdmg0Uk9zNmRMK3hYdHdVajFwdCtlYlpMTEY0?=
 =?utf-8?B?bGxJK29hYlFxeHJPVXlSSXR1VWlybjd3OXRXWHJqa3ZpVG41cytNQmlUZ3pt?=
 =?utf-8?B?dnp1UG8wMlloaVdwS3JYbmZoUUlBWFZQWmtUbkxqR3lJUUZqYUt3MjI3d2t1?=
 =?utf-8?B?dEpmVitITG5PWkt6SktqWEtrTHFKdExvYXQ1dnJscmhGTE1ZeEEwNHJJWVNS?=
 =?utf-8?B?c3lReUFaeG80K0dNNS8wdzYraHg0QTQ4LzFXTWwzbG5yZ1F0MURFUkxtRE1M?=
 =?utf-8?B?azByM0dsOUdoaWkxaDg4WWNwMEtqNmVYa0czeDFRaVVRclZISmZuYmhpeWZl?=
 =?utf-8?B?aThhdkpqQm5VamJDWFVUdDhQNkZyeURzVm1Xdm1QVXB6cnlmN1FWQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a2aa8e80-d8c1-4c21-81dc-08df5c2bdfbe
X-MS-Exchange-CrossTenant-AuthSource: BL0PR12MB5505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 10:52:41.9270
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mwWPMyDhaDVe7wHWHWWQEcUdaCHxMVnWKu913/lu62UEcbo1KZdYP+KEJS+4BKVcpkFyaZRKLQZhW3tVFnb7rw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB8520



On 16/12/2026 11:44, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 10 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 7 · Low: 3
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] Error CQEs are only logged.
> - [Medium] mlx5_nodnic_handle_recv_cqe() (rx.c:131-151) reads byte_count
>   from cqe->byte_cnt and passes it unchecked to…
> - [Medium] If mlx5_nodnic_quiesce_port() cannot disable the port, it only
>   calls pci_clear_master() (en_cfg.c:747-754).
> - [Medium] net/mlx5: nodnic: unsynchronized CQ arming race in
>   activate_queues()
> - [Medium] net/mlx5: nodnic: full-page RX buffers bloat memory and
>   truesize on 64K pages
> - [Medium] net/mlx5: nodnic: head-of-line RX CQE stalls TX reclaim during
>   netpoll
> - [Medium] net/mlx5: nodnic: unchecked rq->pages[ci] and wqe_counter in
>   RX CQE handling
> - [Low] The commit message only covers the TX/RX/NAPI data path and
>   wiring up ndo_start_xmit/ndo_features_check.
> - [Low] net/mlx5: nodnic: duplicate dma_wmb() on TX path in
>   mlx5_nodnic_xmit()
> - [Low] net/mlx5: nodnic: missing skb_tx_timestamp() call in
>   mlx5_nodnic_xmit()
> 
> --
> 
> net/mlx5: nodnic: Implement data path
> 
> This commit adds the TX and RX data paths for the mlx5_nodnic driver. It
> covers WQE posting, page pool backed receive buffers and a shared CQ
> serviced by NAPI. It also wires up ndo_start_xmit and ndo_features_check
> and enables TX/RX checksum offload.
> 
>> Implement NAPI polling and CQE dispatch for TX and RX completions,
>> including RX WQE reposting and CQ re-arming.
>> Wire up ndo_start_xmit and ndo_features_check, and enable TX/RX
>> checksum offload support.
> 
> [Severity: Low]
> This isn't a bug, but the commit message only describes the data path.
> The patch also changes the open/stop lifecycle and the PCI state
> handling:
> 
>   - ndo_open now calls mlx5_nodnic_enable_port() through
>     mlx5_nodnic_activate_queues(). That sets data/event_msix_en,
>     network_en and dma_en and calls pci_set_master(). In the parent
>     commit, mlx5_nodnic_enable_port() and mlx5_nodnic_disable_port()
>     had no callers.
> 
>   - ndo_open now requests a data MSI-X IRQ.
> 
>   - ndo_stop now disables the port through mlx5_nodnic_quiesce_port().
>     If the VSC acquire or the disable fails, that function falls back
>     to pci_clear_master().
> 
>   - mlx5_nodnic_disable_port() now returns int instead of void.
> 
> Could the commit message mention these changes?
> 
>> diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/en.c b/drivers/net/ethernet/mellanox/mlx5/nodnic/en.c
>> new file mode 100644
>> index 0000000000000..edb30a1b80b50
>> --- /dev/null
>> +++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/en.c
> 
> [ ... ]
> 
>> +static void mlx5_nodnic_handle_err_cqe(struct mlx5_nodnic_cq *cq,
>> +				       struct mlx5_cqe64 *cqe64,
>> +				       int napi_budget)
>> +{
> 
> [ ... ]
> 
>> +	if (opcode == OPCODE_CQ_SEND_ERR) {
>> +		struct mlx5_nodnic_sq *sq = &priv->sq;
>> +		u16 sq_pi = mlx5_nodnic_sq_get_pi(sq, wqe_counter);
>> +
>> +		mlx5_nodnic_complete_send_wqe(sq, &sq->wqe_info[sq_pi],
>> +					      napi_budget);
>> +	} else {
>> +		struct mlx5_nodnic_rq *rq = &priv->rq;
>> +		u16 ci = wqe_counter & (rq->ring.num_entries - 1);
>> +
>> +		mlx5_nodnic_release_rx_wqe(rq, ci);
>> +	}
>> +}
> 
> [Severity: Medium]
> What happens to the SQ or RQ after an error CQE? This code logs the
> error, releases the one WQE named by wqe_counter and then carries on as
> normal.
> 
> Nothing marks the queue as failed, stops the txq, resets the port or
> schedules recovery. There is also no ndo_tx_timeout in
> mlx5_nodnic_netdev_ops.
> 
> The driver uses mlx5 CQE semantics, including the MLX5_CQE_SYNDROME_*
> values and WR_FLUSH_ERR. On mlx5 hardware, syndromes such as
> LOCAL_QP_OP_ERR, LOCAL_PROT_ERR and WR_FLUSH_ERR mean the queue is in the
> error state. mlx5e queues SQ/RQ recovery for them through
> cqe_syndrome_needs_recover().
> 
> If NODNIC queues behave the same way, the RX side goes through this
> path on every poll:
> 
> mlx5_nodnic_napi_poll()
>     mlx5_nodnic_handle_cqe()
>         mlx5_nodnic_handle_err_cqe()
>             mlx5_nodnic_release_rx_wqe()   /* rq->cc++ */
>     mlx5_nodnic_rq_post_wqes()             /* reposts into errored RQ */
> 
> Could the errored RQ flush each reposted WQE right away? NAPI would then
> keep returning budget and spin in softirq while printing rate-limited
> errors. If the firmware doesn't flush reposted WQEs, RX would stall
> instead.
> 
> On TX, mlx5_nodnic_xmit() keeps posting WQEs and ringing the BlueFlame
> doorbell on the errored SQ. Would every packet then complete with a
> flush error and be dropped silently?
> 
> If no flush CQEs arrive, would the SQ fill up and the txq stay stopped,
> with no ndo_tx_timeout to recover it?
> 
> As far as I can tell, only ifdown/ifup recovers. The later patches in
> the series (statistics, ethtool drvinfo, health polling) don't add
> queue error recovery, and the health poller only watches firmware
> health.

this series provides a somewhat minimal viable product, with more
complementary followups to come after proper implementation, review, and
testing. Thus, this series doesn't include handling for error cqe
besides printing.

> 
>> diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c b/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c
>> index a4634c069049a..9a89d04efa4e8 100644
>> --- a/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c
>> +++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/en_cfg.c
> 
> [ ... ]
> 
>> +/* If the port can't be disabled, stop the device from mastering the bus,
>> + * so it can't DMA into the buffers that are about to be freed.
>> + * Bus mastering is restored on the next open.
>> + */
>> +static void mlx5_nodnic_quiesce_port(struct mlx5_nodnic_core_dev *dev)
>> +{
>> +	int err;
>> +
>> +	err = mlx5_nodnic_vsc_context_acquire(dev->vsc_ctx);
>> +	if (!err) {
>> +		err = mlx5_nodnic_disable_port(dev);
>> +		mlx5_nodnic_vsc_context_release(dev->vsc_ctx);
>> +	}
>> +
>> +	if (err)
>> +		pci_clear_master(dev->pdev);
>> +}
> 
> [Severity: Medium]
> If the disable fails here, is the port left active while its buffers
> are freed?
> 
> This can happen if the VSC acquire fails, for example with -EBUSY from
> mlx5_nodnic_vsc_gw_lock() after VSC_MAX_RETRIES when another agent holds
> the semaphore. It can also happen if the disable read or write fails.
> 
> In that case network_en, dma_en and data/event_msix_en stay set and only
> bus mastering is cleared. Close then frees the rings, DBRs, working
> buffer and RX pages.
> 
> On the next ndo_open, the order is:
> 
> mlx5_nodnic_open_locked()
>     mlx5_nodnic_open_queues()        /* reprograms ring/DBR/CQ/working
>                                         buffer addresses, port active */
>     mlx5_nodnic_activate_queues()
>         mlx5_nodnic_enable_port()    /* first write deactivates port,
>                                         then pci_set_master(), dma_en=1 */
> 
> mlx5_nodnic_disable_port() notes that some port fields can't be changed
> while the port is active. Suppose the firmware ignores, or only partly
> applies, the address writes made in this state.
> 
> Could the device then resume DMA into the previous session's buffers
> once pci_set_master() runs? Those buffers were already released with
> dma_free_coherent() and page_pool_destroy().
> 
> The updated comment in mlx5_nodnic_enable_port() covers clearing a stale
> dma_en. It doesn't cover the queue reprogramming that happens before
> that.
> 
> Would clearing network_en and dma_en before mlx5_nodnic_open_queues()
> close this window?

Bus mastering is cleared by quiesce_port when the disable fails, and it
is restored only in mlx5_nodnic_enable_port(), after the first write has
cleared network_en and dma_en. So the device cannot DMA while the queue
addresses are being reprogrammed, and DMA resumes only with the port
freshly activated. The FW is trusted to apply the programmed addresses
on activation.

> 
>> diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/rx.c b/drivers/net/ethernet/mellanox/mlx5/nodnic/rx.c
>> new file mode 100644
>> index 0000000000000..7736a1f24ea5b
>> --- /dev/null
>> +++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/rx.c
> 
> [ ... ]
> 
>> +void mlx5_nodnic_handle_recv_cqe(struct mlx5_nodnic_cq *cq,
>> +				 struct mlx5_cqe64 *cqe)
>> +{
>> +	struct mlx5_nodnic_priv *priv = container_of(cq,
>> +						     struct mlx5_nodnic_priv,
>> +						     cq);
>> +	u32 byte_count = be32_to_cpu(cqe->byte_cnt);
> 
> [ ... ]
> 
>> +	page_pool_dma_sync_for_cpu(rq->page_pool, page, 0, byte_count);
>> +
>> +	skb = napi_build_skb(page_address(page), PAGE_SIZE);
>> +	if (unlikely(!skb))
>> +		goto err_recycle;
>> +
>> +	skb_mark_for_recycle(skb);
>> +	rq->pages[ci] = NULL;
>> +
>> +	skb_reserve(skb, MLX5_NODNIC_SKB_HEADROOM_BYTES);
>> +	skb_put(skb, byte_count);
>> +	skb->protocol = eth_type_trans(skb, priv->netdev);
> 
> [Severity: Medium]
> What happens if a CQE's wqe_counter doesn't name a posted WQE?
> 
> ci comes straight from the CQE and indexes rq->pages[] unchecked. Some
> slots are legitimately NULL:
> 
>   - Consumed slots are set to NULL here and in
>     mlx5_nodnic_release_rx_wqe().
> 
>   - A slot whose refill failed in mlx5_nodnic_rq_post_one() also
>     stays NULL.
> 
> A duplicate, stale or malformed wqe_counter would pass a NULL page to
> page_pool_dma_sync_for_cpu() and page_address(). On the error path
> through mlx5_nodnic_handle_err_cqe(), it would reach
> page_pool_put_full_page() instead.
> 
> Both paths also do rq->cc++ without comparing wqe_counter with
> rq->cc:
> 
>   - If rq->cc moves past rq->pc, (u16)(rq->pc - rq->cc) wraps. avail
>     in mlx5_nodnic_rq_post_wqes() then underflows to almost 4G, so
>     NAPI spins in the refill loop.
> 
>   - If completions come back out of order, the slot at rq->pc can
>     still hold a page that hasn't completed yet.
>     mlx5_nodnic_rq_post_one() sees a non-NULL rq->pages[pi] and posts
>     the same page into a second WQE, so it gets freed twice once both
>     completions arrive.
> 
> With conforming firmware none of this happens, since every slot in
> [rq->cc, rq->pc) holds a page.
> 
> Does the device guarantee in-order RQ completions? If so, could the
> handlers check wqe_counter against rq->cc? Or could they at least drop
> the CQE with a rate-limited warning when rq->pages[ci] is NULL?

Every slot in [rq->cc, rq->pc) holds a page. pc only advances after a
successful refill, and consumed slots lie outside that range. The RQ is
cyclic and completes in order, and the FW is trusted not to report a
completion for an unposted WQE. mlx5 core's cyclic RQ path (en_rx.c)
relies on the same assumption and doesn't validate wqe_counter against
its tail either.

> 
> [Severity: Medium]
> Is a whole page per RX WQE intended here?
> 
> The page pool is created with .order = 0 and
> .max_len = MLX5_NODNIC_HW_MTU. mlx5_nodnic_rq_alloc_pages() and
> mlx5_nodnic_rq_post_one() use one full page per WQE, and the skb is
> built here with a frag_size of PAGE_SIZE.
> 
> On 4K page kernels that is about 2x overhead for a 1522 byte frame.
> 
> On 64K page kernels it is much worse. BlueField-4 hosts commonly run
> ARM64 with CONFIG_ARM64_64K_PAGES. There each RX slot pins 64K of DMA
> mapped memory, so a 1024 entry ring pins 64 MiB. Every received packet
> is also charged roughly 66K of truesize, whatever its length.
> 
> The truesize inflation hurts socket accounting as well:
> 
>   - TCP's scaling_ratio collapses to a few percent. That clamps the
>     window and pushes the receive queue into tcp_prune_queue() and
>     tcp_collapse().
> 
>   - A UDP socket with the default rcvbuf would start dropping after
>     about three queued frames.
> 
> Would page_pool_dev_alloc_frag() or page_pool_dev_alloc() work here?
> The buffer would be sized for MLX5_NODNIC_SKB_HEADROOM_BYTES +
> MLX5_NODNIC_HW_MTU plus SKB_DATA_ALIGN(sizeof(struct skb_shared_info)),
> with a matching frag_size passed to napi_build_skb().

This is intentional for this series: one page per WQE keeps the RX path
simple. The cost is the memory and truesize overhead you describe,
mostly on 64K-page kernels. Splitting pages into frags with a matching
frag_size is an optimization, but we don't do it currently in this series.

> 
> [Severity: Medium]
> Should byte_count be validated before it reaches skb_put()? It comes
> straight from cqe->byte_cnt and goes to page_pool_dma_sync_for_cpu(),
> skb_put() and eth_type_trans() unchecked.
> 
> It is never compared with MLX5_NODNIC_HW_MTU (1522), which is the size
> mlx5_nodnic_rq_post_one() posts in wqe->byte_count. It is not compared
> with ETH_HLEN either.
> 
> The skb is built with napi_build_skb(..., PAGE_SIZE) and then reserves
> NET_SKB_PAD + NET_IP_ALIGN, so the tailroom on 4K pages is about 3.7KB:
> 
>   - If byte_count is larger than the tailroom, skb_put() calls
>     skb_over_panic().
> 
>   - If byte_count is between 1522 and the tailroom, bytes the device
>     never wrote are passed up the stack. These are stale contents of
>     recycled page pool pages from earlier packets, and they can be seen
>     through AF_PACKET or by the application.
> 
>   - If byte_count is below ETH_HLEN, a runt frame is passed to
>     eth_type_trans().
> 
> mlx5e drops these packets in its MPWRQ and XSK paths when
> cqe_bcnt > rq->hw_mtu.
> 
> Would it make sense to drop the packet and recycle the page when
> byte_count > MLX5_NODNIC_HW_MTU or byte_count < ETH_HLEN?

The WQE is posted with byte_count = MLX5_NODNIC_HW_MTU, and the device
writes at most that much, so a larger byte_cnt in the CQE would be a FW
bug and shouldn't be verified in the driver.

> 
> [ ... ]
> 
>> @@ -581,6 +651,153 @@ void mlx5_nodnic_refresh_carrier(struct mlx5_nodnic_priv *priv)
>>  	mutex_unlock(&priv->state_lock);
>>  }
>>  
>> +static int mlx5_nodnic_activate_rq(struct mlx5_nodnic_core_dev *dev)
>> +{
>> +	struct mlx5_nodnic_priv *priv = dev->priv;
>> +	struct net_device *netdev = priv->netdev;
>> +	struct mlx5_nodnic_rq *rq = &priv->rq;
>> +	struct page_pool_params pp_params = {
>> +		.flags    = PP_FLAG_DMA_MAP | PP_FLAG_DMA_SYNC_DEV,
>> +		.order    = 0,
>> +		.pool_size = rq->ring.num_entries,
>> +		.nid      = dev_to_node(dev->device),
>> +		.dev      = dev->device,
>> +		.napi     = &priv->cq.napi,
>> +		.netdev   = netdev,
>> +		.dma_dir  = DMA_FROM_DEVICE,
>> +		.offset   = MLX5_NODNIC_SKB_HEADROOM_BYTES,
>> +		.max_len  = MLX5_NODNIC_HW_MTU,
>> +	};
>> +	int err;
>> +
>> +	rq->page_pool = page_pool_create(&pp_params);
>> +	if (IS_ERR(rq->page_pool)) {
>> +		err = PTR_ERR(rq->page_pool);
>> +		return err;
>> +	}
>> +
>> +	err = mlx5_nodnic_rq_alloc_pages(rq);
>> +	if (err) {
>> +		netdev_err(netdev, "failed to alloc RX pages, err=%d\n", err);
>> +		goto err_destroy_page_pool;
>> +	}
>> +
>> +	netif_queue_set_napi(netdev, 0, NETDEV_QUEUE_TYPE_RX, &priv->cq.napi);
>> +
>> +	return 0;
>> +
>> +err_destroy_page_pool:
>> +	page_pool_destroy(rq->page_pool);
>> +
>> +	return err;
>> +}
>> +
>> +static void mlx5_nodnic_deactivate_rq(struct mlx5_nodnic_core_dev *dev)
>> +{
>> +	struct net_device *netdev = dev->priv->netdev;
>> +	struct mlx5_nodnic_rq *rq = &dev->priv->rq;
>> +
>> +	netif_queue_set_napi(netdev, 0, NETDEV_QUEUE_TYPE_RX, NULL);
>> +
>> +	mlx5_nodnic_rq_free_pages(rq);
>> +	page_pool_destroy(rq->page_pool);
>> +}
>> +
>> +static void mlx5_nodnic_tx_disable_queue(struct netdev_queue *txq)
>> +{
>> +	__netif_tx_lock_bh(txq);
>> +	netif_tx_stop_queue(txq);
>> +	__netif_tx_unlock_bh(txq);
>> +}
>> +
>> +static void mlx5_nodnic_activate_sq(struct mlx5_nodnic_core_dev *dev)
>> +{
>> +	struct mlx5_nodnic_priv *priv = dev->priv;
>> +	struct mlx5_nodnic_sq *sq = &priv->sq;
>> +
>> +	sq->txq = netdev_get_tx_queue(priv->netdev, 0);
>> +	netdev_tx_reset_queue(sq->txq);
>> +	netif_tx_start_queue(sq->txq);
>> +	netif_queue_set_napi(sq->netdev, 0, NETDEV_QUEUE_TYPE_TX,
>> +			     &priv->cq.napi);
>> +}
>> +
>> +static void mlx5_nodnic_deactivate_sq(struct mlx5_nodnic_sq *sq)
>> +{
>> +	netif_queue_set_napi(sq->netdev, 0, NETDEV_QUEUE_TYPE_TX, NULL);
>> +	mlx5_nodnic_tx_disable_queue(sq->txq);
>> +}
>> +
>> +static void mlx5_nodnic_init_cqes_ownership(struct mlx5_nodnic_cq *cq)
>> +{
>> +	struct mlx5_cqe64 *cqes = cq->ring.wq;
>> +
>> +	for (u32 i = 0; i < cq->num_entries; i++)
>> +		cqes[i].op_own = 0xf1;
>> +}
>> +
>> +/* If the port can't be disabled, stop the device from mastering the bus,
>> + * so it can't DMA into the buffers that are about to be freed.
>> + * Bus mastering is restored on the next open.
>> + */
>> +static void mlx5_nodnic_quiesce_port(struct mlx5_nodnic_core_dev *dev)
>> +{
>> +	int err;
>> +
>> +	err = mlx5_nodnic_vsc_context_acquire(dev->vsc_ctx);
>> +	if (!err) {
>> +		err = mlx5_nodnic_disable_port(dev);
>> +		mlx5_nodnic_vsc_context_release(dev->vsc_ctx);
>> +	}
>> +
>> +	if (err)
>> +		pci_clear_master(dev->pdev);
>> +}
>> +
>> +static int mlx5_nodnic_activate_queues(struct mlx5_nodnic_core_dev *dev)
>> +{
>> +	struct mlx5_nodnic_cq *cq = &dev->priv->cq;
>> +	int err;
>> +
>> +	mlx5_nodnic_init_cqes_ownership(cq);
>> +
>> +	err = mlx5_nodnic_activate_rq(dev);
>> +	if (err)
>> +		return err;
>> +
>> +	err = mlx5_nodnic_vsc_context_acquire(dev->vsc_ctx);
>> +	if (err)
>> +		goto err_rq;
>> +
>> +	err = mlx5_nodnic_enable_port(dev);
>> +	mlx5_nodnic_vsc_context_release(dev->vsc_ctx);
>> +	if (err)
>> +		goto err_port;
>> +
>> +	mlx5_nodnic_activate_sq(dev);
>> +
>> +	napi_enable_locked(&cq->napi);
>> +	mlx5_nodnic_arm_cq(cq);
>> +	napi_schedule(&cq->napi);
>> +
>> +	return 0;
>> +
>> +err_port:
>> +	mlx5_nodnic_quiesce_port(dev);
>> +err_rq:
>> +	mlx5_nodnic_deactivate_rq(dev);
>> +
>> +	return err;
>> +}
>> +
>> +static void mlx5_nodnic_deactivate_queues(struct mlx5_nodnic_core_dev *dev)
>> +{
>> +	napi_disable_locked(&dev->priv->cq.napi);
>> +	mlx5_nodnic_deactivate_sq(&dev->priv->sq);
>> +	mlx5_nodnic_quiesce_port(dev);
>> +	mlx5_nodnic_deactivate_rq(dev);
>> +}
>> +
>>  int mlx5_nodnic_enable_port(struct mlx5_nodnic_core_dev *dev)
>>  {
>>  	struct mlx5_nodnic_vsc_ctx *vsc_ctx = dev->vsc_ctx;
> 
> [Severity: Medium]
> Is there a race between this arm and the one at the end of
> mlx5_nodnic_napi_poll()?
> 
> cq->arm_sn, cq->cc, cq->dbr.db[1] and the MLX5_CQ_DOORBELL write are
> all done without locking. That relies on the CQ staying disarmed while
> NAPI owns it, with exactly one re-arm after napi_complete_done().
> 
> Here the CQ is armed from process context after napi_enable_locked().
> The napi_schedule() that follows runs a first poll, which also arms it
> on completion. So the CQ is armed while that first poll is still
> running.
> 
> For example:
> 
>   - The first poll posts RX WQEs while the CQ is armed and the SQ is
>     already active.
> 
>   - A completion arrives, and mlx5_nodnic_cq_irq_handler() fires on
>     another CPU for the arm done in mlx5_nodnic_activate_queues().
> 
>   - The first poll calls napi_complete_done(), which clears
>     NAPI_STATE_SCHED, and then enters mlx5_nodnic_arm_cq().
> 
>   - The IRQ handler does cq->arm_sn++ and napi_schedule_irqoff(). The
>     second poll consumes the CQE and arms with sn=1, ci=1.
> 
>   - The first poll then writes its stale sn=0, ci=0 into dbr.db[1] and
>     the doorbell.
> 
> Could the stale arm violate the arm sequence number protocol and lose
> the next completion event, leaving RX and TX stalled?
> 
> A busy polling socket could hit the same race. Because
> netif_napi_add_config_locked() keeps the napi_id across close and
> reopen, mlx5_nodnic_napi_poll() can run on another CPU as soon as
> napi_enable_locked() returns. That poll can then arm concurrently with
> this mlx5_nodnic_arm_cq() call.
> 
> On 32-bit, mlx5_write64() is two __raw_writel() stores, so two
> concurrent arms can also interleave on MLX5_CQ_DOORBELL.
> 
> Would it be enough to drop this mlx5_nodnic_arm_cq() call and let the
> napi_schedule() right after it do the initial arm via
> napi_complete_done()?
> 
Right. Dropped the arm from mlx5_nodnic_activate_queues(): the
napi_schedule() right after napi_enable_locked() runs a first poll that
drains the CQ and arms it from napi_complete_done(), so the CQ stays
disarmed while NAPI owns it and there is only one arm per poll.
> [ ... ]
> 
>> diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/tx.c b/drivers/net/ethernet/mellanox/mlx5/nodnic/tx.c
>> --- /dev/null
>> +++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/tx.c
>> @@ -0,0 +1,252 @@
>> +// SPDX-License-Identifier: GPL-2.0 OR Linux-OpenIB
>> +// Copyright (c) 2026, NVIDIA CORPORATION & AFFILIATES. All rights reserved.
>> +
>> +#include <linux/dma-mapping.h>
>> +#include <linux/errno.h>
>> +#include <linux/kernel.h>
>> +#include <linux/mlx5/doorbell.h>
>> +#include <linux/net.h>
>> +#include <linux/netdevice.h>
>> +#include <linux/skbuff.h>
>> +#include <linux/types.h>
>> +#include <net/netdev_queues.h>
>> +
>> +#include "en.h"
>> +#include "nodnic.h"
>> +#include "tx.h"
>> +
>> +#define MLX5_NODNIC_OPCODE_SEND		0x0a
>> +#define MLX5_NODNIC_DS_COUNT		3
>> +#define MLX5_NODNIC_CE_ALWAYS		0x2
>> +#define MLX5_NODNIC_SQ_STOP_ROOM	1
>> +
>> +static void mlx5_nodnic_tx_build_wqe_eseg(struct sk_buff *skb,
>> +					  struct mlx5_nodnic_wqe_eth_seg *eseg)
>> +{
>> +	u8 flags = 0;
>> +
>> +	if (likely(skb->ip_summed == CHECKSUM_PARTIAL))
>> +		flags |= MLX5_NODNIC_ETH_WQE_L3_CSUM |
>> +			 MLX5_NODNIC_ETH_WQE_L4_CSUM;
>> +
>> +	eseg->cs_flags_mss = cpu_to_be32((u32)flags << 24);
>> +	eseg->inline_hdr_sz = 0;
>> +}
>> +
>> +static void
>> +mlx5_nodnic_tx_build_wqe_ctrl(struct mlx5_nodnic_sq *sq,
>> +			      struct mlx5_nodnic_wqe_ctrl_seg *ctrl)
>> +{
>> +	ctrl->opmod_idx_opcode = cpu_to_be32((sq->pc << 8) |
>> +				 MLX5_NODNIC_OPCODE_SEND);
>> +	ctrl->qpn_ds = cpu_to_be32((sq->ring.qn << 8) | MLX5_NODNIC_DS_COUNT);
>> +	ctrl->fm_ce_se = cpu_to_be32(MLX5_NODNIC_CE_ALWAYS << 2);
>> +	ctrl->general_id = 0;
>> +}
>> +
>> +static void mlx5_nodnic_tx_fill_wqe_info(struct mlx5_nodnic_sq *sq,
>> +					 struct sk_buff *skb,
>> +					 dma_addr_t dma_addr)
>> +{
>> +	u16 pi = mlx5_nodnic_sq_get_pi(sq, sq->pc);
>> +
>> +	sq->wqe_info[pi].skb = skb;
>> +	sq->wqe_info[pi].num_bytes = skb->len;
>> +	sq->wqe_info[pi].dma = dma_addr;
>> +}
>> +
>> +static int
>> +mlx5_nodnic_tx_build_wqe_ds(struct mlx5_nodnic_sq *sq, struct sk_buff *skb,
>> +			    struct mlx5_nodnic_wqe_data_seg *dseg)
>> +{
>> +	dma_addr_t dma_addr = 0;
>> +
>> +	dseg->byte_count = cpu_to_be32(skb->len & 0x7FFFFFFF);
>> +	dseg->lkey = cpu_to_be32(sq->ring.lkey);
>> +	dma_addr = dma_map_single(sq->device, skb->data, skb->len,
>> +				  DMA_TO_DEVICE);
>> +	if (unlikely(dma_mapping_error(sq->device, dma_addr)))
>> +		return -ENOMEM;
>> +
>> +	dseg->addr = cpu_to_be64(dma_addr);
>> +
>> +	mlx5_nodnic_tx_fill_wqe_info(sq, skb, dma_addr);
>> +
>> +	return 0;
>> +}
>> +
>> +static __always_inline int
>> +mlx5_nodnic_tx_write_wqe(struct mlx5_nodnic_sq *sq, struct sk_buff *skb,
>> +			 struct mlx5_nodnic_tx_wqe *wqe)
>> +{
>> +	int err;
>> +
>> +	memset(wqe, 0, MLX5_NODNIC_SQ_WQEBB_B);
>> +	mlx5_nodnic_tx_build_wqe_ctrl(sq, &wqe->ctrl);
>> +	mlx5_nodnic_tx_build_wqe_eseg(skb, &wqe->eth);
>> +	err = mlx5_nodnic_tx_build_wqe_ds(sq, skb, &wqe->data);
>> +	if (err)
>> +		return err;
>> +
>> +	/* Ensure WQE stores are visible to the device before ringing the db */
>> +	dma_wmb();
> 
> [Severity: Medium]
> Can this break leave TX completions stuck under netpoll?
> 
> TX and RX completions share one in-order CQ. Netpoll calls
> mlx5_nodnic_napi_poll() with budget == 0. If the CQE at cq->cc is an
> RX completion, the loop breaks without advancing cq->cc.
> 
> Every later netpoll poll finds the same RX CQE at the head and stops
> there, so the TX CQEs behind it are never reached:
> 
> netpoll_poll_dev()
>     poll_napi()
>         poll_one_napi()
>             mlx5_nodnic_napi_poll(napi, 0)
>                 head CQE is RX, break
>                 mlx5_nodnic_sq_publish_cc()  /* nothing pending */
> 
> Normally the next softirq poll drains it. During a panic or oops,
> though, softirq NAPI can't run. A single inbound frame arriving at the
> wrong time, such as a broadcast ARP, then keeps sq->cc frozen. Once
> the SQ or BQL fills, the txq stays stopped and the remaining
> netconsole output is dropped.
> 
> mlx5_nodnic_build_netdev() doesn't set IFF_DISABLE_NETPOLL, so
> netconsole can attach to this device.
> 
> If netpoll isn't meant to be supported, should that flag be set?
> Otherwise, could RX CQEs be consumed at budget 0 by recycling the page
> without building an skb? In that case the page would have to go back
> with allow_direct false, unlike mlx5_nodnic_release_rx_wqe() today.

Netpoll isn't supported for now since TX and RX share one CQ, so I set
IFF_DISABLE_NETPOLL and removed the budget-0 handling. Netpoll is not a
planned use case for this IF. If needed, we will add handling as a
follow-up.

> 
>> +
>> +	return 0;
>> +}
>> +
>> +/* pc is written by xmit and cc by NAPI, see the barriers in
>> + * netif_txq_maybe_stop() and netif_txq_completed_wake().
>> + */
>> +static u16 mlx5_nodnic_sq_room(struct mlx5_nodnic_sq *sq)
>> +{
>> +	return sq->ring.num_entries -
>> +	       (u16)(READ_ONCE(sq->pc) - READ_ONCE(sq->cc));
>> +}
>> +
>> +static int mlx5_nodnic_tx_get_next_sq_offset(struct mlx5_nodnic_sq *sq)
>> +{
>> +	u16 pi;
>> +
>> +	pi = mlx5_nodnic_sq_get_pi(sq, sq->pc);
>> +	return pi * MLX5_NODNIC_SQ_WQEBB_B;
>> +}
>> +
>> +static void mlx5_nodnic_tx_notify_hw(struct mlx5_nodnic_priv *priv,
>> +				     void __iomem *uar_base, u16 pc,
>> +				     struct mlx5_nodnic_wqe_ctrl_seg *ctrl)
>> +{
>> +	/* ensure wqe is visible to device before updating doorbell record */
>> +	dma_wmb();
>> +
>> +	priv->dbr.db[MLX5_NODNIC_SND_DBR] = cpu_to_be32(pc);
>> +
>> +	/* ensure doorbell record is visible to device before ringing the
>> +	 * doorbell
>> +	 */
>> +	wmb();
>> +
>> +	mlx5_write64((__be32 *)ctrl, uar_base + MLX5_BF_OFFSET);
>> +}
>> +
>> +netdev_tx_t mlx5_nodnic_xmit(struct sk_buff *skb, struct net_device *netdev)
>> +{
>> +	struct mlx5_nodnic_priv *priv = netdev_priv(netdev);
>> +	struct mlx5_nodnic_core_dev *dev = priv->core_dev;
>> +	struct mlx5_nodnic_sq *sq = &priv->sq;
>> +	struct mlx5_nodnic_tx_wqe *wqe;
>> +	u16 next_offset;
>> +	int err;
>> +
>> +	/* netif_txq_completed_wake can falsely wake while the ring is full, so
>> +	 * check for room before touching the next descriptor.
>> +	 */
>> +	if (unlikely(!netif_txq_maybe_stop(sq->txq, mlx5_nodnic_sq_room(sq),
>> +					   MLX5_NODNIC_SQ_STOP_ROOM,
>> +					   MLX5_NODNIC_SQ_STOP_ROOM)))
>> +		return NETDEV_TX_BUSY;
>> +
>> +	next_offset = mlx5_nodnic_tx_get_next_sq_offset(sq);
>> +
>> +	wqe = (struct mlx5_nodnic_tx_wqe *)((u8 *)sq->ring.wq + next_offset);
>> +
>> +	err = mlx5_nodnic_tx_write_wqe(sq, skb, wqe);
>> +	if (err) {
>> +		dev_kfree_skb_any(skb);
>> +
>> +		return NETDEV_TX_OK;
>> +	}
>> +
>> +	WRITE_ONCE(sq->pc, sq->pc + 1);
>> +
>> +	netdev_tx_sent_queue(sq->txq, skb->len);
> 
> [Severity: Low]
> Should mlx5_nodnic_xmit() call skb_tx_timestamp(skb) before ringing
> the doorbell?
> 
> The driver doesn't implement ethtool get_ts_info, even after the
> ethtool ops added later in this series. The core therefore falls back
> to ethtool_op_get_ts_info(), which advertises
> SOF_TIMESTAMPING_TX_SOFTWARE.
> 
> Applications that request software TX timestamps through
> SO_TIMESTAMPING, or BPF TX timestamps, will never get one on this
> interface.
> 
> The skbuff.h documentation asks Ethernet drivers to call it in
> ndo_start_xmit right before handing the skb to the hardware. Here that
> would be before mlx5_nodnic_tx_notify_hw(). Once the doorbell is rung,
> the completion can free the skb through napi_consume_skb().
> 
>> +
>> +	mlx5_nodnic_tx_notify_hw(priv, dev->uar_base, sq->pc, &wqe->ctrl);
>> +
>> +	netif_txq_maybe_stop(sq->txq, mlx5_nodnic_sq_room(sq),
>> +			     MLX5_NODNIC_SQ_STOP_ROOM,
>> +			     MLX5_NODNIC_SQ_STOP_ROOM);
>> +
>> +	return NETDEV_TX_OK;
>> +}
>> +
>> +u16 mlx5_nodnic_sq_get_pi(struct mlx5_nodnic_sq *sq, u16 pc)
>> +{
>> +	return pc & (sq->ring.num_entries - 1);
>> +}
>> +
>> +void mlx5_nodnic_handle_send_cqe(struct mlx5_nodnic_cq *cq,
>> +				 struct mlx5_cqe64 *cqe, int napi_budget)
>> +{
>> +	struct mlx5_nodnic_priv *priv = container_of(cq,
>> +						     struct mlx5_nodnic_priv,
>> +						     cq);
>> +	struct mlx5_nodnic_sq *sq = &priv->sq;
>> +	struct mlx5_nodnic_tx_wqe_info *wi;
>> +	u16 pi;
>> +
>> +	pi = mlx5_nodnic_sq_get_pi(sq, be16_to_cpu(cqe->wqe_counter));
>> +	wi = &sq->wqe_info[pi];
>> +
>> +	mlx5_nodnic_complete_send_wqe(sq, wi, napi_budget);
>> +}
>> +
>> +void mlx5_nodnic_complete_send_wqe(struct mlx5_nodnic_sq *sq,
>> +				   struct mlx5_nodnic_tx_wqe_info *wi,
>> +				   int napi_budget)
>> +{
>> +	u32 num_bytes = wi->num_bytes;
>> +
>> +	dma_unmap_single(sq->device, wi->dma, num_bytes, DMA_TO_DEVICE);
>> +	napi_consume_skb(wi->skb, napi_budget);
>> +
>> +	/* The slot is handed back to xmit by mlx5_nodnic_sq_publish_cc(),
>> +	 * after the CQ consumer index has reached the device.
>> +	 */
>> +	sq->cc_pending_pkts++;
>> +	sq->cc_pending_bytes += num_bytes;
>> +}
>> +
>> +void mlx5_nodnic_sq_publish_cc(struct mlx5_nodnic_sq *sq)
>> +{
>> +	if (!sq->cc_pending_pkts)
>> +		return;
>> +
>> +	WRITE_ONCE(sq->cc, sq->cc + sq->cc_pending_pkts);
>> +
>> +	netif_txq_completed_wake(sq->txq, sq->cc_pending_pkts,
>> +				 sq->cc_pending_bytes,
>> +				 mlx5_nodnic_sq_room(sq),
>> +				 MLX5_NODNIC_SQ_STOP_ROOM);
>> +
>> +	sq->cc_pending_pkts = 0;
>> +	sq->cc_pending_bytes = 0;
>> +}
>> +
>> +void mlx5_nodnic_sq_free_pending(struct mlx5_nodnic_sq *sq)
>> +{
>> +	struct mlx5_nodnic_tx_wqe_info *wi;
>> +	unsigned int completed_bytes = 0;
>> +	unsigned int completed_pkts = 0;
>> +	u16 sqcc = sq->cc;
>> +	u16 ci;
>> +
>> +	while (sqcc != sq->pc) {
>> +		ci = mlx5_nodnic_sq_get_pi(sq, sqcc);
>> +		wi = &sq->wqe_info[ci];
>> +
>> +		dma_unmap_single(sq->device, wi->dma,
>> +				 wi->num_bytes, DMA_TO_DEVICE);
>> +
>> +		completed_pkts++;
>> +		completed_bytes += wi->num_bytes;
>> +
>> +		dev_kfree_skb_any(wi->skb);
>> +
>> +		sqcc++;
>> +	}
>> +
>> +	if (completed_pkts)
>> +		netdev_tx_completed_queue(sq->txq, completed_pkts,
>> +					  completed_bytes);
>> +	sq->cc = sqcc;
>> +}
> 
> [Severity: Low]
> This isn't a bug, but is this dma_wmb() needed?
> 
> mlx5_nodnic_tx_write_wqe() has a single caller, mlx5_nodnic_xmit().
> After it returns, only two things run before mlx5_nodnic_tx_notify_hw():
> WRITE_ONCE(sq->pc, ...) and netdev_tx_sent_queue(). Neither of them
> writes device-visible memory.
> 
> mlx5_nodnic_tx_notify_hw() then starts with its own dma_wmb() for the
> same WQE before doorbell record ordering.
> 
> Could this barrier be dropped and the one in
> mlx5_nodnic_tx_notify_hw() kept? That would save a store barrier per
> transmitted packet, for example a dmb oshst on ARM64.
> 

