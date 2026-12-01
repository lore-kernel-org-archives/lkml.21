Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796139237;
	b=zW6FxvQ1Zue1TApR/JqWR49FibZp9Cv4ofrVUGc/60TkHAecyCjHn4r1P9ZF0usnIWan
	 Y8Yd66yWdKyS2CkT2lWCSIYVKqyICtrKM4zqocCy+PlI7F1H4zI0g09CDDV0JQw8gjnad
	 fDfwiVuDHzAutAMUb9ib/p+qyD0XYqsQ6RK1s0LMVi7G4+UpYWzz+0PekTRxdSv5tpuQu
	 z2d/eKaRAqnpiNMmvlI2odkWHywZ9aNR/1DpHEEvCHGauxHrzMByyY9uQDFhljE+gjBZa
	 z+3Vz1KfZzAEakKV1dQLttJqEzc9TGt5MWPr9Vrh5udwARin1ESdDwB/v2YZqkh6bpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139237;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=E5hw0pmH2aJwh5qVJ3euqSPeFmGQNPyUKS640v2nYJM=;
	b=BTFjlaV6/QSXEU2CqS5gO9UE3JbNuReE9YdiWZusa5MgTFIK4CmM5snesInYqTLV1qIV
	 fxee2aKEVZSjXx5P6LH+MILyRwFKmZjWKWL7Q5KBnuX+iNQFPOJCjETlFNdxOqHKAG2+f
	 ZRl+1DJ7onB53XASGfFvcXg97/xuR+0MZ2Z6A0QwmPN2OSk1aICirf8gg725IV42cqwJy
	 pmROqz1ISzmnfqw3x6oxCcV9XIlsxBf2eR+BRbF0t4GvOUua/UMbaRM/BrYQC3062PA+e
	 CfVWBpOcnDJ4IpMDE6O74d2fB2IMf70eOUFYr/xI9KexDZo3kmXfI3YwNBg2DzlL8Jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KioygV+n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.31
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010031.outbound.protection.outlook.com [52.101.85.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E55C2606A332
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 15:33:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E55C2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=KioygV+n
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bh7feUpOjKmHWHzhY3rpJTuBfUler9WseEQUP/Hh0qASzZMNbuQYykQOjrlFaCrUYgPmKuyOS8q0O7sPSfU8fZTPgRkqsoraFy6ia8ksv2R7P6c32BG/0A3PIXkQbzhK4+7JEUKuS8BssP+oDtPNzVYk5Uaz5a3TNHo0gInyRyugRY60tsr6nleu+S12t7q83ZhS3clAaDpDNXLXcmy/8eex4lYj1TQ9trx47o7+dkgZBtWdgtHs6pxFmx0c6hv0NitGkQ3f7ezIpOpZD6WO5NYeQF3DlbEtn6nY2oBE5U9N1Up0UBihIHf9daf/WZAQX7Mly0d3QV5aThPE71JNHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E5hw0pmH2aJwh5qVJ3euqSPeFmGQNPyUKS640v2nYJM=;
 b=eY3KqloGSxDfcLdK5iUCsuJUmh5rHUOz3eHdCgUJed4xVQXTBNHm1fLI1siSGh74O2B1gEtHYehftNIHG+LJ+r72L9FJPB0dff2YDg70c5RMGhl7+s0FuqyKcnWdUJWqR0glllVz6u+JM2LuwQ2L2kc4HmB5NJAjLJp69t/3zyLX7I5C8kaOUGJpcE3cvUFGqQDVrNNVcq2sxrvdLXjzz+AAk+6RvhHF+QVl6lqhTkG1KF5AO3Twg3CTBuzpucNyKZU2j7OLwfmqaKuMghYTiJD3rhwDv5idYhFUoGK31GlgsOeyAzlFO/zIw3f9YtXAYzesgPHapxjGVpK4k1l+SQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E5hw0pmH2aJwh5qVJ3euqSPeFmGQNPyUKS640v2nYJM=;
 b=KioygV+npm+WFkkODUyM+uGmLiLauwkAjNUAZP5hVlibw4EZ8yTumj2cHdtbYUD6bGneMPlMm91nWDI2LQAzQlwaVvI9F9RWl6jiFLcS5G0YXngQDfhQmbJurKAiYbsveFKczwgcz8Tb8qgAGREFlfP2Uq9OZ9dlN2CXEgB+iuE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from IA4PR12MB996427.namprd12.prod.outlook.com
 (2603:10b6:207:12a::5) by DM6PR12MB4153.namprd12.prod.outlook.com
 (2603:10b6:5:212::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Tue, 1 Dec 2026
 15:33:52 +0000
Received: from IA4PR12MB996427.namprd12.prod.outlook.com
 ([fe80::9da7:3603:64b:337f]) by IA4PR12MB996427.namprd12.prod.outlook.com
 ([fe80::9da7:3603:64b:337f%4]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 15:33:51 +0000
Message-ID: <8bb0958a-8a42-4ae5-a6ca-c5146f0ccaf1@amd.com>
Date: Tue, 1 Dec 2026 16:33:39 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/5] drivers: firmware: xilinx: Split ZynqMP firmware
 driver into modular components
To: Jay Buddhabhatti <jay.buddhabhatti@amd.com>
Cc: Ronak Jain <ronak.jain@amd.com>, Aravind Thokala
 <Aravind.Thokala@amd.com>, Harsh Jain <h.jain@amd.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 git@amd.com
References: <20261127114839.1428778-1-jay.buddhabhatti@amd.com>
Content-Language: en-US
From: Michal Simek <michal.simek@amd.com>
Autocrypt: addr=michal.simek@amd.com; keydata=
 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
 mpwx1d8=
In-Reply-To: <20261127114839.1428778-1-jay.buddhabhatti@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VIUP296CA0035.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:34d::14) To IA4PR12MB996427.namprd12.prod.outlook.com
 (2603:10b6:207:12a::5)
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
X-MS-TrafficTypeDiagnostic: IA4PR12MB996427:EE_|DM6PR12MB4153:EE_
X-MS-Office365-Filtering-Correlation-Id: 2bbf9df7-f7c7-4529-ace4-08df4fc08061
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|6133799003|22082099003|18002099003|11063799006|261021121427099003|260925022911599003|56012099006|260925021311599003|260925021911599003|261102123227099003|10067099003|261026130827099003|261022115727099003|261021123027099003|261021130227099003|261028144727099003|261026140227099003|261022113327099003|261022075727099003|261026121527099003|261021135927099003|261009223027099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	W7FZkfF+7K4GCrQNsCQu3qyNEGnvNDElQC9W0/ubyiZhPS4oec0ZIoBv/xp4BaUinDBiucwLPG40DjtWizQybF3y83js0IEn66mM6nWqsrWqfeyowcCv6sjDHkRHh9N9itg/z2q0XDuj40xiC8Tcp98RDedRn8vhzYRabPo2W1mYUzfsEbmIsR9RuOPlC8uWni9OGaAuHopSi+xeDbvyPVd1OsIN0a6SgONOqbt46dbMmtXfuZs8mQRXPJOFj/J2u991DOXPzYMPLXlWAWD+f/yKIke4c7/IPzAdcsiLPMePofPggt0e8bZk9bdwMApFdC1CzoBqxQsEIsbwF6TLdFYuATpbP42DutBRE1iSzSg72KdWaTWZStiDgSvXQlfFlpccGeViB28+pDS1pjzIJuA6r5wpgssrDwk0GVbeGejMgQlbhxf1xiZDpASGq2jBJpuXBb2onbmPllhzL5DwGn0R3lZQdJUa1SMVrIW44t0y290Ef5mKj/eRO8FDSuD/bvWtzsYlYLkA9XgD6vnRDePCuSo+5f0fl067N+U+hbfht1e+B1na+nTluTj/k3yrinXOyZHaso4O5KZycvUzR4FRh726i2Rkw9jJZJYwc0roNikv7B+DhcVVEiv9sfJX
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR12MB996427.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(6133799003)(22082099003)(18002099003)(11063799006)(261021121427099003)(260925022911599003)(56012099006)(260925021311599003)(260925021911599003)(261102123227099003)(10067099003)(261026130827099003)(261022115727099003)(261021123027099003)(261021130227099003)(261028144727099003)(261026140227099003)(261022113327099003)(261022075727099003)(261026121527099003)(261021135927099003)(261009223027099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RmZhc0ZuWVk1YzcxVzJ0NzFuNHdUL1IvcDF3dlJOc0JCa3ZGaFVPL1FhRjZS?=
 =?utf-8?B?RDRiWnlOZUVnOUUyUDkxeno5V1BOZklXb0pDRXE0RTQyZ2xrWmx3OTQ2MTRl?=
 =?utf-8?B?SXFibzRmKzhzejY5Smd3Y21NemJUV1lmMnlzRTU1TGppYlREalhYbkxOcFNW?=
 =?utf-8?B?Wjg3K0kvRTBEZzI2VzlEdW5icGNoRGJ6dURmekRMQ2tUS1pqVmxycXFsVmt2?=
 =?utf-8?B?YzlYbGpjSnR4QnFsWEMxRFRobzNZWFp3alZ6OHVhWHlYb24wWXBzWWVLRUZn?=
 =?utf-8?B?UTVYYUNHV1ZBZTgzYXVSclZQYnhWajlPV2lkZHcwalNjT1pXS256VE1WR2Fx?=
 =?utf-8?B?MVdPMEhtU05ZMWdQaExxV2pLTE1UT2ZpMnh4OHJzRmpzWU0zenV1L3h1bmhX?=
 =?utf-8?B?cWJadEZzNDlMaVJrRE5Kbm50OC9Lb3FZcWNSNFF1SkRwaXFVQXQ4eW5UV3l0?=
 =?utf-8?B?NGk2OElNbnFTdmx4am1hYUhWZTlLTEYyOXlTQzlWUTYrZEVhOGpMOVAzZ1Uz?=
 =?utf-8?B?aWk0VVhoTkRUemIvU2lYdVBYR2xxOEROVnRpVnBvbkNtWWJOTzZFRmNRb2Fq?=
 =?utf-8?B?NDB6TndBL0huc2xGQmZiRmdOaG9PVGxpV0NxbHVQQitvZ2lVL3d5b3dnOUt4?=
 =?utf-8?B?NzlEMzl5Zlh2emF4NWxJSDhRekFablQvM3NUQnlaeEp0ZHc0cW9ocWl6ZXpi?=
 =?utf-8?B?ektxRGg2SzhDeUZqdFlKNjJjTXZRVHNPc2ZEQ1hiMlNkVFl3WE5NWURvQVM4?=
 =?utf-8?B?bUZZNktEWUY4Vlp6L0IvN25OSDNvbEFuVlNldEIyLzJNQ3dKZHNrTnVHeW93?=
 =?utf-8?B?dmFrM09TcFVKMmhIMm53Y0Y2aVNkOHh0dXEwWEUrSXRjL2tIZ1A4YVlkNTJq?=
 =?utf-8?B?R3RXdnladzc5SVpDVVQxYng2K0J1RktaL3pnVU5lZ0RiQ3BTL2ZyRXJqY0Ux?=
 =?utf-8?B?T2Q0RXZKYm9pRTlJMWM1SGE0cGk2MGRETlRCZVBYYm9KYi9uZmp1U0RpUFFt?=
 =?utf-8?B?b3FMVGk2NlZWYTJJRkF1QU5ZS0VEK1dYT3RUM0JiZ2hpc3YrNjBnZisvNG5Y?=
 =?utf-8?B?VzYzazVDK2lSdXgzUmMxYmdtLy9zWkc5ditvRE1hMnJxQmtxTTA0KyttaEdW?=
 =?utf-8?B?ZG50WVFrc0oxeXg1MmFPN0pWdVhZNG9Pd3RwQTlaUEZlUjcrdUlIZytUM3d6?=
 =?utf-8?B?SytyYmdPMExER3hPZDgvcmNtRHFMTWh5Q0ViSzdVQmF6bHhOeFhOTlJDZWt4?=
 =?utf-8?B?TlBsNjRYWmNHVkR1UVlyVXp3QnZOMEZGMHVLQTltQzhZZm9qQkxsdnNJZ1ZD?=
 =?utf-8?B?N0xzT0NTMGV2cmN4ZjZsSjZYU29YcWdMaVdBVlYrMFBIcGdqRldoRGxkMmh1?=
 =?utf-8?B?OWxtU1RycVk2V1pnc0JReTRVY1Y0TWd2T3hlQUhPS3NnUitLOTVYVUFZZ3Jp?=
 =?utf-8?B?OEQ4cUh6ZUw3cnpMTXRNQXFuUXowZFlhanpaVWFQZUNWMml0Y3VRUWFMeUt6?=
 =?utf-8?B?cXYyOEJqMWZKUWFkdXZvTEhOOUxmZ04xLzJCSXBzYnZUUU9MNnJ0ZDJUVkxn?=
 =?utf-8?B?NDZrWE1GcHpGait6WGdoTTV2S0VkUVhNMmpKd0RHS3ZYNHV3OUx2S0J4eFEv?=
 =?utf-8?B?MVZhU1NVUUs5b24wcUdBS2RkQVpLSGhoNzI1MUJ5dHhMQW9JbE1JY2FFK2JP?=
 =?utf-8?B?Vnk4NGdyOHdQOEFDZXNjbDlrTmVvdnJ1MW83MlU2akFoTFhuMG1idDNhamdm?=
 =?utf-8?B?NlhLekxCSFRWaklIdzlLS2NQV05jczErZWdwSkFjd0hZRW9YL2EydFc1QjhB?=
 =?utf-8?B?RFdLK0FqcGV0M2ZkcHpNNEcxTXhwM3JEMGpHdVpWZjhLbm1BYVJxQjZZVFhF?=
 =?utf-8?B?b1RoMnltU2RXU0grZE1KYUJnRm1RTlR5YXN0eEFoelRoZjZDSVZxbE51TzhV?=
 =?utf-8?B?K3hvVTdFUmpITGhXRGc1emJVSENRQjFZUFFMTmUzLyswVkZpUzdsd3NuUlJF?=
 =?utf-8?B?TVduUVlGdjFjMlNWTTBPdHlCTFVOV0pxREswNVNleEs1cVUxNllYa2tiKy9a?=
 =?utf-8?B?dzVXc1FiT1pQODBGWGprb3RXUDc4dlYwZ1AvODNYTkNIcUpjbmVQVUltamFT?=
 =?utf-8?B?VytMQ1Y4THFucm0yZHFibGpDV2Q3Mm9mOXp2NTc1TUl5K2xNSXRNTkoycmtl?=
 =?utf-8?B?V1BGWm8vTytuWnQvbWNLRVpOdXNIOFJkTWtTUjIxcVlKMnMza2FlVnprbExi?=
 =?utf-8?B?S0pCQlpOd2Z4dmNyK2hUNmJaQ0NnVVZpQVFzbjZNNUIxU0FtT2NjandZa3hE?=
 =?utf-8?B?SjI3Nm12SGxDQ082SUc5anF3MTQrMHpibTkreFUzWmVJNm0yeGttdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2bbf9df7-f7c7-4529-ace4-08df4fc08061
X-MS-Exchange-CrossTenant-AuthSource: IA4PR12MB996427.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 15:33:51.8060
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +7IDmTkpnUhyoKUOiTEyN5clJncW5BWObjQGVx8Hh/gWcQ7rAsKIyiuTpMDsVQ7q
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4153



On 11/27/26 12:48, Jay Buddhabhatti wrote:
> Split the ZynqMP firmware driver into focused modules to improve
> maintainability and clarify ownership of each firmware interface. The
> driver mixes platform core infrastructure, PM EEMI APIs, PDI loading,
> FPGA management, and NVM access in one large file.
> 
> This series applies on top of "firmware: xilinx: cleanups and debugfs
> fixes":
> https://lore.kernel.org/all/cover.1795094242.git.michal.simek@amd.com/
> 
> Split the driver incrementally and keep each patch reviewable:
> 
>    - Move PDI library APIs into zynqmp-pdi.c with a dedicated header.
>    - Move FPGA library APIs into zynqmp-fpga.c with a dedicated header.
>    - Move NVM library APIs into zynqmp-nvm.c with a dedicated header.
>    - Localize the firmware version caches.
>    - Split core platform/SMC infrastructure (zynqmp-core.c) from PM EEMI
>      APIs (zynqmp-pm.c).
> 
> Jay Buddhabhatti (1):
>    drivers: firmware: xilinx: Localize firmware version caches
> 
> Ronak Jain (4):
>    drivers: firmware: xilinx: Relocate PDI library APIs to new file
>    drivers: firmware: xilinx: Relocate FPGA library APIs to new file
>    drivers: firmware: xilinx: Relocate NVM library APIs to new file
>    drivers: firmware: xilinx: Split PM EEMI and core APIs in firmware
> 
>   MAINTAINERS                                   |  28 +
>   drivers/firmware/xilinx/Makefile              |   4 +-
>   drivers/firmware/xilinx/zynqmp-core.c         | 797 +++++++++++++++
>   drivers/firmware/xilinx/zynqmp-debug.h        |  20 +
>   drivers/firmware/xilinx/zynqmp-fpga.c         |  89 ++
>   drivers/firmware/xilinx/zynqmp-nvm.c          |  35 +
>   drivers/firmware/xilinx/zynqmp-pdi.c          |  27 +
>   .../firmware/xilinx/{zynqmp.c => zynqmp-pm.c} | 937 +-----------------
>   include/linux/firmware/xlnx-zynqmp-fpga.h     |  55 +
>   include/linux/firmware/xlnx-zynqmp-nvm.h      |  28 +
>   include/linux/firmware/xlnx-zynqmp-pdi.h      |  34 +
>   include/linux/firmware/xlnx-zynqmp.h          |  52 +-
>   12 files changed, 1134 insertions(+), 972 deletions(-)
>   create mode 100644 drivers/firmware/xilinx/zynqmp-core.c
>   create mode 100644 drivers/firmware/xilinx/zynqmp-fpga.c
>   create mode 100644 drivers/firmware/xilinx/zynqmp-nvm.c
>   create mode 100644 drivers/firmware/xilinx/zynqmp-pdi.c
>   rename drivers/firmware/xilinx/{zynqmp.c => zynqmp-pm.c} (63%)
>   create mode 100644 include/linux/firmware/xlnx-zynqmp-fpga.h
>   create mode 100644 include/linux/firmware/xlnx-zynqmp-nvm.h
>   create mode 100644 include/linux/firmware/xlnx-zynqmp-pdi.h
> 

Applied.
M
