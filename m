Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797619723;
	b=AcZEVnuurO8EBn9BIlX+mNiqaajqL+tabPN9eOFTO9o75z/F152fr3PxeDmPMJVkJOyL
	 5TqevJAAg3e7EmWGgPICuXnybG/y4FHYcIGvqTmyNknnBOep8r9sA3s1sDI1YkjsNAtWe
	 D5NBR31j0wIKN+6aTaTnPWiayc2mbFuuVg3vwpBg9jVg7UtovNWI+jN07Nvvc4PWakoMX
	 Jb8UW3W86Bsy9ZmfsXmojpeNNgVxhoRCaI0iE9GlMUBDOA3pNoHCyndrZBYzZOYNycRdc
	 NzomVpFxOA0MXyAmsKE8MQWpyNnjHQgQFTH7OR9TMucEgKZVNlOU6AZYPf3bYYEYu5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619723;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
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
	bh=frQ/meRpKvePV6eO4IXo9aZXkU9Rd3BmgB7oe4an+wc=;
	b=EhiGJYnbqC2e1ILjjLzg1YteFrfMEJDFs/G+FqRQCCP8ziFoGLGXZY+Ykl0lnVOG/3xS
	 x09lQfT7cIQXv2gZKNrQXWHEmJuBasiGfgLP4svNZx+O1f4Deika0hAQAaLdwWBa0LvCz
	 Xs7GVeS2u375x24dDvjmTo2H9YzlhmPDqntMwL5qmGuklteN/H4cDQuyiU9vNbLMTwvHo
	 QgbzP3e8KFBpcOU6Mqu6WNogCbaT9+l9Tk/e6+BjJUKpF9fVc4B/XyfEAmXqkTpW87xiC
	 Pw+XXYt/Hah/Y6hn/yR4ZqjxYFohHLpQNe4zVFIaxRKAnISgJWUe87Vc81Lh0uwY77Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vzxlGcva;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.18
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010018.outbound.protection.outlook.com [52.101.85.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49D8F606A32D;
	Fri, 18 Dec 2026 18:48:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49D8F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vzxlGcva
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pNR3ELccF+lO5ySS2GY/+IJEKhX70I4q/pybQjJN3Oe+LwsYnRCh+CXIO+RsNp19sJv62p3JDT+gFChlGFJarhrDNks5/9wFVb9NWMT2zEkv09UBdA9qt0kiZ2PBstL9nQnEkxLgB0Oss2B4Qz0JlPK8omQ5CFZWj/3RShY71b0yedfYZSG3Yl61WcyqcNcPScZmgS7Ni++SXj8vxtuZApbC0+mwc6gqEUgxx6z7sZ5O+aopUN/iIe/dAU9+F5Ew1kC9jSMTOFxh04zEQKq7NLEDpq2ezue3uUcsUd8M5XeM1qhekp4QML7rs4n198sQ5KepvNOd5NNketJgyk8s2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=frQ/meRpKvePV6eO4IXo9aZXkU9Rd3BmgB7oe4an+wc=;
 b=Do9E2dXudz2egeNCZ3mPDSMY7IlwMrmloK4c4Ed80Z+QIkSfh/wNX76NJKzJNU8hR/Dq+imZZda0j1BDqAn/AHph3VuZh+fIbjcSLZgrw72mh/Bns1NTKlo8kaJy83rfUKs+KhQY3t4JZ6ILWhNrNVCwaXKg8TTN06Q0Jr2v1iW2TqjnptklqRqs5ebWSii9gXfPMC5YuPpwf+VQ6LT8VzcITHe8a/hXUGbsmaqMtNkqISsBMAjotv3bKCjC4X484rRMTFIQvvR+zf1V+th1AidqFa57n8vc2dq/mP7UHwLgQuBz/8OMZSYkDDu0Pq8D5uBhgkBUkHqZuYK5rZHSDg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=frQ/meRpKvePV6eO4IXo9aZXkU9Rd3BmgB7oe4an+wc=;
 b=vzxlGcvaK8VMwvOqi/z/aOxpPXBc4LgUcXgT6BYtTBdgarh+FcBMpVa3iAoVLS75RwZeSVYaZ9R3VBuP2uUJLq+tk7CgWePss/XWMdQqz4icKx3PTBjTq7Nu29qBgxmoyVrQJmVIkQjQsac+s1TRX/0NULC5diH7BS92suOs9rg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5320.namprd12.prod.outlook.com (2603:10b6:208:314::17)
 by DS0PR12MB8502.namprd12.prod.outlook.com (2603:10b6:8:15b::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 18:48:37 +0000
Received: from BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1]) by BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1%3]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 18:48:37 +0000
Message-ID: <7190b9fd-b47c-430f-96fc-8c39f28324ea@amd.com>
Date: Fri, 18 Dec 2026 12:48:33 -0600
User-Agent: Mozilla Thunderbird
From: Babu Moger <babu.moger@amd.com>
Subject: Re: [PATCH v8 03/20] x86/resctrl: Add PLZA MSR definition and field
 layout
To: tony.luck@intel.com, reinette.chatre@intel.com, ben.horgan@arm.com,
 bp@alien8.de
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
 <5fd23f0fc64a286df3ce12a0a53adb8e2cb32b6f.1797449633.git.babu.moger@amd.com>
Content-Language: en-US
In-Reply-To: <5fd23f0fc64a286df3ce12a0a53adb8e2cb32b6f.1797449633.git.babu.moger@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DS1PR07CA0027.namprd07.prod.outlook.com
 (2603:10b6:8:44d::15) To BL1PR12MB5320.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5320:EE_|DS0PR12MB8502:EE_
X-MS-Office365-Filtering-Correlation-Id: 1e502baf-8fe5-4cb8-9da7-08df5d378670
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|7416014|376014|18002099003|22082099003|10067099003|260925022911599003|260925021911599003|260925021311599003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003|56012099006|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	QBjAuh+8Ywl8dMNeM50pQCyUfzFs1J2biVeu+Tvr6GIe2capFhGnsI5WNzKJCkeAGq4FsI1dDLZgWi6jGxJvfs3biHie7XD28tezHyoHFGVoOdTWaUUO2p3CowL8imoTB/cWDD6M/zzInKkJfV40NwKnkFdBYL7eoyx2LAL0Mgx2mNRYaj41PNOT5nj87rFwXLcDd5hY4KLciird1sc2m1laSQ7PZgIM2jTYLGEhmwHpwPsr/9CYcExFucQlmbJQGIEFot0Oe+lhQhfLGOyaUS6K/VU81E/Q+eJ2VG4NS3lMVyy3WnyGZjYlJM+6ZlhYkXO1wHt+/UKw0UlGUUYolWR0Zr0puyv1b6pM8IZbuftt1z70u+xJ27SUp5UwqfpuiLIlwsgttL3q2blz+Wk0AsKG7GLgJGkCea8SJ7DOYCIIie+KJtWXAjagp6VovaHMz5pgSkT4j2Yl3Lc3HB0yU7bP/nw5//lbFBhEDHpDKBnlueX7kKdGj84XOd5GoDOqwmvlIPMyF4FvxotpGHNYjM6hZaU4pRRVqn4xtsPYANpPWQuXWV9DKptDCXgGwkerZ2SDljeltj0ggy12gwNkPHnjcaAVuml9L7I34unQ8bA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5320.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(18002099003)(22082099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cnBGRmlpL2FzTHYvYUsyQlRPZDN6ZE56emhtWGhGSzdCU2s2VWNINE9GMnJG?=
 =?utf-8?B?elFDbmNqNnZQNnlGSVZsbW14RXlady82a2pyRmlvV1BwYm5ZUnhhVEplMm9p?=
 =?utf-8?B?UHd6SWtIaG1nYkd2ZHBxRXYyU1JXSEhpSE5tZWNwMHJ3ejdKanR1MmxvaVZo?=
 =?utf-8?B?bXRmSllQb2RYSkV2OVdrU0V6VG53TmlCeTltdXJRcUJpSmR3RDNMSWFWcHVF?=
 =?utf-8?B?Yk5TbS9zRVdyanZzVUF2ZTV1TW1hOUhWOEJjWkdCVHVLMWRuMXBPNHdobHhp?=
 =?utf-8?B?VWlxYjQ5Zit0bGNKZ3pkOEsrakR2ZG9wTFFrOUU3MTFSOEthQjhoay9PWHhk?=
 =?utf-8?B?UEROSXVodnhvd3FSTllJLzUvclM3ejJZSE1Sd3Jxd0lTRzd6RklZWVpPUE1x?=
 =?utf-8?B?UWE4NU1tNDlWMGkvV1ZpVnN3cDdPYWV1TGcwVG4xaVNwYjYrWlRBTllneklC?=
 =?utf-8?B?ak1HT0FjUFBnOVJyRnpVcEpYRXJkL3VGTnljY0lsM3YxTXBhekllNXNHaTlT?=
 =?utf-8?B?enJ5N2dCMHVYMWEvbnRLYVBQN01TL2puREg4TVUvY1p0bUdPSURhWTJWWmNI?=
 =?utf-8?B?cmtRcGpmVkR1TkxtSzEvUldjL0tzUURCWEU1RW85bkVHaGNCeEg1Z3ZiY3dn?=
 =?utf-8?B?Q2J2cDBsMFZDdk5pbXR1Sk94QzlYYnBkRWtORm5wZHczZ0dkK1dIRDUzNjJq?=
 =?utf-8?B?OW9TaEpEYTIzSWVhdjdqTit6MnRBRm5EdzJBM1FrcDR5eFd5aUJteEw5TThP?=
 =?utf-8?B?ZE0yVTdFVWVpeDAzRStPdmxOMnM1eTk0R2ZUUzBFbENkTFYwTy9pREpkcXpo?=
 =?utf-8?B?VTRNR0d3M3dTU1B1YWJsbDFuSDFwRDNGd1F2bElsbnJEZzMwQzRFalJoOWI0?=
 =?utf-8?B?YnREQmRXN0I0Ymo5RXdXTGVoY1dGMGF3TGFIRkdmTEwvZU5ZU2NJcHh4NUJt?=
 =?utf-8?B?SUxicWpFUmRqbEFZQkFDUm0vM1QzazNBK3RnazJUL0hsclBGY0VIVGovV3lt?=
 =?utf-8?B?QWlpOVV0OUZlZVovN0cwMXFTYTRUemNJSk1udkY3N01zUmZGeG5aYTREc2VW?=
 =?utf-8?B?VDVjZnZIMC9jZng4T2IxRi9ZakF4VGtyZjBxUEI4Y3dadStnK2VtZGRLMWtL?=
 =?utf-8?B?MWZsQlFhZi8yWFk2bTM0VW1BV05reXFxUzlBdG43L2FDUDhpV0R3MEJ0MDI4?=
 =?utf-8?B?Z3ZyRDhOVnp3UTZhWE1KT0RaazI4YjlELytMMjFwMmMwaDFRS01MWFlQMC9V?=
 =?utf-8?B?b2orVmY1Y3JMdTFVRU1XbUlVMjU5UUQxR2xCVGJqOEdmOG8yQTUweG5zL25H?=
 =?utf-8?B?WGFRakJIdTM5K2tPUXJzM0hzSEhXMkRLenFCNmJ4STJ6TXpTOTk3cTVjVEtO?=
 =?utf-8?B?cjFRSExiQkdpd0o2bXBGRmFXL2o2STN2K3pPNGxFTUN0TGk5SU5DSGhQUEcz?=
 =?utf-8?B?eDZFbVJhSnYwRyszVXpaWFRsK3lnWUZTc01idmJwMEx5TGYvSVJCTUZkZlY3?=
 =?utf-8?B?SXdiaDkzUEUyOStZTDBlT3piTXc2eHJWdStkc2tZMlpDWi92WG50cGRZQ01C?=
 =?utf-8?B?VXdlaktYclJ0bmRObzhhSHJxVlpWdk0yNDBCZHpNTDRydVB1WjF4M0tMZlJE?=
 =?utf-8?B?QytVeGVZQ3V5NFFKeW5ROFRyVUt2L0lQM0Jyb3pCQjVwYy9qOXlRakRsWFFV?=
 =?utf-8?B?ZGZ3VmxlVStlVURDOXJuWTY1MlVFMHFscnRsd0FrMFZYWkhhM3Qvb2trMy9D?=
 =?utf-8?B?cjI5SzZOTXdYN2VKcHVuWDZON3hJTXpZUWZYRUl5REpxWmh2ZVg5VkNkaWtL?=
 =?utf-8?B?dnRKQlg2ZUU4TEp2a1JlWTNuTUVhNEpBbjR2bzBVOHpIQ3IrVDI3Q1NVWGJH?=
 =?utf-8?B?UzMwRUN3T0prV3U1MGNyWlpzU21yVEJMNWF4YW1HNEoxd0dzd2V3ck9Kc3dQ?=
 =?utf-8?B?RXhSOFp2ZmUzRzVMZHU4d2FwZGRia1BXb0JHRTdJSFdlK0wvUWZyNFBFcjBF?=
 =?utf-8?B?NGF4MVhWbGhZWllQRFpQOG96OVJqclFrbmZQY2lnL29hWGE1dmtPcEhVZVlm?=
 =?utf-8?B?ZnJFT1NGK3UxMnVjeVE2MmJrM2JIcDVRUlpaWGdYMC81U2UxNzloU0FCbVJJ?=
 =?utf-8?B?ODl2WVBEM1ZiaEhxREQ5anpwM1czUmkwa0pyekVKelN3ZjJoNGMyRTg5QUFQ?=
 =?utf-8?B?Z3Y2T2JkeFppOURlR1BLbUYyM3dTbG1LMDJsdFdSdmt5eTUxcTY3YkZJV2lo?=
 =?utf-8?B?MkZMM2RGVGhlRHcvNW1Xd3ZqcFpYbnU3UUpuVlVJeGp6U3k4QitVVGhQVXFV?=
 =?utf-8?Q?Anzr61O1YDmvW1t7V6?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1e502baf-8fe5-4cb8-9da7-08df5d378670
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5320.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 18:48:37.1926
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: k3nVPxImKialn4Lk54fklRk3EQWdXxC/1XD/whkHy8JJupYhHYPQfPv0XZLRogLm
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8502


On 12/16/26 13:33, Babu Moger wrote:
> Privilege Level Zero Association (PLZA) enables a CPU to use a different
> CLOSID and/or RMID when executing in kernel mode than those used in user
> mode.
> 
> PLZA is programmed per-CPU through MSR_AMD64_PQR_PLZA_ASSOC, which contains
> the kernel mode CLOSID and RMID, an enable bit for each, and a bit that
> enables PLZA on the CPU. All fields except the PLZA enable bit must be
> programmed identically on every CPU in a domain.
> 
> Make the register and its field layout available in preparation for resctrl
> support of PLZA.
> 
> Signed-off-by: Babu Moger <babu.moger@amd.com>
> ---
> v8: Rename MSR_IA32_PQR_PLZA_ASSOC to MSR_AMD64_PQR_PLZA_ASSOC and all its
>      references.
> 
> v7: Updated changelog(Reinette) with minor changes.
>      Minor code comment update.
> 
> v6: Updated the code comments to match general format (members first and
>      details after).
>      changelog update.
> 
> v5: Sashiko reported:
>      https://sashiko.dev/#/patchset/cover.1783461016.git.babu.moger%40amd.com?part=3
>      Fix the union truncate issue on 32 bit systems by using u64.
>      Updated the changelog and code comments.
> 
> v4: Re-wrote the changelog and code comment.
> 
> v3: No code changes. Patch order changed. Improved changelog.
> 
> v2: No changes. Just rebasing on top of the latest tip branch.
> ---
>   arch/x86/include/asm/msr-index.h       |  1 +
>   arch/x86/kernel/cpu/resctrl/internal.h | 49 ++++++++++++++++++++++++++
>   2 files changed, 50 insertions(+)
> 
> diff --git a/arch/x86/include/asm/msr-index.h b/arch/x86/include/asm/msr-index.h
> index 82182af9140f..406b5bac26f8 100644
> --- a/arch/x86/include/asm/msr-index.h
> +++ b/arch/x86/include/asm/msr-index.h
> @@ -1308,6 +1308,7 @@
>   /* - AMD: */
>   #define MSR_AMD64_MBA_BW_BASE		0xc0000200
>   #define MSR_AMD64_SMBA_BW_BASE		0xc0000280
> +#define MSR_AMD64_PQR_PLZA_ASSOC	0xc00003fc
>   #define MSR_AMD64_L3_QOS_ABMC_CFG	0xc00003fd
>   #define MSR_AMD64_L3_QOS_EXT_CFG	0xc00003ff
>   #define MSR_AMD64_EVT_CFG_BASE		0xc0000400
> diff --git a/arch/x86/kernel/cpu/resctrl/internal.h b/arch/x86/kernel/cpu/resctrl/internal.h
> index 729ba81e7c19..90f7107056b8 100644
> --- a/arch/x86/kernel/cpu/resctrl/internal.h
> +++ b/arch/x86/kernel/cpu/resctrl/internal.h
> @@ -228,6 +228,55 @@ union l3_qos_abmc_cfg {
>   	unsigned long full;
>   };
>   
> +/*
> + * Privilege Level Zero Association (PLZA) is configured via
> + * MSR_AMD64_PQR_PLZA_ASSOC.
> + *
> + * @rmid		: RMID programmed for PLZA.
> + * @reserved1		: Reserved.
> + * @rmid_en		: Enable RMID for PLZA.
> + * @closid		: CLOSID programmed for PLZA.
> + * @reserved2		: Reserved.
> + * @closid_en		: Enable CLOSID for PLZA.
> + * @reserved3		: Reserved.
> + * @plza_en		: Enable PLZA. When enabled, PLZA applies to the
> + *			  given CPU.
> + *
> + * MSR_AMD64_PQR_PLZA_ASSOC must be programmed on every CPU in a QoS
> + * domain. Each domain supports a single PLZA CLOSID and/or RMID, and all
> + * the fields except @plza_en must be programmed identically in a domain
> + * to ensure consistent behavior.
> + *
> + * CLOSID and RMID selections are controlled independently. When PLZA is
> + * enabled (@plza_en = 1), CPL0 uses CLOSID and RMID values from
> + * MSR_AMD64_PQR_PLZA_ASSOC depending on the corresponding enable bits.
> + * When PLZA is disabled (@plza_en = 0), the CLOSID and RMID are always
> + * taken from MSR_IA32_PQR_ASSOC regardless of privilege level.
> + *
> + * - @rmid_en = 1: use the RMID from MSR_AMD64_PQR_PLZA_ASSOC if @plza_en = 1.
> + * - @rmid_en = 0: use the RMID from MSR_IA32_PQR_ASSOC.
> + * - @closid_en = 1: use the CLOSID from MSR_AMD64_PQR_PLZA_ASSOC if @plza_en = 1.
> + * - @closid_en = 0: use the CLOSID from MSR_IA32_PQR_ASSOC.
> + *
> + * This allows PLZA to override only RMID, only CLOSID, or both. If both
> + * @rmid_en and @closid_en are clear, the effective behavior is the same as
> + * when PLZA is disabled, with RMID and CLOSID used from MSR_IA32_PQR_ASSOC
> + * irrespective of privilege level.
> + */
> +union msr_pqr_plza_assoc {
> +	struct {
> +		u64	rmid		:12,
> +			reserved1	:19,
> +			rmid_en		: 1,
> +			closid		: 4,
> +			reserved2	:11,
> +			closid_en	: 1,
> +			reserved3	:15,
> +			plza_en		: 1;
> +	} split;
> +	u64	full;
> +};
> +
>   void rdt_ctrl_update(void *arg);
>   
>   int rdt_get_l3_mon_config(struct rdt_resource *r);

I'm not sure if I missed these comments in earlier versions.

Sashiko reported:
https://sashiko.dev/#/patchset/cover.1797449633.git.babu.moger%40amd.com?part=3

commit 3719170a0db5ac13ad50b7c570cb1a6e59850273
Author: Babu Moger <babu.moger@amd.com>

x86/resctrl: Add PLZA MSR definition and field layout

This commit defines MSR_AMD64_PQR_PLZA_ASSOC and its bitfield layout in
union msr_pqr_plza_assoc for AMD Privilege Level Zero Association (PLZA)
support.

> diff --git a/arch/x86/kernel/cpu/resctrl/internal.h 
b/arch/x86/kernel/cpu/resctrl/internal.h
> index 729ba81e7c19d..90f7107056b85 100644
> --- a/arch/x86/kernel/cpu/resctrl/internal.h
> +++ b/arch/x86/kernel/cpu/resctrl/internal.h
> @@ -228,6 +228,55 @@ union l3_qos_abmc_cfg {

[ ... ]

> +union msr_pqr_plza_assoc {
> +	struct {
> +		u64	rmid		:12,
> +			reserved1	:19,
> +			rmid_en		: 1,
> +			closid		: 4,
> +			reserved2	:11,
> +			closid_en	: 1,
> +			reserved3	:15,
> +			plza_en		: 1;
> +	} split;
> +	u64	full;
> +};

Can the 4-bit split.closid field silently truncate CLOSIDs >= 16?

__rdt_get_mem_config_amd() and rdt_get_cache_alloc_cfg() enumerate
num_closid from CPUID without capping it to 16.  On platforms where
closids_supported() exceeds 16 (such as AMD MBA with rdt=!l3cat),
control groups can be created with closid >= 16.

When such a group is selected for kernel mode, assigning the u32 closid
to split.closid drops the upper bits (programming CLOSID 16 as CLOSID 0)
while resctrl reports the intended group as active.

Should split.closid be widened if the MSR allows it, or should resctrl
cap or reject CLOSIDs >= 16 when PLZA is used, similar to 84b4b620af7d
("x86/resctrl: Correct ABMC counter ID field width")?

======================================================================

We know that the currently supported CLOSID and RMID widths are 4 bits 
and 12 bits, respectively.

The specification allows CLOSID and RMID widths to increase to 16 bits 
and 32 bits, respectively.

COS_WIDTH is calculated as ceil(log2(1 + CPUID 
Fn0000_0010_EDX_x1[MAX_COS])).
RMID_WIDTH is calculated as ceil(log2(1 + CPUID 
Fn0000_000F_EBX_x0[MAX_RMID])).

However, the MSR layout provides only 15 bits for CLOSID and 31 bits for 
RMID.

It seems the best option is to expand the CLOSID field to 15 bits and 
the RMID field to 31 bits. I can make those changes.

Should we also cap num_closid at 15 bits and num_rmid at 31 bits during 
when enabling PLZA from arch side?

Thanks,
Babu

