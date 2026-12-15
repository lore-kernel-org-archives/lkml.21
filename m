Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797353456;
	b=mScheUMkuKRHu/Q4iFZ2ry72OYTQu+nysL8ZWIWL0LmvpMOdKJSTPg+yA4g34rr6CXfe
	 S+C9oW2R6HjXY+6WS5/K/LeMwqSZjbjXshBvc39tBBH7i2/FxlXBY2ti+HnH7ULIuScdZ
	 H9PEc8BJp7vWSovGKKTtjYMb7ipnDMDTldLbpLglJaoRAXPOhm8RmfKhCwpekqPNrFaxr
	 pM+1XU9ngZQITG2ye05P0X5VhRnVGjcKUxa5pJm7/e+rZ9dYtJcryjKdVgoyn6/eOd05/
	 mV+kZiv5dizy+C9fQC8JsN3qFJWvJu0MRc2h6uujm1uKjVCBhAZLtKqW1uK7fxUvx6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353456;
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
	bh=F/JoPAPAYWTL7W6LcTr9JgMx8wyzMfHWMSZ+e+vSoIw=;
	b=nOT/ruo6j4jRkorrOJoD1YQZDxfCOv9WTyHgrw4YozskzgJ5ugqM0oivszmnKnoOMzZS
	 UKYSkK879C+MDf15SU5P7RaxUQ/3yQkqyZ4vUfnGKi8v+d7Nz/MzwWQ7q4+QUPKYEukGS
	 8kJCusmxbonYjnRgF3AmYsnx5xk5cV/+6rTmg5zD8o9WJhVxi55U7yfAepxPpO87fd5wx
	 zan4iVp4D7unoboVucXKQdx3lv4twR3GQGgZQ2Ol/rdazfyZyoGWImc4Yac6p2I0uyS0H
	 8qXPCWDEwhyzFeNwVzzoW30mzOV3bj5DL3APJVLa8xGWFvs2lJKCIiGBsaMHapkrSwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=q7s7dgzZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.32
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011032.outbound.protection.outlook.com [40.93.194.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70D7A606A31D;
	Tue, 15 Dec 2026 16:50:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70D7A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=q7s7dgzZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IRess/jlaRRL6JAXNQDkPAwDpGGAiSO/hnICtpT7hfyFuurJqGB6fINXH84EUEd5NxoCZZtSlkjhj40wyUJ0ukTM7CN0dLrg4pUnS25/DM8CfVSwH/ZGwErRb34QFkuFOkvAPsGpR/UwlFPhsBWKMjSupXKWGL3jq1bVZ3wB8NbHxZYxh9N+NAerMK4N08AXMkvPxR7lYJzSDmsufqtwoJBbboK1oM/AVQINvoMupIennQXIhDMpMnnudDLwZDyyoaQDo0ZSnCnLcd9ArYEwYg4gV/88LlPU+HRQJyzQGifgZDWLfj9Pne3KXD+sfDfMWsa1Dm5mV6/kGrepipP5BQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F/JoPAPAYWTL7W6LcTr9JgMx8wyzMfHWMSZ+e+vSoIw=;
 b=lUdBmur8ai+c3ZsmgMD5ibYMXbSt3MEn+hENc3jEOsJ5sDlMSbYa6arV9B+dKMyPDQt5n93l45/3iZBgbRWTX0IK6v96YiXbk0ssn12X+0UHkmYTiUc5y7ztA//5klsF7ImI1L5EajezaOP8jmv2DjOQdY6NKR5zJFfTjNFiqQlgRIMiksuMZym1OGB1sOFqHCVhDLbN5Jc6RL98TcVXA60arp3/WUSqu8eEvDxZmBMiLWoqbSUm3/RqFx2uuADsiNEqZwMgNM+MLOMl3r6NZAIBSG1HHBFvNtWKx7QGMnfb+PKWhEGHK+lyCg6obI2fZcSbgGYL+EqNDbp/HRP41g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F/JoPAPAYWTL7W6LcTr9JgMx8wyzMfHWMSZ+e+vSoIw=;
 b=q7s7dgzZkXuQZi2kSSw52sLNtYzQvWPIhhXOuiRKIKwoAKfh8Ney1LaA4myd7yeKYjbcN/jhHA/Yl9jrYL86ObioxqQep4eou7mfOZBVx5aASKIQd7Fonq0PBsF4d429KvNJY0nX81szm+TZCXPC+gU+qVrPAvuZHyi/zCyHahsvSP41NKOscaeHBugybbOgnkPbUJLnmjUkxRtZBjkP0VButWJuOoRCcjXpU5ASvyBMQ4heVi/y1dwSr4Xq3Kts9//qTbw5zOPzF4BSLUK+j49/ZHbWF5MhFwC3rwa1Qa1YImnA/szgjN36rizUBDzSv2AB8zMHy9Eu8bROLYhw7w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by DM4PR12MB5985.namprd12.prod.outlook.com (2603:10b6:8:68::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 16:50:49 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 16:50:46 +0000
Date: Tue, 15 Dec 2026 18:50:36 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Ralf Lici <ralf@mandelbit.com>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, linux-kernel@vger.kernel.org,
	Antonio Quartulli <antonio@mandelbit.com>,
	David Ahern <dahern@nvidia.com>,
	Andrea Mayer <andrea.mayer@uniroma2.it>
Subject: Re: [PATCH net-next v3 0/4] ipv6: move superseded pcpu dsts to the
 uncached list
Message-ID: <20261215165036.GA1727776@shredder>
References: <cover.1796977900.git.ralf@mandelbit.com>
 <20261214121908.GB1131791@shredder>
 <20261215111801.521144-1-ralf@mandelbit.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215111801.521144-1-ralf@mandelbit.com>
X-ClientProxiedBy: TL0P290CA0014.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:5::8)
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|DM4PR12MB5985:EE_
X-MS-Office365-Filtering-Correlation-Id: 1fe4bbee-0dba-4061-3116-08df5acb909d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|1800799024|23010399003|7416014|18002099003|22082099003|261022115727099003|10067099003|261021123027099003|260925021311599003|261022105027099003|261022075727099003|260925022911599003|261021135927099003|261021130227099003|261026130827099003|261009223027099003|261022113327099003|261026121527099003|261021121427099003|261026140227099003|261102123227099003|260925021911599003|261028144727099003|6133799003|56012099006|11063799006|4143699003|5023799004;
X-Microsoft-Antispam-Message-Info:
	NvyZMSweH4aUX+YZ9zddq9yXdQVFJxDoeji9zF0CrDVt7Zsn5jbFMF4gP0vBb9LS+YqIM3JpYQQBR+MAAi/IPtL8lzr1fNjAIyfNwU3reB5HClaWN/NqOUATqpizITuZIPaynvCeiq2bzjw51eJb2y84MrCkGIv8TSiEc1mWkzZXK95Xk6q1tSm2KW5rgA3iaRsiNgF+/H2Wk54R5nKlDiGDMvz2ozJ+ngcXhOsTVlipiGScEKLt/aslC6Ffmn/VTTgqK6g1WINzkBDJKLS/684AAiS6GGWuB1cxnWEmEEvIkuhccPo7LIkMmN3EiLWI4RrOu7vg2pEBNiqGHPCxmFFUricwZa1v7nYf+KGHyNL9ZzM6Zuy4DCz3GHQhdxOzQBNKsFdK4sI9sv2oDEt+HYTumX+3Ik1FRGcuF34cfEtWsx4t0Ms4zsh3jDnZW8BqdcXzOzQQyEJSbY4n3XV6XyteZ0WMAMZKNFiDgnKYTJRTXlORCMAqwOkDs2vFj6mkyldN1Cr7P764MLmX30lUOUfFfYo+cdbajO7mqlS1ZQ8EjfEXQG3gL9iu9IbFh/NZBA/1+sy2dYugKstnr7vDtKa7GmyidfL1jADLWH696nkyJ+SMOXVINeGkAf7sz11WGSFbeRMQzYIAwoUYfd0NivGPuYV2uJ1ynN20cvRezmM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(7416014)(18002099003)(22082099003)(261022115727099003)(10067099003)(261021123027099003)(260925021311599003)(261022105027099003)(261022075727099003)(260925022911599003)(261021135927099003)(261021130227099003)(261026130827099003)(261009223027099003)(261022113327099003)(261026121527099003)(261021121427099003)(261026140227099003)(261102123227099003)(260925021911599003)(261028144727099003)(6133799003)(56012099006)(11063799006)(4143699003)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?YzXAs8kXhcYyWRys2X0zcmSjFWM8hcpm57WqzRNmhtGil64W6QwCeZLbbPmg?=
 =?us-ascii?Q?WGUFIeNIhTh96sdyYd0TLk7Ym1gbJYEXsDoJFRAXtUpGMUEefTk/Rq+RjSOY?=
 =?us-ascii?Q?pSZkzNirjqb95lU+MY2DXhsPPhBDlCqlo2EyJob8bMkkKsUioFkbK0ifMZ7F?=
 =?us-ascii?Q?4ZgreKzCxbgulkGVGDWf95h3O46p+XVnuivsnhIh+I3shwwk0dG13T5038fU?=
 =?us-ascii?Q?oppXz1nq/AL8uU6NgAq/QHenWxqzwaAHJ8tQ/w2Var9HRV5WSDU5/ft8rtUl?=
 =?us-ascii?Q?bvx/7QbkrjC7eEv5jsPT0kThIgu86gLON7tf2eX3VOQzj2G/X/ga81cgnCJ1?=
 =?us-ascii?Q?OVUlb7rrFZkEd1wQR+z8G+zwKEh45YwV5B1fTkW0NudnvsLUkSpYzUzD/fdl?=
 =?us-ascii?Q?iV0S17AFXp3EbZP4GsJMZ6hBvFTA1K1YMzXnbrvfPfcf4+JmBjy942oudzQN?=
 =?us-ascii?Q?rr2V0i8nxR1Q5q0xIxSwzCciLAkh7bWRJxgCapANOw9ShPE9s84a5jFHZPa5?=
 =?us-ascii?Q?p4jyGqwW7/4XKnM93UpRQWeS6U773hzhW/V7OgAGIIRcJwWIibnnqc5KQ5/V?=
 =?us-ascii?Q?Nwfscil9Nn8DWCTqsnIO0B7Q46EEI6NCm2dH6sCiD89wh+b+hmpMWv8q+pZY?=
 =?us-ascii?Q?aTjpiXriHKsS0Ow7XSCd2lHK9MvGpaaVOwgp+qHD3Ql9p7aAR7WOfo9ZxJfd?=
 =?us-ascii?Q?GhTDdGHB3EA6Tk3atnL9s8kRFDF1lDXXF1C76vxV6nOAUjvuekg38aArCZrD?=
 =?us-ascii?Q?N5s7tEDGcwOmUHL6seisEih1qkfz1bwZ0C1Yyj6KJQ9LKaZR8D7FabbRXZ/g?=
 =?us-ascii?Q?CLPmSwQxhqStFTiQXI8jH3ZsnjkB1CohC+HrhfuxnZSFmnGLEDtpCw6VEJYe?=
 =?us-ascii?Q?T7HKotF2czT1lgkn8M/pb+W9qZ/9Py45ky/0/1S82mbtFnzDSL1gZIYYR9GP?=
 =?us-ascii?Q?y1X8IWFLNhxslZIKqxubbJKqFbm1KV6pCjipWxDLq+hZzGJ964xUVovsDHaw?=
 =?us-ascii?Q?SN0gF14pWymvTryvmvxWyQJgC0BDO9jOBTHkYzPFv73EKuXXdoFDb6bJ4dqf?=
 =?us-ascii?Q?QQKZGSUP/D6y8xdXDRLFftktW8ZtO4WnybF/rShROCG88M9mOqkVfME9NEF/?=
 =?us-ascii?Q?A0IVrp354EnI9FZwlInaR4NkoL5OeNFTsoURaeuz+RvXovdA3zfeUngwxTkA?=
 =?us-ascii?Q?bBPJszFfOcu3S2c8w7k919pjfK9FSbfnzZY+EXnK40KWQHGtboPw/+fsyKHz?=
 =?us-ascii?Q?LWqMyEZ4rgKjtqsWvvnHzYuGwBRLyAeFXTKnjyvTnAwqwvuGv/eLwuGhSjK8?=
 =?us-ascii?Q?HapXUsr8MQSdOTt4nXjMdRkUmQGA6+UrS2D6COa4wFyxlUBYHCyMnzjg07mf?=
 =?us-ascii?Q?6Xj71ypuz8rnPHxnhk7Eryr4JA4Ee7EAefatWnkESrr1YQhP6LaBo0p7lvIX?=
 =?us-ascii?Q?lhSHSXcy2+Ppqj9gJqNP4NA6+Sl/Ud2PZVykeT1V76HjXCx2mpLqsHGKaWFn?=
 =?us-ascii?Q?1nlE3MrcNGyxNcKF0eWsZyAqEx1qaCDJh6EKsWcWxu/+Mgaus/Z4Usut0cGa?=
 =?us-ascii?Q?UT8vToGSCm4jMnXPTr6IhQdmSeaZo+Rjs6l/f2G4eLVq0W+1M9In57sfA2QX?=
 =?us-ascii?Q?ArwBXrJDF68M+Pvx54WoKSRDaedAtP9aAljv8u3r4jdS/DdAcc8XR9fN8168?=
 =?us-ascii?Q?+fzWtW0dns6DJjSE9mM+rJOmWi6zGE4lJZeJDEwOIxkzq3ED?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1fe4bbee-0dba-4061-3116-08df5acb909d
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:50:46.2992
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /ov6e1SJMMlIVXXYZB/aGGENJXOo6CFTEt4YhRQr6iLD4iKpkkqFVqxmALVUu/qIB8P6YfPbHJyLGk8hgOUftw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5985

On Tue, Dec 15, 2026 at 12:18:01PM +0100, Ralf Lici wrote:
> On Mon, 14 Dec 2026 14:19:08 +0200, Ido Schimmel <idosch@nvidia.com> wrote:
> > Reviewed-by: Ido Schimmel <idosch@nvidia.com>
> 
> Thanks for the review!

Sure. Please pay it forward and help with the review load. The time
consuming reviews are those of complex changes generated from LLM
reports, but most of the help goes to easy reviews, such as trivial
changes or patches from established contributors. IOW, people are gaming
the review score (Goodhart's law).

> I started working on the main series and have a question on the ordered
> comparison for the respin. fn_sernum wraps from INT_MAX to 1, so
> comparing serials by age only works within a window of 2^30 advances.
> Besides a dst left unchecked for that long, a node that nobody touches,
> such as the default route's, keeps its serial while the rest of the
> netns advances the counter. After 2^30 advances, its serial compares as
> newer than every sample, so every lookup through it returns an uncached
> dst and every check fails, until another 2^30 advances pass. If my math
> is correct, at 1k changes per second that is about 12 days.
> 
> A 64-bit fn_sernum would avoid it, but with CONFIG_IPV6_SUBTREES
> fib6_node is exactly 64 bytes and its cache uses SLAB_HWCACHE_ALIGN, so
> nodes would double in size. What I have in mind instead:
> 
> - net->ipv6.fib6_sernum becomes an atomic64_t. Its low 31 bits are the
>   serial that nodes keep in fn_sernum, the upper bits count laps.
> - When the low bits wrap, a work item gives every node a fresh serial,
>   as fib6_flush_trees does, so node serials always come from the
>   current lap. Until it reaches a node, lookups through that node
>   return uncached dsts.
> - dsts store the full sample. A dst is valid if it was stamped in the
>   current lap and its serial is not older than its node's, so the
>   comparison is a plain one, and a dst left unchecked cannot validate
>   again. Nexthop-object dsts compare the full value for equality.
> 
> The cost is an atomic64_read per check and a full invalidation every
> 2^31 changes. Does that sound reasonable, or would you rather go another
> way?

I think it's too complex and I don't like the work item that needs to
bump the serial number of each node in every table. Let's go back to v5
[1] with some changes.

My main objection to v5 was the stamping part. A dst entry gets a stamp
of 0 whenever a FIB change (possibly unrelated) races with the lookup.
It is too coarse considering that this stamp forces a re-lookup later on
and invalidates an existing per-CPU dst entry which might still be
valid.

We should take advantage of the per-node serial number instead of
stamping with 0 whenever the two global samples don't match.

Let's assume we take the following samples (as in v5):

G1 - Global serial number before the lookup
S - Chosen FIB node's serial number
G2 - Global serial number after reading S

We should stamp with 0 only when the lookup raced with a FIB change that
affected it. IOW, when S is in (G1, G2]. The wraparound case can be
handled with:

if (g1 <= g2)
	return s > g1 && s <= g2

return s > g1 || (s > 0 && s <= g2)

It's possible that we will unnecessarily stamp with 0 (which isn't a
bug) when S wasn't updated in a long time while the global serial number
wrapped around so that now S falls between G1 and G2, but it's rare and
won't happen again in the next lookup.

Also, we should never cache a dst entry that we stamped with 0 since it
can never be re-used. Simply return an uncached one and don't touch the
per-CPU slot.

The validation and re-use parts can remain as in v5. A dst entry is
considered valid if its serial number is equal to that of its node. A
dst entry can be reused if its serial number is S.

> Also, so that a dst found in a table before a rule change cannot
> validate, I'd take the sample before the rules are evaluated and pass
> it to the table lookups, which adds an argument to pol_lookup_t. Any
> objection to that?

Yes. I'm holding off on sending my patches because they conflict with
yours and this change will make it worse.

I have a patchset that aligns the IPv6 route lookup APIs with IPv4 and
returns the matched FIB entry via a result argument instead of deriving
it from the dst entry. I explained the motivation in [2].

As part of this work I'm adding a FIB result argument to pol_lookup_t,
which you could later extend to carry the sample.

[1] https://lore.kernel.org/netdev/cover.1795537128.git.ralf@mandelbit.com/
[2] https://lore.kernel.org/netdev/20261203090236.GA2961542@shredder
