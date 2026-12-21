Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797831489;
	b=obOEeT4NLLKKxW5FHv/Kby+LUZqmyVetuhYmAtMJPG5rkP9vmZazDlVSXhqTNxPLzNq3
	 qg1uNHmdXoAq7gtkYqfU8iXvixrXfoLiK18GznRJBOWTFOMrbwvkUHZ7qzrVhmSR3p2Bk
	 V9Wklli950kvnaHBnVOkJmHgQu+lsvfKSy8EUuORn06nrMz2rHjdW5mZPVzUSnrIFIIgB
	 RkwGPpP6sdXk3IKnH79AZdCb84/BJwoe0Vm7rUAgMSgRnTZ/tw8Mu9IFBg129q00UjLs1
	 X5FGjPKudpbmIpn/kzhIr1Fpl1D0jX9PKbRnSmUve9tPmlTr/0MtCpVwVQ+8RI0s4uw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831489;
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
	bh=q/LOywDIbh+ObTYmzsDszbzacA1fiWlklTp4BdibH48=;
	b=uHnnGXjFXFCc/e5b498RtRgJSwalO84ydckf+070pWuCqd0P1F8MdGW5Pe+LzN/xE8hl
	 OLWjz5Cgm/breDXREtysHqjgCDEp41MliWJNnvRQ13CXA3t6R/Fz6/feCjIbS1hkA2APB
	 MAbTK9GPE1KeOMg5ey1MD5Wg10dnbkVR4NF/jibTCcBk9jcf9WIxOo4Dgyq4EdnHJHKTs
	 Ct20G4zECXgCU3oZFCzPoeiRBKe5KGJG6Jlgm/1vFt1WyIAMACkMiaZPX7OVfReKphqVP
	 qZWZZWs5bVBZdB3BF9okj65/3hFqJ287lQ2ZWUtc0/b5hdvoieAUVUQFAUdeuJVacMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=tz0VKhIf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.59
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013059.outbound.protection.outlook.com [40.93.201.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDD4A606A335
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:38:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDD4A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=tz0VKhIf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Yv48jGTSMSursrZjN45Se23Ojt/POUY1xe64OyrLXoMVF4p4gk38MqSvLyMZNuTUhGLd/4P9MBtAT8XeXYChxXdBmLpZOQsRdQ4/PnU61Rnh0uv1M6Fz71AskrELQXRMAIrqKUCcGyQbo4UPqIKhg8hXCdufKD8QLpc3+Hqsb1UkjVuwjsmqeccQEtGBdXcZ5gpUzeWc88wUFVJzaewYDijbukMVQqllCtqfv4HLm55bRMWiZxClod2Z1fp3RcM+aPy0GrR34HuZ+Pr7Ppu0Em8YZ4N4bHI328q+DVuyqYGh9FYMDIq7Pyk+l8hyGxCSONLTkn/xF8QbD+E05UyMFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q/LOywDIbh+ObTYmzsDszbzacA1fiWlklTp4BdibH48=;
 b=QcqdAFs6spEijaG3iZe4b2pwg5hyAC1aB/WzB9FkQlMIRFh1UWpBQEcFwmOnzez2AbTVmDB3axRWLdu63Wppj8S2xfQrtIv4sAhs3Fqy6ok2MXVAJbYawrJj0lrVPeYDZY4SnIqwqBb5aWAohczfDrz2L7msBvve+DOzJyBNNk4AZKj6z9IyNeWaeTHXzeNe644GfdLwPuH0LSM79WAEG7+q9Lum3XqwxC0zwW6js1NaBtZclxm8cE5xXgubqdsuvRX5XAlsBu1QCLz5YiG67F7yZY/m3Yy1iADqvD4aeSnmmojeK2LDVrlBG5ln6go3g3QgepkJB3fpblM1G4V+Rg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q/LOywDIbh+ObTYmzsDszbzacA1fiWlklTp4BdibH48=;
 b=tz0VKhIfTQE9rsjld/qBtFk9Zf8ve3qLUKu8UgMeKVUwt0z+dRNr3tZ+/1D0Z0LFEZWtKEHx6Neq/HZPSRdt2r1/RMJ7HSP7gaYq+AvZLAs5EYYBsnVd3XzIilE859fxF9pqVN5rDsRgQ2avfDkHSo0n+eXWqazZsnkWdjZJrb9AYbkxluzqEB2Gyt6NwvTUd930vXIEeNM2hSPtIs5jXuIC96jN0dx0Y1B/3gw8SAVRMcXCTPbiu7Ngi49VENwJUEOab4VyHuG1+P1y02BWrUZN7f+QcjVg4Hza3GbHsd0M3NbqIFoleqaoVf2Mph0yAGc0lOA+bMJhH+tyI3/VjA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by BL3PR12MB6401.namprd12.prod.outlook.com (2603:10b6:208:3b1::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Mon, 21 Dec
 2026 05:38:04 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 05:38:04 +0000
Date: Mon, 21 Dec 2026 06:37:53 +0100
From: Andrea Righi <arighi@nvidia.com>
To: Tejun Heo <tj@kernel.org>
Cc: David Vernet <void@manifault.com>, Changwoo Min <changwoo@igalia.com>,
	sched-ext@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 sched_ext/for-7.4-fixes] sched_ext: Keep the PM bypass
 balanced across root replacement
Message-ID: <ayi7McVV6LW-2ztH@gpd4>
References: <20261216232109.2625703-1-arighi@nvidia.com>
 <ba9ed5345e8417fb01e8247af0187029@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ba9ed5345e8417fb01e8247af0187029@kernel.org>
X-ClientProxiedBy: MI1PEPF000015CB.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::614) To BL1PR12MB5174.namprd12.prod.outlook.com
 (2603:10b6:208:31c::19)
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|BL3PR12MB6401:EE_
X-MS-Office365-Filtering-Correlation-Id: 9a958b1b-8e8b-4eaa-13a1-08df5f249580
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261028144727099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	Ys0HTEWUVD/HcPp/luHW+bin8aasDfXhJyUCGT9QTyBx7XhvS9quoK1q+NeCLMwWrOAIWSL1BXv1/bSgnqhD28P6UGMgVGNrxTjlckTNjJxCZZ9SGeqbLRYJgRZFehuSQMNKeUcvnC13+10Aa7aKpJBipmmASGUJt7JcW6kbJZfFiygOkhsgnA5fbjA6U6TEKc7z01FjdBitOLUfNAv09X4LODknRCt+DU/pLvVEEn4ErbIpIAaoLjHTuuNp2oHvBQ4PjmV6BnMZUMfVNsSJsLBxwhBqXQliZ4Ws/ggZAXarxx7bxjM1W5Gq29SKK4iAG/6vb88mezCU5A7KtCNuZK8in8qfWw86rYtIqVl0OKe9arCwQsxqbzOA/mfyfn3zcRdTakxGjHCZdXlHtYhdk5JjwpU13UwBQa/wmEsjrjSry75z2nIi9eSiu6LVZAlbbsQ7JKrl0bbwjzqHIE/NwK86PWO2dQqgpGeoeSD02SUBzl0S2QqXvkB7BQqPpPNoGIRHfuHYjR9BPq972PKJGYLuSQIIF/js2XTLXEdQXQZCuLImoBq4Xw6vi0CqXAElbUVt99zqkML78ZfY/QMlygUVfLkYlmn2t4xoXKHtrEWTwbVEtbyccTjcHFjg0ppyt1rqDEYq6b1uSgdUNfxklJsJ3jxsPcgzSdzZSbulE38=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261028144727099003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ksXukQ9EwMf4fwPLHucpOs1Grhn0q6PQJq0EObUl6QTvi/7Zs5QOcQIe5C5A?=
 =?us-ascii?Q?x0LOs1whxWB2RXln+GyH8qLPbnvm4Pl79aXvAbKkUkSq9bkRtRSZLB/k9oAB?=
 =?us-ascii?Q?DNsCMArUnE+y7R361bgm3U5ShWdASUXMUT7vwsS5Co3HsNbstRJtMsZ26h9b?=
 =?us-ascii?Q?ZbdGZ6KzYDxyiyUtjTUYlp8ZtKPYCVRgDG0O6Cv1ABcJrJ7KWSqdgm4lHYvZ?=
 =?us-ascii?Q?jKz6A9IFMiaI7nDnkcBmy8Ay0zfeO+9ICIghopxSsivN3tbEpJ3PL4l2PHJ6?=
 =?us-ascii?Q?x/R6Grt9RLjitZrFBFKZbGa2U8LOLQH1hdhOPrOa3xlsXj/T8c0Kf1xdNETx?=
 =?us-ascii?Q?iEW13W6o4wwpL4QWveQY877CmR/Dmy9RWjoBcsMkT9/oMBeS7xg61Zl//DGC?=
 =?us-ascii?Q?4CFnFYlJIcbpewLVSPi5Cn5aD8oTGrFAxNM8C47xAtJ0r+S/pmsngDSIMRWj?=
 =?us-ascii?Q?O2wI2ztu3koyk/emnxDPT4WSqQg7qji/urOXkpVVLeszMJcgPhtT2QwkXh/d?=
 =?us-ascii?Q?yFl2WiEjIzZuH6vn/WWBKFKxkpfHb05qrf6+TF6Zj6nxxsXWluNac6bpgs6t?=
 =?us-ascii?Q?JVQLaJZs6bv/0pLfG46fcJbF9U0hladiynzAo1sDxC9Y95V0E5Ub58dvAzUy?=
 =?us-ascii?Q?WlELTzXHP5gjFvDVgtnb3WiAScAQ9jxNX+45x3CUwa0ZbUGU9jp7u1jFaBI7?=
 =?us-ascii?Q?lypyKqMlz5dMJhYqkU2FRtqDnK+AQzsSV9tqDGY6m1T0UxgyVLjBw3ffURd/?=
 =?us-ascii?Q?k9WP3MCRUc8ApUnHNpYTzxcFUjzdszta2SeNXEUorFc0lfXJUhMvzgnlqQlv?=
 =?us-ascii?Q?haG+K6D34F/h+kkMJJxMjzg4b4lhwZKOBKK0TCKvTzq+WEEZUSTf7uuxF7hw?=
 =?us-ascii?Q?C5nDDHHiJ3iLfG9GbgtvwCk/iyTSXUWIiYhpa+Y7f8xObAmrNI33IIgCXS/I?=
 =?us-ascii?Q?EbMeBpdhvwlxW8i22PW5AZPV1Uxnt5vcv1wsh/RFzrE3UpSh4LJ0HM6KMVfs?=
 =?us-ascii?Q?yL7ZOBvGQXZ4/Qksjpn3nbA1Ux5gqOj9R7OvdyyVj3pQDNxnVItqd4R3wGfF?=
 =?us-ascii?Q?gb3tkl0IFWU7BfD1CqxbQTZsGRUdaLZj5T7ihqrhCymx4QXMrOABeP9EmGdg?=
 =?us-ascii?Q?5dfLiHlW+flXqPGVryXNXp2miTN/KAAD9HTiJw63dO8QzjQ8C3bBkesoZPhg?=
 =?us-ascii?Q?hcuX3fpQ5SWrVBU6EWYkl7Pl/wYnVC4Ymf2sChNQUqGk4qRHMKjBUjF11kKF?=
 =?us-ascii?Q?Yg59ypQS4BYzjJt5dm4Fb4l2wk2jvEZIQs7Nd1KlNUrwBqZW3MDoqc51iniR?=
 =?us-ascii?Q?I3XwCwBiOcVfpfX0iOQRB0uogoceb871RIWmxcm0/Aly6C6tim6Ggg9nAJI3?=
 =?us-ascii?Q?mgsMap1NPceQjyU/GH9cyK+hqi0HuvPyh3/SKyFGT3Ovz0+seYhVzeCknxYP?=
 =?us-ascii?Q?vJ1bnga3IQUEGsmwtmw488GF2CetHIB9KCWFxMmYZ+++VEhKKPCKiyAj9Xhc?=
 =?us-ascii?Q?HigBqivJCu/PSw6XJDOb6Da8agtYkr8qryNDkrQ3bFFkz4DcdLU3BK1YyHBC?=
 =?us-ascii?Q?p11ZmQ2gH96PwxmoOc/jvZ8UO4gTkQJQfYMMrfOeOEmHebvxgdNluEJRzfqR?=
 =?us-ascii?Q?EXHo/MxDKPzUMQVBdUhrmFaY86pZ/gnb+VH+XINgg5TElKvgqT5LAIdiL2JO?=
 =?us-ascii?Q?/kYzQOFmb32ic0OH9xjgz7GaWUSBw51/7ze5ZlA5tcfQwi0cHirupGl2qvIk?=
 =?us-ascii?Q?RJdEtjgXbg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a958b1b-8e8b-4eaa-13a1-08df5f249580
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 05:38:04.3821
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1EP2hoZozp+hVm9hN5DgG7ayySHm5vx0cjvvsakDK9BIOtJyZuszC1JU/0gGs/Y4fiVG7dSTj1l/OQpNPASd0Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6401

Hi Tejun,

On Sat, Dec 19, 2026 at 06:21:04AM -1000, Tejun Heo wrote:
> Hello, Andrea.
> 
> On Thu, Dec 17, 2026 at 12:21:09AM +0100, Andrea Righi wrote:
> > @@ -7792,6 +7803,18 @@ static void scx_root_disable(struct scx_sched *sch)
> >
> >  	WARN_ON_ONCE(scx_set_enable_state(SCX_DISABLED) != SCX_DISABLING);
> >  done:
> > +	/*
> > +	 * @sch is no longer visible to scx_pm_handler(), so a POST can't release
> > +	 * the PM bypass @sch holds. Release it here, or @sch would stay bypassed
> > +	 * with its bypass LB timer running until it's freed.
> > +	 */
> > +	scoped_guard (mutex, &scx_pm_mutex) {
> > +		if (sch->pm_bypassed) {
> > +			sch->pm_bypassed = false;
> > +			scx_bypass(sch, false);
> > +		}
> > +	}
> 
> Is this necessary? A disabled root staying bypassed until it's freed doesn't
> seem harmful and AFAICS already happens when enable fails after turning on
> bypass.

I think you're right, it's not needed. The only leftover is the bypass
LB timer running on empty DSQs until the root is freed and that's
already shut down in the free path. I'll drop it.

> 
> > @@ -8951,6 +8974,18 @@ static void scx_root_enable_workfn(struct kthread_work *work)
> >  	 */
> >  	scx_bypass(sch, true);
> >
> > +	/*
> > +	 * If a PM cycle is in progress, the PREPARE bypass was taken on the
> > +	 * previous root, if any. Take it on @sch unless scx_pm_handler() did
> > +	 * already after @sch was published, so that POST stays balanced.
> > +	 */
> > +	scoped_guard (mutex, &scx_pm_mutex) {
> > +		if (scx_pm_depth && !sch->pm_bypassed) {
> > +			scx_bypass(sch, true);
> > +			sch->pm_bypassed = true;
> > +		}
> > +	}
> 
> Wouldn't it be simpler to take the PM bypass where scx_root is published, in
> the same scx_pm_mutex section? Then a published root holds the PM bypass iff
> scx_pm_depth is non-zero, ->pm_bypassed isn't needed and scx_pm_handler()
> only has to act on the first PREPARE and the last POST. Something like:
> 
>   scoped_guard (mutex, &scx_pm_mutex) {
>   	rcu_assign_pointer(scx_root, sch);
>   	if (scx_pm_depth)
>   		scx_bypass(sch, true);
>   }
> 
> and in scx_pm_handler(), under scx_pm_mutex:
> 
>   case PM_RESTORE_PREPARE:
>   	if (!scx_pm_depth++ && sch)
>   		scx_bypass(sch, true);
>   	break;
>   ...
>   case PM_POST_RESTORE:
>   	if (!--scx_pm_depth && sch)
>   		scx_bypass(sch, false);
>   	break;

Yes, that's much simpler. I tested it with the /dev/snapshot reproducer,
also with a suspend nested in the hibernation cycle, and it works as
expected. I'll send a v3 with this.

Thanks,
-Andrea
