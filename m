Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797155625;
	b=uuu+IpUOyUrU0ebRlzfo/6XUsR1HDq7ENC2ZUvskEEXjqRtZfwIvKmMlU6QON488Sehz
	 c8mk5GXHiIN3119K7z2n8ULDMT4jI7ce/AjhFwmEFKzVQwzjAe7mLNnzJubqdsPAglbRG
	 eTxvIl748c+N3NJem4NC3TP9hDQT1tV2WgRjOvUZZ5GsXu09J7CkzzggwH95v84yMuJxR
	 psrJ8Qf0Lpv4adzn+G/Ic7njIb3BHYTv13Df+muikZZ4Lqp2H7ypHXfUF9XECsI3OKaEq
	 fTAqnpj9zJBD9S6Yj+G0m4EYJLVbJgaEhfiG2N8pfE4lkmHVxsw4aufLIPWD5rfVMKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155625;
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
	bh=OtbhMg5bwE0E6eJZZrvbEOs9gWdpw85NsINw73kPxV8=;
	b=nTzw4Bsll0+AvTwi6hszy5AARAYrJ/SVcr/En3VBS8qzdcvMxks8/5x250DPNuNjBob8
	 GcVDZrU3jbjPaC7yZrrHTtSoX65Q8ux+SkfAyd7CdIvQdIhFsn6HDOyr/AhVdA/86EVcm
	 nFzMTS6jfZdm3nUP2KPkh1y9IVv4pPbxxnNFnAcJBIA4LK+tQWYbCy4bZq7+rYXUHfZhw
	 //BshD/IXGcA6zGJQY0s3yGuq5xrCoB6+hHV2B1t/qsUOOlMwMNnwVRn3+qN4U4ndcK9r
	 r6Zm+RUN6/MtHD8jsnW62JCEpz5HUJPQ1rZeKGqXFdrY8q096rzpuIEKnyq26Bk4Fxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VU1xDiBf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.42
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010042.outbound.protection.outlook.com [40.93.198.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C272A606A331;
	Sun, 13 Dec 2026 09:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C272A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VU1xDiBf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gifn+4kvJyxCgpEpNyNKkaE99YE6x0eUl3UfasutZnM3c5zZVKf73ptIu7eYJkKo2RKlJ6rU/K6r1v4UZfEkFQsMdLSyDH7JsTophhnWFncDTTonnYE9yRlmwTtaQxXOGdhC5q+Jmryh/bMNGMqv8s8eij/B61n1gChvn7jYRR25IjP/Hkgdq3yEXcpMK6MQwUN3KX+8DIoaXXdu3Omegr2dMU5NwRJd0n7EW25MB9XK2b/xst3c33+vJk/xjRNoj0OVATfOZ+P2CHZAIEgieFcspfCpCdGMUkfoDlcLsJxZ6JzqrG2hUaxqOLLSkZkHSokfQKR4FG5qpw/AQug55w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OtbhMg5bwE0E6eJZZrvbEOs9gWdpw85NsINw73kPxV8=;
 b=i9in1+wKxucM716H5VuzfXHvJlcPtYkAr7LTT+UK8ziohC8pl3P0BvO+HoeLobgnr7nVY05eqAVpT4RWZPufHRD2twFkYBNmkwecWlxzvvgipKxhZCVWRmFuel2HLw66cQAOwDDIW4u7X3JLEDvoYYVmlswyJrVe3PtbJbtyNkRMhS5GbUhuu9YxSzEBY53rZOEVOIcnv2IdPxScNRR1+3rX7rH5kikWgq42axCuSYIIBv8NBvuW9lMFraChxUjH8f5/zx1LTjnQXqcLFFtQJwo7NtibJS5bNTKGw/7HXndinKwcqZe5/5BJ8fIqV23mskO3k/21lIc0WUyRfHt1CQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OtbhMg5bwE0E6eJZZrvbEOs9gWdpw85NsINw73kPxV8=;
 b=VU1xDiBfQ33vwkH8ecj2RFt2cCJkepz23r+NgVlpGdWlq9NEQGc+v7N0FKB6HMYGtuesxEwa505/QxhRO3meJkTIlJMSp6VRPwP1hGiwvnEsperO5hZ/+m9sg+cudy8VF0RC4Yofo5bbYPeg+uR7ZV63OOq8Xc57rYvJDVudioRiDHs4/kK5Y/u8J0YJv0JMM3hZNfYo4TWzIFZqUWNcJJo2kFz1MlyfRQBMRbEDDwDCse9vJLw4nVpmTMbAiLUQu6G0PLc9JXkmRxDHaJ4HzagtbaBOu81e+M0bl/n4RWCwG2JSCqC1BG4+AY1yhppS4w/3EvwVgjhY6XTdGy2NMA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL0PR12MB5505.namprd12.prod.outlook.com (2603:10b6:208:1ce::7)
 by SJ2PR12MB8782.namprd12.prod.outlook.com (2603:10b6:a03:4d0::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Sun, 13 Dec
 2026 09:53:40 +0000
Received: from BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21]) by BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21%5]) with mapi id 15.21.0709.014; Sun, 13 Dec 2026
 09:53:40 +0000
Message-ID: <68956e7b-b583-4ac2-ba50-088368a87213@nvidia.com>
Date: Sun, 13 Dec 2026 11:53:35 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next V4 3/5] net/mlx5: nodnic: Add TX/RX statistics
To: netdev-bot+sashiko@kernel.org, tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, cjubran@nvidia.com, gal@nvidia.com,
 linux-kernel@vger.kernel.org
References: <20261203205721.4090361-4-tariqt@nvidia.com>
 <179642074846.3146.277828236392822000@kernel.org>
Content-Language: en-US
From: Shahar Shitrit <shshitrit@nvidia.com>
In-Reply-To: <179642074846.3146.277828236392822000@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TL2P290CA0006.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:2::6)
 To BL0PR12MB5505.namprd12.prod.outlook.com (2603:10b6:208:1ce::7)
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
X-MS-Office365-Filtering-Correlation-Id: d6b8993e-bcb5-49b4-de77-08df58fef758
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|4143699003|56012099006|6133799003|22082099003|18002099003|261026140227099003|261028144727099003|261021121427099003|261022075727099003|261009223027099003|261022105027099003|261021135927099003|261102123227099003|10067099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	WljOHGa6R6TOAuTKObVLPJzlmZFGBhSAqvpMsGeKuKxItuRjuSS62kqqaAm7AgEkJcBQZBgH4ast/PCuHhqGn3EaSOZjjIy7rrzI2sX1vkezVcbNStkvKcqvr4cqQwGyPs+Yfa1F47Yvr7qGFsqHDA3ts/3VjfHp0RcRWWW4vo+bEdjmNev41eVtyA51E8A9U7xxE1g/AwKOHD76DLPG1/UW+QUiggqF2ZeKs+gr+ORMuMOMY9rU0lh3O4+dIRzexASdXQ+1za1v/5FNF4B15B9PXs/54N87NLziXhbvaMcFU4RoWgtybX5Ov9oST70eNrLIeqYFw7kv/NtrwTSsOFmj0GW+rlGAA7wzEANEM1QogZx0sOHAr2q1pJ2HYQH6SL0EUoEWRTyohy/0W0JjOq/OCtcvgJWONOBj53Z4FpqIt+GRTZm0HOG3aZ4zuNLBWIos+anSRe37ifIcjJwgxPP3UGreyJz7411mfMZtij/uRHlPVdxcbWImkfX2EtPxiXxPe30efHun5+EtGD0ssqzCWW6qMZro94iA93r8YKrYxJON4yOnusv5qKUXFER+XgJTm5YDAGNbPBgjyDDnU+QO/5iJ6/0MG5F+6goNk41/CoX8Z9sL2lW6/nIjqBZ0p0lzEyfUvbIK2H5+Nq3z6hmhaDCU+6f+n3wyzdPnbgU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR12MB5505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(4143699003)(56012099006)(6133799003)(22082099003)(18002099003)(261026140227099003)(261028144727099003)(261021121427099003)(261022075727099003)(261009223027099003)(261022105027099003)(261021135927099003)(261102123227099003)(10067099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eFd3bmFhSkZWaHdjaXU4VGFtbVhKTnJXR3pZSGNSQ05MZ295YWJyREZTRFEx?=
 =?utf-8?B?cmdSM2JmQkJnR210VEZUMFFKK0VkVHRScDZCaTUrSDBtQUlxeXQxRWN5alVH?=
 =?utf-8?B?Z2tuT2pLSVozQmN5YlA3ZzRJTmk1RFkwNmgzUm9pZW10UmtYQTd5REN4T28z?=
 =?utf-8?B?czNRQmJtbUJmelFEZUo1eFU4MmlXRDd3S3htYnpkUUV1aVB6NWVucWY4Qnox?=
 =?utf-8?B?OEZMcTdDWm1aSGNMRlFpR3VGb1k4S1N1RFp2WC9hL2trMi96T0lOWlVvQ2lD?=
 =?utf-8?B?djJZU0NhRFU3WTdTQXlRSWpLVzBkQVlxZGQveWVIaVlTYjlPTTNyK0tHV2pS?=
 =?utf-8?B?K1JTang3VkFDU1cxeGhKa2g5a1NXSHJzZ0t1RFBHT0MvbSs3SzRndjE1OTkz?=
 =?utf-8?B?Y0ZxaE1GMDVrWFYydlYrV2praUYyeEY1OHZOOVYvR1BaZ2dLU0Q4YmxUa2Zm?=
 =?utf-8?B?V29KbFF6L0lKeUdFTFUyekdSaDBvdDVXLzNocGNuVXBaTXhBbFU2ZWg3akt0?=
 =?utf-8?B?VXczZUN0bC82Yy9RSGV0NHlia1hQY2cvNVZJSXRHcXBBV2s4TmZzL0hya2pt?=
 =?utf-8?B?Yk8xcWJCQTBnMmhQeGU5YXhTUklCMFhsc2NsaGtzSHBJWThvcHdJeUMvSlUx?=
 =?utf-8?B?RmVnRmUxTE9neUwzVHdRYlhNdHo3KzBKQ1oxS1p1QkR3WURXUzVkQ1RXazVp?=
 =?utf-8?B?NE5mWFRwZ2RwZG1RQm80ek9GaXZCdzJCYkpUMGVQZWFTRGdxS044Y3d5bUpa?=
 =?utf-8?B?MlNkV3VqZUpWanUwNGRUNmVySGlRc2tjZ09POGZyZitGd2hWNFdWeXNwS3du?=
 =?utf-8?B?QmpPRlVTcTF4K2w5L3F6ajdKdnA5Ukk0Y1hqOGNKdk5POVZ5N2c4U2dqcFZH?=
 =?utf-8?B?L3hoWnF3NG40QVNsa0pNVnZwMGF2SUVqVE1rcDE3a0l5MExRV3hNdFlBTEQ3?=
 =?utf-8?B?TGxNeWNOL0Jaamo2REo1VVB0M09Nb0pQTWxEeU05OEFUUExoYWdLUlRkVUV0?=
 =?utf-8?B?Sm55MTdSeHhPMEljSUR3VGphU0F1c1haaTZSdFQrUWZWZkJNVmdoN2djTElx?=
 =?utf-8?B?dDJFR0Jtcm8vS2gwdGJFRWtKbEs4cDRyWG9raVMrZ1pMTXdlTm1NSnpxVnJI?=
 =?utf-8?B?TysrcGx3d2NBTjhMM21DMGVOcjE5NStveTl2QlU2WittclY5RlNjK3Y2cTNK?=
 =?utf-8?B?bE5pM1diaGFKMWt2NytBNFJlYkNmMkhvalVjUk9CcnRXUDVrc0dscVJDaHB5?=
 =?utf-8?B?TnJpa3FtTXpTbXhnNFFxeXpQT1dabDl5ZHFkMElya1cxdEdqalhudzlDV0pk?=
 =?utf-8?B?VSswVk9TUkFYY2xBR2RTRUcrTXR6VXM1ak5OcnBDY29nckZPczJ0eXpaR1lm?=
 =?utf-8?B?SUdpZ1dmekxnOG4rWGtsaG5VZlBtQnlCd0hTNHMxcU96bkJYbzhnZ25XU1BB?=
 =?utf-8?B?dUJBUGVNeTZXZklXM2VNdmZ6MThGYVpYejZuQk1QUjBhRFhyZkhBaitvbzJs?=
 =?utf-8?B?eWpjTjgzTk1ISTBVRVdBNDE3bTQ3NlRqMElEMW4zaW1pc2NFZEVjZHZJOVRa?=
 =?utf-8?B?di8wSWxBaUs3QjlMVTZtejhUc1doRWRRcjVYMlBYTVMyUHRVMHAxMGdtcHAz?=
 =?utf-8?B?cU9EdEV6eExwTGEvM0Q4S2U0WitMVnBqM0cwSC9xRTJOYXNKc1pmbnRJRTJW?=
 =?utf-8?B?ZmZEeTFQSWxBanluVmNIc3RGK2lkYkhtYzdLdHhUOHVhMUxMbStoWThJWHFy?=
 =?utf-8?B?ckhjVE9PN0Z0NmZtQXA2ZkhxTk1RbnpYWWQxdkZlSXdlalNMQ3h5bFQxeUFF?=
 =?utf-8?B?UDd3Tll2Q2VWV1cyazAxSHpiTkV3UlB3U3RLZFNyV1lwNkMrNklON3FRcnA1?=
 =?utf-8?B?NHlOYUNQeUZoVW1iK0pwOWVxbEpzaHNhcU5XOEhEZEhOYlhKZHNTQUlrek1D?=
 =?utf-8?B?aGhBT2dsY01raVY2UE45MGdiVkt4NWNjYmdmVTk2NWIyM25adHVqTVFPTTJW?=
 =?utf-8?B?K0NhK2JWZkVVWHdObXBrSkRCZkdCRTVrOHpIQkRkTDN4TVJaTzZLbVRBWTdp?=
 =?utf-8?B?TEd5ZlNYS3hIMkdyRU9JSC95TWZtSlZKc2ZzSm9oVDBPelZDMkRaOE1JODA0?=
 =?utf-8?B?RVUrN0ZWdFFSUTdnaUd4ZmkzVXV6elhhOXduVlB3eHhsQmlKS1BJb0M4UDl0?=
 =?utf-8?B?QTdORjJUTE5SZWdBVGErRWZjR1kvS3dLTGhCODAyYkVwOFU1UHkrTFZ4SXN4?=
 =?utf-8?B?bnVHUVVtT2FaVlg0RzB1VzNHUjFnRHlIT0NuRDBqUXVjSkJmdW5KN3dOTG1y?=
 =?utf-8?B?amVjMll5WkRUbkllOWJQQXYxTTFwU29BcFJCRDZqMno4UmVnVlZXQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d6b8993e-bcb5-49b4-de77-08df58fef758
X-MS-Exchange-CrossTenant-AuthSource: BL0PR12MB5505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 09:53:40.5517
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5xju18OIN2c3EiU5hXh4e+Al3NcAUD/d+tvSv4htlk8OxpCUB8TfaGhXwOsrtoG/NPRM9wF5fiAHDkdj1DJbJw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8782



On 04/12/2026 23:45, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 (1) · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] When the device reports a send error,
>   `mlx5_nodnic_handle_err_cqe()`…
> - [Low] RX accounting is incomplete.
> 
> Pre-existing issues:
> - [Medium] This problem wasn't introduced by this patch, but
>   `mlx5_nodnic_handle_recv_cqe()` (rx.c) takes `byte_count` straight…
> 
> --
> 
> net/mlx5: nodnic: Add TX/RX statistics
> 
> This commit adds u64_stats based TX and RX packet and byte counters and a
> TX drop counter to the nodnic driver. The counters are updated from the
> NAPI completion paths and from ndo_start_xmit, and are exposed through
> ndo_get_stats64.
> 
>> diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/en.c b/drivers/net/ethernet/mellanox/mlx5/nodnic/en.c
>> index 6cbdfaf7cc01d..a8f5ce5507d54 100644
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
> Should an error completion count as a successfully transmitted packet here?
> 
> mlx5_nodnic_sq_stats_inc() always increments the same packets and bytes
> counters that mlx5_nodnic_handle_send_cqe() uses for a good OPCODE_CQ_SEND
> completion. mlx5_nodnic_update_sq_stats() then reports them as tx_packets
> and tx_bytes.
> 
> Every TX WQE is posted with CE_ALWAYS in mlx5_nodnic_tx_build_wqe_ctrl():
> 
> 	ctrl->fm_ce_se = cpu_to_be32(MLX5_NODNIC_CE_ALWAYS << 2);
> 
> So each WQE produces either a SEND or a SEND_ERR CQE. Errors such as
> LOCAL_PROT_ERR or LOCAL_LENGTH_ERR land here. Once the SQ enters the error
> state, every outstanding WQE is flushed with WR_FLUSH_ERR. That could add up
> to ring.num_entries (1024) failed packets and their bytes to tx_packets and
> tx_bytes, while tx_errors and tx_dropped stay at zero.
> 
> The rtnl_link_stats64 kernel-doc in include/uapi/linux/if_link.h describes
> tx_packets as packets successfully transmitted. It says transmit problems
> belong in tx_errors. For comparison, mlx5e counts MLX5_CQE_REQ_ERR in a
> separate cqe_err counter.
> 
> Could this path skip mlx5_nodnic_sq_stats_inc()? It could instead increment
> an error counter under the NAPI syncp, reported as tx_errors (or
> tx_dropped). It would still need to call mlx5_nodnic_complete_send_wqe() for
> the unmap and free.

Replied to this one on v3. the documentation says:
tx_packets
Number of packets successfully transmitted. For hardware interfaces
counts packets which host was able to successfully hand over to the
device, which does not necessarily mean that packets had been
successfully transmitted out of the device, only that device
acknowledged it copied them out of host memory.

So current behavior is correct.


> 
>> +
>> +		mlx5_nodnic_complete_send_wqe(sq, wi, napi_budget);
>>  	} else {
>>  		struct mlx5_nodnic_rq *rq = &priv->rq;
>>  		u16 ci = wqe_counter & (rq->ring.num_entries - 1);
> 
> [ ... ]
> 
>> diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/rx.c b/drivers/net/ethernet/mellanox/mlx5/nodnic/rx.c
>> index 7736a1f24ea5b..58d6b033f5f67 100644
>> --- a/drivers/net/ethernet/mellanox/mlx5/nodnic/rx.c
>> +++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/rx.c
>> @@ -140,6 +140,11 @@ void mlx5_nodnic_handle_recv_cqe(struct mlx5_nodnic_cq *cq,
>>  
>>  	page_pool_dma_sync_for_cpu(rq->page_pool, page, 0, byte_count);
>>  
>> +	u64_stats_update_begin(&priv->rq_stats.syncp);
>> +	u64_stats_inc(&priv->rq_stats.packets);
>> +	u64_stats_add(&priv->rq_stats.bytes, byte_count);
> 
> [Severity: Medium]
> This isn't a bug introduced by this patch, but byte_count comes straight
> from the device-written CQE and is never checked against the posted buffer
> size:
> 
> 	u32 byte_count = be32_to_cpu(cqe->byte_cnt);
> 
> mlx5_nodnic_rq_post_one() posts each RX buffer with:
> 
> 	wqe->byte_count = cpu_to_be32(MLX5_NODNIC_HW_MTU);
> 
> Later in mlx5_nodnic_handle_recv_cqe() the value is used directly:
> 
> 	skb_reserve(skb, MLX5_NODNIC_SKB_HEADROOM_BYTES);
> 	skb_put(skb, byte_count);
> 
> If faulty firmware reports a byte_cnt larger than the remaining tailroom,
> could skb_put() hit skb_over_panic()? For values between
> MLX5_NODNIC_HW_MTU and the tailroom, could stale page_pool contents end up
> in the skb?
> 
> A correctly working device should not report more than the posted length.
> The unchecked skb_put() came from the earlier commit "net/mlx5: nodnic:
> Implement data path". This patch only adds rx_bytes as another consumer of
> the value.
> 
> Would it be worth checking byte_count against MLX5_NODNIC_HW_MTU?

FW is trusted so it's OK. We keep this as is. MLX5e does the same.
> 
>> +	u64_stats_update_end(&priv->rq_stats.syncp);
>> +
>>  	skb = napi_build_skb(page_address(page), PAGE_SIZE);
>>  	if (unlikely(!skb))
>>  		goto err_recycle;
> 
> [Severity: Low]
> This isn't really a bug, but should RX drops and errors be counted as well?
> 
> Counting rx_packets before napi_build_skb() is fine. The if_link.h
> kernel-doc allows rx_packets to include packets the driver dropped. But
> when napi_build_skb() fails, the frame is recycled through err_recycle and
> mlx5_nodnic_release_rx_wqe(), and no drop counter is incremented.
> 
> The same goes for OPCODE_CQ_RECV_ERR completions. They take the else branch
> of mlx5_nodnic_handle_err_cqe(), which only calls
> mlx5_nodnic_release_rx_wqe().
> 
> struct mlx5_nodnic_rq_stats has no dropped or errors field, so
> mlx5_nodnic_get_stats64() never fills rx_dropped or rx_errors.
> 
> Would it make sense to add these alongside the new TX drop counter?
> 
> [ ... ]
> 

