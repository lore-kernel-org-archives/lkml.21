Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795942809;
	b=XCa85ihCnXF0A0aEM4pkm09/i6q6dChnzSCnpSFiSb4slLHcSphFACnI+GiDiecpctK7
	 dDeTCCF+/+2zmbSG5NXP/oQXLmglKfKO8kiMnz+ovn4eyr82TDsXTsbILFN5TecigcuwR
	 /WtgJO7LVK6rPuf6W6mCG3vxuZ25l+XIrK3eZdFPEdNY317/9RsCOg6LvIa7+F02IU5oI
	 7qLa0XLU+MaxIj0XJh1M8OKzXfjImfkkGIX5qOubZQ3DhDK2zOV7xsuowP5SMJFFHMaEG
	 g/tzIQqc3eU9i7LrrFafwbnfa/lAcxanNGT1q4W1p9xJYJ673QXfNxbZPDymJfTDjrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795942809;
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
	bh=6QzFJ9BjhKIGEAEcZwKE3CXJxrBTQwD9J8MFOOULNR4=;
	b=Gv1zKZsLSRXsXQJqYPHxEWraF2N74WqgIu9kLBX8/1nqFk1LgDAMa1uh7F/E1o5oVsRj
	 2rSbxO7uFDcbg86PF4qEUnizV0StShHFQ3+sCZNsLl3mq8+8B/9FHVaRwjOP4xJnje+Pu
	 Wa3mWtqiC7lTDaPXgpq4tygx1E3XwQLzFKScEySBny5DVd7ho442uGnkPo9JJ27UkWCsp
	 N1ygw2cjDkAx0RhYxLRpQvDdK/EUYOrTqXYkOswGVhZw/z9Ve36bETAJ5VPX7khBFXWs5
	 0z5wXzWDqtJlLQfADvrLZ5FvI6ijiklxFqSf+luqIQP9u/Mi3rZ0WG0JHmjvNkWdqPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=enhv63kn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.56
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010056.outbound.protection.outlook.com [52.101.85.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4546606A31C;
	Sun, 29 Nov 2026 09:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4546606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=enhv63kn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hGEZ/a/a3lQmndWvmZZMznRoq3ZdqNuP0+k4bKmVqgWacFxNgA8J5bAaohEK/TrDPnsxwNOJJt1rR4w7SqYRkBuRuq9FjIxkhfVawpRsHWqTOazg86n077Ne7JvD5UqNceqM0o1laIyB2LHIm83jU0Isd+9yjzxg1ISYS8WR+2oO/t/zXkMoiqRPLfD+OKNSJNpjAmxN6+hUjcW+PSyjTR2JajuFa9YDFk9hpgpAi0V1MsBU7MINwG04bq6nQREi+rjYF4v0DX5ge3SGGleitxmipir9Pirz7SymHPnBi/dmITeGt/hDGndVVpmcitZFiA2MIUDiWpSUkLqHISYo1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6QzFJ9BjhKIGEAEcZwKE3CXJxrBTQwD9J8MFOOULNR4=;
 b=I7fxEAIAoEjOPR1M8kacybyj18/r20eHZMW29IYsLSakfOn1rUnafrDGng7ZZOhg0Xccyg+SjEc6aDdbpyXlDS4iLGnVqvMwqY/W4N4KqhMrSufd9q5lqtAuNojVymnEfEWxjtgsDC1HBFHP0CiY12XIHLqepVRxQY9OnV6dj0ISRxp5pAzhaHmM5nBfFrk9xeGF9QzD7YGVxpJQLPm9FO9N9iIcC30tpwP2K/VqyH7EpsjseYA6jCiC5g2hJX0Z7QBc5aVggUCWcUbNEroIEYIBfEtUCtW7cjwsQqC44Qlh6HK95IHf3ctrqCI2JdFmKihkOl2gbse1Is3FKpWYPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6QzFJ9BjhKIGEAEcZwKE3CXJxrBTQwD9J8MFOOULNR4=;
 b=enhv63knsFaGYW/fVKnG2ieKTM4xzg8U2Kccv+pzZvb4/tSlX052YcKFKeL+ebjeH3kppP4X8efNKgixJyk21TIhpntP3dmxLntsteXvJCsmt3bjJJ8Ww4FgTOMw/PCQ4JmJAaudg4/vaA+TbimxGrFK3Y7VYZINNtWk0o8q9Ely8cpbqHn1MqReRE164vzDX1sBqVHHfztGLbqACLM27GI4XvLf7LUelfquK8kebIwHmAOyWp+s9G+6iVyfOUEhIcyzp2gtYhoXPEB6lZ7ejgO5TgvNg3w/HeeFwaD+FBYGtz3Pou8Yexi5NhKPzQjansK+crdWgMnfY7R8A85JqA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by IA1PR12MB6555.namprd12.prod.outlook.com (2603:10b6:208:3a1::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Sun, 29 Nov
 2026 09:00:04 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 09:00:04 +0000
Date: Sun, 29 Nov 2026 10:59:55 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Sam McNally <sammc@google.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
	David Ahern <dsahern@kernel.org>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next] ipv4: route: do not allocate unreachable dst
 for non-IP packets
Message-ID: <20261129085955.GA594066@shredder>
References: <20261126024858.4013811-1-sammc@google.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126024858.4013811-1-sammc@google.com>
X-ClientProxiedBy: TLZP290CA0003.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::17) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|IA1PR12MB6555:EE_
X-MS-Office365-Filtering-Correlation-Id: cf03afc3-4a44-4ba0-8aef-08df4df72851
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|6133799003|22082099003|18002099003|3023799007|56012099006|11063799006|5023799004|261022105027099003|261026121527099003|261102123227099003|261026140227099003|261009223027099003|261028144727099003|261022075727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	kc5q8YTiAb7iIs9346jxjWKybH4hsryKgBAatRiYbRCZoK6NXW2PepeGXtFE1PpbrFCmveayjOFgb1XRRKLbYT8hzHjGdxfOItOC97yqfYoXxk3QAJSEddSagiQCPWExWdJyCeGsKDxW1WSmyDuUujVP7w+LOcT+xRwg7+bwPOC6R3rNhOqeVPnxBRGKldM1BHo3UX+3WSfKcbzNYUW1GJBQHz18icHd89uQdFeaH0JhhOhDLUU8UM1Mnq7N+EEHrrM+vGE2+M8cdploYjPSF/cPiS6XTBgPB6dDlrqQvBtsAJ/TK2++gBbRCMFwntY+MjENlIqV564YBQIxdMtbx18AanlXkvZUUUJyzDl9f9psRRd4edsqpV3HXyWWZuct79eYR9LqnkPMf7l7AOxKwEFZnm08+EBVZJd+RyP0l7Qqana1oguLOdB8/WRsNJake189HIKWth438PszcuthOoRyl0Z6kR9PHTaiB5MZt+peE6XJ2SPQOLDN9B6EyTN1uEq81J8oOuFtyNiA6xyJ/adnTdNDPHhAQBx94h+DPdfLxr+He8IwTRN/qog82Gb3pB4gDlUUSUO3hTVkbCbp7aUyF7IJ2KMP3o173iERJ6Pth2IQmA9dx5YGYXZid3m8vNFh/EnN4DFT7343E3XSu5gmkHDMMsvUb35rvqQC+fY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(6133799003)(22082099003)(18002099003)(3023799007)(56012099006)(11063799006)(5023799004)(261022105027099003)(261026121527099003)(261102123227099003)(261026140227099003)(261009223027099003)(261028144727099003)(261022075727099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?OGGAlEOiAYFpRezAzc1TqOFHIH8UoeQuqoBceUqhzazytyPseNqYkRR38JrT?=
 =?us-ascii?Q?cLqcF2+yfaHAJ67MR/527w0ulN+F9IvrLxlY6RiDJgR727eWCPPuMZYqsL0U?=
 =?us-ascii?Q?fbcGVxLENCyNELYdvlp5I9Q41b2IDjIzGzDGJhDnweetZhdkNqc1KjYW4dMO?=
 =?us-ascii?Q?izdJpuZKVSqX1Se3oCrAff7+rHTW4ClS7WbWAbZWdBv8L4RfLVXu4J12iPtQ?=
 =?us-ascii?Q?XSDB/2j+NeqU5XMNuWQ+sDSUOVpKgn3XbsDCEJv+vIoMV68WTXyl0KC2lPBS?=
 =?us-ascii?Q?CcOkFLmvMo06od8U0nVjNejM7dbI1QG9StUcKHZ099kpk0VV1xtsKwP4ovmN?=
 =?us-ascii?Q?oRNlri59y9oOMuEyovWQ3xDmFT24MTgu9EUCes8OKvPO9UM5pv1v6AaCVs2u?=
 =?us-ascii?Q?dYnrnXH3loPUGLaI7NVGUFS36lDKVl9ocZ0xL3s0PL2D3uvARySJLDXNR6Ir?=
 =?us-ascii?Q?I89Y1WYicJuNsEQZCdepbuLd1jU8uqMgrKaGnGPX11ZHktXyPmT0L53w3CYw?=
 =?us-ascii?Q?Rg6bZD0i+QGK8IZgSK6uie6lkce2L4h+MIeVJxuPf+ckJcstRrVXYGNN3zVT?=
 =?us-ascii?Q?H7pdb2fCH7ETPNoIlv3Eye/uyJCfgQvz8FiVg2QiatzgnR9JydKT/9+EDRsc?=
 =?us-ascii?Q?BgeCful7aj4yJ+i3EKdJ1lOE8fEO5kLPVc+doDPJtAMOJFUJ8Hls9UNFwUvI?=
 =?us-ascii?Q?28qIqtkb3uoIsWKjCv249gFBF/moLRRzg1edTpHf11XJ5xxFccTTT2u39r1f?=
 =?us-ascii?Q?ovC3IE0M+QHz+OdaFHOsiaV5sOHIy4FjCY7VWQTzIv4jsQ6pdf3t2OIWKo1l?=
 =?us-ascii?Q?PURq2tjIBbpxaPqtbrPoi4SzBaXxW45Rd0EBWDrT39Qdye0sYiuLtgMiOYjT?=
 =?us-ascii?Q?/zkQrEj7F5U67K2XM0fTyrE9o81nswSiVWpcIr+FAe6HhtD+8LJvnM9Up10R?=
 =?us-ascii?Q?9H6mKysAIKUrXhUY2XS5BI7dD2sesPO5sSi/N/xKKsg2tiP6+PoVGIxq70uc?=
 =?us-ascii?Q?ZKKrsRlkZkHlT0Lm3Ywxm3nGklhJfHW/iE5WOEtG1sxWWHpHZS0Eco7tyGwu?=
 =?us-ascii?Q?kDviEeYPxYohVCVGSR9rcx4+H6VrFcTpeUuiJUoQno9os+Itw4yD7aGzx5Dz?=
 =?us-ascii?Q?EFccQq34kzQas1xCTzTgjtvos9cfxWjg12gG0a2Re3VPKim2rPpC+UHbRg0m?=
 =?us-ascii?Q?ACl3IXeY1crHH+9+cEVRdDHENOt4Enb41TKSD7TJ29/t6uRiauUD4tBvc4hm?=
 =?us-ascii?Q?v0cXMr2HV3Sq9S3kyeyCWS1isbTuTbogJs36Sjky1C/N+WKMUKZuPqROaZII?=
 =?us-ascii?Q?4MKXR1Pt+Sf00JfgXX55QrK65PAWlpKUFEDqEcO96XhZXhr4UYj+uxX6IHty?=
 =?us-ascii?Q?lf8KlPInpCOrCdIrrtC0Zoo00ghMLnlmQubksbRm2IAe0YR3j5ilORkeAuJ5?=
 =?us-ascii?Q?ddnuoj1q0NbclrWjTFOyMAqLjCWxkA5m9hHucvCKv8igHdLSumNkCpOUBpYW?=
 =?us-ascii?Q?h3+XMb66FnHXEtGO01wfhB/kwH2j3E3kJRQ0Z5APamouDiyf6m5qKYaoAJnU?=
 =?us-ascii?Q?uU/KrILn3vAuBQ8BLoULVCQcQCxBz2jwXdgK8UNxB0TC3hECqk4SZ3zt/oDO?=
 =?us-ascii?Q?CXKg3gDYzgt9LWpY6HtjfjluDIEN7+GEyoPiay8AqWBbJX4cMRbQJ33yOyTd?=
 =?us-ascii?Q?WQCagfUtNpGYs4YO3qE/BhKNv6xfLfcogLdn6jnvDu8EBwC/?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cf03afc3-4a44-4ba0-8aef-08df4df72851
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 09:00:04.0163
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: n94JyyCQKtu+RAyx9Q8VM3TzfgD1i1I7jvA7JROEz0OYkVvU0iMPT2Orfep/6wdYiaPm1lvbWhZD3Q3bzrl8Fg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6555

On Thu, Nov 26, 2026 at 01:48:58PM +1100, Sam McNally wrote:
> When ip_route_input_slow() reaches no_route: (from a missing FIB entry
> or !IN_DEV_FORWARD(in_dev) for a non-local target), falling through to
> local_input: allocates an uncached RTN_UNREACHABLE rtable
> (dst.input = ip_error), increments in_slow_tot, inserts it into
> rt_uncached_list under spin_lock_bh(), and attaches it via
> skb_dst_set().
> 
> Non-IPv4 callers such as arp_process() never invoke dst_input(skb) to
> send ICMP errors; they ignore RTN_UNREACHABLE and release the dst in
> consume_skb(), unlinking it from rt_uncached_list under spin_lock_bh()
> and queuing dst_destroy_rcu() via call_rcu_hurry(), which wakes RCU
> kthreads immediately since
> commit 483c26ff63f4 ("net: Use call_rcu_hurry() for dst_release()").
> 
> Return SKB_DROP_REASON_INVALID_PROTO at no_route: when skb->protocol !=
> htons(ETH_P_IP), matching brd_input: and ip_mc_validate_source(), while
> preserving ip_route_input_noref() rp_filter source validation when tip
> is RTN_LOCAL.
> 
> Observed during idle power testing on CONFIG_RCU_LAZY=y systems, where
> background broadcast ARP traffic with IPv4 forwarding disabled
> repeatedly woke RCU kthreads. Tested on x86_64 and arm64 under
> synthetic broadcast ARP load (~45 ARPs/s) and live /16 network traffic
> (~20-40 ARPs/s): live in_slow_tot dropped by >95% and 60s idle
> rcu_preempt wakeups fell by ~70% on arm64 and ~75-88% on x86_64,
> raising x86_64 package C10 residency from 62.5% to 84.6% and saving
> ~100-250 mW of SoC package power. An AI coding assistant was used to
> help analyze the code path and draft the patch and changelog.
> 
> Signed-off-by: Sam McNally <sammc@google.com>

Reviewed-by: Ido Schimmel <idosch@nvidia.com>
