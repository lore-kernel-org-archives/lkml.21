Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797628250;
	b=DMdApmBflZO15nBOO6tHDlaj7ZLkunXJsKLkIHxjmFxKQmochmQYTbD8K7vT9AA5aAiH
	 OBELHEAtLExQP3NRdN/UELIqBELTStbCcVPmgiM5PIikfehSHG/ZoT9CiY5Cs3vOop82X
	 Nli3KDHFwCRiPUhyOR/4mQJleFHsy7F1eMLDcj1gvxctGufukL1EClNErwO/jrYQPW7kv
	 oVwGg7fb2QbfW6y7xyOiqIpF7b2/CTeoehdID1ZHwoRfjoF/RtgacEP+NunU8kYCAGebl
	 NUXcmBKCVrW1kCAxk+rW946u/BXIfdlYjLizVucDTWH6EQ4r/FuiWdFR1TmUY6EY2Ig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628250;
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
	bh=ZFHNu8j7z+FKPBeTuEZmpdGFO05eYDbVAYZ3BeKVakM=;
	b=oiGBpSeRuVrq98yWXtsfa7yVjK4P7uAJ5wTd3cWqgt3fFOrvycmqJuefpjfMbPWwf3vq
	 tPQXwhf0J2mInEg6ySjVzQqFie9JO2mq1R1KUwBCOxlxSE67qf58fqkpOK7mX1rKCHXy/
	 Inl3vWhGfkPjHS7SqentL5TkwYlQnSF84mZqEf7IlSKVXU3+mxOfvJDwrGfXz52RhJLL9
	 F+r8yQ0L8MUuOpH2HC5SMTS0zgOhKYdW35ihZsCsAem3PzhXrN0GdOLcg2oSxW8lBZWGV
	 QFn4dvRhdRjSDoSLwq3ISBa02LgSHVP4LaW2AB5Bfv8deoHu+YsYctMyLgGuAmbUg1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CcmxyvhT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.35
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010035.outbound.protection.outlook.com [52.101.56.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0870A606A32D;
	Fri, 18 Dec 2026 21:10:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0870A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CcmxyvhT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yIpO3h5ot3zuUr6x0e2gjo5LoHAhDa0jnDHHYDXrFSv3qCvN8Wl4DyqhSIwlD1+F1SJl1S0JbnIfWKDicSMi99yZUmaBp+0+tAEnV1UTg/lCstbMFvh9pBjiW4av6WO62yiHT2C2noQLU6lDoCJ+H/Rf6x16lCbkh9k0JH5MDMCnj5b73R4Dv46kY7XfSlIuAq0S3+VeKTgIBILoK/Gb3IDGcx2XyMC0VdlqQUQZzo8MkPKS9Erik14KBzJuVQQyIWgBz8nkpw9DwpePEOM9Yyi7Slf0BnBqKHOaHarCWI3xQa+Yqa9r5MoK7oU3uP7m+FUUXpwRblPH78Z57kxpxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZFHNu8j7z+FKPBeTuEZmpdGFO05eYDbVAYZ3BeKVakM=;
 b=iqCacvv8/4eDPpX/4PRO6Hg2+F6p6A4nc5HQ6jEEpGsLEn2iPYYg3NBa4dgsV5M+9or76MJwNUoE173gYytzfuNxxa8C6u38kB5hbXn69m9wkkbL3zjdJDjK5PfGsJagjNSodp1ylSU14lo41mVdRAlABMd3qcLXgn0xAyiYvZ/3BFOb8XmJTA2oHoqbwmHXDZcoBaHYkbB34wA50tUFFoqusOBP0mnUG7vCPVN+XZUZitIWF9T8B6YseNVqYy6O6ZrTtLNZ4Uc7nhgY6kbe3BxyMr/RIk8bdRt7Urb5duaZgQuQmgpEebJGB5g+ZD4vYFm4jp2ua2rVhvPk5RdXAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZFHNu8j7z+FKPBeTuEZmpdGFO05eYDbVAYZ3BeKVakM=;
 b=CcmxyvhTu72Lv0AXYW6RhNTP4J6ZL8jq2suD9KQ4DvacC2RpzUF4CHy1Nd3z9WezW63/TBsklx9YHOHbY0Hq2kuGZW4sxxraFHG0Bs51fh6v7SFc4EPQLN5s39DbxEyME5ZMI0Kl58wEWaGQALfUSvKrCxoL2rC5yTtRV50PjxM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5320.namprd12.prod.outlook.com (2603:10b6:208:314::17)
 by LV3PR12MB9402.namprd12.prod.outlook.com (2603:10b6:408:213::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 21:10:43 +0000
Received: from BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1]) by BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1%3]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 21:10:43 +0000
Message-ID: <a2fdf194-684a-4df7-949a-aa5a853df0ce@amd.com>
Date: Fri, 18 Dec 2026 15:10:39 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 16/20] fs/resctrl: Extend info/kernel_mode to configure
 the kernel mode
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
 <abbcb6e1ee21e2e6e47802774bad2ba1ed3d9fad.1797449633.git.babu.moger@amd.com>
Content-Language: en-US
From: "Moger, Babu" <bmoger@amd.com>
In-Reply-To: <abbcb6e1ee21e2e6e47802774bad2ba1ed3d9fad.1797449633.git.babu.moger@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SA9PR13CA0077.namprd13.prod.outlook.com
 (2603:10b6:806:23::22) To BL1PR12MB5320.namprd12.prod.outlook.com
 (2603:10b6:208:314::17)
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5320:EE_|LV3PR12MB9402:EE_
X-MS-Office365-Filtering-Correlation-Id: 0470e4b2-bc27-4f5b-d4a9-08df5d4b6096
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|56012099006|4143699003|11063799006|5023799004|6133799003|3023799007|18002099003|22082099003|260925022911599003|260925021911599003|260925021311599003|261026121527099003|261026140227099003|261009223027099003|261102123227099003|261022075727099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	IDORsRg+X5S4zdUpc9W3F65elseD0NsFSWqR7EdgNfe5245NMehUzpLBv0Spz6ipY+wl8LvOD/Gbi5u1qbPDaM6hNzCviTWoL5gwmq60HN0D0nX01zHrDXw8FFzYsyvnebuKgCESn+AHAcjXjIAKwQBYhpkChqBiwcx+r5Ld2RGvRga5JcNtYOT4Zv4ghmtGKOf7JixBX1vY8nlximCTDa5ZroL9VbUK3rzgzUiKdpgRwsUwdGhVuLAuw9FGjtINucjnfl45zS5uMlrVzXAECJRN29JtJ+flYhUMwAmmD6DIRz8Fhf7AzAo+rnNyi1N4y2OfsfoV/IPuJ0H6pO0DR19knCqECJQInSnFEYO8jo+90t61A4tt7UYNQJ1yJHUpRj+0Cr06EcCLwdnvzkkQyJun8p0dVRhfOTBtw1iQRuYwsjsfiuXcvwPjNaj/EeCYozX4FfgLBX+sPzrz3STmuwXONfbpIFmze3ai/0o6NDjELlpLJNUXc6KN2khmrqvPWMVvrUXK4IF62hgV8J2fx1X/2ocxrSxKHTEbwNoghLV0MFGPU5kYYvyDgYQCjAXQ4FKTW8SXA7PoED57wU8gc1i/m+sMi+JhuO25VKkTV1o=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5320.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(56012099006)(4143699003)(11063799006)(5023799004)(6133799003)(3023799007)(18002099003)(22082099003)(260925022911599003)(260925021911599003)(260925021311599003)(261026121527099003)(261026140227099003)(261009223027099003)(261102123227099003)(261022075727099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?K1BUeHlRMFRyd0F5N09vd3RsWEMzTDViL0Z0S0MvRXIxejd3eDV5UDd3ckRw?=
 =?utf-8?B?em44OU5YdzVWbk4rWlBQYVQwU1RWUSs1LzEvS0lwUkNmY1A5dzRva2JCSVQy?=
 =?utf-8?B?WEN0eTdheU5iNktXZFlOQ3hvWWRUVFlldEUyWVd0c0NoRHNJdlhHamhDRGZl?=
 =?utf-8?B?akhsaHd0ZXoxSjA1Y3pMKythaVo3SG9IMmx0NTJaOFp6cFo2WW8wL2t5cm9H?=
 =?utf-8?B?TXNHdFBRbUh4cC8zNnNFK1Z3Z1ZYd1I2WGI2b2VDRzY3aTVJMVdxQzlNYnk3?=
 =?utf-8?B?MkxuYitJMW4yZ082K1VvS3JFM3RaL09EVUtyUTdEbUdxaTNGaElac1JETFdW?=
 =?utf-8?B?WkQ5blJxbkkvYXdwQ0tkeFZMOXBSdGg4OEZaUFZsNi80bE81ajBVd3V2b2Qx?=
 =?utf-8?B?VEtzYlU0Nm5WTm9tYUozTUtBSmFLSjZPS1VEbXorVEFQbVI1MjFpbExUdGxO?=
 =?utf-8?B?UldEMWd6Tm5aNjR4c1hQdXlJK0RaY1ordnNGVVdLa2xkaTlDZ0FYNDM2dHhZ?=
 =?utf-8?B?WDVwT2ZmTWM1cVNJdmRGVzVDUDhHWm9JRWZLdzhuNnordDBUeGdFSDdaWFpV?=
 =?utf-8?B?U3BTNWxSQmdUNzc3ZXdTMTl3L3dTK2RKL2l4bFFYVDIrdExWVWJzQlVCNUJW?=
 =?utf-8?B?R0pMNjZFcW41YjJ1blM4dTlmSXNySjlNdHhRdzFwZm9kSVZMTXpwelJ4MjJR?=
 =?utf-8?B?bnNvY2wyNmFxbzdsRE1HMmFjNkFBMW9aNTQ1WEtmcEZrZTQ2RTM1UDRDYStR?=
 =?utf-8?B?YStIZmlXSkJoT2VtQ1I1TFNaRE5SQllyenFCOEFiYkZFc21OaWtKbkZrelhR?=
 =?utf-8?B?SUxsT1JqL0tCT0RGZTJ4QzZQelZYYkxLMndvY3R3c2RyUlFHaGlJMnZ6RVpH?=
 =?utf-8?B?UHV5b24wVDNCRUpzOFdvL0N3bFdFVzBSSUtDUmpCbTg2TGdSSU5MZE1RY09I?=
 =?utf-8?B?ZmtmT2RmWWxSZ1NXU0E1UGtLWnQ0d2tDM2N5WEppUXZoNnRiNEx3cVNMUkw5?=
 =?utf-8?B?ZFB4OW9XYUVKWHNMMUQ4ZElvZEEyRDIrOWhMQmF5UkdCSEhHRGtsUUVFZldm?=
 =?utf-8?B?dmp2Q1JPcFhaMllNT0orQVVQa0JaNkFJUUYxQm9pZitWQnZlNGtMOTBIOE04?=
 =?utf-8?B?N0NFSENlcU9aMGJoU3ZPN1N2NFVIenJVeURnWmpRSmxQd0JVb1NIdHhlTVEy?=
 =?utf-8?B?ejJRK1ZjRmVZTFA0YW5HU3NKcmNjNmZUY3hiekhoVll3ZFNaUlZDd3Vaa0ZY?=
 =?utf-8?B?QjdCSm9pbSttWnR5emRJSXRPUlExUkFOaGpoUnZ0ZmJXdXlCeTBKU1F6ai8x?=
 =?utf-8?B?U1g1cUZxWHE4aGg1WUpyeVRiYVJkZ0ovV2RVUm5rb1BmRlBsTm5WL2ZucVN6?=
 =?utf-8?B?cGN1N29DNUFTbEJ6TlBnT2Q4QkhCaHZEZlBrelQ0L1d2TWl4cGNiN1dnVkFn?=
 =?utf-8?B?ZGVCVVphY2h1cWM0TXNuZFhjRXcvMFRaRFUyWHVDK09ad0QwN2xvY1V2YXlB?=
 =?utf-8?B?eVFYU0ZmejREUnlaQmtpRkJHQlE5V1dUV3pESVd4emNubml1eTVXQktjbVVz?=
 =?utf-8?B?d0M0U0JxUE1CL1JQUUFpelRWcUdPam9DQjcybnRtbmFvSWFzQXVhN3BrdHVt?=
 =?utf-8?B?Wmd4WDg3N09NeUEvSHdyKytReTFCV1hyek4zb2dWcC9pNlNkOXdDVlBlSzFh?=
 =?utf-8?B?QTRpQ2s4T21Tbnk1eGYwVURpK2poVGJWeU5POE14clRLK2NOWHNFOW4xTU40?=
 =?utf-8?B?WXBDMWRJbTZucDAxTnVZUGM1MGVwNjZ4a2l2RWdSbjJzWExQR2N0SmxnaFNC?=
 =?utf-8?B?ejNKbWl5VDZtYTc1RnJaT3BZWkhTTWdHSDRlK09Mbi9JOWxXYzNGTUltM0lj?=
 =?utf-8?B?RDlNdDk3WW9CQU1RZ2JqbVoxRUxUSWRXZTNUMFFhZU9zUGcreXNSRlFkeGZQ?=
 =?utf-8?B?U0dtcG5oZXQ2UVp0K3pBTGJpUjBhMmJrREI2NlZFSzluSW85NE5ocGtuVE95?=
 =?utf-8?B?bTZGMi9xS1FGZURueVIyWFdReVl2NzRJaU1SelNFWHVRcUN3M0NVSDlEaXhR?=
 =?utf-8?B?RDJaUHUweVZzK1lMeHNHSmdJVU9VREpub29LT0YwRmNtcjc5TjVQN0UxV3Q4?=
 =?utf-8?B?ek5FWTRNcXdEdm93eFJRZkJ3OGJvdzZPVWE3T3FtY2tsSlluUGZ6Z3ZDOVVw?=
 =?utf-8?B?MUNZU3hrQnlXYi9sWGpHYWlzKzR3RXRPOVlDdGx0T1k0S0lKZkdENC8wNUoz?=
 =?utf-8?B?ZTIvTlNlZU92YjV2U1ZHcSt3VVQ0TXJQdTZId2lNZ2FxbzFwTGRpL2hnak5U?=
 =?utf-8?Q?LdpwitLn3FDpXYpskv?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0470e4b2-bc27-4f5b-d4a9-08df5d4b6096
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5320.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 21:10:43.6188
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ppNfDsg4zyg5VlkkJMWCVptlZ5tJ3b9/20OvsrnxBDtSJXpQUC7jhl6OV0KioONX
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9402



On 12/16/2026 1:33 PM, Babu Moger wrote:
> The resctrl file info/kernel_mode lists the supported kernel modes and the
> active kernel mode configuration. Allow user space to select the kernel
> mode and its configuration through the same file.
> 
> Add write support to info/kernel_mode. Accept "inherit_user" without
> parameters and "global_enable_per_cpu" with optional "ctrl", "mon" and
> "group" parameters. The ctrl and mon parameters select whether the CLOSID
> and/or RMID of the group is assigned to kernel work, while group selects
> the resource group providing them.
> 
> Keep the value shown in info/kernel_mode for a parameter that is not
> written when global_enable_per_cpu is already active. Use the default
> otherwise: assign for ctrl= and mon=, and the default group for group=.
> Validate the configuration before replacing the active one so that a
> rejected write leaves the active configuration unchanged.
> 
> Require the CTRL_MON group, or the parent of a MON group, to be in
> shareable mode only when the CLOSID is assigned to kernel work. The CLOSID
> is then used by kernel work as well as by the group's tasks, so it must be
> shareable.
> 
> Document the interface in Documentation/filesystems/resctrl.rst.
> 
> Signed-off-by: Babu Moger <babu.moger@amd.com>
> ---
> v8: Quite a bit of changes. May need at least one more revision.
>      Rewrite the changelog to describe the interface.
>      Keep omitted parameters at their active values.
>      Represent an unsupported feature with a NULL pointer.
>      Parse group= with str_has_prefix() and the other parameters with
>      strsep() and strim().
>      Apply the shareable mode requirement only when ctrl=assign.
>      Report a configuration with neither ctrl= nor mon= assigned with a
>      message that names the requirement.
>      Reactivate without deactivating first when the backing group is
>      unchanged, and return early when the configuration is unchanged.
>      Initialize the configuration from resctrl_kmode without checking
>      whether the mode is active.
>      Return -EOPNOTSUPP when the requested kernel mode is not available.
>      Document the omitted-parameter behavior and the shareable mode
>      requirement.
> 
> v7: Refactored rdtgroup_kmode_global_activate and rdtgroup_kmode_global_deactivate().
>      Removed resctrl_kmode_switch().
>      Refactored resctrl_kmode_parse_group().
>      Handled the "group=" as the last parameter.
> 
> v6: Use flattened resctrl_kmode and global_enable_per_cpu. Omitted
>      parameters keep the values shown by reading the file. Drop the
>      ctrl=inherit;mon=inherit no-op. Parse options with strsep(), as the
>      other resctrl writers do, and split validation out of the write path.
>      https://lore.kernel.org/lkml/3bc39dd7-b7b0-4203-a493-0bd872fdc644@intel.com/
> 
> v5: Adapt to the resctrl_kcfg caps and active split. Accept
>      assign_global_enable_per_cpu:ctrl=;mon=;group=<ctrl>/<mon>/ writes.
>      Treat both ctrl=inherit and mon=inherit as a no-op. Use group=// for
>      the default control group. Show associated kmode files through
>      resctrl_hidden_files_set_visible().
>      Added kmode check in rdtgroup_locksetup_enter(), rdtgroup_mode_write()
>      and rdtgroup_rename().
>      Simplify kernel-doc for write and activate helpers.
> 
> v4: Validate input before tearing down the active association so failures
>      retain the previous association. Allow assign_mon on CTRL_MON and MON
>      groups; require a control group when control assignment is inherit.
> 
> v3: New patch to make info/kernel_mode writable.
> ---
>   Documentation/filesystems/resctrl.rst |  51 +++++
>   fs/resctrl/rdtgroup.c                 | 295 +++++++++++++++++++++++++-
>   2 files changed, 345 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/filesystems/resctrl.rst b/Documentation/filesystems/resctrl.rst
> index a3bd42c84111..e6231aded406 100644
> --- a/Documentation/filesystems/resctrl.rst
> +++ b/Documentation/filesystems/resctrl.rst
> @@ -606,6 +606,57 @@ The top level of the "info" directory contains the following file(s):
>   		[inherit_user]
>   		global_enable_per_cpu:ctrl=assign;mon=assign;group=//
>   
> +	Writes use the same line format as reads, without square brackets and
> +	with a trailing newline. Errors are reported in "info/last_cmd_status".
> +
> +	"inherit_user":
> +		Written without parameters.
> +
> +	"global_enable_per_cpu":
> +		"ctrl=", "mon=", and "group=" are optional.
> +
> +		An omitted "ctrl=", "mon=", or "group=" defaults to "assign"
> +		for "ctrl=" and "mon=", and "//" for "group=".
> +
> +		When "global_enable_per_cpu" is already active, an omitted parameter
> +		retains its current value from "info/kernel_mode". Retained values must
> +		still be valid for the new configuration.
> +
> +		For example, with "ctrl=inherit;mon=assign" active, writing
> +		"global_enable_per_cpu:mon=inherit" is rejected because both "ctrl" and
> +		"mon" would inherit.
> +
> +		If "mon=inherit", or monitoring is unsupported, "group=" must
> +		reference a CTRL_MON group.
> +
> +		At least one of the supported "ctrl=" and "mon=" must be "assign".
> +
> +		A MON group requires "mon=assign".
> +
> +		"group=" must be the last parameter. When "ctrl=assign", the
> +		CTRL_MON group, or the parent of a MON group, must be in
> +		shareable mode.
> +
> +		Selecting a new kernel mode, parameter, or group replaces the active
> +		mode and updates "kmode_cpus" to include all online CPUs.
> +
> +		Empty values are rejected.
> +
> +		Example::
> +
> +			# mkdir ctrl1
> +			# echo "global_enable_per_cpu:ctrl=assign;mon=assign;group=ctrl1//" \
> +				> info/kernel_mode
> +
> +			# cat info/kernel_mode
> +			inherit_user
> +			[global_enable_per_cpu:ctrl=assign;mon=assign;group=ctrl1//]
> +
> +			# echo "inherit_user" > info/kernel_mode
> +			# cat info/kernel_mode
> +			[inherit_user]
> +			global_enable_per_cpu:ctrl=assign;mon=assign;group=//
> +
>   Resource alloc and monitor groups
>   =================================
>   
> diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
> index c6af9c3c9bc5..ef41ab887481 100644
> --- a/fs/resctrl/rdtgroup.c
> +++ b/fs/resctrl/rdtgroup.c
> @@ -449,8 +449,10 @@ static void resctrl_configure_kmode_global(const struct cpumask *mask,
>   					   bool enable)
>   {
>   	resctrl_arch_configure_kmode_global(mask, rdtgrp->closid,
> +					    resctrl_arch_alloc_capable() &&
>   					    resctrl_kmode.ctrl == KMODE_ASSIGN,
>   					    rdtgrp->mon.rmid,
> +					    resctrl_arch_mon_capable() &&
>   					    resctrl_kmode.mon == KMODE_ASSIGN,
>   					    enable);
>   }
> @@ -1232,6 +1234,296 @@ static void rdtgroup_kmode_global_deactivate(struct rdtgroup *rdtgrp)
>   	resctrl_kmode.mon = KMODE_ASSIGN;
>   }
>   
> +/*
> + * rdtgroup_kmode_global_activate() - Activate global kernel mode
> + * @rdtgrp:	Resctrl group to back the kernel mode.
> + * @ctrl:	Whether the CLOSID of @rdtgrp is assigned to kernel work.
> + * @mon:	Whether the RMID of @rdtgrp is assigned to kernel work.
> + *
> + * Make RESCTRL_GLOBAL_ENABLE_PER_CPU the active kernel mode backed by
> + * @rdtgrp, program it on every online CPU, and record the online CPUs as the
> + * CPUs on which the mode is enabled.
> + */
> +static void rdtgroup_kmode_global_activate(struct rdtgroup *rdtgrp,
> +					   enum kmode_state ctrl,
> +					   enum kmode_state mon)
> +{
> +	resctrl_kmode.active = RESCTRL_GLOBAL_ENABLE_PER_CPU;
> +	resctrl_kmode.ctrl = ctrl;
> +	resctrl_kmode.mon = mon;
> +	resctrl_kmode.rdtgrp = rdtgrp;
> +
> +	cpumask_copy(&resctrl_kmode.cpu_mask, cpu_online_mask);
> +	resctrl_configure_kmode_global(&resctrl_kmode.cpu_mask, rdtgrp, true);
> +}
> +
> +static int resctrl_kmode_parse_state(char *val, enum kmode_state *state)
> +{
> +	if (!strcmp(val, "assign")) {
> +		*state = KMODE_ASSIGN;
> +		return 0;
> +	}
> +	if (!strcmp(val, "inherit")) {
> +		*state = KMODE_INHERIT;
> +		return 0;
> +	}
> +	return -EINVAL;
> +}
> +
> +/*
> + * Find the resource group named by @group, "<CTRL_MON>/" or
> + * "<CTRL_MON>/<MON>/". An empty <CTRL_MON> selects the default group. An
> + * empty or missing <MON> selects the <CTRL_MON> group itself.
> + */
> +static int resctrl_kmode_parse_group(char *group, struct rdtgroup **rdtgrp)
> +{
> +	struct rdtgroup *rdtg, *parent = &rdtgroup_default;
> +	char *ctrl, *mon;
> +	size_t len;
> +
> +	len = strlen(group);
> +	if (!len || group[len - 1] != '/') {
> +		rdt_last_cmd_puts("Group must be <CTRL_MON>/ or <CTRL_MON>/<MON>/\n");
> +		return -EINVAL;
> +	}
> +	group[len - 1] = '\0';
> +
> +	ctrl = strsep(&group, "/");
> +	mon = strsep(&group, "/");
> +	if (group) {
> +		rdt_last_cmd_puts("Group must be <CTRL_MON>/ or <CTRL_MON>/<MON>/\n");
> +		return -EINVAL;
> +	}
> +
> +	if (ctrl[0] != '\0') {
> +		parent = NULL;
> +		list_for_each_entry(rdtg, &rdt_all_groups, rdtgroup_list) {
> +			if (!strcmp(rdt_kn_name(rdtg->kn), ctrl)) {
> +				parent = rdtg;
> +				break;
> +			}
> +		}
> +	}
> +	if (!parent)
> +		goto not_found;
> +
> +	if (!mon || mon[0] == '\0') {
> +		*rdtgrp = parent;
> +		return 0;
> +	}
> +
> +	list_for_each_entry(rdtg, &parent->mon.crdtgrp_list, mon.crdtgrp_list) {
> +		if (!strcmp(rdt_kn_name(rdtg->kn), mon)) {
> +			*rdtgrp = rdtg;
> +			return 0;
> +		}
> +	}
> +
> +not_found:
> +	rdt_last_cmd_puts("Group not found\n");
> +	return -EINVAL;
> +}
> +
> +static int resctrl_kmode_parse_parameters(char *params, enum kmode_state *ctrl,
> +					  enum kmode_state *mon,
> +					  struct rdtgroup **rdtgrp)
> +{
> +	char *key, *tok;
> +	size_t len;
> +
> +	while (params) {
> +		params = skip_spaces(params);
> +
> +		/* group= is the last parameter and its value may contain ';'. */
> +		len = str_has_prefix(params, "group=");
> +		if (len)
> +			return resctrl_kmode_parse_group(params + len, rdtgrp);
> +
> +		tok = strsep(&params, ";");
> +		key = strim(strsep(&tok, "="));
> +		/* Skip a blank segment, such as a trailing ';' or no parameters. */
> +		if (!tok && key[0] == '\0')
> +			continue;
> +		/* A parameter needs a non-empty key followed by '=' and a value. */
> +		if (!tok || key[0] == '\0') {
> +			rdt_last_cmd_puts("Kernel mode parameter must be <key>=<value>\n");
> +			return -EINVAL;
> +		}
> +
> +		tok = strim(tok);
> +
> +		if (!strcmp(key, "ctrl")) {
> +			if (!ctrl) {
> +				rdt_last_cmd_puts("ctrl= is not supported\n");
> +				return -EINVAL;
> +			}
> +			if (resctrl_kmode_parse_state(tok, ctrl)) {
> +				rdt_last_cmd_puts("Invalid ctrl= parameter\n");
> +				return -EINVAL;
> +			}
> +		} else if (!strcmp(key, "mon")) {
> +			if (!mon) {
> +				rdt_last_cmd_puts("mon= is not supported\n");
> +				return -EINVAL;
> +			}
> +			if (resctrl_kmode_parse_state(tok, mon)) {
> +				rdt_last_cmd_puts("Invalid mon= parameter\n");
> +				return -EINVAL;
> +			}
> +		} else {
> +			rdt_last_cmd_puts("Unsupported kernel mode parameter\n");
> +			return -EINVAL;
> +		}
> +	}
> +	return 0;
> +}
> +
> +/*
> + * Validate the configuration of RESCTRL_GLOBAL_ENABLE_PER_CPU. @ctrl and
> + * @mon are NULL for a feature the system does not support.
> + */
> +static int resctrl_kmode_global_validate(struct rdtgroup *rdtgrp,
> +					 enum kmode_state *ctrl,
> +					 enum kmode_state *mon)
> +{
> +	bool ctrl_inherit = !ctrl || *ctrl == KMODE_INHERIT;
> +	bool mon_inherit = !mon || *mon == KMODE_INHERIT;
> +
> +	if (mon_inherit && rdtgrp->type == RDTMON_GROUP) {
> +		rdt_last_cmd_puts("A monitor group requires mon=assign parameter\n");
> +		return -EINVAL;
> +	}
> +	/*
> +	 * The CLOSID is shared with the tasks of the control group only when
> +	 * it is assigned, so the group mode matters only then.
> +	 */
> +	if (!ctrl_inherit && rdtgrp->mode != RDT_MODE_SHAREABLE) {
> +		rdt_last_cmd_puts("The group is not in shareable mode\n");
> +		return -EINVAL;
> +	}
> +	if (!ctrl_inherit && rdtgrp->type == RDTMON_GROUP &&
> +	    rdtgrp->mon.parent->mode != RDT_MODE_SHAREABLE) {
> +		rdt_last_cmd_puts("The parent group is not in shareable mode\n");
> +		return -EINVAL;
> +	}
> +	if (ctrl_inherit && mon_inherit) {
> +		rdt_last_cmd_puts("At least one supported ctrl= or mon= must be assign\n");
> +		return -EINVAL;
> +	}
> +
> +	return 0;
> +}
> +
> +/**
> + * resctrl_kernel_mode_write() - Set the active kernel mode
> + * @of:		kernfs open file
> + * @buf:	Kernel mode line written by user space
> + * @nbytes:	length of @buf
> + * @off:	unused
> + *
> + * Return: @nbytes on success, negative errno on error.
> + */
> +static ssize_t resctrl_kernel_mode_write(struct kernfs_open_file *of,
> +					 char *buf, size_t nbytes, loff_t off)
> +{
> +	enum kmode_state ctrl_state, mon_state;
> +	enum kmode_state *ctrl = NULL, *mon = NULL;
> +	enum resctrl_kernel_mode mode;
> +	char *mode_str, *params;
> +	struct rdtgroup *rdtgrp;
> +	int ret = 0;
> +
> +	if (!info_kn_lock(of->kn))
> +		return -ENOENT;
> +
> +	rdt_last_cmd_clear();
> +
> +	if (nbytes == 0 || buf[nbytes - 1] != '\n') {
> +		rdt_last_cmd_puts("kernel_mode: Invalid input\n");
> +		ret = -EINVAL;
> +		goto out_unlock;
> +	}
> +	buf[nbytes - 1] = '\0';
> +
> +	mode_str = strsep(&buf, ":");
> +	mode_str = strim(mode_str);
> +	params = buf;
> +
> +	for (mode = 0; mode < RESCTRL_NUM_KERNEL_MODES; mode++) {
> +		if (!strcmp(mode_str, resctrl_kmode_str[mode]))
> +			break;
> +	}
> +	if (mode == RESCTRL_NUM_KERNEL_MODES) {
> +		rdt_last_cmd_puts("Unknown kernel mode\n");
> +		ret = -EINVAL;
> +		goto out_unlock;
> +	}
> +	if (!test_bit(mode, resctrl_kmode.supported)) {
> +		rdt_last_cmd_puts("Kernel mode not available\n");
> +		ret = -EOPNOTSUPP;
> +		goto out_unlock;
> +	}
> +
> +	if (mode == RESCTRL_INHERIT_USER) {
> +		/* "inherit_user" does not support parameters */
> +		if (params && strim(params)[0] != '\0') {
> +			rdt_last_cmd_puts("Unsupported parameter\n");
> +			ret = -EINVAL;
> +			goto out_unlock;
> +		}
> +		if (resctrl_kmode.active == RESCTRL_GLOBAL_ENABLE_PER_CPU)
> +			rdtgroup_kmode_global_deactivate(resctrl_kmode.rdtgrp);
> +		goto out_unlock;
> +	}
> +
> +	/*
> +	 * Parameters that are not written keep the values of the active
> +	 * RESCTRL_GLOBAL_ENABLE_PER_CPU configuration. resctrl_kmode holds
> +	 * the defaults while RESCTRL_GLOBAL_ENABLE_PER_CPU is not active.
> +	 */
> +	ctrl_state = resctrl_kmode.ctrl;
> +	mon_state = resctrl_kmode.mon;
> +	rdtgrp = resctrl_kmode.rdtgrp;
> +
> +	/*
> +	 * Only the features the system supports have a state. The state of an
> +	 * unsupported feature is NULL and cannot be set by user space.
> +	 */
> +	if (resctrl_arch_alloc_capable())
> +		ctrl = &ctrl_state;
> +	if (resctrl_arch_mon_capable())
> +		mon = &mon_state;
> +
> +	if (params) {
> +		ret = resctrl_kmode_parse_parameters(params, ctrl, mon, &rdtgrp);
> +		if (ret)
> +			goto out_unlock;
> +	}
> +
> +	ret = resctrl_kmode_global_validate(rdtgrp, ctrl, mon);
> +	if (ret)
> +		goto out_unlock;
> +
> +	if (resctrl_kmode.active == RESCTRL_GLOBAL_ENABLE_PER_CPU &&
> +	    resctrl_kmode.rdtgrp == rdtgrp &&
> +	    resctrl_kmode.ctrl == ctrl_state && resctrl_kmode.mon == mon_state)
> +		goto out_unlock;
> +
> +	/*
> +	 * Activating reprograms every online CPU. Deactivate first only when
> +	 * the backing group changes.
> +	 */
> +	if (resctrl_kmode.active == RESCTRL_GLOBAL_ENABLE_PER_CPU &&
> +	    resctrl_kmode.rdtgrp != rdtgrp)
> +		rdtgroup_kmode_global_deactivate(resctrl_kmode.rdtgrp);
> +
> +	rdtgroup_kmode_global_activate(rdtgrp, ctrl_state, mon_state);
> +
> +out_unlock:
> +	info_kn_unlock(of->kn);
> +	return ret ?: nbytes;
> +}
> +
>   void *rdt_kn_parent_priv(struct kernfs_node *kn)
>   {
>   	/*
> @@ -2219,9 +2511,10 @@ static struct rftype res_common_files[] = {
>   	},
>   	{
>   		.name		= "kernel_mode",
> -		.mode		= 0444,
> +		.mode		= 0644,
>   		.kf_ops		= &rdtgroup_kf_single_ops,
>   		.seq_show	= resctrl_kernel_mode_show,
> +		.write		= resctrl_kernel_mode_write,
>   		.fflags		= RFTYPE_TOP_INFO,
>   	},
>   	{

Sashiko reported:

https://sashiko.dev/#/patchset/cover.1797449633.git.babu.moger%40amd.com?part=16

commit 436b88cbb973bb050f676d20dd5f51a3d5cd0e82
Author: Babu Moger <babu.moger@amd.com>

fs/resctrl: Extend info/kernel_mode to configure the kernel mode

This commit adds write support to info/kernel_mode so user space can
select inherit_user or global_enable_per_cpu with optional ctrl, mon,
and group parameters, and documents the interface.

 > diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
 > index c6af9c3c9bc5a..ef41ab887481a 100644
 > --- a/fs/resctrl/rdtgroup.c
 > +++ b/fs/resctrl/rdtgroup.c

[ ... ]

 > +static int resctrl_kmode_global_validate(struct rdtgroup *rdtgrp,
 > +					 enum kmode_state *ctrl,
 > +					 enum kmode_state *mon)
 > +{
 > +	bool ctrl_inherit = !ctrl || *ctrl == KMODE_INHERIT;
 > +	bool mon_inherit = !mon || *mon == KMODE_INHERIT;
 > +
 > +	if (mon_inherit && rdtgrp->type == RDTMON_GROUP) {
 > +		rdt_last_cmd_puts("A monitor group requires mon=assign parameter\n");
 > +		return -EINVAL;
 > +	}
 > +	/*
 > +	 * The CLOSID is shared with the tasks of the control group only when
 > +	 * it is assigned, so the group mode matters only then.
 > +	 */
 > +	if (!ctrl_inherit && rdtgrp->mode != RDT_MODE_SHAREABLE) {
 > +		rdt_last_cmd_puts("The group is not in shareable mode\n");
 > +		return -EINVAL;
 > +	}

As reported by Reinette Chatre on v7 [1], does skipping the mode check
when ctrl_inherit is true allow a pseudo-locksetup or pseudo-locked
group to back global_enable_per_cpu?

When a CTRL_MON group enters RDT_MODE_PSEUDO_LOCKSETUP,
rdtgroup_locksetup_enter() frees its RMID via free_rmid().  Writing
global_enable_per_cpu:ctrl=inherit;mon=assign;group=<grp>// therefore
programs a freed RMID into hardware on all online CPUs.

Removing that group with rmdir also takes rdtgroup_ctrl_remove() in
rdtgroup_rmdir(), bypassing rdtgroup_rmdir_ctrl() and
rdtgroup_kmode_global_deactivate().  rdtgroup_kn_put() then frees
rdtgrp while resctrl_kmode.rdtgrp still points to it, causing a
use-after-free on later reads of info/kernel_mode.

==================================================================

Again rejecting the RDT_MODE_PSEUDO_LOCKSETUP and RDT_MODE_PSEUDO_LOCKED 
group unconditionally (before the ctrl_inherit check), should resolve 
this issue.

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

===========================================================================

[ ... ]

 > +	/*
 > +	 * Activating reprograms every online CPU. Deactivate first only when
 > +	 * the backing group changes.
 > +	 */
 > +	if (resctrl_kmode.active == RESCTRL_GLOBAL_ENABLE_PER_CPU &&
 > +	    resctrl_kmode.rdtgrp != rdtgrp)
 > +		rdtgroup_kmode_global_deactivate(resctrl_kmode.rdtgrp);
 > +
 > +	rdtgroup_kmode_global_activate(rdtgrp, ctrl_state, mon_state);

Does skipping rdtgroup_kmode_global_deactivate() when only ctrl or mon
changes violate the resctrl_arch_configure_kmode_global() contract?

include/linux/resctrl.h requires disabling the active configuration on
every enabled CPU before assign_ctrl or assign_mon changes.  On AMD
PLZA, all MSR_AMD64_PQR_PLZA_ASSOC fields except plza_en must match
across CPUs in a QoS domain.

When user space changes ctrl= or mon= on the same backing group,
rdtgroup_kmode_global_activate() reprograms CPUs with enable=true
without first clearing plza_en, leaving CPUs in the same domain with
mismatched closid_en/rmid_en fields while the IPIs run.

[1] https://lore.kernel.org/r/ce00e87d-26cb-4ad0-b745-29d8b3542637@intel.com
==================================================================

Yes. We need to disable kernel mode before reprogramming when ctrl= or 
mon= changes on the same group in resctrl_kernel_mode_write() to keep 
consustant hardware state.

resctrl_kernel_mode_write()

{
..


/*
  * Deactivate first when the backing group changes. If only ctrl= or
  * mon= changed on the same group, disable the active configuration on
  * enabled CPUs before reprogramming so fields stay consistent across
  * the QoS domain.
  */
if (resctrl_kmode.active == RESCTRL_GLOBAL_ENABLE_PER_CPU) {
	if (resctrl_kmode.rdtgrp != rdtgrp)
		rdtgroup_kmode_global_deactivate(resctrl_kmode.rdtgrp);
	else if (!cpumask_empty(&resctrl_kmode.cpu_mask))
		resctrl_configure_kmode_global(&resctrl_kmode.cpu_mask,
						       rdtgrp, false);
}

rdtgroup_kmode_global_activate(rdtgrp, ctrl_state, mon_state);
..

}

Thanks
Babu
