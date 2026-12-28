Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798444329;
	b=Dj3vkxjEKYAyQyf/egyiTT1gFPgKAogi2IV1BPnWVb8mLJL2FF4ROCM2LcWfOG6ZLIHN
	 y6qkjiTBZ2gtlaEGccjYsFmHqeyEbbYUM3uAG00fhR2H9/jFMDbEe+4V5l0y+80oe4JPL
	 riyI3386LJV1x8rqodl61yYKwfzWbfY6gqg1N6hO2ndyAgsQog3p2nfzG4ivQ68vhn+lI
	 b36F5KglHZHy6LgOoqJyO+Axvj5rXqto0KcZ4b3lCJnmkIKPTzfpY5qVA3RnmwSPEub+b
	 as8VvM46Z6WrIL/x88jT9pDQoxMJgrhnB5w3gLGhGcn684SmRe/QItK0HJp2/ZR+QSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444329;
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
	bh=LZd3eN9KVd+qhbDFVXENsFOmTwwLR6qj7KVG2e0hCi4=;
	b=UHnkkMFDZNwxkJYqClDr4p3XviRyiese7FlXVTm6aqfniGTbikS+2e3MG9qH/CGG7xCk
	 VdbjMa3LnyE5NXBWKszsUNOmPoeWKm03dJ3R4ee3PGq5rRvi6X8LnQbTbw8BhJCYQ8raY
	 nxu6jtct/UMCZ3o1PKC7MBk0DHELknm50RwttlXGT8zISNGc2ClvB7iTpo6Iy4lV2urbz
	 OjI286LhfsKlgj/9D+Vbf1Cryvmau507mdJW86W+C0CQRssgD9hxLgYMBhrzbYK8j7JVR
	 D1v0KU8p11+e2Q0V3GLcZ6Dw3rbIFKlHLDcOrZ+a1hDpGkOZqnLGB6kxvzr4dAkFR/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GmikiQzR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.66
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011066.outbound.protection.outlook.com [52.101.52.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB995606A31F;
	Mon, 28 Dec 2026 07:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB995606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GmikiQzR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=he0KrJL9Ka+i3qISTPVS+OZoNgGPikGjLvMcqdcGYmQGRispX9QsmsnVkgACcGzAk1yWJeKxK4pB6AdPQvvyKM9H+G4dCq7e6woaoKravdEtQva+jEkTy1h8lfH7A/yW2J+j5uIPiOUqxZ3N/ENNkb3tWe5Ef1boIGRtXuRVuR/AU5PQ+1ocwi5Qj0k6j/z1mmOjJtK2OIFqrgf1OuVom8C36bhMR9lwc/yGe9waTGb0XtbHXKsGItybS31q+x41LFXtyBy13vP6y/yXq6s3kBGePvwKadTZe53bcIshlLuruhS76XPDGFFPjoHdSpQRzv5ONW+6e4nOdHhCRzw3Lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LZd3eN9KVd+qhbDFVXENsFOmTwwLR6qj7KVG2e0hCi4=;
 b=uQJYAQyh+OdTl/D4TD9pHXpYaKxddlB+bkQXksNHzt6Dq9/og1Xg8F5XWUY5J8wpNxC0i2q3G4s3aANdSYUB105ZrRi/HQ6MCq9mqY7n1MoEfAfADrDP4JBpaGHjwpjqUjz+H9FWGNl+OupcB7WyMiM28kvuYX/Cskd5Tus1/+3Q2wb1TJV2DxY4qPBJ/Agg130I9B+VjI58sFtdqB2eiVhzTvYBMdbcGzj50RWXdYpcmRzbn/sU2vJPQcTQUKLHaaS8Xk2fWTS/jO7kjAc5SsPqLn3ndk/+1RW+nwritXH1lpRZ8vXkhbP3lhjvwSiChKZeH/q4nMh6BYNEd1d3fA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LZd3eN9KVd+qhbDFVXENsFOmTwwLR6qj7KVG2e0hCi4=;
 b=GmikiQzRp4ZWbkVPXqO0YZSrLCjHvNJHs2A/TnAQuRXogV8rzGmxf6oMmC1k+TT5M6m+afGkTuZST6NhXtLOmQnVXy3nlZV2AQUyBhw+A6Gk6ovn1/LiBL8/dbH0pbQ8kWXEZILnuFTY83UO8Wjl8yzfB9V2gYJZVGTn931dGwRvW5JXtlo3cmetdHLInxaaCunvEX8tcfQVNVdCfpLXlSXK9+VJRu/Ne/XLf22ksRvuuJ1Ir0/7pTBn7JrXG75OO/AzfmCnCIAbpQ0tA13x5ftCR7IVkcmXVwQ1srwnz9ErFjyZuHctGUxoIEyZ9p66PIu/uCuPnPaDSvwEoI9g+w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by SN7PR12MB7882.namprd12.prod.outlook.com (2603:10b6:806:348::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 07:51:03 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 07:51:03 +0000
Date: Mon, 28 Dec 2026 09:50:55 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Keqin Zhang <2024302183046@whu.edu.cn>
Cc: Petr Machata <petrm@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] mlxsw: core_linecards: avoid deadlock cancelling
 status timeout work
Message-ID: <20261228075055.GA82767@shredder>
References: <179789223514.243262.1642745619989457677@whu.edu.cn>
 <20261225113548.GA2952904@shredder>
 <179843642454.7781.11989316987822387281@whu.edu.cn>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179843642454.7781.11989316987822387281@whu.edu.cn>
X-ClientProxiedBy: TL2P290CA0023.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::12) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|SN7PR12MB7882:EE_
X-MS-Office365-Filtering-Correlation-Id: f0e6c7b3-3bf9-4fc8-7f4a-08df64b7522a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|261223233116899003|22082099003|18002099003|10067099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261021123027099003|261009223327099003|261009223027099003|261009221727099003|261009221227099003|261009220027099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	zcG9SQO3lIwslcEXjx5F5kuV1NLbyymmwAoJFZDvJQbQ7jrNIcds32uxAJ/WPnqyoLpZZ2OG6oD5/sNYGzS9i2tnWaHVUTIuVxDWPegzmrqbtClWHk/XGt5LO9ZDJe0xbTmj1YeOLvmSg4CCbUZITBiU4XjZZRNEi62SLSQJJZpiyqHa1r+b0NXqG3jqIS1SbH85IjThvmTxUFl/hIWjQfWVp/RdJHlsKOlElwqSsu279ysfU2oirehiKgWRQJ+Z/f6G+r2lO6nCcrBvsFjfL264gmp1ncRO6TiK1TR9djubMUvX+oqwHltGwhOLda38g17K8d8Oo8SoA3xM58KfD9D76SwTVaFx7TQd1E5m8qytoREUsEL7h4EjPLtrc+Dc/te35E8F/gtLspWni6Mv94NV58NGfo2h73Cz7fxPLtckcQEs9gOZimHtD95TeBkiSVO/hFiueA+l6IaPEl7ZzSuCYGP/bCUMXC+AOtgj61GlawYAyrM8a/aB1HHfDfrrtpaN5w/WRlq6ySpBTdAxIm82fbaCXo3jhkL+rFVM8kk1wdKJprDIoDi09vAD3yY6xthw8FRzC66EqbeKLtnMCOyLLWm3OHzp+lHdlNtVvZwEntWjT4cZB9n6efkUu+XzwLp6OX6kKurGwhRCkmnnEHy3qxlOokBWhKkNeilnpbU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021123027099003)(261009223327099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009220027099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?y6KqCfNDWJTYubJ02my84lbviVbS2SQwlNqBRPoAZwfilXgNbJvD1ShTy0a4?=
 =?us-ascii?Q?HFjUh5JNysE1tbM020C9Cdy7JZ/WKAivjfifl2loebmTMpFafCnFKwI2KWpS?=
 =?us-ascii?Q?yVIGHF03X5VAYsbA236BWxAIoZGuJCU2Rgx9HGlZOup7VgvaIOp5zikTXbp/?=
 =?us-ascii?Q?jtJfTEGKGkmHeO3YLj/B8i6q8t+cWoaNyLNxvBgJUXz6PGHNs1hOvnsWheUw?=
 =?us-ascii?Q?u24fIR06HCiDkjVSr0k8ZGR2UBw6dZN9y4v3eW5ZK4GCxQUMK2eXZzlW2PC9?=
 =?us-ascii?Q?CieqdJtqwH/oQx1DM2Ap81YMeke7UttmKl8BYjPCQ8gIgg6wTQzaHlR1OFq/?=
 =?us-ascii?Q?dFFBHPGVr+xMZUmqcV0ErQSPQzwQ4iQ/vdDyruAPY9kiLsLaEtxDN2GzTgp9?=
 =?us-ascii?Q?LY3aab91Eovl/fQhlR2XSmrK5tqF/MdJ7mdQ1UDVGRdpUOgbIpNvZ2BprqBB?=
 =?us-ascii?Q?2rX9MOOCbv4aJenrh8uMCkiG7Z1jhNk1oTw5QUOER/aHGo/dypHyNE5yrBh2?=
 =?us-ascii?Q?0/syyqGtZ3E96qRl6SErczV0S5xSUZLx0usQJLjLoTr7yP7XvQHRfeH1PEGT?=
 =?us-ascii?Q?yoFr+tNSMVWTCc7BBMtoRBHoVjNOCkH1jyoyEOvaF/OdooMvGEV0PGr4ednh?=
 =?us-ascii?Q?0k0ePcw56dm/68veS1sX0WSOIEFCs3utU9dVXGb34GC3WPoyN401YdN1smZh?=
 =?us-ascii?Q?N799+EcnVmH7QrGDCboER9n/JcUbbc2VRt6NYGOrUpbbXNOHbWhwakE/xyRZ?=
 =?us-ascii?Q?rf8liFIh09gzzncV60MOX38wlWxjuXtMjGcRw7xQ9g+Q6QCkYUwONfhJz+Cd?=
 =?us-ascii?Q?gxoAigFti8OMYsPnRdOyGnYgVaOjY5FfVjnU1meX1pO3pmLFSw9bTpwlZ15a?=
 =?us-ascii?Q?nWUTzonsKLxJ6dUX6e4a3iCGIWU94AxxF2d+wzXiCM05LbAclJXpgNuI3VFo?=
 =?us-ascii?Q?7Uc/Z25dTjKBrY9WIis7p3Rdbo6r797mdYHI0yaddCv7wbxZHlnykmEZlG18?=
 =?us-ascii?Q?m58+8r3FiAGkKe+OSGX9555qA9nX0Hk9xtiugegdQb5Q7z8iJ0PK9xF3UXGZ?=
 =?us-ascii?Q?s9rJcfO4cq/UclilRltRaz2OEQGdQ3oQ513YvhFqB3Pq8EnrQWrUoHTdaKkH?=
 =?us-ascii?Q?CsDWz5KZsXa+lLZ1u96nfs1WX/OiGFI1QqqDn4QHcWqUwQMG2tH9EnXOcLtl?=
 =?us-ascii?Q?c56LImKK2Fa22x0pxPN8sUcaoidQICkZ3+WS4ASUJ6BQsJEPraLpajG4Jd2b?=
 =?us-ascii?Q?PrKKUxhSqy8uM7SzHs9lya/YWZi8CEyQFfgerr0MvqPU7rweu9jId7R+Bke8?=
 =?us-ascii?Q?Fl/CBgn+YqQdeNLUVPuuwEsrexvQkP4SNCmwr0yKRn7E7XFQWgKsu3dovyuK?=
 =?us-ascii?Q?nrzTxU65QrBtSt7Yp7G4/tP7Cf4huEQIDv5KepUCgdp8KqlhdPwHEoZQNdDg?=
 =?us-ascii?Q?qPQ3tMOUbfJbc9r3iIWguomuDlsZsK2WhCe7EBCULbGsuKvmcxPqB6chtD4X?=
 =?us-ascii?Q?LSyDm3/eDleDKlPCGygSmAuPGSK5qog7AdhUSC/YR4DCfIVYiuz1bSCp456X?=
 =?us-ascii?Q?ZFp3uR6Ood79lAsjiPGhr01wT/SvSvIBamT3zVuoM6vj66udFo2VraIiaqpl?=
 =?us-ascii?Q?uyzRSuIE7NavnIgF23nlAxleAnpGSIXi/iHZZkXHNGZB5tiXcMWH8te5Q7hJ?=
 =?us-ascii?Q?FVoV7JZtFt9teBRZFKM4ldsrPQIe7whl3TvFBqOS+eCAzms4?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f0e6c7b3-3bf9-4fc8-7f4a-08df64b7522a
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 07:51:03.2227
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cWyr4GtmFGoiHGyMb1XFPN0kEOl7rh3SxX3e+W2EG1QK0ITQvI6GJhtk7CAF487xgqeSHPBLVfweFHUtgqaZkw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB7882

On Mon, Dec 28, 2026 at 01:40:24PM +0800, Keqin Zhang wrote:
> mlxsw_linecard_status_event_to_schedule() and
> mlxsw_linecard_status_event_done() call cancel_delayed_work_sync() on
> linecard->status_event_to_dw while holding linecard->lock (called from
> mlxsw_linecard_provision(), mlxsw_linecard_unprovision(), and
> mlxsw_linecard_status_process()).  Meanwhile,
> mlxsw_linecard_status_event_to_work() acquires linecard->lock, causing a
> deadlock if the timeout worker runs concurrently.
> 
> Use mutex_trylock(&linecard->lock) in
> mlxsw_linecard_status_event_to_work() and reschedule the delayed work if
> the lock is already held.  This allows an ongoing
> cancel_delayed_work_sync() under linecard->lock to complete without
> deadlocking, as cancel_delayed_work_sync() safely handles self-requeuing
> work items.
> 
> Found by code inspection and compile-tested only (no mlxsw hardware
> available).
> 
> Fixes: b217127e5e4e ("mlxsw: core_linecards: Add line card objects and implement provisioning")
> Suggested-by: Ido Schimmel <idosch@nvidia.com>
> Cc: stable@vger.kernel.org
> Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>

The review bot will likely complain about the 1 jiffy delay. I don't
think it's interesting given that it only happens if the 10s timeout
expires when the lock is held.

Reviewed-by: Ido Schimmel <idosch@nvidia.com>

For future submissions, note that each version should be posted as a new
thread, not as a reply to the previous version, with a link to the
previous version in the changelog:

https://docs.kernel.org/next/process/maintainer-netdev.html#resending-after-review
