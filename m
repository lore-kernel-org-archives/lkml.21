Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797610979;
	b=3WtwECweoHM2V6+kAQeDjcj0FRb0EWAcCZColkLcBm6eugbhkdY9DsgMCflWG9OiSPXg
	 /DfXmNFOTOdMODtkAky8AzFIBLWd1ytJJdr+I77aqJKebqf/htSWBpXp6Vr9ica1rnaUr
	 K+KKvjevIeMTK8ew5jRL2rpzYRjAszk1F0WhmLUhDRHgpOdBJBSPeiBy7KqjfI+G2h3rE
	 29oLJUFz5LwbrQmfTa5TwHZkZlr4d83waDjONoJ7UyokhgRR0m7wpbHcQLlcZ7ByHjKfW
	 MJGZucyjFLne7LiJV6h8F9OGMpKhxiXJdkmOnn2vyeUlzCbu9TFx25NCKMXPVs3YXOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610979;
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
	bh=v3k6GdY+9k7yd6BxmDouJ98kwcJ6I1WB1BtZg5ZWOfg=;
	b=lULQI7K7UmrzKqk1K6R7UekKNNVhzf2QRG4TiJsVNs+PnppuJzdTjuet5ZO7WVENzHah
	 0Nt8aBkQzl4o9cp2dnWlNkIY6UIpatiVqrFNaVaXrr5d/FL4CNuufaDR29LjlwAdGhlJt
	 KzEAeAULbkl6fKyUgUvhxwDTo34olHv1mxM0puHmCRLVhFCgyxwtk01Ak3FwKGm8huepe
	 ExDjSRNyyBHNrvnGZ/PWHpu+yuRYzQZK3c2pJV7rukoazpbfcsc7c4h5DBlPY+eg/XtzR
	 EJmQprki59El+EgPNYCfiVJ8E3ZETOTvfbuDVflYAOHn9phKGAtPs5O1dXf4tdZX4/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ijkQ2VXq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.8
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013008.outbound.protection.outlook.com [52.101.83.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01049606A699
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01049606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ijkQ2VXq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ktPwRxa1PQdE5cwJk0DoM4drPOhSxbgFXODtPfXDN5nYsPEc7ChcL9E6Xg8fe5UzJzYlN9uvWgD3EZeB+ePEMANxOUgHsO7Lv2Y9NQTyjAiT6YWAZjcfLwBPte3lORmy0lh9IH9JSSeljrA5OV8iLHVM6MxLYnk88OxUaViD9+Rw9rzkjrPvBMsHTHoBizCO7gCze7yJPXFCoBiocVreJVAb62VYA35UNyrtxZXL4l75cWF2zGiIeh+5Xkm6t2Eo46PVWNfS3g9fQHBJxxrrtGaA9/g7XNB1oKKsAiKzKWAoimwYLnpHFDqt0ivSuMjjcjqOL4xk/w8Y12lFw4gq7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v3k6GdY+9k7yd6BxmDouJ98kwcJ6I1WB1BtZg5ZWOfg=;
 b=L5v7EV8MluTlC2qjkwYVT27umhrph5ZGqrKwemgY3uWet5RCUENR9QguvyWptavVQYdWiI7kj0+piCZDVu+jbl0f/QZTgvoV/O1XUYwh6bwyAJjAps+/57OAWBDIIVp98YK4JdR9dpYgvJsLuZxWtIes67TZd/5RHU7SkzuK1S9hdhCZqF05Zqc+JHm5jt98mKKhWOY8BZn2HUEGi1PfBlMs1vbCmObwVr5ShUDAB+QYS2bpiE4OcF+OmZAHiT2pFgi1Vu/TDalmVR68hh2STvyFgn6JYGf4eOhmnNBiZPK89rrVPSRfij9foPw+HQQ3HHxQ4ESowF0qVLntXyYVPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=v3k6GdY+9k7yd6BxmDouJ98kwcJ6I1WB1BtZg5ZWOfg=;
 b=ijkQ2VXq75iXwHL3Q9AQgz/lnHLilIX6lfB+vhxQXGuwGMbsGzU1pAdmNPzAbu6jbf1V8CFddLWXTS2XwPP0zQjF0jCEDypzPbL3+eLfoeYM09dh58yYipOlYfJT0XJJ5EXKeDPi0u5d+21sz5GhM3Z0rNfUj4ymkKl8+8Ty0coc6kzcF7oBdD1yRkhi/0WO8onO5xs0viE0ON2N1QySwslvbl1l4Gq8UzeYDiNN4EHMZlHHAFiv0otGG8gcSVU07sEt4rAx50fzV4a6WmcpwQbabGvdo7nM45eR7L2orYH7wRn4S3yKT++2WKsr8nVkQFzPLNTq4CsLN3OOI14lpQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS8PR04MB7717.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 16:22:52 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 16:22:50 +0000
Date: Fri, 18 Dec 2026 11:22:44 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Lakshay Piplani <lakshay.piplani@nxp.com>
Cc: linux-kernel@vger.kernel.org, linux-i3c@lists.infradead.org,
	alexandre.belloni@bootlin.com, broonie@kernel.org,
	mfd@lists.linux.dev, lee@kernel.org, Frank.Li@nxp.com,
	lgirdwood@gmail.com, vikash.bansal@nxp.com, priyanka.jain@nxp.com,
	aman.kumarpandey@nxp.com
Subject: Re: [PATCH v24 03/11] i3c: master: Track device address slot
 ownership
Message-ID: <ayVd1LSHLkPUTqSS@lizhi-Precision-Tower-5810>
References: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
 <20261218065004.3915317-4-lakshay.piplani@nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218065004.3915317-4-lakshay.piplani@nxp.com>
X-ClientProxiedBy: CPAP307CA0002.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:3::6)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS8PR04MB7717:EE_
X-MS-PublicTrafficType: Email
client-request-id: 54b493f0-497f-4fe6-9dc8-126de338a946
request-id: ce9a9574-2730-46a8-5f94-08df5d2328e0
X-MS-Office365-Filtering-Correlation-Id: ce9a9574-2730-46a8-5f94-08df5d2328e0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|19092799006|1800799024|23010399003|11063799006|56012099006|261009223327099003|4143699003|261009221727099003|261009220027099003|261009223027099003|261009221227099003|6133799003|18002099003|22082099003|260925021911599003|260925021311599003|260925022911599003|261026121527099003|261022105027099003|261028144727099003|261021121427099003|261102123227099003|261021123027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	d+D30kS9r5UsRgAS06GXerlJnJI5ptbb+B/vNPRL1IOFpslrO9zHw2EoOqNNqv5ldkCmpO3CCIWhszdlP/Yhv0U8guwVn0ar2XPaNXkRBhn64WW87RopF7gQ1RqCcri+OK7JCAyG6TzmB0ZnvUC1faHvQIsLfF0mDPMelNnxXchSgyUPBswuhjkK93xCYrBEimU59xv5KYJ8fja4SDj152f9XkAuOQkXIEOZIHgrUxko4yxckzbbKEkrHutHwPXvc+tfTkw1/vpUZBw+EEfrk1AAjvoHXdpMRp4TruImUPFrhbHVWtwGBPMDpPy+zsjYY8VHCFFVY/Fmd2yFub3Wk2iQpy/HdEazhZBt6yB97MV6qrzzNrzpJj6AGq1sqsBjaL9Slhopo8SWiKntGAVdx8fGrZEYl4f+K1Q0PtFeFHCmiZNos7vM0E/royTKL/Il0v16gI6bFpA09mqsGzGk0TSoY/uegHKG0dsvKjdjoi9OP7I1YKEnXUzrlo5X+i7Jq1XSxk7Hl36+UTSUvy3lYu7RyR39qKCEbSWPKyws1tP9rGaNnB8b9R6JVhIGKhDOWnc/JMJzzUQPI9goIvqYTtELd9V7WUsutjck/CZyXAj06rqfza+0ImBrjHOvD5spAG8HZe9ISUJrPv5NcfrZZ4YVXk9WQe/G7KN2VzdAD0s=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(19092799006)(1800799024)(23010399003)(11063799006)(56012099006)(261009223327099003)(4143699003)(261009221727099003)(261009220027099003)(261009223027099003)(261009221227099003)(6133799003)(18002099003)(22082099003)(260925021911599003)(260925021311599003)(260925022911599003)(261026121527099003)(261022105027099003)(261028144727099003)(261021121427099003)(261102123227099003)(261021123027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?PIeP2gAG9uIxfoyK53cP9RJb/vvpxQ3rm2khDdv4HcI3qF+txOOk1Mn58boo?=
 =?us-ascii?Q?yGIbS23s8VpyNGENw9hJb/z6DtAsv6TEcgNaY3u4QEKXdlRLq5kFl0UTXgSx?=
 =?us-ascii?Q?fReY9C2fsNRO8DQpYEONrQFHj7ImcShBhbzZzmWDpqmCPIhtVRrN24KYo3Da?=
 =?us-ascii?Q?Ezc+sDJ8WB8T+0JL+8YrLdf6/tS+nvllhXdkJuf7z5BehOTAXcwqGQgZTGE/?=
 =?us-ascii?Q?FMny4J3bjZaBn6gbnYw5on+nH38X87t3bGdX/c0kYqH0qVm1fdkX+RHBfrvk?=
 =?us-ascii?Q?cQPkB+iVsQU1b3fauzcW6X/Zazc85CmSiqcLHrIqDsYb+DR8MsyNj5okNsut?=
 =?us-ascii?Q?Xl4oXSc6J2hW+mF1A9v3oHoaGeo+qLpmwkyRCNpMDcV+hQ8kMhAjbnJ8TBp9?=
 =?us-ascii?Q?5Cjx/FM3WlTaROE6RyhTY6oYQFS8u/fYm857kIp0unAIrwqGP1oHxX1AWpBI?=
 =?us-ascii?Q?hpQbEKZY2X3QMQHrQ3o/q8A8rAA+8MZLIj5Rnx/OFKJtYxNiMZ/emaLq5fHq?=
 =?us-ascii?Q?9TxYEZF3jVgaWcT6OL+rgu2fPD9D1c1t7YkiSGascLAu5F/REubx0CVxW3Yq?=
 =?us-ascii?Q?Lb2L7LxeQwsnlKQT7nquxMo9YdMyobNGHlAsYOJHcFD6XvQCAOBFDj85Wf/+?=
 =?us-ascii?Q?iU7CG8i3dzvbEb8WnvXwCIRv/gWLL1mBUKMyYFxEuDdEZXsPZyNTFm/0VgGN?=
 =?us-ascii?Q?I8mlxzEb+bgRz4nsPQ+PKbsvCVXUaYL7L7odLLMJQUbUkEy+3JvhiDbLnmiJ?=
 =?us-ascii?Q?1tqqDihkFFE+i1MwNA1uCRbsn/3PGedOvXYa9U4pkg/xuesXb7BIugavAcM+?=
 =?us-ascii?Q?sjtBfdh0N0OkDHvaGcJD+O5iq0epWMNI8SIK+sBFT2N/v7xXenLTplYQ0Tw4?=
 =?us-ascii?Q?9O6gec03BzqTGCjuDxnVyI8r0eR8/qyJvOn0ts9P8iQrxSZBHdN7IKGUdgj7?=
 =?us-ascii?Q?h+2W5ieIaggrk8BH0qHe9s/NpynAdqcwbC0dUUIG2N2j66zHFyyMzIBor2TQ?=
 =?us-ascii?Q?oQ8f0WAL2CHjG8LlgthNXxo+94eyNmwmxI0eQODAGamvnCITG7zPQMM8CGg7?=
 =?us-ascii?Q?U3Q0YgMnx29tNuLEsbdwIuYgUWSbFc/lORXHTv80Tqn/q2wWcQgnX4y5OkIc?=
 =?us-ascii?Q?vb4da++6srq7aph5btSZ5VJFz1779z8qJRv0DMX72E1uoK8zmnFzArnSIXFg?=
 =?us-ascii?Q?BT8rcmCt+OWSr/9+gVpHZR94Qwlvp34tFGwziMA5tirxHGbRh6Qlo/xSl3ta?=
 =?us-ascii?Q?n3vIRDVvhYs3xxvedLFJwIulP4Hwpcjk8pe72kro0+uYHIqvWb60yzINFESP?=
 =?us-ascii?Q?5wjR3sCsEVlukzvqFkAEfe1pepE14dWVkXn4kI0MIvcHBpNK471iLmLxQ6uz?=
 =?us-ascii?Q?Sbj6gDHtxswF/+I0AaaSnX3a5N146IaZHA6siixzVI565meaAymUtVEQQX8J?=
 =?us-ascii?Q?KUzrfvc7i2o26NH4lZrxuX2CgoWblXNmBqqcRmvecQ8uz4kAUXH+tCOT8mN4?=
 =?us-ascii?Q?9bQcg/Bta8d+hvxS0jBSvPpXHQJzJZS0wbXLQHrZpXW50+ztrtJ2rhZZzibN?=
 =?us-ascii?Q?T9dCqxwKsDjVI4vnwU2YSJ2sB1m+2b+VbTTHaydz6gavocgXU0zBKCiPjWTZ?=
 =?us-ascii?Q?3Zbq16hm0tqcCoo0ibnDaWdIn7wfGPavob1+VXlFafUc3tB7tqWq1H0Ul3Jq?=
 =?us-ascii?Q?gUUUtlpcNbpEXk7EX6JI3YrRv5s3+OA9o8we5NJvnMxfkkOz7I8mhciCkUCE?=
 =?us-ascii?Q?7UQVfb+EJ0AgNcZEHe3L/+8Y//THc2PXLxsMTbyWGULO3GJ29oYf?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ce9a9574-2730-46a8-5f94-08df5d2328e0
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 16:22:50.3146
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RvvEZO9qqx6EUusKTdBUs/Gka+KU8F9X11fPqaJx7HxdZ0az+1+tUZggymg4aBTK0kJoWwaoHmpRmJ165QSTTq4L+d9VhEA8ExezZ+ys53VobLBq/ofMIve3zKbHep3g
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB7717

On Fri, Dec 18, 2026 at 12:19:56PM +0530, Lakshay Piplani wrote:
> i3c_master_put_i3c_addrs() releases address slots based on the addresses
> in the device descriptor, which is not proof that this controller ever
> took them.
>
> i3c_master_attach_boardinfo() copies boardinfo->static_addr into
> info.static_addr after the slots were taken, so detaching a device frees
> a static address slot it never claimed. Freeing it while its real owner
> still uses it lets dynamic address assignment hand the same address to a
> second device.
>
> boardinfo->init_dyn_addr is only the address firmware prefers, not proof
> of ownership. A device may never receive it, and the slot may instead
> hold an I2C device or an address another driver reserved on this bus.
> Releasing it on detach drops a reservation this controller does not own.
>
> Record the slots actually acquired in i3c_master_get_i3c_addrs() and
> release exactly those. A static address slot that was already taken is
> not recorded, so the pre-reserved init_dyn_addr case still attaches
> without claiming ownership. i3c_master_reattach_i3c_dev_locked() gives
> back an old dynamic address only when this device is what took it.
>
> With the slots now released on detach, i3c_master_detach_free_devs() no
> longer needs to release boardinfo->init_dyn_addr separately.
>
> Also stop dereferencing dev->boardinfo unconditionally in
> i3c_master_get_i3c_addrs(). A device discovered through dynamic address
> assignment has no boardinfo until i3c_master_attach_boardinfo() runs.
>
> Fixes: 9da36a7ec421 ("i3c: master add i3c_master_attach_boardinfo to preserve boardinfo")
> Fixes: 3082990592f7 ("i3c: master: Fix miss free init_dyn_addr at i3c_master_put_i3c_addrs()")
> Signed-off-by: Lakshay Piplani <lakshay.piplani@nxp.com>
> ---
>  drivers/i3c/master.c       | 71 +++++++++++++++++++++++++++++---------
>  include/linux/i3c/master.h | 10 ++++++
>  2 files changed, 64 insertions(+), 17 deletions(-)
>
> diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
> index 1be196661b92..ec2fb8c1925e 100644
> --- a/drivers/i3c/master.c
> +++ b/drivers/i3c/master.c
> @@ -1885,24 +1885,48 @@ static bool i3c_master_i3c_dev_present(struct i3c_master_controller *master, uns
>  	return false;
>  }
>
> +/**
> + * i3c_master_put_i3c_addrs() - Give back the address slots of a device
> + * @dev: I3C device descriptor being detached or rolled back.
> + *
> + * Release only the slots this controller acquired for @dev. The addresses in
> + * the descriptor are not proof of ownership: a static address may have been
> + * copied in from boardinfo after the slots were taken, and an init_dyn_addr
> + * the device never received may belong to an I2C device or an address
> + * reservation made by another driver.
> + *
> + * Context: The caller must hold the bus lock.
> + */
>  static void i3c_master_put_i3c_addrs(struct i3c_dev_desc *dev)
>  {
>  	struct i3c_master_controller *master = i3c_dev_get_master(dev);
>
> -	if (dev->info.static_addr)
> +	if (dev->taken_static_addr) {
>  		i3c_bus_set_addr_slot_status(&master->bus,
> -					     dev->info.static_addr,
> -					     I3C_ADDR_SLOT_FREE);
> -
> -	if (dev->info.dyn_addr)
> -		i3c_bus_set_addr_slot_status(&master->bus, dev->info.dyn_addr,
> +					     dev->taken_static_addr,
>  					     I3C_ADDR_SLOT_FREE);
> +		dev->taken_static_addr = 0;
> +	}
>
> -	if (dev->boardinfo && dev->boardinfo->init_dyn_addr)
> -		i3c_bus_set_addr_slot_status(&master->bus, dev->boardinfo->init_dyn_addr,
> +	if (dev->taken_dyn_addr) {
> +		i3c_bus_set_addr_slot_status(&master->bus,
> +					     dev->taken_dyn_addr,
>  					     I3C_ADDR_SLOT_FREE);
> +		dev->taken_dyn_addr = 0;
> +	}
>  }
>
> +/**
> + * i3c_master_get_i3c_addrs() - Take the address slots a device needs
> + * @dev: I3C device descriptor being attached.
> + *
> + * Claim the slots @dev is about to use and record them, so that
> + * i3c_master_put_i3c_addrs() gives back exactly what was taken.
> + *
> + * Context: The caller must hold the bus lock.
> + *
> + * Return: 0 on success, or -EBUSY if an address is in use.
> + */
>  static int i3c_master_get_i3c_addrs(struct i3c_dev_desc *dev)
>  {
>  	struct i3c_master_controller *master = i3c_dev_get_master(dev);
> @@ -1918,12 +1942,17 @@ static int i3c_master_get_i3c_addrs(struct i3c_dev_desc *dev)
>  		 * equal, allow this case to pass.
>  		 */
>  		if (status != I3C_ADDR_SLOT_FREE &&
> -		    dev->info.static_addr != dev->boardinfo->init_dyn_addr)
> +		    (!dev->boardinfo ||
> +		     dev->info.static_addr != dev->boardinfo->init_dyn_addr))
>  			return -EBUSY;
>
>  		i3c_bus_set_addr_slot_status(&master->bus,
>  					     dev->info.static_addr,
>  					     I3C_ADDR_SLOT_I3C_DEV);
> +
> +		/* Only a slot that was free is recorded as taken by this device. */
> +		if (status == I3C_ADDR_SLOT_FREE)
> +			dev->taken_static_addr = dev->info.static_addr;
>  	}
>
>  	/*
> @@ -1941,15 +1970,18 @@ static int i3c_master_get_i3c_addrs(struct i3c_dev_desc *dev)
>
>  		i3c_bus_set_addr_slot_status(&master->bus, dev->info.dyn_addr,
>  					     I3C_ADDR_SLOT_I3C_DEV);
> +		dev->taken_dyn_addr = dev->info.dyn_addr;
>  	}
>
>  	return 0;
>
>  err_release_static_addr:
> -	if (dev->info.static_addr)
> +	if (dev->taken_static_addr) {
>  		i3c_bus_set_addr_slot_status(&master->bus,
> -					     dev->info.static_addr,
> +					     dev->taken_static_addr,
>  					     I3C_ADDR_SLOT_FREE);
> +		dev->taken_static_addr = 0;
> +	}
>
>  	return -EBUSY;
>  }
> @@ -2056,9 +2088,15 @@ int i3c_master_reattach_i3c_dev_locked(struct i3c_dev_desc *dev,
>  		i3c_bus_set_addr_slot_status(&master->bus,
>  					     dev->info.dyn_addr,
>  					     I3C_ADDR_SLOT_I3C_DEV);
> -		if (old_dyn_addr)
> +		/*
> +		 * @old_dyn_addr may name a slot owned by something else, so
> +		 * only give it back if this device is what took it.
> +		 */
> +		if (old_dyn_addr && old_dyn_addr == dev->taken_dyn_addr)
>  			i3c_bus_set_addr_slot_status(&master->bus, old_dyn_addr,
>  						     I3C_ADDR_SLOT_FREE);
> +
> +		dev->taken_dyn_addr = dev->info.dyn_addr;
>  	}
>
>  	ret = i3c_master_reattach_i3c_dev_controller_locked(dev, old_dyn_addr);
> @@ -2463,13 +2501,12 @@ static void i3c_master_detach_free_devs(struct i3c_master_controller *master)
>
>  	list_for_each_entry_safe(i3cdev, i3ctmp, &master->bus.devs.i3c,
>  				 common.node) {
> +		/*
> +		 * Detaching releases the slots taken for the device, so
> +		 * boardinfo->init_dyn_addr needs no separate release.
> +		 */
>  		i3c_master_detach_i3c_dev(i3cdev);
>
> -		if (i3cdev->boardinfo && i3cdev->boardinfo->init_dyn_addr)
> -			i3c_bus_set_addr_slot_status(&master->bus,
> -					i3cdev->boardinfo->init_dyn_addr,
> -					I3C_ADDR_SLOT_FREE);
> -
>  		if (i3cdev != master->this)
>  			i3c_master_free_i3c_dev(i3cdev);
>  	}
> diff --git a/include/linux/i3c/master.h b/include/linux/i3c/master.h
> index d58070a72a49..81ea4be996b0 100644
> --- a/include/linux/i3c/master.h
> +++ b/include/linux/i3c/master.h
> @@ -215,12 +215,20 @@ struct i3c_dev_boardinfo {
>   *	 code should manipulate it in when updating the dev <-> desc link or
>   *	 when propagating IBI events to the driver
>   * @boardinfo: pointer to the boardinfo attached to this I3C device
> + * @taken_static_addr: static address slot this controller acquired, or 0.
> + *		       Not the same as @info.static_addr, which boardinfo may
> + *		       name without the slot having been taken.
> + * @taken_dyn_addr: dynamic address slot this controller acquired, or 0. An
> + *		    init_dyn_addr is only a firmware preference.
>   *
>   * Internal representation of an I3C device. This object is only used by the
>   * core and passed to I3C master controller drivers when they're requested to
>   * do some operations on the device.
>   * The core maintains the link between the internal I3C dev descriptor and the
>   * object exposed to the I3C device drivers (&struct_i3c_device).
> + *
> + * Only an address recorded in @taken_static_addr or @taken_dyn_addr is given
> + * back on detach, so cleanup cannot release another device's slot.
>   */
>  struct i3c_dev_desc {
>  	struct i3c_i2c_dev_desc common;
> @@ -229,6 +237,8 @@ struct i3c_dev_desc {
>  	struct i3c_device_ibi_info *ibi;
>  	struct i3c_device *dev;
>  	const struct i3c_dev_boardinfo *boardinfo;
> +	u8 taken_static_addr;
> +	u8 taken_dyn_addr;

why not check info.dyn_addr ==  info->static_addr check if taken static
address?

Frank

>  };
>
>  /**
> --
> 2.25.1
>
