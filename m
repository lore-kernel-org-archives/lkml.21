Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.90
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797021944;
	b=ZZ+h+wPhg+q205qkVsbun0yAj27H+hWovG4dZwGKJCmopj/vltxX5zA57uSqUDIA9RKn
	 aUFAbPOinabhdHUAZIiBodoInpUM8qN5PqtuiPrIfumDr03XGKs/3O28+WfofNUDnqUbY
	 0go6jnk30pwmOij5T3vckKFdmFhjL+NF2JzklYWrG9PzT2L8lK2fRiHp/TvN+0i+809o4
	 WW4Q9/vf4LwGhRAylwpPGR2hwp89doNLgvT/3cOZkMqy8MPZymZ8p/fdMk8XaH2A+CEPp
	 hMLS+M+JgLUkuuFZrHVsdkP8mjjex6SP1ZNEyhBFNRyijVHZbdxCYb+swN5UNZRWoiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021944;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=U+zWNbiPLa50tREunF+S0lqGhdVh712QN3AiOovf35c=;
	b=w3WFwPSqA3OGbnTPUoiTDphfyKc7AIUaKUVbhQhPy8hM5s+GTllHjCqU1ypte8bHJTsT
	 US3twXflqLrofd5yOrH+Vr7bFsucyYysLHG8wuH/5+fQpzPJpOrEsut8OrCNUax1IEKI9
	 omnz450GaV/JQvytNmOvY77v+bg+byFfN37YvsgO37XKmyBNYE+9iNcdKXJegZU65GB4r
	 B7Bog0QdPJmQ+sv7OxQA1x2AEI9zQzbKctPmq86aK0ZDX/CrLPzrs6m8TpyrqiJqAGQoQ
	 lU8zshbwQ1vK1i+RDCG9li5WquK5TCe2n78k6SBg9+hp7Kyrxyc5OO3GJ8wCd9kbBOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=in-advantage.com;
	spf=pass smtp.mailfrom=in-advantage.com;
	dkim=pass header.d=in-advantage.com header.i=@in-advantage.com header.a=rsa-sha256 header.s=selector2 header.b=lnhMrfqS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.90
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11021090.outbound.protection.outlook.com [52.101.57.90])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCCC8606A31D;
	Fri, 11 Dec 2026 20:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCCC8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=in-advantage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=in-advantage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=in-advantage.com header.i=@in-advantage.com header.a=rsa-sha256 header.s=selector2 header.b=lnhMrfqS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Vxt1SRJlJRWYyf/JZswgnlhbtg1HDtSQPT6lX+73jVYu7V4BzreFmg/lwLpZ4hGdh0GfVJ7j4ODjXTYoFVPrN1167/pAOkEEO1ZlLcGR6YEHO201ZQHMh9vnP5G2sUV2DBCbX8oCgeklE/rf8zmgClVF/lWpqrARRuzxd6JC+fiD+ui7LnOffVtZ47lj/eq7sjWyLchA/5b9ZcVhvhBottgFc/BQC7hV420CLFJoKR3YxAbV8DHfabwmIKU0A1t/NEOxLtK/bF/R4hwwd2xUpaLOvNRse7+HGLncnvYwfiIR14BaKamANPSpTAx2UE2OstOQNE/MoTdo8IGfNYPKEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U+zWNbiPLa50tREunF+S0lqGhdVh712QN3AiOovf35c=;
 b=Ye2Mo/kZQZto+WQPgqp+gYDrmbXEe0EerTDZkPUarI5+Xh/gMhahI353QBgYSo31UurYYeG1Q67Mtc6KZ0wF5p8NlrlwM0wjMJvbim7sZUbCPEbPvHUEqIqeDQZjYIeaEVu00gGei23Iqy4XiqKE3O35KF1BXZzhR5U0elgUzFx4AahjDGq2pw8qdxrt7Vs23u9N2DgkqAUaX1Ss1YXuj0GgBPY66PtMYebVrhZTsQIQg5X3RNSuEmbDs3TB0EixBQwhmgay6MAW0I9dtv8Sgr9vMe9MuTFdOo2fTbhYW/S+kYPlYH6nV/F8qOLk3XOXjrSBPihKLOReDkPs7iSxiQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=in-advantage.com; dmarc=pass action=none
 header.from=in-advantage.com; dkim=pass header.d=in-advantage.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=in-advantage.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=U+zWNbiPLa50tREunF+S0lqGhdVh712QN3AiOovf35c=;
 b=lnhMrfqS3MeweaGkQRYOjGYejSg/uQt+NmfhHVpGMsZ82cuvzEw6EOqQ3mGWIJT4RJlczkbvfwqmZugQTMxzXJoynGDoXqAkZLgmxXWhdAc9nuym3heEOoUTi2/Vco+oHK/4kEfGPfjwShm31PcTtsfWnt1UYRmNQ/bABeku86VmAl7z+yeugzZzjuwFF2CQVXR/EIChskc42IoawPpAdsDarzpj1AB1QxqQHtm6cLm4z4Vbuy0KY3hbt4D6u9k7+kfmw1yz7hKPbKgWrrAP1RC49o6Z1+UoTz8yiwA2rwOIKkKIDwiDH1cVq53CkfAnaFTEhjdFOc7HhfoSguCzmQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=in-advantage.com;
Received: from CH0PR10MB5290.namprd10.prod.outlook.com (2603:10b6:610:dc::14)
 by CY8PR10MB7147.namprd10.prod.outlook.com (2603:10b6:930:75::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 20:45:38 +0000
Received: from CH0PR10MB5290.namprd10.prod.outlook.com
 ([fe80::fd87:b9a4:818d:5ef5]) by CH0PR10MB5290.namprd10.prod.outlook.com
 ([fe80::fd87:b9a4:818d:5ef5%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 20:45:38 +0000
Date: Fri, 11 Dec 2026 14:45:34 -0600
From: Colin Foster <colin.foster@in-advantage.com>
To: Jens Emil Schulz =?utf-8?Q?=C3=98stergaard?= <jensemil.schulzostergaard@microchip.com>
Cc: Lee Jones <lee@kernel.org>, UNGLinuxDriver@microchip.com,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Richard Cochran <richardcochran@gmail.com>, mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 1/5] mfd: ocelot: Define the VSC7512 cells with the
 MFD_CELL_* macros
Message-ID: <axxg7pV84ZYfJlbj@colin-ia-desktop>
References: <20261204-mfd-ocelot-add-lan9645x-support-v2-0-d0b811aebfbf@microchip.com>
 <20261204-mfd-ocelot-add-lan9645x-support-v2-1-d0b811aebfbf@microchip.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204-mfd-ocelot-add-lan9645x-support-v2-1-d0b811aebfbf@microchip.com>
X-ClientProxiedBy: MN0P223CA0016.NAMP223.PROD.OUTLOOK.COM
 (2603:10b6:208:52b::29) To CH0PR10MB5290.namprd10.prod.outlook.com
 (2603:10b6:610:dc::14)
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
X-MS-TrafficTypeDiagnostic: CH0PR10MB5290:EE_|CY8PR10MB7147:EE_
X-MS-Office365-Filtering-Correlation-Id: c58b7965-a745-45da-8e2d-08df57c7b65f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|7416014|1800799024|23010399003|4143699003|11063799006|261021121427099003|18002099003|22082099003|56012099006|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	swizLFlyK3dlE7v2v/VJzcnver9ZsYeflOb8xrDDKu4ePurm7hFVsu5PCY8M5vSDkggdTTjKYvspq22MywtKU606EUt5JTjfdnP+ltSSSiWp2JS6b9+cVuYSJLaucng5VcbgD8MKqZfnzGfQGUsjh+pLy3Ouop+CCadGscsv4Mg63klz5bXEtEvzmNvVPKOgXmrwm1OkiHjFpXGSLeIQKG/IrrWtDi6bs5M/wVIcm6rWJXAqwIWEtkP+E9yWpwgAROMa+iAF8oKauRq+heH2swDoBqDAI2RqWyejKxJZ4faevOFxyP0fg+F/5IyTAmzlFSmVYWkXe5nV7jycC8LFfhT/KmRqgvXxDD8bvTbYkwnHe2W7X1BPb7aJA0+OEokK0AaJ559JtrUTl7rJh4Aia9/YWfqHpbRVPBpZ/dr3jIb01AhDm3S1dg7BCNyVSavH+DMfEaVQZBvTY/hVLLgY9+G1ywj9p30Z1+IGBnxHs7p98hoCHA6Mlc+TulwRGd0ujA9kBdi/z6uk9ehuOBjL/XQZ1UtRkFYhPI4VwL7rFD3tGJPSeFW4C+w2S2hwY2r0knN4azXS9uEvHJDvL77LA1wbCpJSzpP70GaVtCtVniBh6Mxc19Q7GiqlN7ZFtnzfVr53/PBru5N9vkUZqbv3sdI7CgX30EvST0a06yMJ3tI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR10MB5290.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(7416014)(1800799024)(23010399003)(4143699003)(11063799006)(261021121427099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MURadnJiQmlUVHJtNEtJdzl6SHlSNFdCc0RNRjMvMzYrZENWQldWTi9BN2Q3?=
 =?utf-8?B?OW9EaVJaUVNFcDA0QWFFbFZabjFqaGxxdWNVR3FlaHpNOFJrWlJNUmVzNWEv?=
 =?utf-8?B?Um8xV2VUeFV5WDFzYUZVY0ZFckVnOFF0bGMxMHdsS1ZxTytEL2N6ejRoaU9J?=
 =?utf-8?B?WkMwV2tHUytIYnN4Vjk0ZTI3c1FSOExDOW5QNFprbVVqUUZHWlJaeHg3L0dQ?=
 =?utf-8?B?SFJRUVpvRUl2RU85ekdrM285MDdJeEdiS0M2UTByR2FvYytuV2ZuVEtiN0FL?=
 =?utf-8?B?U0VTcGxCS3pJK1R0OTVrTjlHSXFsa3hJaGNmMmtPVFZIWFNpRnFlS04wbm15?=
 =?utf-8?B?c3NaS1o2T3VUY1p3Ni9GL3NDcnJySFk2bHM3eWIvdGtIcVpkU0VQQ1gyL3BG?=
 =?utf-8?B?ek9qelBMUFB1MEtVTmQ1RitMRzZuQlV1N290R2ZzaEJNeHhUcnB5NThKTzZq?=
 =?utf-8?B?cUY2Sk16WVdwTTVZeis1REpYQVhMdjh3aW9yb3JEZlY5eVdhbUJ6VGx5dzJi?=
 =?utf-8?B?S1d1UVJ6bkV1RTRxcVd3SExRNFFZRnNHWUpMTWRWOVlxSGNLSWwwMTFRUm1S?=
 =?utf-8?B?eW9EWkx6dEdLT3VJdXN0ZlBHdHkzb1JQODVWV2JMMUYrTnYyeWZqWTEySFRL?=
 =?utf-8?B?cHBPRU5WL01lelVxWFgvZnVFYlpML2hKVDI4VmJzSFhLN0lCTS80cE1UdTcz?=
 =?utf-8?B?dFNWWHRPakZyUHdDY0NSUlN5d3hOWWl0SlVVSVNhZHo0RFMwb3creXIxdkY1?=
 =?utf-8?B?QmM1TnkybThvUERWMmlMN29GTkMxeHF5NDlrNExnTlJUMHB6dDFxTFplYi94?=
 =?utf-8?B?THpsQXphSHVmUWlCUUNCZTVOd3hYanRIaE9jT01zTnFGNTd2OW5Lb1VtL3Ax?=
 =?utf-8?B?MXg5aSs5WFlISkpVRXU2L0VDN294WmRrNVdCUGFPSWpMQllYR2xlWFllb2Zh?=
 =?utf-8?B?RExYRWx0SEFWUFBhZ1VDZTByZ1pWR1kyM2E5V08yaWJLQXg1SEFsazUvbW5H?=
 =?utf-8?B?YXNTbk1jRThJK2QwZ25senNYUzdkUytBVkg4YlNyQXFUY0M0RmJ1SkljYWxB?=
 =?utf-8?B?dGhZSGE3dlZ3MnVPakZkZXk4blVpS09BY1Znc2Ywa0Z0UHFvMW8zK2tHOVdk?=
 =?utf-8?B?RHl3YndvdG1tYmxSOVJIYi96NFJmNi8wSmtBMktVVVBSR2RDRFVPWXI3YldR?=
 =?utf-8?B?amlDSFFpbU1QRFp6am9yajZlL3N4c3FGUTlnSUl5ZitqOHpyYjNhMkR6RjZK?=
 =?utf-8?B?ekcrbTQxbjRValR6RmlmczFXZ3VkRTVJWTJxS0ZleFFxVUJRRExnVHdkOWhP?=
 =?utf-8?B?OFNFR0pST3NQWTZDOFVXRXRqR2RxZ1Q0N2diL0IvV25LLy9pV2kvMUJycFRv?=
 =?utf-8?B?UUptQVBvdnd6anZBbDZwajFSSHFZbUR4K3AwVnpXVWx0RmgvUVZBcEMyOVpX?=
 =?utf-8?B?djI4M0tJMytIZTh2V2wvcDZOc2NkRklxbFJTaW91WGhIWi9ycVlGYkRrTUtL?=
 =?utf-8?B?N2I4TEN0NzJlb0hCSWtyYkc2WE92Y2VSRStZNCtNWEgyMCtmN204YUc2Nll3?=
 =?utf-8?B?T2pLVTkyMTd3UU1veEM3bVJXMk9QbjJOMmRoMG5yNWVzZHJGSEZIY0NMT1cw?=
 =?utf-8?B?eWlHSkpBMXJIemtpcVkxSG54N2xFUEpUUG01S3ZjcmdvU3BaRlk3dG9MdjZt?=
 =?utf-8?B?b3E3Y2NQWEFMMHliZVpHeWlUQ2UrSjJFMmd4bEFTbVFqRFZBbk12Rm10WjZ0?=
 =?utf-8?B?dW1VQ1NtSktVREI0YWwwWE5vQWdUMVlpQkRDT1ZvUkQ3MGVjelVNRjNQWlRN?=
 =?utf-8?B?R0paVXEvNWZkZVFmdlRDeVpQeWpRNnYydExuUzZYNlVTOEpVSXMvRy92ckxE?=
 =?utf-8?B?T2NVT0t4UElsL1daNlE5VnVyQUFlNE1ZTCtMeVFqL3Mvdk5QTlJ2Rk5FYUls?=
 =?utf-8?B?ejhZRzU0UDFTcUgwaVltbkVENmV1V1lKbUF4dHNYV1ZTdGRJbUZPSTZ4S3Jh?=
 =?utf-8?B?RDgzYUU1MXBRMTRDdVdCcG9OOHh1eGxaWDV1U2x5VUdpS01aSTc5YkIrNkJm?=
 =?utf-8?B?d3dUNzhNMnArSlYvMS9OYnRBSldJOVdLNFNFNkR3OWQrVkZLaGtuSzJYbXBE?=
 =?utf-8?B?VnBNNHZFS2JobHB3M1VrRGYyOXlBVGdvczlyZVh0TkRsL3NMSjNrbldCTGh4?=
 =?utf-8?B?MUttZWx3Q2xJL1BHMngrZU83ZHE4Z2g2R1lWbkZLVkMxT3ZzZjNXQWlLM255?=
 =?utf-8?B?Wm0wM2VpanBFTVhYQ3dVYnlhNVBzK3c2T2Z5WHV0RkhDU3NURjFZbThJR2Ft?=
 =?utf-8?B?NzBFSFJReGg5U0c0a3ZWVHY5SnhwMlJOVW82bEVERHk1czl3RVJ6dk5paU5h?=
 =?utf-8?Q?+2a/D+aoDx6pMKxc=3D?=
X-OriginatorOrg: in-advantage.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c58b7965-a745-45da-8e2d-08df57c7b65f
X-MS-Exchange-CrossTenant-AuthSource: CH0PR10MB5290.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 20:45:38.2280
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 48e842ca-fbd8-4633-a79d-0c955a7d3aae
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Hl3fnopc94iz/giJQc5kQXkhmOQUY0wcMY9rTBndLLeZa9CxOYq2WZ8bsNBcrBxIoUvNUixEdQ9/t52ObVlhUaG0ELLmivOHXiTyeJfuImE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR10MB7147

On Fri, Dec 04, 2026 at 01:02:36PM +0100, Jens Emil Schulz Østergaard wrote:
> Define the VSC7512 child devices with MFD_CELL_OF() and
> MFD_CELL_OF_REG(), which also derive the number of resources from the
> resource arrays.
> 
> No functional change.
> 
> Signed-off-by: Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>

I loaded up net-next and pulled this patch set on my 7512 dev
environment. Works for me!

Tested-by: Colin Foster <colin.foster@in-advantage.com>

