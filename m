Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796803055;
	b=V/+w77DcvPQsqtic3pN9nxXCQomT8msQS8j5dtFTKPM6sjGpg0O9sbyWBp+o5ddQsAJ2
	 chC97/oKXPrrDp2dYaq5jxxt77bLfL/9BGvpfMIDH4l10NwaU5nZHbollsYs+gistohSv
	 Le86AMe38gBVbw3X2XN7JJ2s3hZo2rRCdMDqum9UUujx6v7iSr4PwgpsijL5iUqIby3P6
	 k6MScuGMSxMaTHXsgmVUNxvQuQ8VIRjJ+nvUuM/i/BbUBpTeJR3rqRlHdA4M1lp++Hy4L
	 XJUZGV+WhK8x8JXDOS2lV7+3N9JrzwJeHo4UEAb7uz4pTMXosQDu2WF7jd0MMYNxhQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803055;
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
	bh=Rt6+wd7F6kR5AS59b5/cgW24ON3vKSs/aKrHJhDi17U=;
	b=Fm56o+5lG2Omwb2SbJeB25lQZhJM5oTXbLjpN9jquPZlDtsAANmKA+hH5wVfZ3vlr+Iu
	 RUVqGPTDOjDynDGfS26lqslOWwatbu94Ek9BfkB1NiZnvUUMrac7nJbgvefe/RN/v1+Mp
	 Qm9hDIHgXHEtkDllQP1rtZPLcAp2MLFCL6/tpyUFwb6UtxFeqIMoSyvUfT+Yl+714Q1WW
	 CJNvfvJQznrc/csar7fWAEzahd3P9dtVXgLvjyjyFfiGXdEZApXObmGGuYym8tXcHaiHY
	 4e1wZjfXc1d+TO5qtJnQo20CvnO23gKvghHbKyy54kBD2IqMq4WB1rJDEI+6im3RrSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZC6uUfna;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.56
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013056.outbound.protection.outlook.com [40.107.201.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E76F7606A31D;
	Wed,  9 Dec 2026 07:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E76F7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZC6uUfna
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PvyrbzE17yPtuvE9SliZO6sbkcQt18b9xkBYGFitv7o+uukNOthyrhcDpTCGtP57rJ4orz6Q8CmYqdLgcit+wL2Tnu0phFCg+XG+5SyKcToanOr1aCaQER/pJ0l5swvxymqL8VghME7z2+oHAjexStLb2rFQpjits1OU1N8nqGQFkw8aXUHDnnzugBE4wG0FzTapZhp+QHL3DqlYpXymRTTZyMhr9g5+4NZc1LFV2YUXukCe6TTuKVpgEcwuHT2Vzz8HAtX6hLmLVG+D/Sf6jJYEB/WZfw35UVY1lhmFZm9oM0PoE5rm9m16SjyUldHWVQHcyorUG1QFFVTi20lVTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Rt6+wd7F6kR5AS59b5/cgW24ON3vKSs/aKrHJhDi17U=;
 b=uYV2KGwm064qrwkQ4G8jWzxp4qYZF1v1FYPxFRKU0JZpIx73qX6Gh2KfYei5+YpSzukRLYdEOweocS3/UFAfyUDPfd0QjpXZkoEJrl3+snBdsQtcbKpPxsOaphW0xue2m76ygi3ZY0BnsE+qxM6bYi5lJncA4TLjlyE1sXEekls1lS6i/ODTgD4fEuDdU2fic9H9eeLhjqlX+Uni7nQ3k1PJgSzOnb1JApJBIeJlq3gQpyPCozIFIXE1uOvTm0dpt8mIb5DeTUwG9xdkVmFxdlGy019qpCGGBojDadY1Y/Y1clA1rkRVoWIh+W/a+tu/ngZlfPS3g+yoVyiyeZP7Nw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Rt6+wd7F6kR5AS59b5/cgW24ON3vKSs/aKrHJhDi17U=;
 b=ZC6uUfnaE/nyIBAIXyAb4OGqnK5RcV+96GiSgC5iGzABnPL6zPWmZ+fZQr5Vcz28+jJnpdAFUjRndClpf1pXfqZUYSZv8BAHSXb8hNc27kSRAnucaQcZYBc5t5vpDgUlVgeJpCdpCzC9kNASx7DyeGl8GJO0Ah+b6PfHNgboivGGrFvtBDIfNsD9FDzSHAXUIAzjuvHGxJ4xay9g3u13Z2ON521P7oQOyopYT30oQfC+x0NKcKfWfXR7becii9ec6EDGRicJNfzE6+WAtQPTePpYKvhmz7vgYWCG4yMi6IFY6e1/yY+HHbycWWUOCsO4LkAK2t94l3ULCa/btY2/YA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by MN6PR12MB8492.namprd12.prod.outlook.com (2603:10b6:208:472::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 07:57:31 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 07:57:31 +0000
Date: Wed, 9 Dec 2026 09:57:22 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Binbin Deng <18983559317@163.com>
Cc: dsahern@kernel.org, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
	horms@kernel.org, linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH net-next v3] igmp: use copy-on-write RCU updates in
 ip_mc_source()
Message-ID: <20261209075722.GA1328322@shredder>
References: <20261209032822.457660-1-18983559317@163.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209032822.457660-1-18983559317@163.com>
X-ClientProxiedBy: TL0P290CA0003.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::18) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|MN6PR12MB8492:EE_
X-MS-Office365-Filtering-Correlation-Id: 6801495b-6c4a-4670-29df-08df55ca13a8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|18002099003|22082099003|10067099003|260925021911599003|260925021311599003|260925022911599003|261026121527099003|261022075727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	/IneoU4l1/tZoizqzx0frBa3uKcmw8D4kgGVuXaHHLZVl6QosQ6LWYS9jGfa0Nfc713BJzDSu0txxWXS0RKregnjdSmOpxqG7leQIWSA68YS0d0/E3yY0xnh/+4ZRy7fV3KwMqRTkoTuu0+g2QiibD0ENsm3QRvXBaCl0/Cn0qDa3uDV+rO/n8TdOw0T32/xjZ+BwIcRU+MX8bgu+50crSPFRxMUjjRh9PEZp7pB+lw/aFR4vYtZlg7SXRR924VlYr9BD6GNvGHNyIrWOfcNKytjdznslKckO3UgyU9evS8shk7BsrsRwhw6jlQGy/CfXRwTZegrGoA0VG+th6wyIyWCM7DutsWkABjDdBb8c9/Z1L4LYt8imd7c5FDVEEzN7zMUt9CHlDpi/orlzjxsvoTSGYsOZgL6YSApL/ZKapy4MpJhRXZra4RvD97euzO7LEl7b2K2gYF0aFzhuZ1N027XJSy9iXScjbQul/tHRgkPLjizolDNjN6Z4JkocWiVyuEEieVYMUK1hIJ6Gh1Ss2Xv6nERjs/piIVkorEcCE1rPrOiWXQa4gHvdCTSN322TXyxGJYbWl5Kk1CeGvwRJAPLtI9IBqRxwyPGEdV6E5xhEJh1/RQOYcl+0IZZeNp3kReU0/gycs3P3SplxHWJvT+4MIugxkP2e2FngWZAOWA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(18002099003)(22082099003)(10067099003)(260925021911599003)(260925021311599003)(260925022911599003)(261026121527099003)(261022075727099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?gf0oasD7u2yvNmK9xQIQ6WEnZfLDPLSbOyrtzBk8lZqSOSp9UdMUKvPMuUui?=
 =?us-ascii?Q?APfU2YOrHhl8kV6L1TnWTL7Mls4wP0Bh5Jp4LgdhXHK3fbp15gOqenBza0Wh?=
 =?us-ascii?Q?zeTeQ0F9p2QcdTp9Qy4VNyudhJZFCzSBqu3jwDv5goRl3s/pf4cjDwlZGu4j?=
 =?us-ascii?Q?58s+5o5NBQ9ZFTyYNQfA3XC37PTjTu2eSzyS13eX4sbe6Eokgc5+NNv6OmnU?=
 =?us-ascii?Q?qLX7cQMTjxe94QpLGuqzY1gixgA2GernIzmax+oo/8emkh4o7LJ1tkwejJHb?=
 =?us-ascii?Q?+Qfrd5BB2PcKKPgP5l9sSDQ7bHUmAP7ic4QaMwPpPKtV+xR+q/TvydteZ06p?=
 =?us-ascii?Q?Ai3yX4YOFl/Isnyisx/sp1qtPaJJT2i4GgTUvL+ifBC0ghYyhSOGYKz94fHT?=
 =?us-ascii?Q?Aksp05L9FRdJy/bdYRf4KtL6jLbSb7YXB28ZmT5zWo6yZp3qLfo1X72XwhMh?=
 =?us-ascii?Q?nTBhMX9W4vo60fOeo7IToa/1cgQG9vRysnhWQEaNCT3G3YAqCb7eBaRpmXoT?=
 =?us-ascii?Q?Q5MOpnzEb/z923PisvOVdwRPqK2ZgI+CUQruGf0qbRNVH7KrVxTDEwFDz+4C?=
 =?us-ascii?Q?iK2Eos5t3g1hfk0qpwGbLZ4PmeNq++IQdUa7Afu9hXUmPtBbnxB7nuUWjoPp?=
 =?us-ascii?Q?9p4BZtmwf359ZRCTLUEgHKA57F/JpmN7nQ/cDziTe2WzGiNH/O2SDDloCUS4?=
 =?us-ascii?Q?43FZChrxV0d4ZOYNBWdj+sr9apRlx0ROhYwEnPLWoEhUPSIEj1DJDXaWze82?=
 =?us-ascii?Q?N5xda2fXawDztaFqWdJIPHpsfBPGhtXjLWDHFkan+yTDZK4NwfelFaJMIjfc?=
 =?us-ascii?Q?01DnAHt23vi+sq5ed2qd95APsPLo+N/65cBoChdqloVc0ZHR0Kboviac03yf?=
 =?us-ascii?Q?zQMKZeD3f8n3+MkP2LEgrwsycVGGXvl4vq+pMN5xA1Xqr4QdpSCNfzYNlFTd?=
 =?us-ascii?Q?4+Z0XKz8veEP3DvzvUYi8BB/1wLr101A+L+Y7ByJZ0w97CK2qm6gH2fm9JmI?=
 =?us-ascii?Q?44AXl4H9fm/JyBt4/sWtfOXX6u5Yo8dOVkk3aM0MP6X/AUjJJNIvXA/61TvX?=
 =?us-ascii?Q?RmtpmP9YtJpyBlwN4hOk+fzYUPN4AShw21RVe6zRv4LMCQY9II9KbT2oRNLS?=
 =?us-ascii?Q?ma4vOOgVWZafeX9iCeKe0I3WTFPE6q46yKvPz+v6FDwxwND7NrmdUyg92Si6?=
 =?us-ascii?Q?nrpFv7ND+Ydlk/rca+fB+RYa3s5mn3Y9YQG1KkIOrEa/8DI+3rwUGTxb0Yge?=
 =?us-ascii?Q?v/mCRYKDxjbM61VPVlxSYPdiRpKEvTPaE7tLLrnoUfdEz7nLClAqZxUScghW?=
 =?us-ascii?Q?7AkPhHwAlnaSie861qzepJCG5Bb2Q2UFJCzDOAOoBzJWIYzOR8Xf40EESEEM?=
 =?us-ascii?Q?VnKsYbfqR18zUml81gx/F3iXL0qkjB9vL20cPFbLvvXnWizRUWpRRkg883Xj?=
 =?us-ascii?Q?gFA44lEWj31pdqHvK1vGd6ADE4JInUGVzARzgs2sHVbcpRoeFcLcUFZv/WUg?=
 =?us-ascii?Q?8fVrHvE7YEnZEIvkKJAeb3TO767zZaqrvcLjTN3F3D2TieYkjuxB+yDvxu2U?=
 =?us-ascii?Q?vUweRO2E58NP2/3X0hvVPBnFwXDBCCi9hd6aZv50Y7DIsak1yLKW+0n6SxYs?=
 =?us-ascii?Q?stsrJ3GFcQsV/5eoJxCDy0Edqd9YkXS/D/5Uk9ahgjllJvsW9knEwVoOIvQ0?=
 =?us-ascii?Q?0sBEluc3ygvn1Lq62PTXj2SwtCbSjQXILx3WzEso4BAcNCSg?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6801495b-6c4a-4670-29df-08df55ca13a8
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 07:57:31.2948
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2KTDVmAVZ9wIygCKFleIowQagdXErB2Hf2/tUFUEhzEexIeob2JJD0+5iFDL9PB4Imp5jLk8AfRXKy1+e/K/1g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN6PR12MB8492

On Wed, Dec 09, 2026 at 11:28:22AM +0800, Binbin Deng wrote:
> ip_mc_sf_allow() reads pmc->sflist under rcu_read_lock() when filtering
> incoming multicast packets. However, ip_mc_source() modifies the source
> addresses and count in place while holding RTNL and the socket lock,
> neither of which excludes these readers. When growing the list, it also
> publishes the replacement before adding the new source.
> 
> A reader can therefore observe a partially updated source list and accept
> or drop a packet contrary to the configured filter. This can happen when
> source membership updates run concurrently with multicast reception.
> 
> Allocate and fully populate a replacement list for each addition or
> removal, publish it with rcu_assign_pointer(), and release the old list
> with kfree_rcu(). Size each replacement for the actual number of sources,
> as ip6_mc_source() does, and remove the now-unused IP_SFBLOCK definition.
> 
> The issue was found during a Coccinelle-assisted audit and identified by
> code inspection. It has not been reproduced on a running kernel.
> 
> Signed-off-by: Binbin Deng <18983559317@163.com>

Reviewed-by: Ido Schimmel <idosch@nvidia.com>
