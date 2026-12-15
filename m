Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797373216;
	b=NptAduSzgzKBTuXQUfWHjaIJSZpHApABzP1urAcaD2lwwrpAIElDtXIqpvwD17O7OkuP
	 FGCgwyz6mRobevrBH3Td+NsmiibtMcO9N3OWHqvcBj5i2oCJzUIigi6VFBb/mTCrSM1pZ
	 jQS2B6YNH4gRUyxsFK+FVrVNaq2OVpticj5qXRLwF14LWMN/AHOFd7QxRRxO2d+bY7xFq
	 4zbyxtdPPMVTqKK7vcQNf0sxiRDsBFM3WPUK3WnXzrQE8jsBaxDA4H1aIZOP3oznMt6bB
	 uCJlwkKha5/+S/68u0yhCiC2U5R+Aiy7xak2TZL2jEFsbYMdv6FyAYdvH6RrWulzzvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373216;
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
	bh=RBkFm6MboXNCTF3dM6OcEGI8pm3R5EsmvGfOc0qXE58=;
	b=o/2s/oDyew30PjqtIrjEdbw7v4NqYtwyeU7G5/vR1GnDBOpVqCxpQYRNE0aFcavb/tL/
	 z0o5tpIPQySHIS/2FNyCQBSliaMfxv3RK/K/deSOQl/6I2f9el/hVgxhF7fxULP2/e/Ic
	 goY39RPzpL/0TVwTr5+wELmcQgD/u4Sqk8WAPfsw/mGHsfldX0wSGOZwSt2wM54lxGVc3
	 Na0nK+6lqv8drqytscLwH4zsoR0j24EJtRpUBPEF2wOPKDB0iYNEnRLkeznnhY0bjeN9Y
	 3hZBzUYKUYrTGzTqRB3KNxWK6H+hQoX6+7SrHMQ/7zPnal5K52sl5fmjEIe2UulQ5Lw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gugAFCFd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.24
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010024.outbound.protection.outlook.com [52.101.61.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D461A606A31D;
	Tue, 15 Dec 2026 22:20:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D461A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gugAFCFd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oTSx2zkLdI/T2/CU4LeTPuQrgUphuHFs/pUAayfXPFL7N01rj4ro2XU/0LMDadRi+/7IIm+5l3omJm+CnCG2o62LFj2rtfGXgkjNKFffuyRmsVwcfsE+UzyE31puMYl+K78bVV8Mk1d5I3FHbaC1ue8IFesnJtl8GaZ5S0Tu2B8oOdQ0GaiHwch50jSAlQSh+LbQSFdRpG3T3RTOXiN28tHJqLRfLOJVKF+7aFxj0prE41DpxwOP6elCVA8ZgV89cM2X31UwOwk8oFNqtrGHPF3s262ArsaflLqhPyk90ItXTnNMcXffeIUab2mKxvAfDa+Xnx4kv6vSjoT1V2UkcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RBkFm6MboXNCTF3dM6OcEGI8pm3R5EsmvGfOc0qXE58=;
 b=aSxHzSSL7i0yCwylH1xr8QOrB814rFx6cf2dOO1BFszykthDbuIEzGNQTJA+8IPILAL4S+lkuJclg+9u/m7o+umoya8Jf6PNrMk03Um0EIW689pda2IG7DbF+byAumW1fkpsaZOOXu6aJ5pHEsdiarZxJNu9egtOpEEb5btkFUJD/XegisIpttp9VSQn3fERTzPw4ONNC0zmswq5oe9iGgc5Opd3XAaTuNwfij49vQRTrNz7C5NiS1KnS4KRvb0AqXfBnpVp0yH8WLg4UCQ1jgDN/xj7WzHdiATkpTwjviqCatdqBdgeruQmrU0zkJ2j5DnWo53Ux+WvPMMyGbDpGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RBkFm6MboXNCTF3dM6OcEGI8pm3R5EsmvGfOc0qXE58=;
 b=gugAFCFdomVJBXilCnf3LtljPnZhhDt6BossuwqOncG1rG/XIk7eN+HavPGdC8kLlW6NeT6sIkXFuIqJtQd8Upd9XE3YzPoNhQezxjOA5r1Y8dAESeTMJ3ztJ9F4U0zBO68TKKVwjGQzTEBGMSDWptgWVNG526OcARryK+5F+qs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5320.namprd12.prod.outlook.com (2603:10b6:208:314::17)
 by SA9PR12MB407125.namprd12.prod.outlook.com (2603:10b6:806:a6::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Tue, 15 Dec
 2026 22:20:11 +0000
Received: from BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1]) by BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1%3]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 22:20:11 +0000
Message-ID: <dc392f68-a402-472b-a1f2-9f701b016072@amd.com>
Date: Tue, 15 Dec 2026 16:20:07 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [External] [PATCH v7 00/19] x86,fs/resctrl: Add kernel-mode
 (e.g., PLZA) support to the resctrl subsystem
To: yunhui cui <cuiyunhui@bytedance.com>, Babu Moger <babu.moger@amd.com>
Cc: tony.luck@intel.com, reinette.chatre@intel.com, ben.horgan@arm.com,
 Dave.Martin@arm.com, james.morse@arm.com, bp@alien8.de, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, x86@kernel.org,
 fustini@kernel.org, tglx@kernel.org, mingo@redhat.com,
 dave.hansen@linux.intel.com, hpa@zytor.com, fenghuay@nvidia.com,
 rppt@kernel.org, arnd@arndb.de, kmehltretter@gmail.com,
 dapeng1.mi@linux.intel.com, elver@google.com, enelsonmoore@gmail.com,
 jlayton@kernel.org, seanjc@google.com, ewanhai-oc@zhaoxin.com,
 binbin.wu@linux.intel.com, nikunj@amd.com, ashish.kalra@amd.com,
 peterz@infradead.org, superm1@kernel.org, thomas.lendacky@amd.com,
 prathyushi.nangia@amd.com, kim.phillips@amd.com,
 ricardo.neri-calderon@linux.intel.com, darwi@linutronix.de,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
References: <cover.1794437052.git.babu.moger@amd.com>
 <CAEEQ3wn8n6R8CTxp4Z0ZWL+PZtgThCE4wbEbx6+M4vDqV3+6fg@mail.gmail.com>
 <e7a33d55-a988-4e80-8986-db790e3e2376@amd.com>
 <CAEEQ3wmfHq6txCtD20Y3PQFe4x2RV3vpyxqM-wNv7GioPi_Yjw@mail.gmail.com>
Content-Language: en-US
From: "Moger, Babu" <bmoger@amd.com>
In-Reply-To: <CAEEQ3wmfHq6txCtD20Y3PQFe4x2RV3vpyxqM-wNv7GioPi_Yjw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SA5PEPF00000486.namprd11.prod.outlook.com
 (2603:10b6:80f:fc04::426) To BL1PR12MB5320.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5320:EE_|SA9PR12MB407125:EE_
X-MS-Office365-Filtering-Correlation-Id: 9f1a5c9e-8cbf-4257-e45b-08df5af9952a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|18002099003|22082099003|10067099003|261022105027099003|261022075727099003|261022113327099003|261028144727099003|261021121427099003|261026140227099003|261026121527099003|261102123227099003|261102124527099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	d0LnOVSuQ0z1UDMhOMLwBl75il6fofAXbunjC19RRAL75Much+LeJhauwuCf5g2wZs7Wg0bsIRScj8bBdlakTYkHUiTwZ0lBmmoLulNH2an/ivlGem9mxOBPd2tmZTlKoqQfq65nXH/1FhqO3rOMa9bW5Wye5bjQGJnk/ajwiAVVjV+TU75hC30rFWxRDToM9Au7EdksovuVR9Ljde3AGqokuY8yF/Pz3Eu3rDb4xL9WllTcXAyPusaKZ7CMJayLzATSPY1Gl+IFH5AdvkC3wP3t4qx6hqQi+n3aKieN+HmF4Zwgug6KYjr1VqdeS3Z/qbYMFiuUhnVmnC8GueKu4hjf2bc1z/fwBAbtMAo7jUsrGSHKjw3RAt8WQi9wWaWlM8p3avc0ZWIxv35T765vATuox22aLGAxmlzUGTWRXm8SQSt9TEtdqeSEjLj22WcIFksKsPPzH6w6waj5Vg8DVDaB7sQMPlAXHiBK6zctayD58YDfi8eLxWzKxDKVMAIf7KG9T017gvYv6fd5GH0BPb15ZlLedt+WoY/cuoImQsDmPrS0xU0DwL7empupF4Jol4/UY0xb6R9F8/C/6Y63qwbx7gXj25NzxKuuqMauNXub+jCctHRTi1sO/nppzEAc
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5320.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261022105027099003)(261022075727099003)(261022113327099003)(261028144727099003)(261021121427099003)(261026140227099003)(261026121527099003)(261102123227099003)(261102124527099003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?V2p0d2c0aFlBUGx1OHJ0bEJpWWw1UURVRDE4RldzT01ZUHN4ZGhDcGZmVDEv?=
 =?utf-8?B?dW4yRXVIODgzR2tiTThMelBac2xyLzZrOHhpZjJwbnUyVlVjQ29ZMTRhS1lJ?=
 =?utf-8?B?ZTMvQy9INGxMSkwrRi9ReTZ2eFRTZHRWaWxVTEtEVk9QSG00RHF4RFJMMmMr?=
 =?utf-8?B?WE00RGxMV2NPVjdsS0R1Vzl3QWhya0pRYzNlWUoxelVXbWxXZ3E0OElhb21i?=
 =?utf-8?B?WUp4NG5ya2pxN2QrMXZRdXZZWURhOXhsaHlIemZWV1VYYVdUSWRlNDRpbTM1?=
 =?utf-8?B?ZzVzek9VWmUwQkIvVVpMbCtwYlZ2aUF4eU1pNStHa09VUlFpVHRyd2JzcnY2?=
 =?utf-8?B?bjFmOTcxZVpDbjVjUXpGSk85Z3FJSDYwaktMc01jbnBBNzZBcUlsWi9sY29R?=
 =?utf-8?B?dkROU3ZMaWxEcXIwLytabVZwR0JjNmhiTlNMR0Ixc2RPbHNtTDRYeGp4UlJD?=
 =?utf-8?B?TEU4NzcyRnBHYTFNWGlGMGwzOW02ck1VMGE4YUlpVHljRzFBanNnb0tqZUJi?=
 =?utf-8?B?STZXVWt2U25NMTk1bS9rSEpaWFk2UVFlTFdOTXFmcnRLNE5YVFRPWlJEQWRh?=
 =?utf-8?B?TnFVcFFCU0hBcUNkSjhtVk5FemF5di9WRFBLcDZGMjZpR0xIRzI5RGJobzZq?=
 =?utf-8?B?Q0tRamx1T0xuWW9PNnc4dGg2eEVTRTFCMjlMbjZBTm5GN05SMUUwSkFuQjRo?=
 =?utf-8?B?WU1vUVJKN2JhYnhUZEx5bFo0L0FhYzZ1TXlrbmNhWEdJbUpkWkJzZmtZUzJt?=
 =?utf-8?B?Sk9LVTJ4dmoxbytCMlN5emVJWExScjNheitrM0xGQy9XOTRsellYM3dHZlVa?=
 =?utf-8?B?eDdJakNmK2RBM1RwV0ZkeG5uUFpaV3VOTm0yZHBxUDMyV1l4NStqT0xUMEo2?=
 =?utf-8?B?Zzk0bnR4Qk9KYVBROHJNMTEvbDRSZXF4NWRRMURlYnFMOWx2aDNTM0k3TlhP?=
 =?utf-8?B?TFAybzBsUi81ZEZNZnEyOVdhZ1ZCRW43UmZvRDVQejBUUmtkbFJLMDZTU2Rh?=
 =?utf-8?B?SUxyS0FpbFl2dklZQVI4bHg3enFLT2IrbFRTdXZ2cGFXclBRMVl5ZVlJcVBH?=
 =?utf-8?B?cWNUNVFMRE1oRTd6d3hjS2NGZ2ExY1hOak9RdmJ3bzJZNGVNdEFqWDlRWG5u?=
 =?utf-8?B?TitacFpST3RWd0RXK1RxUXc2cDlybTk5WE1BSGR4blptOWI3UXpTZU55S0ZU?=
 =?utf-8?B?Mjdqbzc5SUFPaXZUcWdjd1FERlZGYlBFVVFieHhGNE0xZ1RFY29sRlVZNVk0?=
 =?utf-8?B?Q2pLdzdLUWFDYkY3aVVxTHhGbW92clllV2NPL2dENnNrS1ZVaHBxVk96NTkw?=
 =?utf-8?B?R2IwL3hVSlkrUHBOUjI2UHJQUm5LcW1VcUNibkVjR3FxelYwdmZvUWFtUVo0?=
 =?utf-8?B?RHZrRGE2cTI5MjdUT2ZrWHYyZC9SdXZkRGdPYXdVSkVWZW91d1JXanN1Y25E?=
 =?utf-8?B?TzIwTm9EdUplcWdJYmM5ZUJEbWR2UWlwazdxYWFZOGlKaVlVWkxTaGJrMnlQ?=
 =?utf-8?B?TXM2Mys4V0xqS0p4RmVTQ2diK3Mvakd0b3E4QkllNkdEMkIzQ3dUZGs2aXNw?=
 =?utf-8?B?dDRXYVpkdGY0SHprcG5ta2dhdGhmUzJRUkcwVUMra3ZlWTNBSk42bVVBWHVC?=
 =?utf-8?B?MDFpdTNXR1VrMmNDZUxMMno0UzIxTlU2ZnVUNEJPSU1HcGhDOVprNVNjWnBT?=
 =?utf-8?B?eCtENkw5RjhIQ3BEcXpncU44YmpzRUtRM1AxYm5QMk9MVEE5UmZOZ3hIRTJ4?=
 =?utf-8?B?dURMQVNjV05wMkYyL3JyVC9FRFRHNDVSaTBld0FFaGJSK29jQTkvOTczU2xF?=
 =?utf-8?B?d2lWWnF6dDJ6YXlEQ2NpS0p1M3FUN1hvKzNiZXVhTkR6V1pKeTRMbU05bW1M?=
 =?utf-8?B?alRvRnc4dGJJSGczSk1pVVJIUFIxWUxXbXZLMll0eDBnNVVaRnpPM3ppZnRC?=
 =?utf-8?B?RG1RazRhQlpRSlZlTTAwaUpPd3d6TW1QdUJlcGx6azhUSm8yUnV1UEJrbGQr?=
 =?utf-8?B?SXJUak5ZR1RFS3BkdlVzWEhEUHBDcDBpQVRleEpiYkw4NkVkaHNUdXJZQ01R?=
 =?utf-8?B?a3hWSkhmTCtPZkNRM0UycWxnbHJta0JiMVp3Zm56eXVoZGpHaVZmSTBnRWxv?=
 =?utf-8?B?bHVKcGtYK1I4V3BzTnpXN1g4WDdzRzZtMGlhc3l2U3R4RlhQQXR4a3Q4SDVn?=
 =?utf-8?B?ZDdadkdxbkR4cDVhcHY5cHF1RE9YL3lhSGVDWndMNlZxN0lhcGpmV1hpZ0hq?=
 =?utf-8?B?dGVKRkNWSEpvMy90clJ1cVQ2em82aW9JT09nRFVDeFpGMXZqQTh3SHJqeHlw?=
 =?utf-8?Q?ST1H5n8sD9n/nutmlN?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f1a5c9e-8cbf-4257-e45b-08df5af9952a
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5320.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 22:20:11.0457
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: m+LguhRlAf67TFo6jNRhLORN9Yphzbjvcvt3Jlk9+iIlhUOewtGQ/n0qDFHqZO+g
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA9PR12MB407125

Hi Yunhui,

On 12/15/2026 5:02 AM, yunhui cui wrote:
> Hi Babu,
> 
> On Sat, Dec 12, 2026 at 1:18 AM Babu Moger <babu.moger@amd.com> wrote:
>>
>> Hi Yunhui,
>>
>>
>> On 11/26/26 06:33, yunhui cui wrote:
>>> Hi Babu,
>>>
>>> On Thu, Nov 12, 2026 at 6:56 AM Babu Moger <babu.moger@amd.com> wrote:
>>>>
>>>>
>>>> Hi All,
>>>>
>>>> This series adds support for AMD's Privilege-Level Zero Association (PLZA),
>>>> which allows the CPU to use a different CLOSID and/or RMID association
>>>> while executing in kernel mode than it does in user mode.
>>>>
>>>> The implementation is integrated through a generic kernel mode ("kmode")
>>>> framework in fs/resctrl, enabling future architectures to support similar
>>>> functionality without requiring changes to the core resctrl code. The
>>>> intent is to provide a common infrastructure that architecture-specific
>>>> implementations can hook into, minimizing future resctrl core
>>>> modifications.
>>>>
>>>> The features are documented in:
>>>>
>>>>      AMD64 Zen6 Platform Quality of Service (PQOS) Extensions,
>>>>      Publication # 69193 Revision 1.00, Issue Date March 2026
>>>>
>>>> available at https://bugzilla.kernel.org/show_bug.cgi?id=206537
>>>>
>>>> The patches are based on top of commit (tip/master):
>>>>
>>>>     c6279551a44c Merge branch into tip/master: 'x86/sev'
>>>>
>>>> Any feedback is appreciated.
>>>>
>>>> Background
>>>> ==========
>>>>
>>>> When memory bandwidth associated with a CLOSID is aggressively throttled,
>>>> and a task with that CLOSID moves into kernel mode, the kernel operations
>>>> are also aggressively throttled. This can stall forward progress and
>>>> eventually degrade overall system performance.
>>>>
>>>> Privilege-Level Zero Association (PLZA) allows the user to specify a CLOSID
>>>> and/or RMID for execution at Privilege Level Zero. When PLZA is enabled on
>>>> a CPU, kernel work at PL0 uses the CLOSID and/or RMID from MSR
>>>> PQR_PLZA_ASSOC; otherwise, the CPU uses the CLOSID and RMID from PQR_ASSOC.
>>>
>>> Could you please share any available performance data on the benefits
>>> of enabling PLZA on your platform?
>>
>>
>> This feature helps prevent priority inversions in certain cases.
>>
>> Here is the text from PATCH 1.
>> "When memory bandwidth associated with a CLOSID is aggressively
>> throttled, and a task with that CLOSID moves into kernel mode, the
>> kernel operations are also aggressively throttled. This can stall
>> forward progress and eventually degrade overall system performance."
>>
>> Sorry, I don't have any performance data for this feature.
> 
> In the RFC thread you mentioned "We have seen this happening in certain
> workloads" -- a throttled thread holding a global kernel lock, stalling
> a high-priority thread -- and earlier cover letters mentioned a
> customer-identified issue with QoS bandwidth control.
> 
> Could you describe what that workload or scenario was, and what was
> observed after enabling PLZA? Even a qualitative before/after (workload
> type, symptom, whether the stall disappeared) is fine.

Here is the generic scenario:

While ago, a customer reported significant increase in softirq CPU 
utilization was observed on AMD  systems when memory bandwidth limits 
were applied using PQoS. A network-intensive online workload was running 
alongside a bandwidth-limited offline workload. Softirq utilization 
increased from approximately 10% to 30%.

We identified this as a priority inversion issue, where the 
bandwidth-limited offline workload negatively impacted the performance 
of the higher-priority online workload. The issue was resolved by 
applying the same maximum memory bandwidth limit to both workloads.

Thanks
Babu
