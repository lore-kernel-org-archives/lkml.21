Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795940311;
	b=ekoVAyLbt2Ece/clnQ0XS7cpjVNwMIji6gMQebncWKT8E1m8k3VJ9arWfqMd7hx6T3zG
	 QqW/vowkSaDV4VxKIi2GfEH4brTZeoK2n7uFPUrQUbjxVnonHWro5IuufO7f8y/HZ9nKs
	 1X6wmsvZcPWPUQvQhHnfIln+NhD1SxXroWBsCx7NOcXHad+TzPvcCFE69pb3//YBCBIdM
	 7UN+3iIXXKDYRjA9dnz8wiG2nZAB0/ByWzrj0tu01d0lr0qoUkrQrLIy8AY9yYpNCAtFw
	 yef/1TEdHhe78sXhSYrQDHsHPVelGDlHJaWof8a40IWMYMLvITA0CYoEKkgDDMQl3Dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795940311;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=7LThuvAZ219TzpYwrMPiAqbpeZGoLDYdnFLXIUU4pvY=;
	b=M3BqCUU8gskTwFG6Ez5zRGGhfIUFIuXNoVlqlEny/C1tQ14SII0vw8tZ/+k3Ol05wPX3
	 w+V9E6voOhqQDFviDHLm3JnHlSZMZPcTGCSHoAn6RwEpINgRxhQiDmy8pmKoaXcD5eftk
	 eQmPOEer8Wdus2/7p58HT1VHIfZjuf/rA+xENusa2B2toKw/jr9FzaTk2OYyOsHIb+vVG
	 1gUuWFVg0Cjtx3gJq6YGW16Fntz200rm2n8QFg8FOlHHxyyxn8/jjj6TCEYfyINE9mAxZ
	 TBq6cXwuCBOFrGsj0JM8VC6nQW6nRPml+2P+FoQQZjg4cdu9zNaigWiN1wwCAOEjYvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dATzFMS7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.0
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013000.outbound.protection.outlook.com [40.93.196.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACAB2606A31C;
	Sun, 29 Nov 2026 08:18:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACAB2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=dATzFMS7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MFS00X9NcHpsO8iWFGQBXKN9I+/DXGuRo/Zh7CDs+BzPzvum+siPVYHY6cVED9bceFSxFzcxC+Fr+kUynGus3Og/6xjsro8iIxT72lptY4HgSIHuEXDsnibzJvBivgU6KFGS6svshekIYedSNOZvJ/NCde3fptqG8xiCkOSI2M0ghYRykyzzEn+7dQMYPYOwnQNM1zNXqhJ6dbACaWe8a94jYq5NKPdCPASudgahkC7UOqCg1YBlrBSNNeEZNv2vQRQg4jKXJWiXsYg2IbuVR1G8IG7+a/ckfZyMfH4S5kdE11RLfayflT/gZ0CcuQpofFz9S7X/TAVgFBtZUo28jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7LThuvAZ219TzpYwrMPiAqbpeZGoLDYdnFLXIUU4pvY=;
 b=lbYXUkIhOUi+B4En0b+oiy2RYDz0COAgToGpx1EKFLv90PvGsRjzxZP5vdsaZMbVwKm4QChALM5iRxu2J2Z1YmclS7Wt1ebf81BNoLNugTAJ8AEgGfPHjtKznsPaHbmGQ4JhFARfA05MSM+gKl6/si0EHCiB6wz2Uns2gByko6o8DMgJ+939rskEc46CcyVDz+YDSsW2W/jEqnlfvsTMOpkqUPmg+ZqGphp9DtAqPKD0andRgpR4fWJTZ1nZ6LXjlxHrQRhnmoUn2Vf2CLa+FnVNcPT1zuwP2rroaVfggc64DuAewvEgt4U72iarZpzCAV3gsK4rJKtNCRN/gPtMsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7LThuvAZ219TzpYwrMPiAqbpeZGoLDYdnFLXIUU4pvY=;
 b=dATzFMS7GM/q72NZZ4ysO60iMoI4vPfhGtE96FpQfVVoFik1sJ2qJCZPA0nH5AWy41iybQLONaXeR2gDbu4k6RhC1/eOMhID0XyJe5HAP2VqxsQyDqiSsJzo8cLVzoFSwV4rDoy9VrAYwn1YY4aKO2dKmzcAOKUf9NufGmGvx1ay9bLBPrpuYnRrKVzFAn8M8WSbEWpGvKA7YNCctz0FdH5D1+W7yOeZMaALdu+lDe9ZmBrISB7NY6G/qDJt5HWSST3rj1F8eGWTd5OIjjBvr6ohgkt5SXiyLkADX7ryCgN1bv89vHAkzc3hLvOfyugrLZNjuKsohIZ1pZyZhQNhHA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by CY3PR12MB9553.namprd12.prod.outlook.com (2603:10b6:930:109::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 08:18:27 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 08:18:27 +0000
Date: Sun, 29 Nov 2026 10:18:20 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Tom <tomasbortoli@gmail.com>
Cc: netdev <netdev@vger.kernel.org>, David Miller <davem@davemloft.net>,
	dsahern@kernel.org, eric.dumazet@gmail.com, kuba@kernel.org,
	willemdebruijn.kernel@gmail.com,
	LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net] udp: don't apply socketless ICMP PMTU/redirect
 updates on end hosts
Message-ID: <20261129081820.GB536787@shredder>
References: <CAAHj5qjM7BoGKD35gVCn_XCf6ec-LKq7-5_1YMewOYfskyATjQ@mail.gmail.com>
 <20261126080401.GA540848@shredder>
 <CAAHj5qj6fcr0td6uz=8yHnnmuuf2j0_1qdL5kto4O1eHT3XCmQ@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAAHj5qj6fcr0td6uz=8yHnnmuuf2j0_1qdL5kto4O1eHT3XCmQ@mail.gmail.com>
X-ClientProxiedBy: TL2P290CA0008.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::11) To LV8PR12MB9407.namprd12.prod.outlook.com
 (2603:10b6:408:1f9::13)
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|CY3PR12MB9553:EE_
X-MS-Office365-Filtering-Correlation-Id: 46c23850-d1cd-45e1-e34c-08df4df1586e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|4143699003|261009223027099003|22082099003|18002099003|10067099003|56012099006|11063799006|261026121527099003|261026140227099003|261022075727099003|261022105027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	DvPdqUn9JqSVSguDMnbkW7BWo8vdZjlZZq2Y3UL/BbFuwWqQtpBAQsWxL/yGsuRKpId5vJdgFVfdN2RjK3N+z/jaj1via4ojXfifHNIKKRljPBrO/j9OZ0acQQiP3q3lHmlABxlYWvpoL5pyEJMiZT7M6bp/CPrlCTpccmILIRcMBVYi4fERzo9Psp2hZAUOLJJ8jAaWiQj5a20taJkfU17fK2P5NXCRjPKihiMhNcu9gj2YWXCfDWpiGKD5n6tqON21f4SuFKLog86YSayQho90Sw4tw30pM0C4nz/+BrGjCIy/+S/Z5rD1wAyOw1umwmAw2HANinOPHkiktqd0pFOr1q2mO7+uJ1QdKNOAH/c1GiWuYS5pGCRupxdRbWygt/r7GpMEBwvnWffRFcD5PFgnHujpnN3WOMFy2noh3wlQqNzBueLXGiLBlC5e+HTU+73/QqciwafJi37FPOpYmv8ZzZk22Jd+yn7gHSyu8t6Eostk/9VlxHEeLIvOgXZ5iimKAA1VtP+PszTbpPT8HO7U3/lj6vA1ZGc9iAuNwyhsPGwWGCXYeKeLl/j7CpH9Hui9eCeJXb+HIYj4AL789DTLvFRrKthr7148r9RccBaztwuAU/zAqyGUfgAcVeHYS9O1P6dt8bikHrggLvjj+mTzC0vxinCt/q0INq7LFfg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(4143699003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(11063799006)(261026121527099003)(261026140227099003)(261022075727099003)(261022105027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?7KQQX45Brhz4FgNzdghLtzATn5+J6Gtb2G5XMzMXkA2ZHEChI35yWoGxiUs8?=
 =?us-ascii?Q?kF54fc5ovSg+FFVX70Yvdfr7St/jmMMB2Xzr/0akUYE7ql+tTxSP0hLGfTfW?=
 =?us-ascii?Q?AgDOx89e+2ZCS8xy3AcyMD/VA2Q2cXWu4vRB0/TojFfgWX4lkucrhVK2iyIS?=
 =?us-ascii?Q?fcQA2/w2UG4XON8DHsWHEaAJtVOEQ78nuqF78Zi74QjM9dPG21hEK29gCdGg?=
 =?us-ascii?Q?hIHsdRZBMOROwr1gVkApWdduLvJnyI6Td0E6GV4uokLOMXNQ85JaThdx45Kc?=
 =?us-ascii?Q?wH3T6w+9cQmAa3aZGun4VDb216ppfiS+GaT0u8pIv3D+iCWDrsBmAXlXLnmb?=
 =?us-ascii?Q?NgLsw0035IEizyiaZScgfBTLZbYSR9lxFUNhrZsCreDI06LIWZj0awz6GSi/?=
 =?us-ascii?Q?Ipf5xhl4jDqdlfY2FmOEFVXEOtgyJubNnCx8y4GHwsKx7dqPUQtSl298XMwr?=
 =?us-ascii?Q?8+G3ElJlxOW5jZXBYbmRGgDEVP7GO+BrOBihq/0Ua94ehErrgPj5VpfLixsY?=
 =?us-ascii?Q?RcvGCXDrJQtm2u1Rzva2YHADLYGbtvlf8KoBODrB3Bl69AKm/UHOE6bkLIe1?=
 =?us-ascii?Q?KyYlqB867cuvdW/FsHVhAABpKMeIdvwK+Sd0XMYEhDFuGnjgo8E7+pQaCHVe?=
 =?us-ascii?Q?eFz/6UwxPFL4E3EjkPsqsdYw7AYv79P5zxM211L8dS0TXdKjDUEdWTwQTV8x?=
 =?us-ascii?Q?YeXAKvKQc8+/yZ7vKJAELYInZFHIvvshYcf1aH1hjwCD+K8eaePdxzmSKs33?=
 =?us-ascii?Q?SgoS2JCQU8b6fdEYQPH4ZviulKn6Fq3ISpFpsvqwOQ+TJiIkRuEKEuUg1LB2?=
 =?us-ascii?Q?Z7cEIxoOSwt9yUplskoAHK2Tt855h58CBNmhRakmHadELNEC/uTMRhceOD6B?=
 =?us-ascii?Q?7+Wy7LayTIreEzdaJ2fFXYH+CdmVPUZnfIcoA9Qd7eSuTQK7L2lb2jc8rMH7?=
 =?us-ascii?Q?htBqhBXcKxcpqQ5Iqx0UF9hnAHEyQdSBHVhWW/GiTGJVDB+Xj9uRY9bbVztw?=
 =?us-ascii?Q?/w7OIuMl2QBpUEa0kbrh1d2EuQ+U0AI9nTr6vjkneD+H9kOUfV7TI7hr50mX?=
 =?us-ascii?Q?8Mxao+myPY5yJNv5u4s3uFv2IIjecL9w3O3UucSLf36vxl2ZkmVsAK65R4tX?=
 =?us-ascii?Q?2PIdAMMgYaUPL9VTBSxPJulF/ZEq02zz8M2DwGlUV95RWXqmnS3paAGhjTnd?=
 =?us-ascii?Q?mZYclLA1l2tX+i2PbH+AZfmWDb0rGQVfmOgAw2tBmC17r54wa/iClpvOV2hq?=
 =?us-ascii?Q?5kfpqUXU6Pmvdx9luUVmZluT1MpeIm93CI7moDiTU+FCnbQMsyt56vidAkg8?=
 =?us-ascii?Q?dpYa3bzrLeERmFw4ViXbtlVNyOgbz0pjxG4tXox63MZ4Wsk2cH4rv664CL/r?=
 =?us-ascii?Q?6Hbm7V7lTh8A2o+ABPi08kwn34fV5FwiO6pVkhiPWt/zf9bd6pxiUEd4lVNY?=
 =?us-ascii?Q?d3YIlXjkBipGfYMiwqbTQFX/vrYFeLZLm1rSkZsYBDvsCHZ89bbczSfdgV8o?=
 =?us-ascii?Q?j+TP+TeDoAGYlIGpLX3ltutlYISF7v4xWXmaMXmPEKxOVHt7zZtHp1cC2xy2?=
 =?us-ascii?Q?O6UI/EDS5Bb2A5Uvu5DygpIkMvRWy3CupgCNe0wHc5195ImGZUyHKVMLFuew?=
 =?us-ascii?Q?ghzki9tYaf7nWj6YRDnknqTuvRTrrTPKhoagt7vnPKsIqceaZFbdTSb9TrgM?=
 =?us-ascii?Q?RfpA8ScP8zNrRZ+hJ2nMdOA7BFMjrJtVudZKHvogkDOV7F1t?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 46c23850-d1cd-45e1-e34c-08df4df1586e
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 08:18:27.6747
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4jZzxtCiwKpm2yWWw50RnIvL+7usjiqELWhyYXLJbxk+eRC29ZX7jsFSWl0wbGAy23yCGvMntjx9xVns5q2zNQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY3PR12MB9553

On Sat, Nov 28, 2026 at 01:54:20PM +0100, Tom wrote:
> How could an off-path attacker probe the FNHE cache to discover the
> ephemeral port of a connected UDP socket?  Prior to ac76cab and
>  ac76cab50e89.

The original attack is described here:

https://dl.acm.org/doi/pdf/10.1145/3460120.3486219

And it was mitigated using:

https://lore.kernel.org/netdev/20210829221615.2057201-1-eric.dumazet@gmail.com/

But this mitigation was proved to be insufficient.
