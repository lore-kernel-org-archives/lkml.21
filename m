Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796746285;
	b=TU2QUICrnvaXUpSJ3F+UjZDVWXCESAU/Hi9wAvGr2EA+7sOj6FRjXsyRPLAN7QQgOpO1
	 hRiZCpjraingyQi+6y1FhodWRWK9dTUZO+2+klr6Ee8tC+lNVZROqmQl2a8PfeLazdMdR
	 tmbpGzWeHvIc/LXS6siPLkXjIzmB/EymbG8hKiFS6VYmqWhTCVA5lVaczZaY2KqnABvIo
	 4+Os4CElHd/SsxozOUjo6U6y04yZxvsvrBWcJd1wDg0ICrDrkVKxqe+Iqe/r9GoxT3VHB
	 rRP+1R1Z88Bo0bHzXYonFpSTL6PNskKMTeJsOLL2CXHXLCmKjAD3bfJsFKpc6ce2EDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746285;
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
	bh=0ZVU6Y/hR73bQUi4Ohl//lKPCEqghhB/iiFu6TMGCQc=;
	b=epTvBZ0tPPrvOga9v0LDdCtymAdjVsZnDU+1H1T3rM+FwKsb3ZqwO/oZ3vbN4KGdPIlX
	 maFzSml/cr4VKWJTB6XH/GxA4ePKftPXlGgaRiJuxJJa6bWqA9elojnd3RZzzHSHq1phY
	 oxCoxgZMaCuSia0vvg1+gDvB+EjLGS958qEpli2geer2oA2ufGIBKYZ7M6KYbX1WxfAMv
	 x6LZ6izFCJPMTXGjIFWnva/wz9iF+XK7PUy4gQaJd43bBexCa0rUPSHcPG5StWpK4kbG/
	 QDQompum7F3PpFYQMsfT9II4iBZOk0mo837WA3uom8Pk+mJaKYeqil2tUfbCnpEF4jA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=goQYCdSC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.20
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012020.outbound.protection.outlook.com [40.93.195.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44A28606A31D;
	Tue,  8 Dec 2026 16:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44A28606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=goQYCdSC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vRIUvW69Xy8GhR9KpjOcrOPGturaVu4228HcY2YNwrDSTsNK25PYAlzYcLikApSg6Td+i0ocvmXdpVo6jAfP/mjJazaLTs+/NSElTsgjxi8k1H8G/0wY8bdMeHnB7WuT30hi8CdYWyAQbOFNDgJ3LuyC4aK7bnVyMKCdWflsCCWo1h2a3BXjfN1X+UV6fyWyHrpf1pgnj0Do0NJ7DZLxr9Exkv40Yxnnm8ilcBYBZNBtjHnUQt1MTh9KySz2rJ6+80dh43b8OJg0Rvr1ANH366RpzaBfnjIdwRJoCyWT4zeTb8HGiJbX+kmUpvYiYZ1h2vWufudVSCfJB2PUPl+ToA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0ZVU6Y/hR73bQUi4Ohl//lKPCEqghhB/iiFu6TMGCQc=;
 b=ywOTyFfMiIW3RMedE0iffir+2YhDnTWrPfqlr8pCitZI9SVwljgexTClgmRVQp6CVGVcrmW8+wYfgxUoSQHR1NPjOeE0fhAiFx1nJ4h3x6v9V+gGUnojXqhpYbI6yZmb1p9qHOzj3CfFfDP0mzgG2mX2vVDxQuP7JDTe9WA1YFqhSqCENhuYNJT9Sp9J9S8OQ6QAXwPHUk2aUHs8dmgFO/CEhU4WtPxzF3AHQtDRyxGm3rM8e0z3UhOPkVtOAgVPPG4ZajSjh3IWyjl+zCXGL5Qt9dP4hWUru0N0wA0+pu6SfMOazWz+iyX5pheu9icInAGM9dj1CDfbnY/U4vdkQg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0ZVU6Y/hR73bQUi4Ohl//lKPCEqghhB/iiFu6TMGCQc=;
 b=goQYCdSCQuJheK9+lElDY7MOAw/4v2LDALhYNlXQ+tSf6rA21hz+7fXCv0/k1KQWua9FO5YGAb3uLzflrEVsGZ8H9PliDvEd5Y7Y5OsbFIlOZMyblpHpsN2cSFqCQCCQlGX4EHnRPk8JGf23a9oHOk8SqgVuP+UrcmcZMyox1XSvuCpQmNeRl9xQoiMw8WBLfU32nnqe4KQ6QIrruv1u1lPFKyKNBYK26h2fmZyNnOECSwaNaSk2nTmIHG6ikfiVah1cU5S01T0mOUmiUpvpk/if8WYm/BusDsclnkLleX2mxQQfylapC2JA3spiIgTfotKis+eNoT8M7O3uwqktJA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by LV2PR12MB863586.namprd12.prod.outlook.com (2603:10b6:404:300::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 16:11:22 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 16:11:22 +0000
Date: Tue, 8 Dec 2026 18:11:13 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Ralf Lici <ralf@mandelbit.com>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, linux-kernel@vger.kernel.org,
	Antonio Quartulli <antonio@mandelbit.com>
Subject: Re: [PATCH net-next v2 0/2] ipv6: keep fib6 node serials from going
 backwards
Message-ID: <20261208161113.GA1197463@shredder>
References: <cover.1796737684.git.ralf@mandelbit.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1796737684.git.ralf@mandelbit.com>
X-ClientProxiedBy: TLZP290CA0009.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::18) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|LV2PR12MB863586:EE_
X-MS-Office365-Filtering-Correlation-Id: 07b7f1e3-66fb-4c36-4717-08df5545e6bc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|7416014|1800799024|376014|23010399003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	/zJFWD+jr260QJUbnzLzD46qv/CIAhEk9GyajBm3X8SCtXBcQSqiefXrgA9nI/7VEdgMGkMSZVNPTtTREvc43T2AA9Dcr1aCn/Wd1PV9SdDvbGY32MnWGoDVJeVZYoCKu4YIzQ6ZzspRQUheCJ/m3FR57r+hKNtTBhfTbsn+Qf1pWFXlA889V0ynEQhGj9mtMgas4bz2XbGIyf8HX6BU3tXteSEI9fLL+bKEero2D64dyCczwIEpqSZX9aBNi3Mv30UPuejysVen5VCa1uVXpPxaWGDNU1XuYJSC41QxkiNyNOTy7XbhkWt4NAmxYaOuo9dkpNLveZOtcZRBjMS56HUto+FJ6UEVXmfBiTarAHxoVvYB6SueiSE1H+mNFxVVpP1s+XcMu4PhBqzB3ENYG5pw5iyl0Pq9QJs5KoabKxh0pdpElqNWBbkSR1uIhlFro1uLohvKCn128un+mP7fgsi0KQC0QE5ypTVcyCIeZ3Q6b1N1jQ8bUFEjAO9wP3NGyx1XVpS94q0R+IwkHc7SO17I+AsKRAgx6dhAot8r2JKZacJpqRygSgflrxq4/V18KvW1zL7OAU+AuV+AM7ei4bZpE5d/yuG2RdhDWgVtC3q6eObW1s2Xr/1G7uRv7EireIuFb7TJImPqSbQHPuE7wb0jbYHzLOk6IuH4zglje04=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(1800799024)(376014)(23010399003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?iqZokT7XTG+XtxbnQJPo9ZNFQfYrdFd4W37Jr9+Dh8Ana9mcc21exyAcnDn+?=
 =?us-ascii?Q?d1YY94RYGLGQupwZ63OymROI17NUUD9Iw4jwYE/OCEO/G9lfGJl+xTbcukKO?=
 =?us-ascii?Q?8Npl0H0W/NYP5G4zuzpZ1i27Q80jQb7LUj8Mu8yp2GdPC29w1HIxZiVve5/P?=
 =?us-ascii?Q?NMLTUxkfhMCF0Je9KJlP50Z3XcQXBYTiBAT7jfDVw9qxzhOOhDclEGDwPrBa?=
 =?us-ascii?Q?6IhUfGtjo4Re+IuqVzTvTIBIrXdKLNgusYUg8E2gIqKr2Y3tZ63z/Ld65ART?=
 =?us-ascii?Q?c3dVTZCz1seh5O90UlSfbbi3YP9w8XqC+NxO8Lcz9u/CDnsDbWvyciX923QJ?=
 =?us-ascii?Q?oXku+MYXtH1DnChVBtc2NadEUht1jfHCFoetQtDXZf2TPSr0sHSEPv799v8e?=
 =?us-ascii?Q?YYLC6/yDl/RYNfOpP52vANiiM8E6OH7F4KBEtjOMNLMNyqsI8LdXJfc4AUNd?=
 =?us-ascii?Q?QA+E7ra9DkI57TLQzCEX7XuwFteLGazXZ5fo43madr7IOmraHxCB/JEf4+1g?=
 =?us-ascii?Q?9WhPBu0OyxrsZrALf3m7NkSON/0ObAgqAcAqtk6J+mxXBs0iJEhYA8mOrP70?=
 =?us-ascii?Q?R23lkYtYC3AajlhhAW5FQvsYp3awQkYPm58SEKldvXt0y8b5IH+Nay6I9nkJ?=
 =?us-ascii?Q?G2rv9TUsbQ8raJ43nGCKHeBx3XM/OJJMn+EZAMpZ6WrdlMiKB+a7Hse0eQS3?=
 =?us-ascii?Q?RyLcQfnkDD8tD3bltn3xhlWtv0u9mqKNpQwGLZ1w7GndaepMwC8+DKmN3tf8?=
 =?us-ascii?Q?F7LcLDacBpRjZemwZ4UAp76dvYf3WbMowOtJg6WORRoN/7PHKiMhkWJhZa4X?=
 =?us-ascii?Q?fb2IRactXgIal70fT6PbatxUNL+qai0oa776djebZz9A7zHb6Le8Axiinxm5?=
 =?us-ascii?Q?VCSCCDiV0C+2dm9cE+4bwu1q3OOKNTN9Y2AZEAMh9x6PKSKB//IUkpMjNOss?=
 =?us-ascii?Q?lGl2ei/1626QuS3oNwV3hZukGFSktjsSQnvGeDwUY9fkhnaCseOlMZZau08f?=
 =?us-ascii?Q?AyDSGk9h9FOlbk+XLT99/Ez5rX3Z/hj9bieZq2EXCwyzmSXpTV8iuBZNut94?=
 =?us-ascii?Q?rpTNWQstXQTNyua3ityqWorTT1IhbGMlOv/D81oQVOWDn4MnHbB5Sh9NhXtY?=
 =?us-ascii?Q?Gs3mOTLWJTeOP8Oy9r5rYFElLteOHlLxsUq8bhXwTz0Lv4QGQ/xBvLU6YXTs?=
 =?us-ascii?Q?2HD7yGwrKrmhtopDPBPcY+OiJdQoQHG4XgKWcKgLyl5nxOClXkGFMKrAGiPk?=
 =?us-ascii?Q?2pFH6UUClTGOUzMj0wATNfARJSNtbuz9OQLHnNuykx1lMa0JKmlAPkO/aB05?=
 =?us-ascii?Q?aGRxdu0yI5KGSC2OhlnyvslCbGQqjFi+1dPHpTP1Yf31gLMU0ZdbM/kSb1eS?=
 =?us-ascii?Q?8fWbXal0LaspWhuZHWkWHokxA9C8jhxnByPAk/M75z6fCbICsmsxoTKdr5mT?=
 =?us-ascii?Q?nQDwF0lFZeT43FfmyGbVn3Kw1MgCwa/xBHRWKDbhQZbWB+AFc4pYp1p7s/RK?=
 =?us-ascii?Q?Vd4PtOjOVjRufjJFhTmoc/9BZZUQZHAMpIOt/cyNncq2ZBMyFEjEKQRschy2?=
 =?us-ascii?Q?ofz4veBl4WMITGEMLyx5GHz2+j6tHKq49MhDFZz63AArrknHquVQYBGXwcT0?=
 =?us-ascii?Q?PBAAeLCDFE1Y3o+xkmuCNYZaNr7mvTWqXtcJJtxxomorRdV1HPhsH8mvj2M5?=
 =?us-ascii?Q?v27/2UvjBP4RG/R2g79LuJw3+S1NpP5Qs6ZITNBNr1R7q1E4?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 07b7f1e3-66fb-4c36-4717-08df5545e6bc
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:11:22.3729
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PN570BpuPnNn0UEoCGlBShZGRZcQiG1kk9/P2TjzP5FuxVAVf7C3gi55MKWBmmu7NZMLfybWXw+Qo+KogxrEnA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB863586

On Tue, Dec 08, 2026 at 04:53:36PM +0100, Ralf Lici wrote:
> Hi,
> 
> Two writers can give a fib6 node a serial older than the one it had,
> or one that fib6_new_sernum never allocates: ip6_link_failure writes -1
> into the node of a default route, and fib6_flush_trees allocates its
> serial before walking the tables, so it can overwrite a newer serial
> stamped by a concurrent route change.
> 
> Validating dsts by comparing serials by age, as Ido suggested [1],
> needs node serials to only move forward, so both writers have to be
> fixed before the respin of "ipv6: tie dst validation to the lookup that
> returned the dst" [2].
> 
> Patch 1 stamps the default route node with a fresh serial on link
> failure, and patch 2 allocates the flush serial under each table's
> lock.

Reviewed-by: Ido Schimmel <idosch@nvidia.com>
