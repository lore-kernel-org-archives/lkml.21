Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797626384;
	b=fdxUn40ULTeJ5yR9kF+tQidRm9Bcwqq4s5fCMi4+T2C9AlOWRKAzNUGL5SbccV6AhaV1
	 1HomBTxCIz6/HVDiM1uK8kgajvdgFq5Upcbikr4CBqLSWjDFnFw3XkB1BsfjcThrb65Jm
	 BGqNNAtgyvvBmtH5zIxRrTHCePL8upbVyL/WLVAJPKJai+S77ZAvWbuWENB8SKju06BbZ
	 c7LUu4zLdL/Vq5c1Zng9OqnemXBvWfcvyJ0i6GQIhO7VCy5HNpMfO5AHzeAQtH6BnsbMK
	 6zZrSyfaUmjRGDIjS2yZcVHeft66JHPbUShgZ/BdXcbfyigAL1TmK4y4wPDUfTFqXFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626384;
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
	bh=5lxx/xAvIBasSUllAgx6Fm4KCklGcUXBzK3Zy97tGLM=;
	b=ZtT4dx8JmwQw7wpeXCoZXjIcCzEdpCGQ1ErgUXqb0G64bGFRjY7Ymjd91hk1ZrpGcgWw
	 vaPVgy4EuXH1i6iETptDtWXa4+MGMFxV2eaYzOqNKShLR72k7VRegdTAyBPQ+xwD6nI7A
	 LwZmoNsKBvzqS8jME55D6pQYeSoMUOcQSTFf11vsPEDzWP6Vn4/lH1066oOXHMZ4Guqhz
	 0EvxVd3/RpIdNGE/2MRcosBOtpE5D3LId0P9bQpoGl93svTQh1zowbCuDamDNOtw7oxkB
	 2kBLu8KpFMbiUSLZzQYDZCGs17qW1EL7ok9CGHWum/qyDj2G/T7q+C4Hj+L5txZzwtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=sghtSGh0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.16
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011016.outbound.protection.outlook.com [52.101.57.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6D92606A32D;
	Fri, 18 Dec 2026 20:39:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6D92606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=sghtSGh0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OatOM4NFHqdZbVYgxvBv0gB0CST7/GT6N32ui1E0OW4G2mh7oPlrb/M91j22CyDEJaWtxhrFxzl6pbqTAd50Sd1z/ldNoDd/uhcAyTxpoNZ4KJ4diIZcx8ap1VXBXmcc8idKwXnruPG/UhBfmyqfd9vhNxJwI7k64TjZ3/cgSVZupn2ZMgeM2XAaymfeTNNRk88xV5KcYaoy5oLnCkn1ERP3VCx0Mj7byx97Nn2jyYb9HbJl0KH35KZbJvmMFSF2X1Vfy9iy5cUxodh5q7SvLQ99ldbpL/mgYS37HDFbZcro2kS1TOOGt8FoQDTWE+WYoeVZh/o750VL2R/I4tZhOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5lxx/xAvIBasSUllAgx6Fm4KCklGcUXBzK3Zy97tGLM=;
 b=yZ91CkoDlaw+gaX+wAlStvZnxLYAOSnVC8fJ7pHzxAAsPLAKECLtbF8otcrCcHnOxAcfVBjf7gJ6YYGkNYLeT1vI1V+TklFMF1pbTLAmh7ifXV5nYQXQqONIA8zPJ2AGO88RZB1bUEjJNNi5hgeEHVUzbXOJuyQR2pnmgWC49w+N8JA70HZ5KK4vzUCZ3pU6sH4ZrX10JR5BPT0up5mKI/KVNf8tkssCjlEjDDV0FdqoZPFXt3oUEV1AO4M4XGBWZ0XZZ8KERV3XdmrKp64eEHb541BCDj8+u0LqDEtXaKLO9W5Q0G4jJQSLhX1BV8IsGjEdISD4gZZLnSrEFi2fVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5lxx/xAvIBasSUllAgx6Fm4KCklGcUXBzK3Zy97tGLM=;
 b=sghtSGh0GeR70vU70wwG2p0OekdIrHg37gTNNLqQw8cmSbFMC9MUzAVdiNdKrtBzwZeM9fGAsHgJ5dT0Vx1mTLNwV8D3YXHEFVwxQwvQ64WorGI2XLpEydbBNYu6cxPUFR19sxs0wAm9e4JEd4azVwPSLUS/w8efJYzpp1kAZ+4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5320.namprd12.prod.outlook.com (2603:10b6:208:314::17)
 by DS0PR12MB8317.namprd12.prod.outlook.com (2603:10b6:8:f4::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 20:39:38 +0000
Received: from BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1]) by BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1%3]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 20:39:36 +0000
Message-ID: <36d70ccd-3470-4882-801c-900ac84aba82@amd.com>
Date: Fri, 18 Dec 2026 14:39:32 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 15/20] fs/resctrl: Deactivate kernel mode when the
 backing group is removed
To: Babu Moger <babu.moger@amd.com>, tony.luck@intel.com,
 reinette.chatre@intel.com, ben.horgan@arm.com, bp@alien8.de
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 x86@kernel.org, Dave.Martin@arm.com, james.morse@arm.com,
 fustini@kernel.org, tglx@kernel.org, mingo@redhat.com,
 dave.hansen@linux.intel.com, hpa@zytor.com, fenghuay@nvidia.com,
 kmehltretter@gmail.com, arnd@arndb.de, rppt@kernel.org,
 dapeng1.mi@linux.intel.com, elver@google.com, enelsonmoore@gmail.com,
 luiz.capitulino@linux.dev, seanjc@google.com, binbin.wu@linux.intel.com,
 ewanhai-oc@zhaoxin.com, nikunj@amd.com,
 ricardo.neri-calderon@linux.intel.com, ashish.kalra@amd.com,
 peterz@infradead.org, thomas.lendacky@amd.com, superm1@kernel.org,
 kim.phillips@amd.com, prsampat@amd.com, prathyushi.nangia@amd.com,
 darwi@linutronix.de, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 eranian@google.com, peternewman@google.com
References: <cover.1797449633.git.babu.moger@amd.com>
 <41edbf46ea82ef510420d7e9395fddcb80afe2d3.1797449633.git.babu.moger@amd.com>
Content-Language: en-US
From: "Moger, Babu" <bmoger@amd.com>
In-Reply-To: <41edbf46ea82ef510420d7e9395fddcb80afe2d3.1797449633.git.babu.moger@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DS7P221CA0037.NAMP221.PROD.OUTLOOK.COM (2603:10b6:8:25e::6)
 To BL1PR12MB5320.namprd12.prod.outlook.com (2603:10b6:208:314::17)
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5320:EE_|DS0PR12MB8317:EE_
X-MS-Office365-Filtering-Correlation-Id: 37e11b76-04cb-406b-ca5a-08df5d47078a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|22082099003|18002099003|10067099003|260925021911599003|260925022911599003|260925021311599003|261009223027099003|261102123227099003|261022105027099003|261021123027099003|261021121427099003|261026121527099003|261028144727099003|261026140227099003|261022075727099003|6133799003|11063799006|4143699003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	UfcfhYdOwqVAPTKTh/FoqJuJ1G+LoO2vIZipybAF5BYpHCTsz9rPr9GZxmyCZThUJVTcP7vPmh13IT07/O9lzZIAvhxCa4bigYyajsvd9YE1foi5SHOEiJaPJZbvOuCRgAFhlZnucGsqozH8gVeNffOWpQisoBQzxrfsLG6M22vahRHfTaGTuahIhHhESPflytxKstuTusyHdfC1DzkjgXotDEGq7dFna9mhqCsgA+9XNYtnUDRd29rEvLculBKjVDgxeORyzfDo+NZ0KCBLLM4gCLepJ6HZax/56WK0hGKUmiZeixPFqRWAxKignch6bJx02Gb8ioXnQMO2vBzXgLdE6luj7cr2RzdQaIcchGNsIsEPqoXr8baycPR+cP5rxMN6vyhu6jFLjOgt1DCKTB/Klqo5vYt9cHEMDaIly2CCw/5NbQeGnf9rE9GNOb9Z6smCsRkA78bWg8HvaE79TONDr4brgNA0YihNEMBaeBQMf+UpJmAFujxE5BziQIgsCirJUr5NPaAOrSLEnh5bIZ+DfRza2fR/OStKFwzGD0BQukcjXawYBnwfrz9nFFJfmZ9DtXTbNRfP23VlYWs+E78WbVD6Vw281aj+/q2OEhk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5320.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(260925021911599003)(260925022911599003)(260925021311599003)(261009223027099003)(261102123227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022075727099003)(6133799003)(11063799006)(4143699003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?QlFjY0Z1Uy9MMlZQRmV3enBrclA1TkdMd2ZpNU1XZkVhN1RXeXhWYmJ5OGtx?=
 =?utf-8?B?MnRLWkdMcmxTb1pKdkNvdkFnZkZTQmRybTNrUEswemRGM0N6dEt5ZVUvZVN3?=
 =?utf-8?B?QzVkSDVaeWVtV2hWT2RqM3N3aGprMHJmUFR1VHUwUUNCK2thbFZPSEk3ZVV6?=
 =?utf-8?B?aTJ4SGJ4WTE4Z1BSSmpEVThEckZCNDJER3BsR1dzZEMvem91VVlMc2twd0d6?=
 =?utf-8?B?RkYzMi9VdkdKNDd3Uml3bHEwY1F0aUJSekErazIvdjM4Yll5dXdHS0dqMXBT?=
 =?utf-8?B?dTJKNE5nZlI5akFZY1NvOTJXSlptTStFVEM1MlBGRU5RQnpBekJCTHgrYlVR?=
 =?utf-8?B?eHkrWkE3ZDJKT0wxWTJFVmo4aHloRW9lblZwV3JLV0toV0cxOGxuSlJRVFlG?=
 =?utf-8?B?RElmT3Zad3hLQ1pYZHZOYkVXczh6OUFDYldwdk0rY3NmVld4cmd0aXlRTkhm?=
 =?utf-8?B?cmNVMjJzb3paZDFsQzFmaG9ySE5Ydnh5MHgzZW5YTUVZRWFlc2pHMk5rbHdq?=
 =?utf-8?B?ejFQck1vMEtibU9ibldBdXpVSC9nTlNJRXZGNEVNTGlLT09acm1vM091aHNa?=
 =?utf-8?B?NjVQM1RleGpMT0QwNkl1bWUxWjNvQldHTGpOQUd1MENNamtSVnVZbmlJNUJ2?=
 =?utf-8?B?ejRGZElYa0hiOFB0T0NVRDR2RFhmWnRvclJHM0lxWlZxZE9WODNNeWNrbXA2?=
 =?utf-8?B?N1JRV3RCM0VRcWlUa1YveVhDT2RQczJIeUFrVERLTkt2cWdvYUpzWGNmeEpz?=
 =?utf-8?B?M0V6OXdnMWh4M3FNcVkvV1NDd3VOODZyTDIzYk5wNjBpWDFYZ2hBUUg5Mnkr?=
 =?utf-8?B?ZjhrMmxwQ21rSkI2K2gxQ09kQWR0aU54U2g5Q1QrQmNZbTFuOHdURlAxcFFO?=
 =?utf-8?B?bTdoSFFoYjNPelJsbFNTRHhRNlFQWEMzNUViNzg2K3lIMExQTkVyTjdGYXJx?=
 =?utf-8?B?M25EdXpNYlZGVWpWZU1hUmFteUQzYWR0ZTBGeVBxajFiTjlHREptSFgxNm14?=
 =?utf-8?B?SDNHNUdvQ0JWbDFMTWhLQkZLa3ZzdjZGbTkyQzRnMW1Kc2pIakwrQms0cFR0?=
 =?utf-8?B?MGFJdjF6emxxc0pVQmtBa245dVN0bi95MDRUL2VXZ0NuREFzVlVIZ2prRktr?=
 =?utf-8?B?ZWtMdjVhODZDNitCN2lWdXpBTmVwSTZaczF2RkNObk43QjJPQzdtcmQwVTJX?=
 =?utf-8?B?T085RFFVbVZ0Q0s5ZVNrdWRYd3ZScDZaZGsweHNQSW90L2hKdUFRTFUrd01n?=
 =?utf-8?B?VUlGM09QbGJaYnpYNktuN0Y0SGdRL2haa0hZZUNUZ1VhcUJCVmlLREdTQW5W?=
 =?utf-8?B?WVByWUF0Y0U2eEEwY3FkY251aXRMbTBvYmgxcGtkYjVMbkpTZ1BtVzVCZXVq?=
 =?utf-8?B?MDdMWkNSZWtWRnltVDIzWnhSUk9MZUJJaWZFL1p6eHpmaUV6S0krVkszY2Uy?=
 =?utf-8?B?M1lkRXFoZFJUQjZNalIrSTdITUYvSkZyRDBaTVJkV3RJZTBIanNqbytvbzBp?=
 =?utf-8?B?SFRuOXBGZmd0V0lDTXdXTUdSUDZCVVdDREREVkowZ3RaSjBLRGIyTUZmU1pP?=
 =?utf-8?B?Rm9XVHlGQmNiSWtkY1V0ZnRMQ3NsOUMwTVBNRk1qMmZKT1RKWmpucktEU2Fh?=
 =?utf-8?B?Q3dDdElOVGpuSWduODFqNmY1eDFySjFncFdOMUdydXl6U1U2eHl3WGVEd0pl?=
 =?utf-8?B?UHhlcFRsaDZjWGFkYld4Q1l5eExSbmFta0FuSTRrZTZOaUxWdityMDlBQ2ZH?=
 =?utf-8?B?TmhOdmx1ZkptbVVMM3pZQ2NMd25YVFdHcHk4Q3lxeXBtT1BIaGFSWUZFSkcv?=
 =?utf-8?B?YXRvSUJsMlVVS2lSQ2V4ekczdEN5eFQxa21xT2NCd2lpb1l4cy9ZN29iOFUr?=
 =?utf-8?B?UXcrV3g0V0NTcjEvdWdTb1hRMGUwVzJiclNONWw3UXBQS2dUV1ZSYTdZOWkw?=
 =?utf-8?B?RUx4TFpWV2dUZnB4bUhMaXVmcWVkamtlOHlIMW5HdjliaWJkTzZzOFlBeHFk?=
 =?utf-8?B?NEhFaXhVVzYveU5sK3JOaHhDNHRFM3g2Q0d0dS9oYU51ODBxellKU1NKT1pn?=
 =?utf-8?B?aWRLZ3ZpMmx2SXdsY0gvN3JsajFwc0lCVC91N3Y2dkdZaWUwa3BNdGpIOWNR?=
 =?utf-8?B?SW5aM3hvdEdFem15OTRTR0pGMWpsdzFoWnQ5MmoyNDJxSFNOeEVzZS9VcjNm?=
 =?utf-8?B?dnExQjFxYUIzNmttMlRybFFzZVFSREoybHNodzBveHQxMWFZV3NZa3V2K0J5?=
 =?utf-8?B?cGYzdlRUblhmMW5BOGFCR3k1ZHpWS2lTLzFBU0ZKOURraDM1K0llNTI3aGJw?=
 =?utf-8?Q?h+chPK2KDAztsfwyKy?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 37e11b76-04cb-406b-ca5a-08df5d47078a
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5320.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 20:39:36.3280
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7q3jopP8Gam6H/ao1XZf2uwbd1sb8JCCluntyjKoIMM1wVwU3mfMimC7jVzYR1N2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8317



On 12/16/2026 1:33 PM, Babu Moger wrote:
> The RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode runs kernel work with the
> CLOSID and/or RMID of its backing resource group, and can thus only be
> active while that group exists. The user can remove the backing group, and
> unmounting resctrl tears down all resource groups. The mode must be
> deactivated when its backing group is removed, which makes
> RESCTRL_INHERIT_USER the active kernel mode.
> 
> Deactivate the RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode when its backing
> group is removed or resctrl is unmounted, and restore the defaults of its
> parameters. Reset the kernel mode on all online CPUs, including those on
> which the mode was disabled, so that no CPU keeps the CLOSID or RMID of the
> removed group.
> 
> Do not assign the default resource group to the mode instead. A task must
> belong to a resource group and is thus moved to the default group when its
> group is removed, but kernel work does not need a resource group:
> RESCTRL_INHERIT_USER is how kernel work runs without one, and is how the
> system behaves before any kernel mode is activated. Assigning the default
> group would make kernel work use allocations and monitoring that the user
> never selected for it.
> 
> Signed-off-by: Babu Moger <babu.moger@amd.com>
> ---
> v8: Changelog Updated (Reinette).
>      Deactivate the mode through rdtgroup_backs_kmode_global() and reset
>      all online CPUs with resctrl_reset_kmode_global(). Clear
>      resctrl_kmode.cpu_mask and restore the default inherit_user state,
>      including the default backing group and KMODE_ASSIGN for ctrl and mon.
>      Document the removal behavior in resctrl.rst.
> 
> v7: Removed rdtgroup_kmode_global_detach() and merged everything to
>      rdtgroup_kmode_global_deactivate().
>      Removed detach from rdtgroup_rmdir_ctrl().
>      Updated the changelog and code comments.
> 
> v6: Rewrite changelog (not a bugfix).
>      Shorten the code comments.
> 
> v5: Took care of couple of Sashiko comments on previous patch.
>      https://sashiko.dev/#/patchset/cover.1783461016.git.babu.moger@amd.com?part=10
>      Re-wrote the changelog.
>      Renamed rdtgroup_config_kmode_reset() to rdtgroup_kmode_deactivate().
> 
> v4: Re-wrote the changelog.
>      Added the call free_all_child_rdtgrp() and rmdir_all_sub()
>      Simplified the code comments.
> 
> v3: New patch to handle the kernel_mode clean up.
> ---
>   Documentation/filesystems/resctrl.rst |  3 +++
>   fs/resctrl/rdtgroup.c                 | 31 +++++++++++++++++++++++++++
>   2 files changed, 34 insertions(+)
> 
> diff --git a/Documentation/filesystems/resctrl.rst b/Documentation/filesystems/resctrl.rst
> index 4f2529e89a01..a3bd42c84111 100644
> --- a/Documentation/filesystems/resctrl.rst
> +++ b/Documentation/filesystems/resctrl.rst
> @@ -592,6 +592,9 @@ The top level of the "info" directory contains the following file(s):
>   			When "mon=inherit", or monitoring is unsupported, a CTRL_MON group
>   			is shown as "<CTRL_MON>/".
>   
> +			Removing the backing group deactivates the "global_enable_per_cpu"
> +			kernel mode and restores the active mode to "inherit_user".
> +
>   		When the mode is not active, the output lists the supported parameters
>   		and their default values, which are used if the mode is activated
>   		without new values.
> diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
> index 9f8e6bcbbcd6..c6af9c3c9bc5 100644
> --- a/fs/resctrl/rdtgroup.c
> +++ b/fs/resctrl/rdtgroup.c
> @@ -1208,6 +1208,30 @@ static void resctrl_kmode_global_offline_cpu(unsigned int cpu)
>   	resctrl_reset_kmode_global(cpumask_of(cpu));
>   }
>   
> +/*
> + * rdtgroup_kmode_global_deactivate() - Deactivate global kernel mode
> + * @rdtgrp: Resctrl group backing the active kernel mode.
> + *
> + * If @rdtgrp backs the active RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode,
> + * reset the default configuration on all online CPUs, clear the CPUs on
> + * which the mode is enabled, and make RESCTRL_INHERIT_USER the active mode
> + * with the default group as its backing group. Kernel work then uses the
> + * allocation and monitoring of the user task again.
> + */
> +static void rdtgroup_kmode_global_deactivate(struct rdtgroup *rdtgrp)
> +{
> +	if (!rdtgroup_backs_kmode_global(rdtgrp))
> +		return;
> +
> +	resctrl_reset_kmode_global(cpu_online_mask);
> +	cpumask_clear(&resctrl_kmode.cpu_mask);
> +
> +	resctrl_kmode.active = RESCTRL_INHERIT_USER;
> +	resctrl_kmode.rdtgrp = &rdtgroup_default;
> +	resctrl_kmode.ctrl = KMODE_ASSIGN;
> +	resctrl_kmode.mon = KMODE_ASSIGN;
> +}
> +
>   void *rdt_kn_parent_priv(struct kernfs_node *kn)
>   {
>   	/*
> @@ -3244,6 +3268,7 @@ static void free_all_child_rdtgrp(struct rdtgroup *rdtgrp)
>   
>   	head = &rdtgrp->mon.crdtgrp_list;
>   	list_for_each_entry_safe(sentry, stmp, head, mon.crdtgrp_list) {
> +		rdtgroup_kmode_global_deactivate(sentry);
>   		rdtgroup_unassign_cntrs(sentry);
>   		free_rmid(sentry->closid, sentry->mon.rmid);
>   		list_del(&sentry->mon.crdtgrp_list);
> @@ -3281,6 +3306,7 @@ static void rmdir_all_sub(void)
>   		cpumask_or(&rdtgroup_default.cpu_mask,
>   			   &rdtgroup_default.cpu_mask, &rdtgrp->cpu_mask);
>   
> +		rdtgroup_kmode_global_deactivate(rdtgrp);
>   		rdtgroup_unassign_cntrs(rdtgrp);
>   
>   		if (rdtgrp->mode == RDT_MODE_PSEUDO_LOCKSETUP ||
> @@ -3376,6 +3402,7 @@ static void resctrl_fs_teardown(void)
>   		return;
>   
>   	rmdir_all_sub();
> +	rdtgroup_kmode_global_deactivate(&rdtgroup_default);
>   	rdtgroup_unassign_cntrs(&rdtgroup_default);
>   	mon_put_kn_priv();
>   	rdt_pseudo_lock_release();
> @@ -4411,6 +4438,8 @@ static int rdtgroup_rmdir_mon(struct rdtgroup *rdtgrp, cpumask_var_t tmpmask)
>   	u32 closid, rmid;
>   	int cpu;
>   
> +	rdtgroup_kmode_global_deactivate(rdtgrp);
> +
>   	/* Give any tasks back to the parent group */
>   	rdt_move_group_tasks(rdtgrp, prdtgrp, tmpmask);
>   
> @@ -4461,6 +4490,8 @@ static int rdtgroup_rmdir_ctrl(struct rdtgroup *rdtgrp, cpumask_var_t tmpmask)
>   	u32 closid, rmid;
>   	int cpu;
>   
> +	rdtgroup_kmode_global_deactivate(rdtgrp);
> +
>   	/* Give any tasks back to the default group */
>   	rdt_move_group_tasks(rdtgrp, &rdtgroup_default, tmpmask);
>   

Sashiko reported:
https://sashiko.dev/#/patchset/cover.1797449633.git.babu.moger%40amd.com?part=15

commit ff81feffebecc344a742e92ce74554b451c3e5bd
Author: Babu Moger <babu.moger@amd.com>

fs/resctrl: Deactivate kernel mode when the backing group is removed

This commit adds rdtgroup_kmode_global_deactivate() to deactivate the
RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode and restore the default
RESCTRL_INHERIT_USER state when the backing resource group is removed or
resctrl is unmounted.

 > diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
 > index 9f8e6bcbbcd61..c6af9c3c9bc5a 100644
 > --- a/fs/resctrl/rdtgroup.c
 > +++ b/fs/resctrl/rdtgroup.c
 > @@ -1208,6 +1208,30 @@ static void 
resctrl_kmode_global_offline_cpu(unsigned int cpu)
 >  	resctrl_reset_kmode_global(cpumask_of(cpu));
 >  }
 >
 > +/*
 > + * rdtgroup_kmode_global_deactivate() - Deactivate global kernel mode
 > + * @rdtgrp: Resctrl group backing the active kernel mode.
 > + *
 > + * If @rdtgrp backs the active RESCTRL_GLOBAL_ENABLE_PER_CPU kernel 
mode,
 > + * reset the default configuration on all online CPUs, clear the CPUs on
 > + * which the mode is enabled, and make RESCTRL_INHERIT_USER the 
active mode
 > + * with the default group as its backing group. Kernel work then 
uses the
 > + * allocation and monitoring of the user task again.
 > + */
 > +static void rdtgroup_kmode_global_deactivate(struct rdtgroup *rdtgrp)
 > +{
 > +	if (!rdtgroup_backs_kmode_global(rdtgrp))
 > +		return;
 > +
 > +	resctrl_reset_kmode_global(cpu_online_mask);
 > +	cpumask_clear(&resctrl_kmode.cpu_mask);

Should rdtgroup_kmode_global_deactivate() disable the active 
configuration on resctrl_kmode.cpu_mask before calling 
resctrl_reset_kmode_global()?

The resctrl_arch_configure_kmode_global() contract in
include/linux/resctrl.h requires disabling a configuration on every 
enabled CPU with the same closid, rmid, and assign flags before ending it.

Calling resctrl_reset_kmode_global(cpu_online_mask) directly clears
MSR_AMD64_PQR_PLZA_ASSOC via IPIs, so CPUs handling the IPI early zero 
their CLOSID/RMID/assign bits while siblings in the same QoS domain 
still have plza_en set, breaking the AMD PLZA identical-fields requirement.

Disabling the active configuration on resctrl_kmode.cpu_mask first (when
non-empty) before calling resctrl_reset_kmode_global(cpu_online_mask) 
would satisfy the two-step deactivation contract.
=======================================================================

Yes. It makes sense to disable the kernel mode first and them reset the 
configureation that way all the CPUs in the same state(except plza_en).

Something like this:

static void rdtgroup_kmode_global_deactivate(struct rdtgroup *rdtgrp)
{
	if (!rdtgroup_backs_kmode_global(rdtgrp))
		return;

	if (!cpumask_empty(&resctrl_kmode.cpu_mask))
		resctrl_configure_kmode_global(&resctrl_kmode.cpu_mask, rdtgrp, false);

	resctrl_reset_kmode_global(cpu_online_mask);
	cpumask_clear(&resctrl_kmode.cpu_mask);
...

}

====================================================================

[ ... ]

 > @@ -4461,6 +4490,8 @@ static int rdtgroup_rmdir_ctrl(struct rdtgroup 
*rdtgrp, cpumask_var_t tmpmask)
 >  	u32 closid, rmid;
 >  	int cpu;
 >
 > +	rdtgroup_kmode_global_deactivate(rdtgrp);
 > +
 >  	/* Give any tasks back to the default group */
 >  	rdt_move_group_tasks(rdtgrp, &rdtgroup_default, tmpmask);

As reported by Moger, Babu on v4 [1], can removing a pseudo-lock 
CTRL_MON group bypass rdtgroup_kmode_global_deactivate() and leave
resctrl_kmode.rdtgrp dangling?

In rdtgroup_rmdir(), a CTRL_MON group in RDT_MODE_PSEUDO_LOCKSETUP or
RDT_MODE_PSEUDO_LOCKED goes straight to rdtgroup_ctrl_remove(), skipping
rdtgroup_rmdir_ctrl().

If a pseudo-lock group is activated as the backing group with ctrl=inherit
and mon=assign, rmdir frees rdtgrp in rdtgroup_kn_put() while
resctrl_kmode.rdtgrp still points to it.  A subsequent read of
info/kernel_mode then hits a use-after-free.

Calling rdtgroup_kmode_global_deactivate(rdtgrp) in rdtgroup_ctrl_remove()
would match rmdir_all_sub() and avoid the dangling pointer.

[1] https://lore.kernel.org/r/d5b873cc-4313-4d35-912f-dcaa64d5b641@amd.com

===================================================================

My bad, I missed this.

The pseudo-locked group releases CLOSID and RMID and cannot back kernel 
mode group.

Rejecting the RDT_MODE_PSEUDO_LOCKSETUP and RDT_MODE_PSEUDO_LOCKED group 
unconditionally (before the ctrl_inherit check), should resolve this issue.


Something like this in patch 16:

static int resctrl_kmode_global_validate(struct rdtgroup *rdtgrp,
					 enum kmode_state *ctrl,
					 enum kmode_state *mon)
{
if (rdtgrp->mode == RDT_MODE_PSEUDO_LOCKSETUP ||
     rdtgrp->mode == RDT_MODE_PSEUDO_LOCKED) {
     rdt_last_cmd_puts("Pseudo-locked group cannot back kernel mode\n");
		return -EINVAL;
}

Thanks
Babu
