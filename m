Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796747325;
	b=OJFGLgTgSnc9KM45bWEhsKZsxv98O58qVGqZXp9MYKmPPCwBAJdssYvHWK6YMlFThWg2
	 dl4Lxezjrw3PahErW7kW99LKGHFeQOix5YqOhrogr9qY9Z6RkqREBBQJ3+GA8awVOJU6V
	 X66hTTV2mUdrdEPQMz6KbtGaKJikbRT1sWHg54uRTef+pBtuqEDOv6NSr5OD55dpuygAx
	 uF09M/MzU5IZLrDEiU5l/El6ImjYuBY8XAxLdyY6k/AIoIn3VN/53aYHIBLm44wnVT5yM
	 nubx9sIMM1acowsW69m7RIFohl3auOQTAbWJkbhcCtZp7hDe211llcq6qZjetTkoIFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747325;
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
	bh=bher4hawUwMJv2d7ZteQ5Dm1zoo7Abl0Cnn8RGXnx7w=;
	b=dL2NGTMBwk6dSHgQH1UHXJt0Ku6KKrldyYjrErYuvIw5yCKjODM7yVEx4Ye8zCL6b7Fh
	 FKIr3CmSIb6fHO/8/sYTD3x4gSG70YnWT87fhjcH6uovaMkgDbR6ywGoFe9m7SdjIToFd
	 K0KZmqK8qHNpC/+1mq5RVsfxfQ1QDOUO4C7f5Z5eREJxdV1uvQfsOLZNvpP0kDcqyYP/2
	 Jkz/oOS2LmNhbX1TU1BXIwBCmvZ2XgXDzu1T59cslfCaNJ5tnm14E3xemYpWk+++4bIFZ
	 hla1p1ODcyz9Eaqcyu2WRepwWqTyRDf8mrwWQGGpNriuVsUOMkw9kjZf6DxyidU6A3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=K7XlpHNd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.65
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011065.outbound.protection.outlook.com [40.93.194.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0803E606A31D;
	Tue,  8 Dec 2026 16:28:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0803E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=K7XlpHNd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ba+OPKki3C4Rki/Gw4xdDlsEMrHfX/cCVqoyBMoRpZJfBlxZrGud7ETUR/dI52VPavbefMhW0GsEzh9d+XN6hL8VuQSn1CGZBm6nNrm1S0T98uKkjZvNzmlppOCH+L4ziDHFyWeWsZojXG6fnfDTRodVEBCVs5gB4hqZvxzVdLqFDgFwM/8MboXFwteVxxs/YiT+L9vOXIg3P3QVxZD+HtV1SifkqHHmVpx204cQiPpIbMATlNjTnTCEMyL20gZpxs+alrBj2S5KyhZVBrH1SqQwc5BS24y5KChwP8jmDqRwE3yp7308hmQaxlis+BMuX3lrvSC6Rh1bOsdz9a04yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bher4hawUwMJv2d7ZteQ5Dm1zoo7Abl0Cnn8RGXnx7w=;
 b=BlFX0eiUz2q0rVC4ao//fCitcBQs3pplN+45q20/KPXXIDkM1HnYhaOKH2w9MRA7b+TMdNf3bKUj+V9gVPM1K56subk973BwWKE3xvPgeHaIZoifpXsGY7p/NP6P02mbVMN9VZ0S5eEn8E6ylbDMwvNSN3SU0Weq7JeZ4KVkm9I0tdiEEoofTCwmweIp26N05S9BcZ2Ad69cgwrCpRzIPXSdweNmxlWEFLrpY1rWCx3+JcLQrVCzYhM+wMYHXWO+1JyoUAovVi8sLS8q60jgzlthESzHhlCGkCj6av6GWBpWU6DUI6jMRTy4GE72gXFke/UImCehugRG2UbxND7NDg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bher4hawUwMJv2d7ZteQ5Dm1zoo7Abl0Cnn8RGXnx7w=;
 b=K7XlpHNdg8TJHZjSkWjRQUlKHpzGI5GOYaUFspBFK/LYMfZFXVso2vh3MzTDujs5yf672ppyEmLDKGk5xas/x9u59yXi2gM+8FBGZkPGevZrPWsAZpBE3tM1FfJ73Ri2h1ATN29sK80DFNHbit+GkX+zTAoSz8NkCuaVuBsOD6tvtJbAt/7ySup46QOa+kmO+jEl2QMf8RhiJUWj9DEg+PDb4onpAqgJkpkhsO5yhG4Ljbok9vYYWB+6Wi99AQ+0JcKbRUGnzoWxR7UJj1v+XJ/h11Jy14BakYtfq5WLK0bTjmjSthZJNeAFg+n0luTpq7Pa9X2To1q7BOkg+7yvPQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by DS7PR12MB6239.namprd12.prod.outlook.com (2603:10b6:8:95::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 16:28:34 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 16:28:33 +0000
Date: Tue, 8 Dec 2026 18:28:26 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Praneeth Balasubramanian <praneethb2002@gmail.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, David Ahern <dsahern@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 0/2] ipmr, ip6mr: Take mrt_lock when filling the
 output list of a new MFC entry
Message-ID: <20261208162826.GA1216971@shredder>
References: <20261204184841.1686426-1-praneethb2002@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204184841.1686426-1-praneethb2002@gmail.com>
X-ClientProxiedBy: TL2P290CA0007.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:2::9)
 To LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|DS7PR12MB6239:EE_
X-MS-Office365-Filtering-Correlation-Id: 6bde1550-e3a3-463b-cd8f-08df55484d82
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|22082099003|18002099003|10067099003|56012099006|261026121527099003|261102123227099003|261021123027099003|261021121427099003|261022075727099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	mg8sGsFPrPvgjgkKvpiF2fwCEnMicr1egXcyvOYQWqNIpuECbTI8bDOFkTkyeS088zI10rDweKaq+mag9PveOPtnTdtgSmzxmQvN1lpfEwlL3DGcCQ4sGzCbHzneNYBrhThxEc2+wxq1QhhuI4ZFkgF1LuFbOwv0t1LX2fuGVz2Jw2AOcAzXt9dv9bV2bLHE8wNqLCVxshPNKgcqiOqnVDubKjRbIimydcNFpx8WdShv88fY58Qqhna4PJIJ8RMPPx6m0Fe2dG5ZGpxWrnRI4ZzjEAGtxKxsDURCMBcocTtR75SKVTUdI+l/ZIIUUYAf2pK/BcFNme/owZRAWt5zLPyBJccxd9d7uuAiqTkD5GKtkAkE7rtMCCw32MVshMRM/SHgcCjaJ6gvC5KCULs5mljGO6F8dBwOi9WywcTMi2XExntZUv7c+b0CYJzV2FRmPluoICTpVsLbXJrqaVC5kb4F7FeN9JN6NoVmoo3fxcEV7tOIUR8yCHtYdYbUqlVCUJ/5EzzJj2d9Mgl7vOYfz+GSQ8UhsVZPdzSJ0EEC5toiqMABS0YOIfcXyXs2Ep7tUcc16vO4mic8YACY0rO/YGQZy7z1tUZbMbf0MtFkSM7I/Ee+0eThDfo/hsv6jE6a7cKOKfRK0x94bIFixTEEA3pKw++NjpkUgtIUbfyqTI4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022075727099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?DHq5aEtuYNRYbk3DA8RsI3KOG+u5T07PTH1b4cONhHklnG7HMIbnq/208xKQ?=
 =?us-ascii?Q?t5R2S2R1rMQAcq6SN+K4u3NxTdAAPp1OuJW0QESX2JYh+TQfCinZ0VriI+lS?=
 =?us-ascii?Q?nRT5sF8+z3kA+sDLqL67il1Cl72znTtbi86Ejb6blq7gUMTzbbgWMs515N/J?=
 =?us-ascii?Q?58pkxp4BXyOddrPq9zMtca6TmVcRq5qYly9XF/JW/mqOfi1uiGiUdiFQjCpn?=
 =?us-ascii?Q?JmHiVCqezdTDnMTTK0Iuzzuvg1yQDoCpu940fgELZ5irnMOWSST3sbAIv967?=
 =?us-ascii?Q?GwkgLWR8w5m1lxlREcTcw8GAGFNYKNvGGtaHRWSalZnk9SjHfyYH+Y/t9+VV?=
 =?us-ascii?Q?6L4qjALwbcMpbFqypW238zMdcm0EJihm6k6aDFhtSf6j+TIsvIXy5IMztpPB?=
 =?us-ascii?Q?98FqUkkYYEk/16s+O1cbYrmc79do7CTtokBYOfAqqNAR6WcPoCiDK0x1HkX4?=
 =?us-ascii?Q?G8q1Zqkc+u3m2HoXkFg80YzrZ6H28YXCjUR9/NZq/og2Rn5XAP0uV71VozhJ?=
 =?us-ascii?Q?P1ZBXR0gQgp5eR1bpO0707+acAeCjCpo+c0P27XQ4LWdb9qz3IgdlSLsgxBa?=
 =?us-ascii?Q?n9WznbhH7XAlH4FR2Be09jEEaQOk3NcyQ5V63eLBB+VrwWAhNgLy3UXefhl+?=
 =?us-ascii?Q?lol/vKarqxssmwrZK09dLId1ik7+XWNVTSSNEFdsgN6fnvwFW92tAKjxmG/c?=
 =?us-ascii?Q?0OUFaCsdMEhcLVPyva/cjkzdJfa6sXDJy7kMN5vfPPDDuKfjOuvra/Su6XVk?=
 =?us-ascii?Q?+LI9xPKox1zyBR97hvvzqhfk5SMHpIC4Jr4teQMHESVhY1JQZ4ETfxRU5Xf2?=
 =?us-ascii?Q?7e18OlqSYPq/dMidf1y8RLA5YBiRhn6kzYD/CQGXrqy++9VKwx/tVWC6U5bC?=
 =?us-ascii?Q?hyYn8Li2ZQ44NIJuuNO+XcqE8gK1akfqB7OIcFeWjJmEWWEPeY2BzE8p71/0?=
 =?us-ascii?Q?hfhjsZlZBseZYq9EH8ETtukmjLpxGxRMIMM1ELdldizbikQ62PiJvmujCEtt?=
 =?us-ascii?Q?34Ey41RLcBqS84adc6bDBsn1+KBcpo6clAi/+4W+z44ub2uJwqjZgHRr2yz/?=
 =?us-ascii?Q?pb6CvO8NmNRZeoQ61g421WowuVU0u6q49i2Mnu7U2IhcZyJADrgHtDTLzWjE?=
 =?us-ascii?Q?voKjiKx6l/1dmTNFm2ThJK0T1SY2CfMKhIH6uSo48bsJPwgsFJf0p9odD8P1?=
 =?us-ascii?Q?J7ITPFewDDiJsha1/bQBdjrG8W1ehhzCHiaCgVQ6NM8omC1I1qmK8Md8Voxu?=
 =?us-ascii?Q?dtaqAodkz9ST4iBGJbB+Q4JEV9f3ImB8ktcG7Gwl8jqRzDxC7t6aTriAo51f?=
 =?us-ascii?Q?t3++riKMQGCgkCXwYWWnWqKce3Ot9rLsJqKad30QCd9BA/DdcRxAmBifN/C9?=
 =?us-ascii?Q?2LRWGXadA+H51zJEtI31i0gA8ndq/5AZCLE2Js93Ks8iGQu9UwsBlNCaBJhM?=
 =?us-ascii?Q?Q3V3AdHLYynQShrkTnOjXKGwp4sgpzwHQEoDCWXaYYVCXuSKrYAUrXBuI3wX?=
 =?us-ascii?Q?ZI2CucDEJWzZH630RESxxKQPGFKe7MeGuRX1o8BcKAZq7OhUSvDhKzx29uct?=
 =?us-ascii?Q?25ydY38/nAdkB5qvIkcENolwZwyul/IEoMdCRskFc5UJDnd0aoC6ExaHVUhu?=
 =?us-ascii?Q?nFI1XxsLjEDc0UJGJdHjmOR5FHw3XbF1SzakrC927viWDHu507w9rcXBAfrk?=
 =?us-ascii?Q?lTnA1vtfyDLb4hBXyQcY6Tz/yGDGtC00WAmWeNJEyStg8lco?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6bde1550-e3a3-463b-cd8f-08df55484d82
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:28:33.8971
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TvSO+LtmaHOU9zhNttR45MURi2bt7fp8RB+xfIcRlNwRpUY4cgeXBvSjgjJNHnkEPUp/PM+Tdf1ASvkRpnZsow==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6239

On Fri, Dec 04, 2026 at 10:48:39AM -0800, Praneeth Balasubramanian wrote:
> ipmr_update_thresholds() and ip6mr_update_thresholds() read the VIF/MIF
> table and are documented to run under mrt_lock. Both MFC add functions
> take the lock for an existing entry but not for a new one. That was fine
> while MFC and VIF/MIF updates were all serialized by RTNL. The MFC paths
> now use dedicated mutexes: IPv4 rtnetlink since commit bddafc06ca5e
> ("ipmr: Don't hold RTNL for ipmr_rtm_route().") and IPv6 setsockopt
> since commit a4c98421720a ("ip6mr: Replace RTNL with a dedicated mutex
> for MFC."). So a new entry can be filled from a table that changes
> during the scan.
> 
> Patch 1 fixes IPv4 and patch 2 IPv6. They are split because the Fixes
> commits landed in different releases (v7.1 and v7.2).
> 
> Found by a static analysis tool (Clang context analysis on the locking
> rule in the comment); the IPv6 twin was then found by inspection. Not
> triggered; build-tested only.

I don't think this is net material. An MFC entry can already point to a
deleted or reused VIF index, even with the lock held: vif_delete() and
mif6_delete() don't update existing entries.

I'm fine with the change given that holding the lock is harmless and
consistent with the existing entry path.

For net-next:

Reviewed-by: Ido Schimmel <idosch@nvidia.com>
