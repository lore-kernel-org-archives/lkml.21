Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797532553;
	b=pu4XuFlJmHQ/wSyUfA4wVWV7FIYEORe/JWyi79+cbuPOi2q5YDc8k2IOpJ1/LTeysG7Z
	 7eelwnK2Y8vkam/+nXke5ycfGboqRqm2g1c9SIUqLU8Jii9v32f3vY1gzScWBTopFAd/v
	 yqSSBWsmgmQZZB7li9qzw+1IrpwAa/Hil2x+CTtaIeujT0iZRdhpU7rZhZ9v1vvKX8fYR
	 y1iiqid6umTAPaM2pbWbgjo8yrQEhC1njdKuTlxoXwIkaIJvto8ecBEWeePSKi8Lv5mto
	 gNn147jE5Ljmm6c/bhWkmyf5YHhAQ9q1Isw70AjPVnBRJ6ljRgCuNk99rVonmbe/omA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532553;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=A/7iBRYb9FWMXX0aGRfCoFaCU3VwHr0N1G04DQn2zLY=;
	b=bSMnmysRoljwKwNZgnSAfXQNhnWFt/CuwWAz4zi9X4uehJIFK3duX1veVI7g8lkTFlSU
	 PeuuBnBTMiqjEb3UGtgGXMS92urHFgDFuqUmX1q05XW7jTxBjdwyKE7gNCbT58tjJIL4Q
	 nOdoPiASLPEpB7Eej7BrsdgyuJntHww0SsV/maeQnru7Nu5nM1XtL7DbKhzTCHo3UDAK0
	 XySYQJGbJCg3goMXOYgn/UfiK/t6pIfS/CcJmvgj2ohCrXWBdnNci1E/QGLLDy3mWNw4E
	 ZcpTli+smJ7loio32faWXx7ZTR8wgOyDuPaPZ13Zy7nXKfm3+I0FY9axrv8nastExcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DTjfCSyv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.19
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012019.outbound.protection.outlook.com [40.93.195.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D213606A31D;
	Thu, 17 Dec 2026 18:35:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D213606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=DTjfCSyv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=by6ObCPS0i1Qgf4auLbxoylPMNrWowi9shuyK5VjKdu4v5IKLmKtMyoXS9hBy70T6vomUlLxinrtblSPNSN4JCMCrFD0hKavHJ62+qQyGGj8Od1v4ZCJhU0qgMplwCWBesHONOCRlMn75oOx7ZJUulbdSPjHmSVmMR82HS3YnTguG8YGPnAM4dNnDMmouN5p/gUVb/Mc41l8vpFqKIYRLc6IVmXI0ZjvAFsh3hzWcQBbxYh+7qly9XZOEkSqY5vu8uVUfa+2tS8QQT0xlLCsvpjgvydQBlF0wXGoXz+Dhs9r4mcz5H3S9GwLAldx0e9lrFTsNY+vF2hl2SDje+PCYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=A/7iBRYb9FWMXX0aGRfCoFaCU3VwHr0N1G04DQn2zLY=;
 b=eRhQH1/cZV2wXDs40jtEXX/nMdXA7TlUkULXTzCHEoXxfelcwnpq7PcX4zTssTwBKQOWC50KZF1kuOXWMBhNxPrV0fv+1l4ecNT7FtLxkeYIWOC+VcNbhfQyql8u2MEiDH/Qestwy42lTHRP8+HBrZIqi2MS1D29Fausws+E8EMk3sTpKZ0TwGedjf9fC2ukF+sCfkpH/ylY/lJRBrT4Jbca/X/zkF3YqJT6hrmhg6xdVx28av88u9fuXEuONCdW5wMHWtfxpL8vk9FEhCSXTdTagYKxrahiytsOkGlimatFLawX+cUgGygLjGLpk5EstyqZ6Bo+WR6K+M+H2dvILA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=A/7iBRYb9FWMXX0aGRfCoFaCU3VwHr0N1G04DQn2zLY=;
 b=DTjfCSyvZM48WedU6b7c8HizsIwvmUkLeRSTVO/ASPQR5lIJKkqeeJ0I55GbK1WNfaUbNeYJy4ZaHi684h8cWIJkhiNFeu6IzwlzmM917ZzSBORR9v+Y48KyjvLyuVp3kItRZhsHjZF00ah+IaxcL2qRJyufoO+clE6xVHDhtA8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB6798.namprd12.prod.outlook.com (2603:10b6:806:25a::22)
 by MW6PR12MB8915.namprd12.prod.outlook.com (2603:10b6:303:23e::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Thu, 17 Dec
 2026 18:35:38 +0000
Received: from SA1PR12MB6798.namprd12.prod.outlook.com
 ([fe80::e317:e4a3:6ae9:8c54]) by SA1PR12MB6798.namprd12.prod.outlook.com
 ([fe80::e317:e4a3:6ae9:8c54%6]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 18:35:35 +0000
Message-ID: <574ccd87-f69c-4aaa-bbf1-57c64e70a6fd@amd.com>
Date: Fri, 18 Dec 2026 00:05:25 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v6 3/5] net: xilinx: axienet: Add 10G/25G (XXV)
 ethernet support
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
 Michal Simek <michal.simek@amd.com>, Russell King <linux@armlinux.org.uk>,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 git@amd.com
References: <20261217072114.3620317-1-suraj.gupta2@amd.com>
 <20261217072114.3620317-4-suraj.gupta2@amd.com>
 <68968362-a023-483a-a5a7-64c03a028508@bootlin.com>
Content-Language: en-US
From: "Gupta, Suraj" <suraj.gupta2@amd.com>
In-Reply-To: <68968362-a023-483a-a5a7-64c03a028508@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0304.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:21e::16) To SA1PR12MB6798.namprd12.prod.outlook.com
 (2603:10b6:806:25a::22)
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB6798:EE_|MW6PR12MB8915:EE_
X-MS-Office365-Filtering-Correlation-Id: bb194e90-15d2-4e1d-2f27-08df5c6c89ce
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|7416014|18002099003|22082099003|261102123227099003|10067099003|56012099006|261009223027099003|261021121427099003|261021123027099003|261026121527099003|6133799003|11063799006|4143699003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	W8qrgMlmeuJmToD9NgGvNgm7JOYKEeHK7o8SjKmuLgxOMFiT3+nc130qkI4bePSwXtNP2PW1n45hIf1bEH9LDmM56UYMTFfmyBEzH3w3pc5aUT5SRLe1DRF3n1D3WYN4UUhJL+XDzDO8GyCmT6MsKaaWpaEhH9EYLdDSmVjlrpFIq5KJ9+8WJFo4hAZW1dUhwWIpaexSS6aEx+92VFtoHLHJ8Ela07cAgS7+wx8zOoqoXEfo5gWOrzfwz25+boBhWv1++XQGx620kv7FBNfUGXPE4vFQYuYq5GCMDefQpPeqFg6BnSHpl2Oq4Jyx+3uq5sSv2caZQ4rPbZVzEa2ijOXwsmDKhPtZGVktXpLR1bBPbJ0Xl72RN6E5E1vu5h3U+hPMCG0rljshVpmqIbuGM7l0ne9DpNh7WtmXRwUm3Wpl1HCp6agEnggLkSVxcIQL8sbUgQSJuHSeTBNkwiwmUYZbxXGtiYF5TEmET3HUChsogUjffWcMoz7j0zgBF3h1eLmadBK0sRtOp9KqJz4rWUz+yvISuBrOmxKfts1ltMqHL1qYz0ouL1KIEdybODssTlaoINUuzZhVc44+Ml0yx72buOa8gFF+ddBGiRIrVWitxXGF2sjeR4UpeJAFuG/pnc1Rae2LGgwSzCXL82uyqIqoBglN8WnT9n14oCdxSrs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB6798.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(7416014)(18002099003)(22082099003)(261102123227099003)(10067099003)(56012099006)(261009223027099003)(261021121427099003)(261021123027099003)(261026121527099003)(6133799003)(11063799006)(4143699003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QThoZjRJeWVQNFlKaVVuSmRTUkorSFQ0K0dObVNMR1pWZlJOZ3M1b3A1Zlp0?=
 =?utf-8?B?cHJwLzdZd3JpK2N3ejRFaWs4c05DN3I0N3BOYU5JY211bmR5TmttTmxZVXAw?=
 =?utf-8?B?OHROYjV5UWo3dVRsMWF6dnhjcnFkMThsVXZ5K2tYYm1vR1VERkhiZlJUZldm?=
 =?utf-8?B?L0dJN0x1U1JHQXYrSzdsSEhKR1MrVDkzZ2JzdFlSQXM3bFVFS1BuQ1JaQUVU?=
 =?utf-8?B?Y0N1VDBrTzB5QUwxSnNlMUNpMFBBcjJuQ0ozM1QxQWxIWWkyeXEyblg5YUYz?=
 =?utf-8?B?S1REUDYybmUrY090Rk5DSmhTbFp1OHRaVG1mMjZ0M25JWlpWNElFV1gwZ0lp?=
 =?utf-8?B?NW03NXgxbXYyQisvTXhVT1JBNDJVVEEyT1NCaW1rRXdPOEVjWm1SZHQxN3dB?=
 =?utf-8?B?UEk5UmhaSjVWTHNKTDBFR29WbDZ2d3JsQU96eFRqOXRad0w4VGZkRWd5TGh0?=
 =?utf-8?B?YWF4Y1hLWi9vU2RxU0l4OC92SjlCMGhFSmdvcThIVkp0YnVJM2w0RE03L21x?=
 =?utf-8?B?RjUvVUZXeVk1RW53TGZkUG80TnJmcWpyS3NRd1d1SFdWd1lhTEpOOU1NYmxv?=
 =?utf-8?B?b0V5UXl6TlNiaHBOUnRPMmg1YTQ4RWQ1VVduaklPKzY0YVBVVjFVUDhkZ3g4?=
 =?utf-8?B?Z1BiNld4dEYzYnIxYjNERyt5OEdHOENtRVRBRGsrVXlZZEpZdktDdWRWa0V2?=
 =?utf-8?B?cUNxNU9rcC9jTWs1aDc4UFVseWhRRm1xcENiTldsNTF5cmdjTTRtNlBNVzlB?=
 =?utf-8?B?LzFZNm5aZkkxby9KSmdRODNFdlhkUm1CRStLRjJOQUVFVEs4VVVla1QybzRt?=
 =?utf-8?B?WGtNT0MvWWJuaEhrZllaVlJPanRlUlB1dEpBTUFrck9QbndYTHR6TGc4LzVN?=
 =?utf-8?B?TThPREFhTnFnNmkwZ2xIYWtoVXV0aldtY1NkRnNXaWQ0OU5obWFyQnpPa2tm?=
 =?utf-8?B?OU5xUVNjWjEzNVB4RHNhRjBEbXphdmZNSmhtZDZtVGxkeFBlZlRrOERUL3dl?=
 =?utf-8?B?d1dZbHNBVHdhVWdWUGIwQzkyVFp1WVJDaUk1Y2FpOVMzbFZwa0VlTHdqODFy?=
 =?utf-8?B?M2lpYjZCd0d0ME9ab09WTDUzVHdTWVBRdHdPVHlBSWpIQnRKSXNwdFV4cFV2?=
 =?utf-8?B?V1J3OWwrcGRQYjhwQ0VBNTBpRzl6MG9KWFEwdjBtUjdZMVkrd1FtaGs2cUN6?=
 =?utf-8?B?ai8rQWw2SjcwZTAzRHhad3BBQkJiVVpRTFd3em14N2l0SUJnYWFSSWtaaDZl?=
 =?utf-8?B?TzFQemVFaFMyUXgxRWEwNlZKN01ReUNrdVVObnhVdW5HbFZnYThiY3NmS3JX?=
 =?utf-8?B?ZlF5WWJPQzVlUm5aYWtpbHNIUytXQ0R4cnd1c1JxV3NVV0M0NkwvenFTNzFX?=
 =?utf-8?B?S3E2TnBGRzI0QW5sSFBTYmhWWEpmdjFMTEdlbTYyaFBham51Z2pvdmpyMkF5?=
 =?utf-8?B?TUhkNVdPc242T1l0MDJoTU9HenVnZk9yc3FBVm1pakZnSUNvUTgveE9GQUVP?=
 =?utf-8?B?ak9LUUNIbXUwRyt6OU1XRkt4S09qemM3YVlSL1FjNGUxNmhuNlFmeTNhUmx5?=
 =?utf-8?B?eXlPU1ZQYllxbjdrMUJ4dnhEV2FWOWZIQVJtb0ozUkdoYWNPK1R0TVhGeE9k?=
 =?utf-8?B?VjY3ZERHWFpMUDRZZjVUQVdLWnZVSmFnSHhpOXprQkJvQWJZVEYrWWpOZEdH?=
 =?utf-8?B?eHE0c3ZqRTB1TDRGajlxbGZ5Nm0wNUpBTHUvQlg4USszbk9GTHY3RGp2S1ho?=
 =?utf-8?B?blJETE9kcDNFeXFmWVNkWUNMN2hBTjhNZHhTd25HU2ZhRmxVU1l4eGs5VHFi?=
 =?utf-8?B?NGVKTmhENzdRZW56bTRzRHpJY0FtdHZWNEV3bG1VY2pYMkpRTTR3MStGalp5?=
 =?utf-8?B?cjlYYmV2UUdLNGVGeGgrU1FKMVBhemZCNkgvTnNyMEFwT2dNb1FTSGtrbnIr?=
 =?utf-8?B?Z0kxQVh5TlU3aUgzQ2FMVTFGMEd6eHB1UWc1R3VubTJWSitCZnpWa3NjalNS?=
 =?utf-8?B?Yno4RXh1d2taZUN0UWE4Zi9TRitGb3FOa3lOV0NiWCtvNlhHM0ZYZVEzcnN2?=
 =?utf-8?B?Z09EVTBaamNhYTdhVU5xNGE4dDNiZVNNWnRFR0RKdHpaVCtKcGNybmNyREdi?=
 =?utf-8?B?REE3SHI4TzRuYlE5UHY5S1dFRFQ0UlR3Vm9oTHBnNCs5TGN4MnhBUmQyMjRj?=
 =?utf-8?B?YVBreVdPeCtOUzlzYklNd2lqR00yMlBLS2g4SW1ENTRUZVFIeGRldUtGZHli?=
 =?utf-8?B?SHFCWW5Eam04bFJSMHl1UHZ6NkVkTURqTWM3QWdGb0I4b1c0NFF5MkxJRGVo?=
 =?utf-8?Q?zcBPIz5EGKcHYMfa8j?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bb194e90-15d2-4e1d-2f27-08df5c6c89ce
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB6798.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:35:35.1807
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aQzMM5GiI4inAfGZ7KPasWaJDugwT5ck9M1QVEgcqTx071bJgNCUHy/ChpZN/bsING8zO0WBYXnBmVHdu+y0lw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB8915



On 12/17/2026 10:30 PM, Maxime Chevallier wrote:
> Hi,
> 
> On 12/17/26 08:21, Suraj Gupta wrote:
>> The AXI Ethernet driver currently supports only the AXI 1G Ethernet IP.
>> Add support for the Xilinx XXV Ethernet IP [1], a 10G/25G Ethernet MAC
>> with an in-core PCS/PMA driving a high-speed serial transceiver.
>>
>> The XXV logic lives in new xilinx_axienet_xxv.c/.h files and is plugged
>> in through an axienet_10g25g_config, so the shared paths need no MAC-type
>> checks beyond handling 10GBASER/25GBASER in axienet_mac_select_pcs().
>>
>> The GT reference clock is optional, as it is usually a fixed oscillator
>> that Linux does not model.
>>
>> The rate comes from the phy-mode property, because STAT_CORE_SPEED only
>> exists on 64-bit AXI4-Stream builds. Runtime rate switching and flow
>> control are not supported, so pause is not advertised.
>>
>> The link state comes from bit 0 of STAT_RX_STATUS on v3.2 cores and from
>> STAT_RX_BLOCK_LOCK on older ones. Both latch low, so pcs_get_state()
>> polls the bit for up to 1 ms to report the current state.
>>
>> The ethtool -d dump covers only the registers that every build has,
>> because the registers of optional features are reserved when the feature
>> is absent.
>>
>> [1]: https://docs.amd.com/r/en-US/pg210-25g-ethernet
>>
>> Signed-off-by: Suraj Gupta <suraj.gupta2@amd.com>
> *
> [...]
> 
>> +static bool axienet_xxv_link_up(struct axienet_local *lp)
>> +{
>> +	u32 off, mask, val;
>> +
>> +	/* Cores older than v3.2 lack the RX status bit, so they report the
>> +	 * link through PCS block lock.
>> +	 */
>> +	if (axienet_xxv_ip_is_v3_2(lp->xxv_ip_version)) {
>> +		off = XXV_STAT_RX_STATUS_OFFSET;
>> +		mask = XXV_STAT_RX_STATUS_MASK;
>> +	} else {
>> +		off = XXV_STAT_RX_BLOCK_LOCK_OFFSET;
>> +		mask = XXV_STAT_RX_BLOCK_LOCK_MASK;
>> +	}
>> +
>> +	/* Both bits latch low: the first read after a link drop returns 0 and
>> +	 * re-arms the latch, so poll for the current state rather than
>> +	 * trusting a single read.
>> +	 */
>> +	return !readl_poll_timeout(lp->regs + off, val, val & mask,
>> +				   XXV_LINK_POLL_INTERVAL_US,
>> +				   DELAY_OF_ONE_MILLISEC);
> 
> Why ? You may miss a link down, so mac_link_up() isn't called and you end-up
> using the wrong link params. It's important we see these transient link
> down, and that's why the status is latched in HW.
> 
> Maxime

Ah, right. I'll drop the poll.

Thanks!
Suraj
