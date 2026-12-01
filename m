Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796140421;
	b=H/Fj2wPG1V+07c+2LzH0iERn+fR3RVofVtUwE80ljCd8ev11753YoDClRawT1rNmb1BO
	 CSZ5Fx1Ft0bED6fuvmzF9Q8fePqpEN2gsDBIDME91GI/0ev1i1LAxi7qpEEwtvrT7ta5N
	 86dqf738FNDETK/NqorRclToDNy2UqXZOEUDt3GIEQG5zoTIcXAqrt6boQu5I0D+klyJP
	 CDPRc4J8AnAI9CCwytFyK6ZMakF3K8ZKBi3FDNeO9OAXdQHp1T64jT4yjcz6xxtIJjScY
	 j/adHPVcPLNDsIUH9uaI/IVvKaFuoI/mC1UaHJEAKeJelNWJEakJdVhPJ5Pgq4UiFzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140421;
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
	bh=De/vYr+IP9A1Czypi2075xYAKlMbXQLMulrZglTFBM4=;
	b=LZoyDMJN7egYUzzIGB1IkUUadAuvFQpWZQPjGLxUtG5ktic9X10aCJktrg8Cb2QP4/l6
	 ttS1re+zlOqbVJMWWWuTJaATktRcV/FecKFqUYPUL8y9aU89jWW3voym8PIUGfprW7kj8
	 w7mdGDxItR7s0c7j+wCTMu9hfeRm8et4Sou+KpKyUrV3ZQl7EaMJSDQsJ7Ox89erHKKJn
	 prQdBIm06yT2uNHLwWmtMaycxd1x4a8582Ze4ZMrAjbwkQ6MTHwa42f2Tzed9TWx7bIwn
	 7kZpJC3kA7rcUGcRxUQ5ZS6uVF+S1mxSMVTAt2YcxG1WkDEMvI4kvdTHR3bru2N4itA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LuvgEUNo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.68
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010068.outbound.protection.outlook.com [40.93.198.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D10F606A31A;
	Tue,  1 Dec 2026 15:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D10F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LuvgEUNo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JPoA51yrzujsJXD6OLeYkPtqozlZJbIPMZnsPydrI9qsDoHqhgilrBbUhzDso8h79X6o2lgegqyLVAPv50FLH/wPCom/mAgYTPwTVLcw6CcomxjfWERVSD2mqO1ayhLizNSNzUDxS35okJad6QaMNA04ANFbjz7b+CQiWt/EVf16cn1KFtHxqn9J0lXHsfDXbiDuhaBLsNmCBjV+H+yrWMrmCQSA6LjkNlKwB/yA7HdxyJdKVTha4BISwFdxXBheBvk3fuOef9D9H6bcMMjBecoAsIgjgaxYCaJKqLUDN2IuS3fVeoxD/e7UW6TDUBJ56Bdfg9cWoOo1caKOQzpI/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=De/vYr+IP9A1Czypi2075xYAKlMbXQLMulrZglTFBM4=;
 b=M8o7uFGJ3JhWfQ2e3A58JLTKIU30f2oXfJNfw6pqcPoy1PE/mHiSsa4+2RQ4HqLltl+HKzzzybbhV2bxara/nqi0e0XMQ5iH7fs0E6mn8REUZqiVCuGFGe/xwx8cp6uZ8aMcM0pt9p5jT12rU8ilnS/lm3FhbwilewcuNBOoJU2/ppVIroHrqg6MDgZf1wMlx332/73Dtgh5DGe3Xeeosn7+EkDfwdJNCQzulIvBE8DmhMvGW8sSkQahkCEE785HXkNoBzqB4JQME30y2jKdtBt+2FTmPMjH25mwbkqVM/qUlSQqHmdX2XbmuYnO8TUsieJ9UJkyELspVAe8HReUcg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=De/vYr+IP9A1Czypi2075xYAKlMbXQLMulrZglTFBM4=;
 b=LuvgEUNotrsUTPL8IGtBd/p22g3FpMxOwLJXEpCAlrj8m94NJbSeyTP3HtdnlHWvTgIXRaFKXkL5tEkwMIVpy6lqTafrR+3SCiG+08GPOzZxHORlhEz/Yl3gevRaK/Hw774ruW0TQptmneQ1ZyQ4orqnYbIC4HNPzeUopLZIn8pJ7Nq76iVbFnmZulo5GVMsxO4ZhHAkys4gjPaeAH0qhxl6bOn7/KF6CJFy2APNF52kJ69ZMMSocqmHvkQD9+BkpHlwUMu151hZujH+fLZ+pOwkZLF7WwVsODjCMYpjxhpvOCCk3VdpMm1bWziN/V83DAOCE4uajmbwHCex3m/lEw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by CH2PR12MB4264.namprd12.prod.outlook.com (2603:10b6:610:a4::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 15:53:31 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 15:53:31 +0000
Date: Tue, 1 Dec 2026 17:53:22 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Yu Junzhe <junzheyu1@gmail.com>
Cc: David Ahern <dsahern@kernel.org>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [BUG] ipv4: unregister_netdevice hang after flushing a DVMRP
 tunnel vif
Message-ID: <20261201155322.GA2192305@shredder>
References: <20261201115248.289-1-junzheyu1@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201115248.289-1-junzheyu1@gmail.com>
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|CH2PR12MB4264:EE_
X-MS-Office365-Filtering-Correlation-Id: b6c2cab6-7409-45c9-4028-08df4fc33f56
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|261009223027099003|261022105027099003|261028144727099003|261026140227099003|11063799006|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info:
	ZKxd1zzt2FRGWcWvwMgLPco0muvHGXpZlnbUy6AO0bbmx7KHcicCWc05f/4DnLZ5MXM7oXQA0L4nIjSkP8oGQQpjQNrHLMQq1cRqiQ4yeqLk/8wJXiClee9o9fHsq7PdY3xr9sVSASlxDcRcVDgGVjK6VMzVGzOXIFSFR2BkqHS0eIeIO3zQYVqAe5hDF5I75c/41M9T164rffVa4khIuEkwppyXmrm/bwLhBWCp9xe/IHNnNInQNVJY2QQFMXaLI0q5BZq+XO1qheU29rlh+DBT+A5TjCkC63swrUiEu6+yw0vgEhKY12aKmYL0Ma6bXF+6zfvpMLRnWgt08kFIIw8fqIzszmn1SC5sIeRM+7Pk88aKKzm7UxpDbtUlyR7J6JCQpL/wiRNR+SVAWM6mDcpyJ2vhNFdKo0X/Bvt6squ6pSJ9Pwc/satKgd/H7MzZtjo1FNzDwFGIgYFISJrBYwOSY5XOZpkAImwGrT+M/qeMGxrn75RA6W7cuQ+f9FuuYbBfAsmTmcGb5vxi2XU/LZ78j4FPBoqqVYDP8umx2uMdZl2KjyinrfJeel6Px+Ob7orcEVY8mfvC3rVGk7ZK2jsUJad6KKGtFTw8Lvol2NcuFMNwwjEgh2fwrX5HhxX6nFMo7NKTD4Wu6edvAJKRD9661GgxrdCehLjMdIcc12w=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(261009223027099003)(261022105027099003)(261028144727099003)(261026140227099003)(11063799006)(56012099006)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?+W1O6mtls1bS+tLXW9sy72pFGyyl1yra4sK8s7UYjM6zCXBUFEMHtJl7Udpo?=
 =?us-ascii?Q?uMwlxKzJVrduJI7870NkF9b5YbVyLeRA9RxaNTyZMVRx1cS5CR1qyT4T2rZX?=
 =?us-ascii?Q?jRPbdd8aFI97xiwWlODtKbhg271TSTxosIC7/Z9KkifE3AZJAuxJYI00GsPc?=
 =?us-ascii?Q?oVQhnI77UrW+WMjqiJdcLgVFfGxWWN8uiJmWKcXLNZqSNFS/1MoXxNOwmy6v?=
 =?us-ascii?Q?7952DPBP78siHTk2PbrLEo0YdO6qTIOT9o8aRe6vAK1r6PHWYaFjoCQwFBiq?=
 =?us-ascii?Q?ak9cDhopNDELFl5WXfv2mmVxujCQ7gePf3nLRHsnmei4oDBJ6OVjhFLXw2gw?=
 =?us-ascii?Q?id0adl/zNaDJl2Wzzo1aBXqlSPLN1VEbLIZs770bTSIIBMqpaiJJ20Fp9mz2?=
 =?us-ascii?Q?tKOhBVlDC/IXoFP2TMFLldwpGIo77z89Ik78RIN7dAK+xdVc5IGEmi6Nb8VY?=
 =?us-ascii?Q?D748eMrrXtehUhd6wcVLAECPQSlIBWW4BSJu7s5Ys+gruMua91mntOYAc2OD?=
 =?us-ascii?Q?Qn2pbK2Bgx6OEZAK57Xm6hXae7KdW8kOK+Swj2eR0NtfeNe9bPOVWAQVWFfL?=
 =?us-ascii?Q?Thf3dS01ann5Wd7Q8Xo67FXwxDzmhfbR0NV8iKE2kc/IkrcJSUVb8FVwv3LM?=
 =?us-ascii?Q?XUpKYdD6f30TT2JdSVvPys38WPZfMmzXhUt9dYc21JkG/fLe5lkbi296AXJV?=
 =?us-ascii?Q?YWd67pKCPMG+dMrVb8GzP91/zf5AcasbD1SXO845Hc1Qqlxa+eI+LHq5+H9+?=
 =?us-ascii?Q?DGxXMeRL1yckLT4FCapI/3RfwCHOZYm/GBUtVI6TGddkJwvfkEjMzoCREENW?=
 =?us-ascii?Q?JQPyJTBvlXV7GKFzfPb787WGm+dCKZnXfxOAp7guvtVkfxoHWeplFbtmbsYY?=
 =?us-ascii?Q?Aiua6aFxYTcZfs64XjNEiajkgKHwZiufBLnvWHqJ3Lqv/lcHrIpMwPSP4fgv?=
 =?us-ascii?Q?BCPpvB+MM2/G1VOReiFJwctSZ1y3G8CrAWd428gW7+RFJq24B6wKvnZpiqnc?=
 =?us-ascii?Q?XtbeMlprwOXhlfe4JGCmgUJublEnKrBEf/sJ2oxjNxdyZksUVmuznGYaIQD6?=
 =?us-ascii?Q?8hSLLMzWQcVoaBh2JNdT+xyiJT/4Itn4wn6YosncoKbsHvxcY+uBFZRncDtV?=
 =?us-ascii?Q?iMWLXpaBa9dejx1l/5jgQU2DO/PaB1QhfTZOLpb9mlOG43eBKxGIi7QrvM+g?=
 =?us-ascii?Q?q/HxvbpbgpZS4Lw2jXTbE6Cq0AYx+WHW1fdAo48l4T4HMk4b9ATEDD8Dp9Up?=
 =?us-ascii?Q?flrakZNr4ZgzKPZV/jwPhiiVMJOiBIW+LL1lZ5W+im0GOd01Zub9oE5ph+OQ?=
 =?us-ascii?Q?gHBQ0Ixdzarj5GDE5uAK4KE8Li9SikvKPoV3XgVG+ePb7c2FT0kaQE0imZhR?=
 =?us-ascii?Q?6lTU/NYtNLmVU30XfjUIFfKb98BxaKsff+C0JAQdfrZVolwExbMQGcfsT0dA?=
 =?us-ascii?Q?37hMhtM/jl49jLCu5x7nRhlkzq4oNlS2Wk5Z+4F35IuW87IwtP5FXDwOMNnx?=
 =?us-ascii?Q?XNY7+C40CvBUCzXh0ggCNDKGAYebNbrJcW+PIh0QkY4tlTRLJSu9c7ts7yd8?=
 =?us-ascii?Q?C70b4ESm5tOTQJC5KZ+NVZuGfagQIJ7+NmEbiT3DjomRlY1/Pta+ablV9q3J?=
 =?us-ascii?Q?EDjfqccesD5ZecdUIHj0HdXy2Om7SJZfsJ8BDMHKQnqV8mDRn0rgu4LM8VfJ?=
 =?us-ascii?Q?XKZ3j2NA/UdIAYuiWsdZgt27+dvT1WNHaK9CA4axzp58cK+A?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b6c2cab6-7409-45c9-4028-08df4fc33f56
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 15:53:31.1544
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LZhFdsRsFbQlxg6D5ZnHkK6kxORVsa/CSepjXdymaVTFgzYlqjLHIAsny2oEUaOMOy/2olkyL47Wq42xrgvG9A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4264

On Tue, Dec 01, 2026 at 11:52:48AM +0000, Yu Junzhe wrote:
> Hello,
> 
> I am reporting a netdevice refcount hang in IPv4 multicast routing.
> MRT_ADD_VIF with VIFF_TUNNEL creates a dvmrp<vifi> IPIP device. MRT_FLUSH
> with MRT_FLUSH_VIFS_STATIC removes that vif and unregisters the device, and
> the unregister wait never finishes. The kernel prints:
> 
>   unregister_netdevice: waiting for dvmrp3 to become free. Usage count = 2

More useful when you enable CONFIG_NET_DEV_REFCNT_TRACKER:

  unregister_netdevice: waiting for dvmrp3 to become free. Usage count = 2
  ref_tracker: netdev@00000000ee16fe93 has 1/1 users at
       netdev_get_by_index+0xb3/0xd0
       fib6_nh_init+0x206/0xa00
       ip6_route_info_create_nh+0x10d/0x2f0
       ip6_route_add+0x5a/0x100
       addrconf_prefix_route+0xf6/0x140
       addrconf_add_linklocal+0xa6/0x150
       addrconf_addr_gen+0x14f/0x160
       addrconf_notify+0x460/0xa00
       ...
       dev_open+0x36/0x90
       ipmr_new_tunnel+0x140/0x200

[...]

> On Linux 7.3.0-rc4 (93f51579e, tag v7.3-rc4), net/ipv4/ipmr.c:

Please always test on the latest kernel. Bugs are being fixed all the
time. This one is probably fixed by commit a0fe1a3f390a ("ipv6: Flush
rt->from in rt6_uncached_list_flush_dev().") in 7.4-rc2.
