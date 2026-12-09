Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796838270;
	b=VEakZmtaGA8yxtLBHtL90oMeFtUkrMgsyCxjcviP87reFMgnpAtnUsJgXMqEJNy3c8qV
	 jjXIIRqdXdg1NsUUvUybcnp634LXWN6smV5lwlRPWPQg9BPyYVkrPZSaZC9rZ4VteKsON
	 DkP5Zu7qIcpzoemzXWghjrgJm3FelJjnwoiQnwxb0Jg/gd72SgG1i1xQTO1w1vztFzTac
	 tHMd5kbo6vE2V0NDcbo/mB1PvBhanCqks0wpeFF7dwwdYA3i6ZfNN4xsncAeMEu5q1/1a
	 xk0zbukA6mOQsNaPKLS+uCycwsH7lMIZKwCJU1VFRw6DWfUDnbvipqHjN8tgdWPyklg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838270;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=G7DF53ghcWpVb/kF3El9E2L9+slf26vjg+WgDLait+M=;
	b=SZTWW9QxGiCvGCWDS7rcs1XcRCcBK85yyNSkAyGvI7lWORdaa5No1IcFmvCHO/ykt6bf
	 q1jDBLo+msx4wXqvYK4y7h6P0jLkJSGoqMGQDOOywoCOSSt/kfQhBr7g10WvvnV7tVjln
	 KIgs2/CYc5YTut2u94Xr52EjeJe/2RCMIwPm5GM9UIBIDkRkLdhH+y0MPK7N4OLBLlKSq
	 UlqSuLQlFxj/a3mQw2/zDoIzz0g/Q3qxD+VP23kQt60WfQk3kHDwhsZmJknUqzfMr85H2
	 c3KGjo4Sglq8CM673ugrGo+37E9b2+UF4YGql6vca1RxIX/0shp0YlHnFcyUbul7w3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=sNTTyXvt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.59
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013059.outbound.protection.outlook.com [52.101.83.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ADCB606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:44:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ADCB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=sNTTyXvt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qKvPuhB8lnQnyn+8AbOfuGmfcxzl8QJTG1Ij9Kdt/LfWMqOX54/Qy0xFdoFLd64Howk455mcSP7B/xcMkQyLMPRSoECUKjD73dOGFZZGZuwCUtUtcV4W+5sbT8tLD+N9MkN/VED7yV3pvkz+dkadIUgo4ZW/FXk1OQbWAb7tK/y6VLv5FpOkhMe+n3V0qtdeS0UfH7CLtSB/73M7HBO0nWzZ/WVWccH1Jr8/paKAZQcl5BA2kPaGqpYitJdySIIAV/DzCM1mLV2+7IPJUdMjouVlOlNAcYSvP2ia1WAmO1QQPNVsRclYx+Z02sABTMLG4B+s6cn7jbjRecoWFYcfbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=G7DF53ghcWpVb/kF3El9E2L9+slf26vjg+WgDLait+M=;
 b=vo3Gbm3DsLbYd710DUV0e1oKw2Aluggv3ro8UoddQeLF9guh9CwMqzlAzHyamytr2ZMzJNBPkUL7wR+qLm7ldTJblU3YOm4Ap+A5n2pS6jwFagRC7Afpxjf+9EWY3OeqBkWakaxFuGjr9T+snmyXF+dQYzE87HfYdDXZQOG6Wk/4Jmhc4czN3n8cV9NiRAmitRQynGKdJyqmzzXanATGg2JCy5QCbDRDJF6PO3WzN7YhloxyA+QdqOsD4XfDGwENRqxXo5kq/ZfYZrCj9UIrsXQbFvLv38pmFm8+i9szahWNrGFKKjTShRT/tFsNq+ovwnT21dsL191HxNY3hJAuEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=G7DF53ghcWpVb/kF3El9E2L9+slf26vjg+WgDLait+M=;
 b=sNTTyXvta6SsVdzbX23ec8fDkMViTtSOa9vh5dLxgPgqMLXKHfBdEqKnJzjIPGJ2gdP/m9lXdhMhwUcsKEFug5jNlDb13aSt91bSFEq2WujtDmrMqOlteP7UL6mq43O65o1EZYTSRuwdiXVLBTG1TbUTPp4lbj9fMdkBGiSUiANrDzrNMeqo4OB1USvBiW2KcODKQDduTciV3cwTNYRdeA7tvetWbRg8KW4vhQ9nT1gxFCb+3SXWPHAdZ7Djy5ZZgVL2+BPhgCeibRg10gtwvmgOJ89CUs0JwLGAHNKDMgmlPrHVC+Uz/OlZyV8i4M9d3umbo5Y0p3HK8wEnOrNlPQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS1PR04MB9335.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 17:44:25 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 17:44:25 +0000
Date: Wed, 9 Dec 2026 12:44:19 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Sam Agazaryan <samagazaryan@google.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-i3c@lists.infradead.org, Frank Li <Frank.Li@nxp.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Jeremy Kerr <jk@codeconstruct.com.au>,
	Joel Stanley <joel@jms.id.au>,
	Zbigniew Lukwinski <zbigniew.lukwinski@linux.intel.com>,
	Ravindra Yashvant Shinde <ravindra.yashvant.shinde@nxp.com>,
	Bart Van Assche <bvanassche@acm.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/4] i3c: master: Drain IBI slot pool before freeing
Message-ID: <axmTc9_xZiRz8VuI@lizhi-Precision-Tower-5810>
References: <20261205065552.2594113-1-samagazaryan@google.com>
 <20261205065552.2594113-4-samagazaryan@google.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205065552.2594113-4-samagazaryan@google.com>
X-ClientProxiedBy: CPAP307CA0007.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:3::12) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS1PR04MB9335:EE_
X-MS-PublicTrafficType: Email
client-request-id: edb373f8-4af7-4a0c-9e59-f183a0d82a9d
request-id: 539652fb-8d09-4b24-fe96-08df561c10fa
X-MS-Office365-Filtering-Correlation-Id: 539652fb-8d09-4b24-fe96-08df561c10fa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|7416014|1800799024|376014|56012099006|4143699003|5023799004|11063799006|6133799003|22082099003|18002099003|261026121527099003|10067099003|261028144727099003|261021123027099003|261021121427099003|261009223027099003|261022075727099003|261022105027099003|261009220027099003|261009221227099003|261102130727099003|261026140227099003|261022115727099003|261102123227099003|261009221727099003|261009223327099003;
X-Microsoft-Antispam-Message-Info:
	m0lbDaq0DDfnbA/C2f7CFWJrjBb6cPy60flU34B9TOHDc+bBiJNEeJPF0D1kwJnGLufMMqyz52UEFDfMWfIltoIGSXROMj9sBj82Ou2pakfy3spZaTXr5dBj+keCgZfrx6Y+cENHqcaLvhhn6lrj2qYt8xaks48PWKEcc/beTeYB4Ghb+cj6VBZgKIRDSzB+j4iUgDCEN59GzK0ZEbpFpXo5551lejMCPePaPQg+yKqvtdt6LIEQGAKpFa4AiEtZUUZxtln1xkxy5hItQKBJJu8DZwX9D7jQKpAzQG9rUBI88Fo6N01R0y7OhNLLH0ROfsaYU1gFSfiZieQ+s/kqNpY6OMA0ZsWwyLiu+tO5+Npw/P7pAYRIy7ltFcspfxOBWR36ZaKKN6fFVdYo52hgsUoWQNfIw74B/MisaYkHBkbMjN6TjrdBDbFG7Wv51Wn2WYL7Zkjw31ImbHapQlgVxClnVxM9BeGS6ymZybxkferFJNZ7GqjLOm9g2fbNu3+Y1kLR80pvP1+1PAmpY2o49iPzOho4ks57WKnCI9PEErWH1cDoxuveAFxIaJ57pG3eMeV1fnSvXsTK7jFyavKoQf4ehVku137q5TmGcn22hDJV/SxYSXfcGd4tiV+qi6ma8CKdIQX/KU5t1uJ3s5s9OOiTy+cM4mVkkPtIlju0nX8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(7416014)(1800799024)(376014)(56012099006)(4143699003)(5023799004)(11063799006)(6133799003)(22082099003)(18002099003)(261026121527099003)(10067099003)(261028144727099003)(261021123027099003)(261021121427099003)(261009223027099003)(261022075727099003)(261022105027099003)(261009220027099003)(261009221227099003)(261102130727099003)(261026140227099003)(261022115727099003)(261102123227099003)(261009221727099003)(261009223327099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?9/6bb9w/3/RsrBaisFY4iEXjfNKpgGpUzbKAOPp+rtHbVg4+FG7TcuSjqSS9?=
 =?us-ascii?Q?vcD6xohYI6cFeLKPERoUWu3bA70axxWsxw5GDE5HLL1z35UjT9eo3FUnjd5q?=
 =?us-ascii?Q?GsyPbknEjqoQWbEiSbmV2AslehaA2Eq5B4HeTzlXbf8ijctKBSf7yR473qmF?=
 =?us-ascii?Q?XcmxFhuAkSRqKHleD6eEPoy+so1T+VsmAh5mop5/6tonx1OdOozIwXfFhqK4?=
 =?us-ascii?Q?EoMbuNgvgBShlvv/64HnY3t1RYKTyRvErYmZDSAB5lRnTIQVOj2rhs7WU0J/?=
 =?us-ascii?Q?yGy2KYkyGju4ZVZ2glHQd6bB+MIGdwcNknXpoYN2z5yZ2m2+BUYKlaGeKIKm?=
 =?us-ascii?Q?CgWM6m4MRpdHjahToamcRPA6lQeUR4KKS71l3tfbEfjQUWJ9y7nMUHy7kujm?=
 =?us-ascii?Q?GIEDZWKzl4e5kx5yvmsEkVkj5mo5IYaFE0+X0UBWo6PUOOWC7nI6hYnZq6XB?=
 =?us-ascii?Q?s79kvZ1QPy6hjxx+5MowIHauYDqx5LetLnoqHZNysLsWR0laILaduy4VvpnA?=
 =?us-ascii?Q?kg6lpgNf0JClviNX08W418e2lHjalU0HS5+sB2QI9IOEEGJt3W+H/4pfr28a?=
 =?us-ascii?Q?YXB5X2Uflcqa8DZFXM4QAvFOv8FWxq+VJU6utvwTFa8eAAk5htt0g43wHVgl?=
 =?us-ascii?Q?2HB4cEsNSqMTk6AXw2B804XJVIh7iq6YkOuLfUIzFZNiA6JCRj/+KKK3vxyB?=
 =?us-ascii?Q?vOTM935IJwvgTq39Sh6B9ETNfJyFq8MWeBE8CQCxEikFoRknWVNvOigzhTQP?=
 =?us-ascii?Q?W5Qam+r46RHUM4t9/33Edr1k4Z0wUN2MMY821WcUWdhxWvRM2CDNzHPrd3Xw?=
 =?us-ascii?Q?w3mZGC9pADz1mnVWV36Jf3gEMZvkAWkRjgDiWeIqbm9HboV7BAV9lYLSxVBu?=
 =?us-ascii?Q?ZKZ8k1FK48Pl28tfxB8CqZIlYRwtuozsF+C+2WJJBxQatT8tHCfd0B06P45B?=
 =?us-ascii?Q?gI2k9z2GNDqiZ25BmFDGgLATML+V2BFg4+hY/ah2QUrmt9UxiQMXVFqaQewV?=
 =?us-ascii?Q?bU4BB1XgZ9sN0NbDGaY+JqDPHysI03eOLDEfy7mzKcf0SR5GHMPvgKN8vV+c?=
 =?us-ascii?Q?E41rNIW6K4rqkFMvYAADlfzRdlAJn8YR2jjqeEKfmmJ0CBjV4+IfmGJmgAIV?=
 =?us-ascii?Q?7Olv9Zwh6wOddZoUkVKVO4xoNiCD82p5XYt8f/p6REzWu+Di6sNztvw+i9BD?=
 =?us-ascii?Q?ExqllssM2YF7XVnAblhd8E8fLX89TqzZ3/ecjTaXVmRzpPQyRmQSNz/CbXQr?=
 =?us-ascii?Q?Gnt4BsN0eFP7q14imeRax9hHcyoiNzeJVSddt/QpUa29ZySB1IB+iGAfqqxP?=
 =?us-ascii?Q?e9LhlS2GPd1azO4xD/wzn8sfPmXfn0iPJQVrxyH8U1Es+EZQ8F5Ertxj+esq?=
 =?us-ascii?Q?aWZ5gwl+0Q+6oYKoLUEDWXacpsOi81TXVeZctbm2pEtdRaHHE6XkA+CkK6ta?=
 =?us-ascii?Q?eQ9+iIh0iZNLkoFQcZ6Q+l9+miCN3BaGi6DsbCYoVpZHAQoK9A5oeBdMBZJ0?=
 =?us-ascii?Q?+jOpnyagNbDDNz+mX9uUvku9/2ph6c5be/ucB6Y6DLSrxC1aBShxavCYzQdR?=
 =?us-ascii?Q?2HM1SWgY0aHGn+OLSFvwjemn+50SJ65tbNsp4jyz7yXJPPTTjKz4yKFgrIpZ?=
 =?us-ascii?Q?u0O5HCiYeMXdjsJt+M0pZGitMkCsUd11wPWqSOOV0zfOx/0+Tou19fhD3x9R?=
 =?us-ascii?Q?ud/UII4ylVIEyS3LUVzIQvP0xpuSvRBD93aWfLGSOvKoIi1KD/VohYmOy3AB?=
 =?us-ascii?Q?60L9b+sG9z6m1JflrmKzI5kkf/44nWfQzDA81ifemt7m8NDGSZcZ?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 539652fb-8d09-4b24-fe96-08df561c10fa
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 17:44:25.6733
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 87w8GR0aPNNspI39dv5u4K/rC6xzDCaSAlmw+5jYDueQdCA8Ikh1D3GVTzlGq8ydA/BBrbaTKGjjHxBp+hb0yTqi+wjQIobThtCC4kmK5f9U8N5tzhaH7B5RjyU1QzNq
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR04MB9335

On Sat, Dec 05, 2026 at 06:55:51AM +0000, Sam Agazaryan wrote:
> When DAA re-adds a device that is already known, as on a Hot-Join after
> a target reset, __i3c_master_add_i3c_dev_locked() clears
> olddev->ibi->enabled before calling i3c_dev_free_ibi_locked(). That
> skips the wait for pending IBIs, so the controller frees its IBI pool
> while slot work is still queued or running on dev->ibi->wq. The handler
> then recycles its slot through the controller, whose per-device IBI
> data is already gone:
>
>   Internal error: Oops: 0000000096000004 [#1] SMP
>   Workqueue: 10-20a0168000f i3c_master_handle_ibi
>   pc : hci_dma_recycle_ibi_slot+0x1c/0x38
>   lr : i3c_hci_recycle_ibi_slot+0x2c/0x40
>   Call trace:
>    hci_dma_recycle_ibi_slot+0x1c/0x38 (P)
>    i3c_hci_recycle_ibi_slot+0x2c/0x40
>    i3c_master_handle_ibi+0x78/0xe0
>    process_one_work+0x154/0x3b0
>    worker_thread+0x28c/0x3a0
>
> A controller can also free the pool while it still holds a slot it has
> not queued yet. mipi-i3c-hci in PIO mode, for example, keeps a slot
> across interrupts until the whole IBI payload has arrived.
>
> Make the pool safe to free while slots are in use. Each slot now records
> its pool, and i3c_master_queue_ibi() records the IBI info and device the
> handler needs, so i3c_master_handle_ibi() no longer uses slot->dev and
> returns the slot straight to its pool. The pool counts the slots it has
> handed out. i3c_generic_ibi_free_pool() stops handing out slots and
> cancels IBI work that has not started, and the pool is freed when its
> last slot comes back: in i3c_generic_ibi_free_pool() itself, when the
> controller returns a slot it still held, or when a running handler
> finishes.
>
> This assumes every slot passed to i3c_master_queue_ibi() comes from a
> generic IBI pool, which is true for all in-tree drivers. A slot that a
> controller never returns now keeps its pool allocated, where
> i3c_generic_ibi_free_pool() used to warn and free the pool anyway.
>
> Fixes: 9fd00df05e81 ("i3c: master: handle IBIs in order they came")
> Fixes: 36faa04ce3d9 ("i3c: master: Remove i3c_dev_disable_ibi_locked(olddev) on device hotjoin")
> Signed-off-by: Sam Agazaryan <samagazaryan@google.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>
> Notes:
>     Changes in v2:
>     - Count slots in use and free the pool when the last one comes back,
>       instead of from a work item on the IBI workqueue. This also covers a
>       slot the controller has taken but not queued yet (Sashiko).
>     - Use guard() and scoped_guard() for the pool lock (Frank).
>     - Track queued slots on the existing pool->pending list.
>     - Document the pool and slot structures, including what the lock
>       protects.
>     - Update the IBI slot API documentation now that the core returns slots
>       to their generic pool itself (Sashiko).
>
>  drivers/i3c/master.c       | 178 +++++++++++++++++++++++++++++--------
>  include/linux/i3c/master.h |  12 +--
>  2 files changed, 149 insertions(+), 41 deletions(-)
>
> diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
> index 17f9e8025e49..e52254f65145 100644
> --- a/drivers/i3c/master.c
> +++ b/drivers/i3c/master.c
> @@ -3660,14 +3660,41 @@ static void i3c_master_unregister_i3c_devs(struct i3c_master_controller *master)
>  /* Approximate time for IBI handler to run */
>  #define I3C_WAKEUP_PROCESSING_TIME_MS 100
>
> +/**
> + * struct i3c_generic_ibi_slot - slot of a generic IBI pool
> + * @node: entry in the free_slots or pending list of @pool
> + * @base: the slot handed to the controller driver
> + * @pool: the pool this slot belongs to
> + * @ibi: IBI info of the device the queued IBI came from
> + * @i3cdev: device passed to the IBI handler
> + */
>  struct i3c_generic_ibi_slot {
>  	struct list_head node;
>  	struct i3c_ibi_slot base;
> +	struct i3c_generic_ibi_pool *pool;
> +	struct i3c_device_ibi_info *ibi;
> +	struct i3c_device *i3cdev;
>  };
>
> +/**
> + * struct i3c_generic_ibi_pool - generic IBI slot pool
> + * @lock: protects @num_in_use, @stopping, both slot lists, and the @ibi and
> + *	  @i3cdev members of each slot
> + * @num_slots: number of entries in @slots
> + * @num_in_use: slots handed out and not returned yet
> + * @stopping: set by i3c_generic_ibi_free_pool(). The pool is freed once
> + *	      @num_in_use drops to 0
> + * @payload_buf: payload storage shared by all slots
> + * @free_slots: slots available to the controller driver
> + * @pending: slots queued to the device IBI workqueue whose handler has not
> + *	     started yet
> + * @slots: the slots
> + */
>  struct i3c_generic_ibi_pool {
>  	spinlock_t lock;
>  	unsigned int num_slots;
> +	unsigned int num_in_use;
> +	bool stopping;
>  	void *payload_buf;
>  	struct list_head free_slots;
>  	struct list_head pending;
> @@ -3684,14 +3711,32 @@ struct i3c_generic_ibi_pool {
>   */
>  void i3c_master_queue_ibi(struct i3c_dev_desc *dev, struct i3c_ibi_slot *slot)
>  {
> -	if (!dev->ibi || !slot)
> +	struct i3c_generic_ibi_slot *gslot;
> +	struct i3c_generic_ibi_pool *pool;
> +
> +	if (!slot)
>  		return;
>
> -	if (device_may_wakeup(&dev->dev->dev))
> -		pm_wakeup_event(&dev->dev->dev, I3C_WAKEUP_PROCESSING_TIME_MS);
> +	gslot = container_of(slot, struct i3c_generic_ibi_slot, base);
> +	pool = gslot->pool;
> +
> +	scoped_guard(spinlock_irqsave, &pool->lock) {
> +		if (!pool->stopping && dev->ibi && dev->ibi->wq) {
> +			if (device_may_wakeup(&dev->dev->dev))
> +				pm_wakeup_event(&dev->dev->dev,
> +						I3C_WAKEUP_PROCESSING_TIME_MS);
> +
> +			gslot->ibi = dev->ibi;
> +			gslot->i3cdev = READ_ONCE(dev->dev);
> +			list_add_tail(&gslot->node, &pool->pending);
> +			atomic_inc(&dev->ibi->pending_ibis);
> +			queue_work(dev->ibi->wq, &slot->work);
> +			return;
> +		}
> +	}
>
> -	atomic_inc(&dev->ibi->pending_ibis);
> -	queue_work(dev->ibi->wq, &slot->work);
> +	/* The pool or the device IBI is being torn down, drop this IBI. */
> +	i3c_generic_ibi_recycle_slot(pool, slot);
>  }
>  EXPORT_SYMBOL_GPL(i3c_master_queue_ibi);
>
> @@ -3699,18 +3744,35 @@ static void i3c_master_handle_ibi(struct work_struct *work)
>  {
>  	struct i3c_ibi_slot *slot = container_of(work, struct i3c_ibi_slot,
>  						 work);
> -	struct i3c_dev_desc *dev = slot->dev;
> +	struct i3c_generic_ibi_slot *gslot =
> +		container_of(slot, struct i3c_generic_ibi_slot, base);
> +	struct i3c_generic_ibi_pool *pool = gslot->pool;
> +	struct i3c_device_ibi_info *ibi;
> +	struct i3c_device *i3cdev;
>  	struct i3c_ibi_payload payload;
>
> +	scoped_guard(spinlock_irqsave, &pool->lock) {
> +		list_del(&gslot->node);
> +		ibi = gslot->ibi;
> +		i3cdev = gslot->i3cdev;
> +	}
> +
>  	payload.data = slot->data;
>  	payload.len = slot->len;
>
> -	if (dev->dev)
> -		dev->ibi->handler(dev->dev, &payload);
> +	if (i3cdev)
> +		ibi->handler(i3cdev, &payload);
> +
> +	/*
> +	 * Recycle the slot directly into its pool rather than through
> +	 * i3c_dev_recycle_ibi_slot_controller(slot->dev, slot), as slot->dev
> +	 * may have been detached and freed during DAA while the handler slept.
> +	 * This can free the pool, so the slot must not be used afterwards.
> +	 */
> +	i3c_generic_ibi_recycle_slot(pool, slot);
>
> -	i3c_dev_recycle_ibi_slot_controller(dev, slot);
> -	if (atomic_dec_and_test(&dev->ibi->pending_ibis))
> -		complete(&dev->ibi->all_ibis_handled);
> +	if (atomic_dec_and_test(&ibi->pending_ibis))
> +		complete(&ibi->all_ibis_handled);
>  }
>
>  static void i3c_master_init_ibi_slot(struct i3c_dev_desc *dev,
> @@ -3720,13 +3782,7 @@ static void i3c_master_init_ibi_slot(struct i3c_dev_desc *dev,
>  	INIT_WORK(&slot->work, i3c_master_handle_ibi);
>  }
>
> -/**
> - * i3c_generic_ibi_free_pool() - Free a generic IBI pool
> - * @pool: the IBI pool to free
> - *
> - * Free all IBI slots allated by a generic IBI pool.
> - */
> -void i3c_generic_ibi_free_pool(struct i3c_generic_ibi_pool *pool)
> +static void i3c_generic_ibi_destroy_pool(struct i3c_generic_ibi_pool *pool)
>  {
>  	struct i3c_generic_ibi_slot *slot;
>  	unsigned int nslots = 0;
> @@ -3747,6 +3803,42 @@ void i3c_generic_ibi_free_pool(struct i3c_generic_ibi_pool *pool)
>  	kfree(pool->payload_buf);
>  	kfree(pool);
>  }
> +
> +/**
> + * i3c_generic_ibi_free_pool() - Free a generic IBI pool
> + * @pool: the IBI pool to free
> + *
> + * Stop handing out slots from a generic IBI pool and cancel IBI work that
> + * has not started yet. The pool is freed once all its slots are back: right
> + * away if none is in use, otherwise when the controller or a running IBI
> + * handler returns the last one.
> + */
> +void i3c_generic_ibi_free_pool(struct i3c_generic_ibi_pool *pool)
> +{
> +	struct i3c_generic_ibi_slot *slot, *tmp;
> +	struct i3c_device_ibi_info *ibi;
> +	bool destroy;
> +
> +	scoped_guard(spinlock_irqsave, &pool->lock) {
> +		pool->stopping = true;
> +		list_for_each_entry_safe(slot, tmp, &pool->pending, node) {
> +			/* A handler that has started returns its own slot. */
> +			if (!cancel_work(&slot->base.work))
> +				continue;
> +
> +			ibi = slot->ibi;
> +			slot->ibi = NULL;
> +			list_move_tail(&slot->node, &pool->free_slots);
> +			pool->num_in_use--;
> +			if (atomic_dec_and_test(&ibi->pending_ibis))
> +				complete(&ibi->all_ibis_handled);
> +		}
> +		destroy = !pool->num_in_use;
> +	}
> +
> +	if (destroy)
> +		i3c_generic_ibi_destroy_pool(pool);
> +}
>  EXPORT_SYMBOL_GPL(i3c_generic_ibi_free_pool);
>
>  /**
> @@ -3788,6 +3880,7 @@ i3c_generic_ibi_alloc_pool(struct i3c_dev_desc *dev,
>
>  	for (i = 0; i < req->num_slots; i++) {
>  		slot = &pool->slots[i];
> +		slot->pool = pool;
>  		i3c_master_init_ibi_slot(dev, &slot->base);
>
>  		if (req->max_payload_len)
> @@ -3813,10 +3906,10 @@ EXPORT_SYMBOL_GPL(i3c_generic_ibi_alloc_pool);
>   *
>   * Invoke the current controller's IBI slot recycling callback.
>   *
> - * Context: Called from the generic IBI work handler in workqueue context.
> - * No bus lock is taken here: the controller owns its IBI pool and is
> - * responsible for synchronizing access to it. The generic pool
> - * implementation uses its own spinlock.
> + * Context: The generic IBI work handler no longer calls this, it returns
> + * slots to their generic pool directly. No bus lock is taken here: the
> + * controller owns its IBI pool and is responsible for synchronizing access to
> + * it. The generic pool implementation uses its own spinlock.
>   */
>  void i3c_dev_recycle_ibi_slot_controller(struct i3c_dev_desc *dev,
>  					 struct i3c_ibi_slot *slot)
> @@ -3836,22 +3929,27 @@ EXPORT_SYMBOL_GPL(i3c_dev_recycle_ibi_slot_controller);
>   * The slot should be returned to the pool using i3c_generic_ibi_recycle_slot()
>   * when it's no longer needed.
>   *
> - * Return: a pointer to a free slot, or NULL if there's no free slot available.
> + * Return: a pointer to a free slot, or NULL if there's no free slot available
> + * or the pool is being freed.
>   */
>  struct i3c_ibi_slot *
>  i3c_generic_ibi_get_free_slot(struct i3c_generic_ibi_pool *pool)
>  {
>  	struct i3c_generic_ibi_slot *slot;
> -	unsigned long flags;
>
> -	spin_lock_irqsave(&pool->lock, flags);
> +	guard(spinlock_irqsave)(&pool->lock);
> +	if (pool->stopping)
> +		return NULL;
> +
>  	slot = list_first_entry_or_null(&pool->free_slots,
>  					struct i3c_generic_ibi_slot, node);
> -	if (slot)
> -		list_del(&slot->node);
> -	spin_unlock_irqrestore(&pool->lock, flags);
> +	if (!slot)
> +		return NULL;
> +
> +	list_del(&slot->node);
> +	pool->num_in_use++;
>
> -	return slot ? &slot->base : NULL;
> +	return &slot->base;
>  }
>  EXPORT_SYMBOL_GPL(i3c_generic_ibi_get_free_slot);
>
> @@ -3860,22 +3958,32 @@ EXPORT_SYMBOL_GPL(i3c_generic_ibi_get_free_slot);
>   * @pool: the pool to return the IBI slot to
>   * @s: IBI slot to recycle
>   *
> - * Add an IBI slot back to its generic IBI pool. Should be called from the
> - * master driver struct_master_controller_ops->recycle_ibi() method.
> + * Add an IBI slot back to its generic IBI pool. The core calls this once the
> + * IBI handler has run. A controller driver calls it to return a slot it took
> + * with i3c_generic_ibi_get_free_slot() but did not queue. If
> + * i3c_generic_ibi_free_pool() has been called and this was the last slot in
> + * use, the pool is freed.
>   */
>  void i3c_generic_ibi_recycle_slot(struct i3c_generic_ibi_pool *pool,
>  				  struct i3c_ibi_slot *s)
>  {
>  	struct i3c_generic_ibi_slot *slot;
> -	unsigned long flags;
> +	bool destroy;
>
>  	if (!s)
>  		return;
>
>  	slot = container_of(s, struct i3c_generic_ibi_slot, base);
> -	spin_lock_irqsave(&pool->lock, flags);
> -	list_add_tail(&slot->node, &pool->free_slots);
> -	spin_unlock_irqrestore(&pool->lock, flags);
> +	scoped_guard(spinlock_irqsave, &pool->lock) {
> +		slot->ibi = NULL;
> +		list_add_tail(&slot->node, &pool->free_slots);
> +		pool->num_in_use--;
> +		destroy = pool->stopping && !pool->num_in_use;
> +	}
> +
> +	/* The last slot is back after i3c_generic_ibi_free_pool(). */
> +	if (destroy)
> +		i3c_generic_ibi_destroy_pool(pool);
>  }
>  EXPORT_SYMBOL_GPL(i3c_generic_ibi_recycle_slot);
>
> diff --git a/include/linux/i3c/master.h b/include/linux/i3c/master.h
> index b04fdadbbe69..f0b8fe89a3cc 100644
> --- a/include/linux/i3c/master.h
> +++ b/include/linux/i3c/master.h
> @@ -111,8 +111,9 @@ struct i2c_dev_desc {
>   * slot in its IBI slot pool, retrieve the IBI payload and queue the IBI using
>   * i3c_master_queue_ibi().
>   *
> - * How IBI slots are allocated is left to the I3C master driver, though, for
> - * simple kmalloc-based allocation, the generic IBI slot pool can be used.
> + * IBI slots must come from a generic IBI slot pool, see
> + * i3c_generic_ibi_alloc_pool(). Once the IBI handler has run, the core returns
> + * the slot to its pool.
>   */
>  struct i3c_ibi_slot {
>  	struct work_struct work;
> @@ -467,10 +468,9 @@ struct i3c_bus {
>   *		 flag set and then deactivate the hardware IRQ on the
>   *		 controller end.
>   *		 This method is mandatory only if ->request_ibi is not NULL.
> - * @recycle_ibi_slot: recycle an IBI slot. Called every time an IBI has been
> - *		      processed by its handler. The IBI slot should be put back
> - *		      in the IBI slot pool so that the controller can re-use it
> - *		      for a future IBI
> + * @recycle_ibi_slot: recycle an IBI slot. The core no longer calls this: it
> + *		      returns IBI slots to their generic pool itself once the
> + *		      IBI handler has run.
>   *		      This method is mandatory only if ->request_ibi is not
>   *		      NULL.
>   * @enable_hotjoin: enable hot join event detect.
> --
> 2.56.1.915.g69d5ec7298-goog
>
