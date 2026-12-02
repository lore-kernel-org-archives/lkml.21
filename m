Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796199543;
	b=VJ94TG5V/kwcdD+lOzPtu3eFoRxTiMmYfdFsl6ugvovNQmKCXQwe81Iovz4sRTXmmAe2
	 1n6bmHvDVFb0fwilU6Wni+z2QeZDC2lK38M6SDdP0o3dgGVLyxzBb2v/HJK71WFKbYs/p
	 Kd8U8bmulxyNrgCZuDVUyAIFg5Gerhf5eF7furz6b1IdAt/gE8e50ZgTyCNlfzV1yyw8z
	 bxYEos/uiKdSHmVl2Xf/RH7maaU3268NG8TtVaGIi5xXwSKtVN5oeRnLlEcoERlDsg2V2
	 FB64cIzwbxkYILnTr5sOg3LZG9eSmCN/gjAzyIrgTttfCc7Fz8XaanLD++xMim4oKcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199543;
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
	bh=ISsiKlEldw/qg29k0e5eAhDRq6g+Dh8xaVpKCAhQQtc=;
	b=5G7qOdJYihiv2Tv9P6EwlFBlb5lJcX0oH7nZn0lPY/Rmim5gNtsd9WLRc+sokJutz27s
	 STcrpfOANLK6akZmnLKvfw/q/vZXEg+vIwYgAppUmv/iTBffaV5Vqg7LHE+Hhw35CZFf5
	 FFVawiZCG1IWvJuqC/AOATB9kPZPhn+FWP3zv/nbOGwp36a74cjMT1QMknDJHOkKdAPJ6
	 etjZdlI7XTJhylL70mrh0YOWTpR188qTdh2NF9er2g5AjE30LpZ6RS9IDtUZE+JGDMan4
	 aoILYFsVXKbtltnedfI9jMhSJCKywXq+3u2jU7zVG1ivqzVjufIAjEPgtLjTEVEAO4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Usxp2N56;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.9
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013009.outbound.protection.outlook.com [40.93.196.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A968A606A31A;
	Wed,  2 Dec 2026 08:19:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A968A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Usxp2N56
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tkdTwJSROHkAj78p7QqhmOCjzRQrO1oEiGXb+TTq+pp4fiiIsKM6nP/HCDeCMG+oRrcLfQoctmUZ1vXhyZ5Y1sRtd4pJP6oqPFGRy52yw+AS5yVMGObDSskH33ZDNGWcuXeu76KD/Su8IDpKt0WK3DJk40ptTgJsr/RPsSqEdofZgSNgVHVygfnK14YRnGUM6gB54B5yuLBnPyaFUJgorpeyyNox25n+bnAUrhCbmbHczQcs7th1qHZxN+ytL0HAYxE/2+wv2CmpfZAVgiEGvfvDicKX8x+QxYYMsaZG2/Wa32/LiIlF5dSYNk4tY4WabwFG1kYr3MiOzERxpz7FvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ISsiKlEldw/qg29k0e5eAhDRq6g+Dh8xaVpKCAhQQtc=;
 b=aa1TV92/8XmiasJ5VdVSPU6Kb6yWD2246XM79vaHHkCYjhyIVJ6YE4JX3cX1BWYSna6DtDt8aJ4hbwuQexbDGgLW4XFPmWqGC3VEE5kZwDjlhcsCFbLQOkc1J9cYe7Nc+UKcMkca8sI594mVvzyBPZpbsIDLMs0TI/l/XeFWaEKaEYLD0pajwb+oLVE5dnZxtKGePtBeoaNY8mYJFwdkGsf48PVcVfa2d4K7PKWgjIWj1SFvYbhSYpT2CbfMQACydOlFqomC18R3u1RcQMqpOFEBk/2ozbCF1OoRUvFSiH2G1GWQF/ywNZHsXsmltIlijQW6jzsnwd73fU56arFu0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ISsiKlEldw/qg29k0e5eAhDRq6g+Dh8xaVpKCAhQQtc=;
 b=Usxp2N56Iia1RHut2Pzg3FujhsL2C8IdLSL07MaKbppW62+4keB7leLVQbELTsBCQg1dUSiHEi1J0ddLZAUDVnW2PCG+hneyYGdiEZcuY8MIEvcQmWgh7z2UUekcK35d54q+lhccZhYCo5wonVQuglbhpI4ci19EUaga5+yuMcrubr50QklSxNx2l6XMzgBMjnu/pKF7FoCqvFI8ZP/EpuC2DJiuMRabXCCj4Tt6R0B8UxP+cn0GOYCWwTr8sjTNNFyd2nKsdVWwd0aHrVaVzrjWeJ3aPcDABVmd/5BelwK1Jnvn1UqNjJh7YS5cCOkJJpCzhhL2NLKv3o/cbNLxNQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by CY8PR12MB7290.namprd12.prod.outlook.com (2603:10b6:930:55::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 08:18:55 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 08:18:55 +0000
Date: Wed, 2 Dec 2026 10:18:45 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Ralf Lici <ralf@mandelbit.com>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Sagarika Sharma <sharmasagarika@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Xia Yan <yanxia@cmss.chinamobile.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] ipv6: advance the serial after rebalancing in
 fib6_ifup and fib6_ifdown
Message-ID: <20261202081845.GA2458474@shredder>
References: <20261126081353.55240-1-ralf@mandelbit.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126081353.55240-1-ralf@mandelbit.com>
X-ClientProxiedBy: TLZP290CA0007.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:9::7)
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|CY8PR12MB7290:EE_
X-MS-Office365-Filtering-Correlation-Id: a4173be6-825a-4cdc-c89a-08df504ce7cc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|22082099003|260925021311599003|56012099006|10067099003|260925021911599003|260925022911599003|261026121527099003|261028144727099003|261021123027099003|261021121427099003|261022105027099003|261102123227099003|261026140227099003|11063799006|18002099003;
X-Microsoft-Antispam-Message-Info:
	CfZOBW28DgI9e3RbuOyxAieq07F+EQn8L6FS4D7BZLTVsB+5Jkjc9a7nd43i4dlRY5h6S3Vm2IGA1QHp3eEALpl0DJtYz7qNSJ/41ACyyaDw1L4qJy7LIecIcR+ShHzd/afDr0CXl9/jVHHCxfg7bih6flUVoUZpO+/a2t4NDtjuciA1gdGv3KAf+5yy09VlDjYWd8srDUnHduY+0T5814YyFjMhikSRylPo8akomAh7UOaek1PqZFVAKHsKJaGA0LYrF5wYX4lEmd1TBEePei72Z5giUU2iQ210RW0obaRdyvPlVEq6mZ44OQi69QPUDDyeQueA3lK1Bod4NV5N8c02vGKItS+At5PVgCvDLmsgqpqzvTufE0DvD8k8kDPtBHYuKV0ftOKXDDcYgp934BKACjDyQiNbYnfbaTMzrWhxnzVyAR0Keeg0Wx1w4R0mHedunR9/ZknTqXm99Ebmq09xn2wxZhwLc8MVaKib1M6nOEDu8mIzP6gPhd712HahCeGwpp2K++tLVyvkviFwEU0pkmqLJU6+RAj9jbFAVtvIVM4HQswfa9jbIQ4UOY5cG5IDTvmUCNm3l6mUmnnSZT3/wt3gq9ZHdfYwersBakpkIDcsKmFfAwcgj4BCeALZ5wdppZ0e0y2sKRUQO446pgKHmaHzu3u6BS3LVtshsDE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(22082099003)(260925021311599003)(56012099006)(10067099003)(260925021911599003)(260925022911599003)(261026121527099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261102123227099003)(261026140227099003)(11063799006)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?XI9d0hF1B+FVpEa4E+vouyYDhcStbgCpxWfUpjErPn8/RPQcaUSHReDFJBt1?=
 =?us-ascii?Q?A7wGFx9jduHUxv4umKB4rrXiK3hNwJz+FUSF2txCO6C2WaDjOPeZCA8WrcKw?=
 =?us-ascii?Q?dBrPUCZ8XoUxuvQjf/BVZVk/C0NYlOT3XYrbDGbY1OHADyoK2Wxx73DXyyPR?=
 =?us-ascii?Q?pBg1Qacvn5xATVVn7wFuZEyCuHuM5HnAqMydbPra2nTgKLjjTOy0FixBhKR+?=
 =?us-ascii?Q?4idwa6eNMrbzpsF6+Xu2fsN49N2+6TVnA2lbXJZlNGoqxWs0HevnDh4eZkmP?=
 =?us-ascii?Q?NOOmhWD5+3E65JzXDerLTUTDLZcgGRS3nRGVBCVltx3b/SzoYqZELKKfDKDM?=
 =?us-ascii?Q?Y+zPsFDzNZaibN7rBXENLQHBsgTFvIC28pEXCd5gL3ZrcUE+JPjRpI0z402r?=
 =?us-ascii?Q?X7J/0D6Y+xNTtvruyL4nwKgEzt+zcBgOv6nY8bRlHNJksuWGXVjLa4giNdKb?=
 =?us-ascii?Q?piKusNUSypmyR3edRo7ZuJadrDTq5K4syftxNleonCFnidsLcxaXhp9E1hIV?=
 =?us-ascii?Q?4uaqD47hK8VnYBgjOR72MdsFbvAo6fe7GT1y41N1c3p+CWO8fXvP6oH04NKK?=
 =?us-ascii?Q?7vCxqkL2gEJ2fNwSjuOV1TaPJ2AGfs453dw7usviY0CA4OjgC5JaLeQf3r/V?=
 =?us-ascii?Q?FYpOZsLt+HLfwKED/GalgBZO3ObCr3LjW1fPE2c4u31C8V/pkZfxvZkKnsnl?=
 =?us-ascii?Q?d7h8yG6e5Ii+X78q5xTjvLgXgYgFYHaL1ypax2HaKAhhPBCWwgN8yOms/RbO?=
 =?us-ascii?Q?fQSOUqLj+kGvc6WY7S5VudQJZTMIlhcTKHiO6SeAg0IT8wF07B+uvrwqZWxL?=
 =?us-ascii?Q?4mlZyXC3l1iFY0tDGCal73KrRdr2Tqrto0EzUb5N5909L4Rus9nEwH9GENuB?=
 =?us-ascii?Q?NeevtTwUgfsD0KMUA+oJWGK8Ot0Qv4jGcGAl4drAmhWfLbelTnyypv9DLsBc?=
 =?us-ascii?Q?8yACrJI19Odg/EqClM/qZ4rRIlI2QSgW3VeHPQd/gHxJowr/ZrSCDrOKV99O?=
 =?us-ascii?Q?hTWzcgzTbnk1aBYLx/dTHK2M1XuWsLHB3wafx7ioDsCPBlUNItV0VRUiDwsq?=
 =?us-ascii?Q?AIHOdrl/YBlWlhsAFSVM0JBPJ8Pn0bXImdmVbloLcg5QjU5WlwNTA/UWbS0+?=
 =?us-ascii?Q?dqvngF5CyL2YqZ04xst47wE2haTMO+HcsK5WwQpxB7/0d7Md0FFkhDK6OUFN?=
 =?us-ascii?Q?r2K3zWrb+bL1yQDWWead854GCHyKJPVLz5nJ8h9PTbbkjhvjrdDW8En3ZHYE?=
 =?us-ascii?Q?sSWHFQurD9Pxwg5hOpmotUTg2gSlCUCQSark0sXKM67N3Jc7ZcT+pVjxjylG?=
 =?us-ascii?Q?uY4Y94A3cnDiEfgA2qt/btcGSwQfNS/OBwjWFp3T195HRhiesXok75QXX9JS?=
 =?us-ascii?Q?HIPi3BE71qbroSNOsKzrhUHfiTbGMP6P0gD6KBs5cKZ8upBy2x5nNBzHXVTd?=
 =?us-ascii?Q?+d87Vy0Emb8SRDbxx+Skqecrm2YAgYVtUkeGWRo1WRnlCdnBKIzudm0AgQp5?=
 =?us-ascii?Q?p9bzXc8FoCLgRQoZlyD8D4+RtXuiSNKfyul+kqu5dF/PdUcACB+Emr4CtUZJ?=
 =?us-ascii?Q?2FawV8ZtY6afKIUlxDu9UYsK6HsfDwxHbi9pUnH7wpwCul2H2dur++0ualdr?=
 =?us-ascii?Q?JzsgNDx8AByfLPctw7Dm/pScwrrzJm+4RzaNRII5sTMLnXUP4v8efSmmzaK/?=
 =?us-ascii?Q?AHRtxV47N4eWJk+pd0Bl2J2DfHTiaXS10uKBNym9Cs+4PV24?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a4173be6-825a-4cdc-c89a-08df504ce7cc
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 08:18:55.0163
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +V1q0ffh8EtRjVaPlKGZdP2id/AuGlrKu+ZOB+0cZky0dYGQ+0/MWWKxPbTbEziSlwPz1nB5stu4YgRzdPEqNQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7290

On Thu, Nov 26, 2026 at 09:13:51AM +0100, Ralf Lici wrote:
> fib6_ifup and fib6_ifdown update the node serial before calling
> rt6_multipath_rebalance. A lookup that runs between the two can select a
> nexthop using the old ECMP upper bounds and read the new serial as its
> cookie. The cached dst then passes dst_check although it was selected
> from the old state, until the next relevant change.
> 
> Update the serial after rt6_multipath_rebalance, so that it is published
> only after the routing state it describes. fib6_new_sernum allocates the
> serial with a fully ordered atomic_try_cmpxchg, which orders the
> rebalance before the serial update. The invalidation scope is unchanged:
> fib6_ifup still updates the node and its ancestors, fib6_ifdown only the
> node.
> 
> Validating dsts against the generation sampled before the lookup, as
> proposed in "ipv6: validate cached dsts against the netns route
> generation", relies on this order as well: a lookup that reads the new
> generation must also observe the routing change it describes.
> 
> Reported by Sashiko while reviewing an earlier version of this change.
> 
> Fixes: d7dedee184e7 ("ipv6: Calculate hash thresholds for IPv6 nexthops")
> Fixes: 4bc852006b62 ("ipv6: update route serial number on NETDEV_CHANGE")
> Link: https://lore.kernel.org/netdev/cover.1795642432.git.dahern@nvidia.com/
> Signed-off-by: Ralf Lici <ralf@mandelbit.com>
> Reviewed-by: Xia Yan <yanxia@cmss.chinamobile.com>

Reviewed-by: Ido Schimmel <idosch@nvidia.com>
