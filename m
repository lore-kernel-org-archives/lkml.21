Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796727403;
	b=W6juofd7DEsIS6ZBM0gxiS75uhjHiqTZQNMya+b/Hg+ho95tNEP2r7sQaoBVjmztbuQw
	 sCFW8AvjiTP0ufhoQxzs7QKf+Ip99+5RKaYlCwzpB8wytnY4NeUyE5TBKmjYCKof13PYF
	 jOuSDGFiPRkio6tww5baOIPyCC/KWPEMzL7jm4AbrcgQb2j74JTE/ynwBsQ7gHjsbf3x1
	 hlCPo/d0yWmkTNWIF7wOfQdE5ngrvUJxmz0VFZhUMnqovR6uS20dTC2QEPZ8xmPobSlJL
	 7GHP/5IHJvBV5C4dTKPWPvbduom1IYLlcY0rA5fh+S78e0FVvVaNCWEnGJzbTifI70Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727403;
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
	bh=WWtdfuVh7L+PyQfLpgi+YrYqsA09ZzKGEMhddEZXq2k=;
	b=ZAgprfPYQUybDvkJTGnyLrNemdOw8kuh/xguZSSgsacAfa7UWNxfz4Z9J7xOl+fdOCT/
	 EauP+TDy2i3yTSPvsVZ7Z1bYE5SRO/DRt8RogsJrunTEpPV3Kw7mERUobLHXYwrP5Y63k
	 1938p1XEW24qSoHLIRPPEUj3meapSEzKxJ49J1lf5v600k7/j/COBjLzqJF2yZ0292bu2
	 JzRjwJV736bXv6rCQ/hKgq58hwDQKzc7WSElxql/hTahXsKADc7zEm686qse6JBRhHil8
	 F4FOsmo8DWLSbQGX4WgJDJp+zlnrA5auW1o273dQH3eVKQ6basqcfMTaJ2e8B+WUPYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gWPf9sb2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.25
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012025.outbound.protection.outlook.com [40.93.195.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE9CB606A31D;
	Tue,  8 Dec 2026 10:56:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE9CB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=gWPf9sb2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JNJUnFXL1D4ZiWAT51GJiZu+iXiGah9ejUznlz2nm18Pj+4xG4qRxYcdoQ+/ki9wnoD7a9Yzi7ML7gx9BVRtYPJpsbP4bG6xsgx/K/CVxm1spCh8gBYFj5fqHe1+HSLWGwD1rmMVpDv8+FnwL14MSR9O42fAn+feoiDjwIacQMJmZsfeg8Ch1B4mFI1K/IYobcIbxemhue0x0Hty925gvIjUk9vMsJd6qqJQd52AExtbCGdZj+RzcUJ4CrjWTl+n2+AB/G1ZFHhlCoPR+tfc8T8s6YjFeOj+leozoEOaoNwXqVJcGf3+2/5VrC9u7Xm37xH3bQjpqCedIpQLBGVgPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WWtdfuVh7L+PyQfLpgi+YrYqsA09ZzKGEMhddEZXq2k=;
 b=eMqm8VxwlxLnC+7PzHONHDfiQ2T9Y4avDMCXbW1Q9HQoAowvuLGcdTWRFk+zP2BmLj1k3Yj9azzNwq9/cJr1pIEb4P6ctnij1PxT+9yJNlDUXr9Dq4BEDWHiVEcFV5lj5LQpynjvG49ouXDuadriJZ/DMAE0yqKTLFV4z6I17I1hRo6pQqbYKlf4iAxe+81fmt+k7iUGvg6yJmGhYV9m4e4qyyUGME1s9XOwMEESlRjtHxLMT8ompfZGKljBu+sVVSzDnt02MYWfkNfbYpbSQqoJZljqa3pvlIMaJHW3Xg0QrjT6hyykLrEMFTFr+66tEzI3dRTMLLc/cA5wXfYY0Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WWtdfuVh7L+PyQfLpgi+YrYqsA09ZzKGEMhddEZXq2k=;
 b=gWPf9sb2hAAlzlXI7vLo/YCK397EqXyAxO4dGU5gTlC9JVsRYKq4hHd4mrpVGA+iU2spHEpaUjDhhPgUVntzyl7Em24dN9TLVN/2xIcVkLIJJsua18jdYLht3FTSeqb1oGTdxuoKGxAYHO95QtbDLVSt9i0rV7XXonuTi2655va3Uriz5XdNymeWrMQUeLpw7Zp+FtGGG8YWq7MzNZ1PosJB0eweMk/hGvxFTzEX2QScV1lIcaOKeU60utPzwDLzJ8rpN35zpmYr4mO4XShSJHWAU5egn1E9B+6bxyRNwwCfB8ph/5vQ2QD+HUizyoZksnlWQw5R2PuxGQUDiqJy/Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by DM4PR12MB6640.namprd12.prod.outlook.com (2603:10b6:8:8f::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 10:56:38 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 10:56:37 +0000
Date: Tue, 8 Dec 2026 12:56:23 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Ralf Lici <ralf@mandelbit.com>
Cc: netdev-bot+sashiko@kernel.org, netdev@vger.kernel.org,
	dsahern@kernel.org, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
	horms@kernel.org, linux-kernel@vger.kernel.org,
	antonio@mandelbit.com
Subject: Re: [PATCH net-next 2/2] ipv6: allocate the flush serial under each
 table's lock
Message-ID: <20261208105623.GA919883@shredder>
References: <97a514831d146250ac95222f55ee5a9334b624d1.1796382778.git.ralf@mandelbit.com>
 <179647124393.3146.12155290401829441082@kernel.org>
 <20261206102533.195090-1-ralf@mandelbit.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206102533.195090-1-ralf@mandelbit.com>
X-ClientProxiedBy: TL2P290CA0009.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::10) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|DM4PR12MB6640:EE_
X-MS-Office365-Filtering-Correlation-Id: 1f7a5fce-ed4f-472e-ddc1-08df5519eea0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022075727099003|261021121427099003|261026121527099003|261009223027099003|5023799004|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	l/+LvH+wGAep/buCqzVop7t/QAfhSoH3AZMBj5D2m88ODTyxaPclaSMeRB9lVGe6CxBQCygyMarg8auXYJwzA2zgPCSV2ixg8w9y4s/b//5n4ygubL2KDY+ZlAyXY5ExadsaGWbs9Dj5JZjuDk47Ku6NwjdxfkbCTGzZ5a6eoyQAMcH0KO7/mi05Fyt6lzS+P4JoCPQRbsjfwWkzzGyKB26wx81IaU8G5OPhzAfbHGYsCf59NZlHjdWPtY4qAQb8PYlZZB+opfXNC2UPhECFfyEkyNNEXjxDHBOP8BjegBK8A2I66sYnfO8RZFFuacY9tJJteJaL1LEdzv5x2lfeffMY8zyk1tDl4qUKNX2zXYPDYWgWfjeBxA39LtzvGbmUvl93ZfCjypUcuxg8nQcw+FQmm314bjw4yRdYf1kht7JIh4cXW2eQx6uHOaim+EkJUALYe1bCh4dNw0ym4ngkZssIslTV/vf9G5GQhaZyOuXNRJpJA2eEPL2mReQeLmy4JAGK9T9bUoRj7hRCIspfZpqiaKu91BYqaC2Fl7M8wdf9OUw1NBBB1HGJxATsJBOKGorr9RGx2rCKogPbU5CSo339FubewX3xsCSCj6Y+et470BKDDj3HMSoKyGTnPcOP7NaNn7G/abWyIXv79+DOljUu804l6H6gx+P46Ciq/Rg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261021121427099003)(261026121527099003)(261009223027099003)(5023799004)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?bhqa2isbvIPSAi+OEQB2jq5lOkugrFO4/65MpTTZQ7dxPhjH4Km2SULvmyfM?=
 =?us-ascii?Q?59YRqGg8tot5rEj6qG+5eIEXDOhYEyei7FkTSZ0wE2Dgxc8a0bVQCKrJLxaY?=
 =?us-ascii?Q?5KYKB3uks7S0P6rkVHK7PCpj2qU6Ed1Ix6MdockNohUgzS4Mwm4ibMLE5LFw?=
 =?us-ascii?Q?Vyli23TETeDR6fmvCDBOX2aiYs/nUOL4Zie8eMyTUjnNO15QQzRTqM7jqK4R?=
 =?us-ascii?Q?tNgDcblSI5xuL6hBAIiNM6r2OzjwpnZOqbkiE1x4ih2xag42W9AtPQkA30Nw?=
 =?us-ascii?Q?AUoA0yC1/1CKIsVDpjMvwXVDK0mFNgdQnNmbQWca5c6FYyyt3rjIG+aGjgK6?=
 =?us-ascii?Q?rKI3dmUI3jr/3kj8UN6RuhrP/R/XbDzf4Rtp9hXr/QDrEKE5l9mGXfsfgv+V?=
 =?us-ascii?Q?8FlC2lP9CGie/oPqLgzEpX0WuLDUk1kS7eRA54mgLCCOJTWu52rWKAsrhMGT?=
 =?us-ascii?Q?PP7mPMcCRXHnYZs7aLa+uhxT6DFUo6uMcgCCKHEekEALn9bZ81YocgDk4IRu?=
 =?us-ascii?Q?R3BacPo5id20ianohGlEhqZ8SCuA26+m88BbFHNbykNJgKhCj46udEWhgs91?=
 =?us-ascii?Q?cQs8fTSExBP/MtfL+VsNMD6pnUPns+UeXRP2TeAaFTp6bAGmzjkzg2Ee/NPj?=
 =?us-ascii?Q?RiKsr2f9UvRs2nEKBk9zNpwVq9br5VXQ25aCSPTMkXBpevbizlsBBwm/FuwX?=
 =?us-ascii?Q?rPdaElNoIcXZJkCxTbHTdZNvTomaN70NnC9zoFBCfjZnwZUSShiPfwMaKLiA?=
 =?us-ascii?Q?3nNy6fUwCdpH4qXDW1T/kDY8uZWCDfaKTcy9mRCUVFrfoB5wsxxWFzAsq8o8?=
 =?us-ascii?Q?dHMnRpZVTkB+U2gjyPBCwqjrR6GoJ5yCPAGl6X/ckims9gVPb/8Oompcot7K?=
 =?us-ascii?Q?MC1FBEfxglQWIvw7KnzrFPX57oAKlUFjY3JDb6khQTzrWDzmW/lzFxYxfT1R?=
 =?us-ascii?Q?9Wcoq4ANeww0S3FxKyShkRwgmguUIjnNEv1mvig1mSdf3W55sFlhgwX7gKsx?=
 =?us-ascii?Q?A16iu9Hy9CTBFoBfF5rScMGhVv6ZrEKOLxZ+uwjUg3sr7aG37I7pmigQRedH?=
 =?us-ascii?Q?k8viP4Drx9ry8gzYqEBNJRaRwMPIXpItLYH9ASNSMidon7G4VQjG4vkcFfFS?=
 =?us-ascii?Q?ZM+FUVBEa92KuNnou8TgcW25tnKpGrutsp679Nz2EnZJxJlcQnO/rMfhh3Um?=
 =?us-ascii?Q?VVOfx8M3EH+cJOVA8uCXl30kz0RPQ4HcWSuKxd0+xeGvqyUQyvZ0CfIWEx/n?=
 =?us-ascii?Q?3FKUO6y13brBKXH/vGFLELg53gqMK+xL7hFgyu5OXf9fGlTkCpa1dOjkk52E?=
 =?us-ascii?Q?hKDlpBaFXx1p2iE6EegBL/JKxqe05HMnaS6t1yxERosZTQkafOYuIE4GkZQK?=
 =?us-ascii?Q?nZ5mEgdVVwVD6rN8lsIOD9wPxGhqphK+BkOalKqfolCJpvgTBe8OH/CHvgf/?=
 =?us-ascii?Q?SX4yx7IB0dB0iPMeIWvBfBaUlGYRgEsGmHpoQxDraCF9x6vPli4/Zpn6aTt2?=
 =?us-ascii?Q?t7b1E68/jivPy+unUspRW7ceF4FX15Jd2a5Q6duZyyboT8pW1+RmTepHTOFH?=
 =?us-ascii?Q?iOJvDMasP4VsuZvwTTCV0QoRuJqP0NJM2p8K+20DCM7q96BL3SF1FGR6LmTf?=
 =?us-ascii?Q?OHlRD76d0X0dLTuXnl69Ta5SxbHtEJKQ6QQMep/OdtbscO9MXHaPlYKWfrdD?=
 =?us-ascii?Q?MsC41c1NqEuq92JOc3lMq6sVh3hg0ogGhW6cJp5BxgqLLdOO?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1f7a5fce-ed4f-472e-ddc1-08df5519eea0
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:56:37.8509
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: I8awUQrULYQIIVNcIlUFtcY3HnAdiBJpHFCjXC6FaA6+MsGsRnelGCnPlLbsmtz3SjlqAOY4CzBeWCBFmBg/VQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6640

On Sun, Dec 06, 2026 at 11:25:32AM +0100, Ralf Lici wrote:
> On Sat, 05 Dec 2026 11:47:23 +0000, netdev-bot+sashiko@kernel.org wrote:
> > > diff --git a/net/ipv6/ip6_fib.c b/net/ipv6/ip6_fib.c
> > > --- a/net/ipv6/ip6_fib.c
> > > +++ b/net/ipv6/ip6_fib.c
> > > @@ -2344,8 +2347,10 @@ static void __fib6_clean_all(struct net *net,
> > >  		head = &net->ipv6.fib_table_hash[h];
> > >  		hlist_for_each_entry_rcu(table, head, tb6_hlist) {
> > >  			spin_lock_bh(&table->tb6_lock);
> > > -			fib6_clean_tree(net, &table->tb6_root,
> > > -					func, sernum, arg, skip_notify);
> > > +			if (sernum == FIB6_NEW_SERNUM)
> > > +				table_sn = fib6_new_sernum(net);
> > > +			fib6_clean_tree(net, &table->tb6_root, func,
> > > +					table_sn, arg, skip_notify);
> > >  			spin_unlock_bh(&table->tb6_lock);
> > >  		}
> > >  	}
> >
> > [Severity: Medium]
> > This now advances net->ipv6.fib6_sernum once per table in
> > fib_table_hash, where before it advanced once per flush. That counter
> > is not only used for node stamps. rt_genid_ipv6() returns it directly,
> > and nexthop-backed routes (f6i->nh != NULL) record it in
> > pcpu_rt->sernum in ip6_rt_pcpu_alloc(). rt6_is_valid() then checks it
> > with exact equality.
> >
> > So a single fib6_flush_trees() call can now invalidate every
> > nexthop-backed dst up to T times, with a full fib6_clean_tree() walk
> > between each bump.
> >
> 
> Only lookups that run while the walk is in progress see the extra
> advances. Holders check their dst lazily, so each one is invalidated once
> per flush, and a lookup after the flush builds a dst that stays valid.
> 
> > Could the per-table allocation be skipped for tables that have nothing
> > to stamp? Alternatively, fib6_flush_trees() could keep a single serial
> > and have fib6_clean_node() leave alone nodes that already carry a
> > newer one, once the age comparison lands later in the series. Either
> > way, it would be good to mention the effect on nexthop dsts in the
> > changelog.
> 
> Sashiko's second suggestion needs comparing serials by age, which the
> follow-up series using these serials introduces, so I can switch to that
> there if the per-table advance turns out to matter.

We can avoid bumping the serial number if it didn't change since the
last table was walked. It's safe because the check is done under the
table's lock: if the counter didn't change, no node in this table can
have a newer serial number.

Untested:

diff --git a/net/ipv6/ip6_fib.c b/net/ipv6/ip6_fib.c
--- a/net/ipv6/ip6_fib.c
+++ b/net/ipv6/ip6_fib.c
@@ -139,6 +139,8 @@ static int fib6_new_sernum(struct net *net)
 
 enum {
 	FIB6_NO_SERNUM_CHANGE = 0,
+	/* Allocate the flush serial under each table's tb6_lock */
+	FIB6_NEW_SERNUM = -1,
 };
 
 void fib6_update_sernum(struct net *net, struct fib6_info *f6i)
@@ -2337,6 +2339,7 @@ static void __fib6_clean_all(struct net *net,
 {
 	struct fib6_table *table;
 	struct hlist_head *head;
+	int table_sn = sernum;
 	unsigned int h;
 
 	rcu_read_lock();
@@ -2344,8 +2347,11 @@ static void __fib6_clean_all(struct net *net,
 		head = &net->ipv6.fib_table_hash[h];
 		hlist_for_each_entry_rcu(table, head, tb6_hlist) {
 			spin_lock_bh(&table->tb6_lock);
-			fib6_clean_tree(net, &table->tb6_root,
-					func, sernum, arg, skip_notify);
+			if (sernum == FIB6_NEW_SERNUM &&
+			    atomic_read(&net->ipv6.fib6_sernum) != table_sn)
+				table_sn = fib6_new_sernum(net);
+			fib6_clean_tree(net, &table->tb6_root, func,
+					table_sn, arg, skip_notify);
 			spin_unlock_bh(&table->tb6_lock);
 		}
 	}
@@ -2367,9 +2373,7 @@ void fib6_clean_all_skip_notify(struct net *net,
 
 static void fib6_flush_trees(struct net *net)
 {
-	int new_sernum = fib6_new_sernum(net);
-
-	__fib6_clean_all(net, NULL, new_sernum, NULL, false);
+	__fib6_clean_all(net, NULL, FIB6_NEW_SERNUM, NULL, false);
 }
 
 /*
