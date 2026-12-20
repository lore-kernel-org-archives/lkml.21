Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797753232;
	b=pK+Mos1tpWZls/ib1rJt7J48MaEmCeiarJZfrMulJ5kvxO8G34NeMh7Y2iBFJ/g9xrcQ
	 I5QIzOgJ8ytOJ4YoshFxtImtnZUhSy8TdLZJWWgVpNBXvUlT2tYGxWP8IuPPHMG0Xgr50
	 e2vFpwwI+kkhAHkXxi5o6ThODzwDxjp8/10fKbum3VIOB+AQdNL7cTpcXjrGZEyOdDhxx
	 FKfjnj8DgP8H35r1H1/CTZvRa7zeYRcnZ2sw5KKaPaboy8DeFwRSZYsaxni6Xj6HEUppj
	 fUvsyrC/cGME57yHE6HChy3QI8OyJmj70F+TaoclCNXzue0EFg3YPY8ieUb7VcVhqfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797753232;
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
	bh=V9Vu+JdC/d0WMTjhSAFqfBUp9QZDzjt3WFKf3z/pTzM=;
	b=NAD2GyQ9CmpAByV1IPcOSs6lDvusxBw+78ze363e7u3MtLK0jKVNs3MFuyZFI5aVF/Vq
	 0XQoZhKhFfvt4wxoT9I8Oq35k6Hp3hvRJS7VcazNHLB7DWRsDBUjv2Nq/Y3YVLxqaX6sP
	 fQHq9t/YULxAiaVkj67fob5pBY3RZzqpv7HZLZAccZkzBAGUSffAxYST6OZ+fLEOecDXe
	 PAIKlVLYQ4CkKivZ5ykeV3y+3pQ6vQDbhUvxLYLHMQO177ypvt2/Ax2FF24auB3vFIR0P
	 06OBEsoHn+2GUFpkrkw6sI5ufnzYY/5SYsuao7B6zHOxEUds0NIXyql5vg4SegvThPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dGjpWnVE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.43
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011043.outbound.protection.outlook.com [52.101.57.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60AB5606A31A;
	Sun, 20 Dec 2026 07:53:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60AB5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dGjpWnVE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SxAIb/1G57suPlnkUylgF/+d+kYe+puDF7jWPLjx03gtrJ6+iqLo2meg3lkvCi7POstJaxd/BduPfrm9UTMazxEPEq+MjZu+P2F9ACyUMumP6FBmDpn1cgvQ7HOIjC0lo1RMFXYepgw3rINKLPwAttjltC6UanoxD+gI+0t4zMexk4LUl5GLLlMc0Eyli6MPEsiQE+69h1LMfHkGm1MH56meEPhrENZ5RCVfxj4bBniMScVF4jIgRBQZs75NiWv8mYGSigAHQt+KIIJaCJ2f89n4qeU5Wg2I2eqphranlw2XojqT1TEB0iBj7EA3r0hxfKLYuV0zWSN41EuxrHCeHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V9Vu+JdC/d0WMTjhSAFqfBUp9QZDzjt3WFKf3z/pTzM=;
 b=EECxZrlRsYmjHG1VYA9PpMvjW8WwqhLnuahoOdAw0PBBp6iF5UKD8GolhFZ0cUrrA4vKrFa+qn1EnzmwIdh3rloXsb4EblFJz3CYCHtuqItghqalvXbLGB+Hnp74eSFrY28AWx4t3lDf9dBhoQXhms8ICWLRYyoQ1C3LNecqJuvc3JqFlKptdxCO+oxSLDYpy7YcWGsCpOo3c43l688PaitmDzuO+NlxywIn5KYKbbrqUc3+ercHXi92ycJDU2y1Ro1omkgQ/Vkk4Ey5/dDkVY5D7ZeBEG0HYbNtx8l6DV1cThD9YWcDkNpCCiffMPcboV0MOSgU2pQrZpMlUTt6mQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=V9Vu+JdC/d0WMTjhSAFqfBUp9QZDzjt3WFKf3z/pTzM=;
 b=dGjpWnVE2TMn+XfjKykcdUR0mxNjGICGYdsoSMhwrWBgmPL3+3ONqz3O36AH0URSOjzz7Mxb21//ENk0bCUgGCvO1TqISI95JLJIc1l94beyILY6GaX2tDhLCB+w5b9haasMhnKVNuWMHV2FnDAjZLcOoXbDJXF47LnFXmmazZY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB6798.namprd12.prod.outlook.com (2603:10b6:806:25a::22)
 by DM4PR12MB7671.namprd12.prod.outlook.com (2603:10b6:8:104::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Sun, 20 Dec
 2026 07:53:36 +0000
Received: from SA1PR12MB6798.namprd12.prod.outlook.com
 ([fe80::e317:e4a3:6ae9:8c54]) by SA1PR12MB6798.namprd12.prod.outlook.com
 ([fe80::e317:e4a3:6ae9:8c54%6]) with mapi id 15.21.0731.011; Sun, 20 Dec 2026
 07:53:35 +0000
Message-ID: <ce7a66c4-4f96-49f0-96e2-bbb091766672@amd.com>
Date: Sun, 20 Dec 2026 13:23:27 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v6 0/5] net: xilinx: axienet: Add 10G/25G (XXV)
 ethernet support
To: Willem de Bruijn <willemb@google.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
 Michal Simek <michal.simek@amd.com>, Russell King <linux@armlinux.org.uk>,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 git@amd.com
References: <20261217072114.3620317-1-suraj.gupta2@amd.com>
 <20261219152611.666059-1-willemb@google.com>
Content-Language: en-US
From: "Gupta, Suraj" <suraj.gupta2@amd.com>
In-Reply-To: <20261219152611.666059-1-willemb@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0153.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1ac::14) To SA1PR12MB6798.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB6798:EE_|DM4PR12MB7671:EE_
X-MS-Office365-Filtering-Correlation-Id: d0f60d75-533e-4f47-dc76-08df5e6e59c5
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	p3w3o7/P94CfYcBQUzt/4XxLFthNgi3UuRHwaQVCIgfiU/Z/4ShJGy0my8+6EkCY3jU8y/TmA9WT7IiKJDJRBvxJVpxE0JA4+cBGgWu755J8rhFT2KfZX+PFuEc86vgJu1MaGz6WxleBgkwUu6IMR6yY+aYqJdYDAhpURhIxRb+iB/lC1VApuPcIYdUuJLc9ZGEsj0JCp2FcSOim0PaGz2yTfn9j2XbCt9we4vhvQBY+zpGdwnCNLOnFJdd2S/xa1l6NpjSW3xBFEr+Sy8vWd5sFK7mmQwILFjiIZumfcvjURjQGy0BERAbIalPk089pZDTY/roz/AjtrLhusj9HjiK+lKcZ+xq3Gf02R2ywAqdOOVobs7gFnz0KBnEg38CK76WIUJMMzn01qc516bfgN2qO1G8JXSX4qkAfzJho+Aublr3v2AmWQY3qqbSfajqOD0PRXhgpn7PblOwG0reYt3bt9gmVoUPokb6OZBeT0j1g3gGLpWuTHJ+OQSoJjXjwtMOLgoq95ATSKS3Fh/6P+bu+PAXjYHLBkKGJIH1wl+tKP8DkGTTm1O4Zl2ps4tj5D6sjDgsy+9n7+Zr2KjdqNgZ8BtzfJNVJQGAHXVZv4yc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB6798.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZXpUYVcxWWhBSzZBcVhaTStkZGxLRTBvSlE4dDBGR2pWWTZ0WCtZM0JWQ2pD?=
 =?utf-8?B?RmpncFlmamx5a0dkdFlJUXdPZXUxQXQ3L01UMkR4Z1hxanhDRGtpQXppVTN6?=
 =?utf-8?B?NkNnNUZPL1NxSVVBcmxPQnNLNzVoMU9COWVRV3NaRG5DZ21ZZ0NVU3JZVHZj?=
 =?utf-8?B?cTFwTklmbXdUZU00bEVzdU5ET2V2Mk8rNC9Nc1h4UExiMFhHMHhRK2ZVQlFz?=
 =?utf-8?B?U2NFWHp2RjZMNnJ0YkR1WFBvTEdsTnVsK29LQ25MMUZsWEJ6NXRZODhjQU14?=
 =?utf-8?B?ZWNNRjJ2czFlUlBsQXdkSjllSGVEYXluLyt0aTA5NVBZSTY0aTNrczE2OWgv?=
 =?utf-8?B?RUpRUjFMVkpWTWlYV2kvTkVMUHlCZ1VIbFVOOGlCcVhtc2R1MzNINDJoL2pq?=
 =?utf-8?B?cHpVamNWamQrbUhTdUI3aFMzYWh1bjdoRUZBUHFibFJ2SXRNTVIrTyt1MEpD?=
 =?utf-8?B?TGFmU3ZJQng0NVlQK0tlZno5clllYlZNbkZVeU1EVTVqcGlyNHRnQ1h4YWNp?=
 =?utf-8?B?WklCNFZyMEVGZEhrTmVqaDdlQzNmY1RlRW1KQVdtcjZxUHZ5N1dqUnVKQTlC?=
 =?utf-8?B?cmhTN0hCQ0oremZvVlQvY1JqTlNwb2VBNGVPYzZCbXdWMStVS2FTWjJaajIx?=
 =?utf-8?B?aEw5Uy9FSUxhdExJV1VkdUJNVys3SC9yQjRXZVhXUUp6ZDNFd2EyS1BGbldL?=
 =?utf-8?B?RVVkZ2tmK1ZDWWIvRkR6WXFjMWRCVHJ1M0s0Q0ZVcU10YS96Tk03ay9pUS8r?=
 =?utf-8?B?ODliQy80aVdWcE9mRENHZlE5WWdBUy92Mlg5RHNkaDZUcEx2MTZscnVoTkV5?=
 =?utf-8?B?Q0l4RWJZT0JzVnhQY01SbTRkNWdsbDNsMFYwMXZqRTBBeG5Cck1WNXhHMU1k?=
 =?utf-8?B?ODVlQ3Q0TkZZQjY3QkhORmdwdXNEdE5IYU5WKzVIR2NXcU40RmgzQW5YdldG?=
 =?utf-8?B?Z2JiWmFtTTBXT3B4NkFkY1dHck9ENHptUlp3SkVCdjVOSFU3R3R2MkNEWWli?=
 =?utf-8?B?Um8xR1AxamxkSWZhbzVac2xPOVRMZ2NJajB0V0VVQisrdTRZV3p4V0RpS0hY?=
 =?utf-8?B?YTdDQ2daa29nNmFyeUhUcHlQaUZFWnM5RFprNVZRSVNkUnB3K3Z1Rm84cFVl?=
 =?utf-8?B?d2Uza2VtaUlGQklvN3RkZmRTalpjU0pUbHJjeW40VTk4UkFqN3RyNm1DNVAw?=
 =?utf-8?B?SGtpc3AyZmxqWmNtZHNyL2RMeUhpYjlHQWJkMFc3NXJxbWh5T1NDU0QzVlkz?=
 =?utf-8?B?WDJlNFhVbGdLbVVzQnkrcysyeTBrOTM3Zmx1Z0ZWYWtlbTBXdVN1TE5PRkR2?=
 =?utf-8?B?YTVBL3NQL1E0bEQyZkRGdUcwMGlLME83b3plY0I0b2UvMVVMcG9mc2M5dnVj?=
 =?utf-8?B?TSt2UVY1c0VTUGkzVGtYZ1N3MktBWW94THVMMzdJN2t1MU5NcDd4YldwWGpi?=
 =?utf-8?B?OUxrbkw3Mzd2Y0FPZU1RakZlZlFlVzUzalIvdXhWLzh3bXNBQ1A4VW1WR09z?=
 =?utf-8?B?cWl3a2l5bk9sQzBvYStlc0J0Qk5hNW5yMXEzMmt1R2ZEZnpSVTErVUdSZWtq?=
 =?utf-8?B?SWxrUEFCTU5sUldmNC9POFJreFNJc0NMNVhQSzdwQnBGMEpPMkxVbmNteGJF?=
 =?utf-8?B?VXZzak1hMXlEd3ZidUEwOHV4Yk51VUhLdm4zdU1jR1FIYTFmSWFmVmhWNTNB?=
 =?utf-8?B?c1FTamlLUUFUeTl1REdCK3VUTGlYUG9FVVlKdENtQ3o1T3dzVEZnWUZxMXlF?=
 =?utf-8?B?Y282TjlBWGhqbnZiTk5zLzNDUk5qRXorN0NFTW0xc1AyMXhCN1FObXhlWW5I?=
 =?utf-8?B?eGJibW81Q2ZVMThkT0ZTdGNXV0VrQ0ExNEljdVNHQVptMm5JS01KRjV1bmo5?=
 =?utf-8?B?aGVsVkZsY1d5OGhRSzdwNUxxN2F4T25HaU0za29GQndiLzFkQU0vY0tGL1A2?=
 =?utf-8?B?M3V5aVJlbjdCdFY5Q2VINi9lT1lzYUh5dzdXdzBJQlcxamdtL0pWUEJxdVB2?=
 =?utf-8?B?Q2lhSWlocXIzOWl3ZDZWbVZzK253aE5mVW93K3lhaWlCaU1paytIYWtzN0hr?=
 =?utf-8?B?c3dncE10UCsvOTNyUk9ES2lsVVIxM3JQdW1jdEo4ay9BN29oaFUxcDRYaitu?=
 =?utf-8?B?Q3NwZjZqblJiRDJhdUNjcFdPQUtYSHljc0tPalVYYjJIS3QvU0V2NGZZTlYr?=
 =?utf-8?B?UkhERi8rT2NwQldWQ1B2bG9KZGpvT2tsUXFxeHZ4MVp0clRrdnc1bzVmU29J?=
 =?utf-8?B?QWIza1dpQjZYN2dLd2RiUXJKTWNnY21jYk9peWZjdUtBcVFuYnpLUXJ5dnFz?=
 =?utf-8?B?cVlEYVdSR2VpM08vS1ZzWm1YMTRIek41WklxL3dja1NFcHQvZHVmQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d0f60d75-533e-4f47-dc76-08df5e6e59c5
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB6798.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 07:53:35.7378
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Bkqv18zkwIMQDDMEMzjo6ByG1F8H8G+WOYn9kmwIq8TbElZvR8+iZl3tbnRkn5K37sM/Lje68Qy5MKi+aWGM3Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB7671



On 12/19/2026 8:56 PM, Willem de Bruijn wrote:
> This series does not apply cleanly to the current net-next tree. As a
> result, the NIPA checks could not run. Please rebase onto the latest
> net-next and resend as v7.
> 
> -- pw-bot: cr

Thanks, Willem. v6 builds on two patches that are not in net-next yet, 
listed in the cover letter: the axienet net fixes [1] and Srinivas'RX 
length patch [2]. It fails to apply due to dependency on [1].

I'll send v7 once both are merged and net-next reopens, with Rob's and 
Maxime's comments addressed.

[1] https://lore.kernel.org/r/20261217122704.3807004-1-suraj.gupta2@amd.com
[2] https://lore.kernel.org/r/20261214144754.501532-1-srinivas.neeli@amd.com

Thanks,
Suraj
