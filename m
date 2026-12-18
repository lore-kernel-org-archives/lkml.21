Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797612584;
	b=mb6HZJydMH3pmHAm0y92sR/5hw0vEfxSyqY7ZjtF/ocAZGrmKTfocUJ/3VOlFZgbyIBM
	 MNqL5qfH2xga61R1AhBX2U0jvQtxw+7W/ahtpyjyzjKUHz8JxhRGi/LZ1DB4WEMf19Oji
	 eXQKpAayrGxG6RtRNAf4x8qiLPwaL8FOfohAo28FBwjvH19GkAu/5h2n0xMf/RSMgBfpF
	 PCcpQgoxrxpCP4vtN18MfhI8B2LdL/DifTwmqKxAWemU1pb0JfsdlcH01tu9TBh+PrC8M
	 URPIch9KesLGyVUrXgi/fSmfCxTraMhUcUIDXhYRkczk/Yz6iPNXQ79+s8OEw7RFllA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612584;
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
	bh=BX6aIj7QnHrM/scdC8ZmsOR+XjGXQRA6OgJMQJEMcnc=;
	b=F3LviZG1d9ZOHqfiv1T/CXaEO0J1iyjnJF8EEjVK3uxm5fVZb95M91oaJl3tqYnBMSAy
	 hW4P2PoddY9vSQZHIirvJDz9NwQzWVpjv3YfW9zlVYt315zROSF7tNHYWiDm3Y7ADLSPz
	 abVXdZ3j9n3aacArDjQ+jCyYO2m5C6FtEPX9nldJwcIZLE72j9ShlzHFvSMovGCHxtNTV
	 bDs9JINHda5mYBrxycWR5uIfvzUbyjgHHfI8/aHXOzOIZLTsA+D8hWnD2+0Jx8te9WV20
	 r1L/q9zy+nht+rGYWkbhQ7jbU4bDn1jM2bKBV5rt2bGfWnLzx8LVIBN2q0gS38q4a6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=O0g5MoFY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.43
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013043.outbound.protection.outlook.com [40.107.162.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FD20606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:49:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FD20606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=O0g5MoFY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MTevvs9t2QyHNNLNsmHNs8zxD1dSbsK5tihf2rMo5Jy4vQ0cwItC0JTKM8dpJs3RMB4Yg8sXRrTRv6CQtcee1M0iSgl5PO8i6CNUT7RcwTNoahGKWTniCBCRVnZfaWFnDbiUmoLb1YMzXK6NuXprK56xH453zSyYwyfJICmMmZ4+XQlLHKStsYcvOekY5uA9pk9J7BrioesIG1RxEfXPhBQ0lpY5Cm3aWjKaMevt5MHAuis7tuE4JIliYl5r9bFMj0h8Tv9RRAFaZZxtC2Xr3Zmgmve1vY9S6DKxv+wyyZ2u4qFESZuiwxpNiD1Lcf5O6kjiihzCRHHj0l3CoV8mDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BX6aIj7QnHrM/scdC8ZmsOR+XjGXQRA6OgJMQJEMcnc=;
 b=PNfZgZUpzaaehc0ggOlkV1rYuMYzeUPFPZLWwDAEHi6XCNHumj01HH5AndGcGZoKtTn97aQd637aCWKEdXCcWTJ62hyv52zEQNludF82Qp4uQZCUrGDjl1CqR2ELpAfAjFYo45+3cbsZ57THje7O45KZcYSoqDYFh1KWI5nE6vH/pbxvRUxo16hLzCbS2nzFRQL53RIHTBKmkA6/tous7kME4RlkRnvNf9no06yKVObWdWLBLgkAUbx6kA69XWszcxalF5Ax5TnjT6gL+fkbFm0Z/R5yr/MdTrqr2jsFJs5O6NuY8DikbiXbIYwykuzkHnKCnuh+e6GnQTGIfnNy0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BX6aIj7QnHrM/scdC8ZmsOR+XjGXQRA6OgJMQJEMcnc=;
 b=O0g5MoFY4+HQBiawfVJUH2WxsWvmzGCgEQM7aLf5l7y+LP/mAt3M/kG1R/w+t9GwYdBCufBwVgXATvnCnn8YIzGB6F9WRDtJUi8d9Gst6UKzeS7HySGP2tJKfypnaOznCXoIOtzvoFm5v0GGVHAZRdUVH5YbDrZxUFAMMJdxi6IUnrP6LA3GGyWoIilwZNercSVqL0Z8hNHkzD35O+xSdlv5Qa8A+Gu+ckK6XDgdvdftqF6J5A/HuqgmXn9MpzcRJql1zqtDOc5+fq5U1IKh3YSP0J4rt3GnrMUNQVn8ezIhHlAlSYc3Tt5rnXv6UVpqGxFbXbNICXK4hFWQmNIX7A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM8PR04MB7809.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 16:49:41 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 16:49:41 +0000
Date: Fri, 18 Dec 2026 11:49:33 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Lakshay Piplani <lakshay.piplani@nxp.com>
Cc: linux-kernel@vger.kernel.org, linux-i3c@lists.infradead.org,
	alexandre.belloni@bootlin.com, broonie@kernel.org,
	mfd@lists.linux.dev, lee@kernel.org, Frank.Li@nxp.com,
	lgirdwood@gmail.com, vikash.bansal@nxp.com, priyanka.jain@nxp.com,
	aman.kumarpandey@nxp.com
Subject: Re: [PATCH v24 07/11] i3c: hub: Describe downstream ENTDAA devices
 to the parent
Message-ID: <ayVkHefpOu3PTeiv@lizhi-Precision-Tower-5810>
References: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
 <20261218065004.3915317-8-lakshay.piplani@nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218065004.3915317-8-lakshay.piplani@nxp.com>
X-ClientProxiedBy: PH7P221CA0037.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:33c::9) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM8PR04MB7809:EE_
X-MS-PublicTrafficType: Email
client-request-id: a718fa3b-0c3d-4d52-822e-8a64c1211394
request-id: ce8c0235-bf69-4d4e-f893-08df5d26e95f
X-MS-Office365-Filtering-Correlation-Id: ce8c0235-bf69-4d4e-f893-08df5d26e95f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|19092799006|1800799024|376014|11063799006|56012099006|5023799004|4143699003|261009223027099003|22082099003|18002099003|261028144727099003|261021123027099003|261022075727099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Lq58Q3VXkqnTNuMYjR0eZpvmy0wwFuZSJhGkcswLvqQoQTzt+9u2doOBxeZ0F0P4P1LaLDQUV2diUve700tht+mxRrsSoN8NVt/eNG1mWcOG2f312wz3xtDvo0KmAGt1IWWLii30tX/bqii6lt0kN1r4eZJpDFxxtT/GFlZ5ctyr0ciVBmvh3mtTVcpdnpYF66EnahQTqFoNA71egkgSR77nI31jRAIM+zwJuvUeQnoOiEG7egtoHzPqM86PUW4Ner45KSMo1Oi7qvK6Pti/B0/g65obmAn/JxiQO84oq2cR/mJg2giKFzszYKcMoR/rgb5mU+NcIZjZp4y//gaBEMAviVUXlS0oWmj2ojV+T8h2XS1EdxTGBu9UdOxo1/agVnhJrwDi4+hbc732FzPKlNLp+kElBJE/iyHd4RHxBERhw1Yvxjo/kEQj3CyHy+mn7cLx4hb2HHCvIn7NXUqU3asuNqGcq6Ffao4rcAiRp+Fm6nK6sbkwBeoX5WVVXHbNmFkxO37+bkiR5018ycwkzE1UdNykBQWAoE2SE6vIq8lcCCoX3pCtmzAFDKbqmqEIRZcm2xfb1zN9+wuj+sfeffQ/GwRQJ9R3xCOQ+dMVN0mNHNDlnfn+n26suX4oex6gNdPXQozm1s4Ics9DBCnU4FpuXY2oCmAoT1lZ+x0inpg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(19092799006)(1800799024)(376014)(11063799006)(56012099006)(5023799004)(4143699003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(261021123027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?xXBDx/rEfF+ZZ+hoJIGjbz+VO1Q78yYvWeOc7dmxoOsFLvZMe/ExsoI0P5Zu?=
 =?us-ascii?Q?gBVPTyyNjE07eZfnYe3KuJdvrMuI1Y25M6HTlbSpEY2+V8naPc2AHOe38ccA?=
 =?us-ascii?Q?orfBzY5LhckkiPAsfyOmVBjv6IWS1KNvMpsTrIV7qVJWBPsH3BefD8qIhT4F?=
 =?us-ascii?Q?jMTQ60FfSHfRrCDg/rLbavZ9DSTttjdnXQNHkizW7JoV+zvJQoY1KpxtJUXy?=
 =?us-ascii?Q?mFfkUZFN219xDfdgfp1hB8aKpBM7YHHKNXas490W1oe3SgFll7MVwwFSM5bq?=
 =?us-ascii?Q?Gdoai3i0WnRczMuQczJTGIZBq7Vs9P5SGZ2D23OZ0aU6s+yztYmSXqW0284q?=
 =?us-ascii?Q?8yhACldTWe1KZerQCi09WwbrL0ExF9qGKv2uQEhZodTBVdYrCmcR+J96X8ez?=
 =?us-ascii?Q?udNWfIQ0TKblDdX0q27P/Ts2NzrbSZ5oTauRKSXwirhVO1P+80tCVAY+9FpA?=
 =?us-ascii?Q?HhoxMfiYmjQC5x+UdmokiRaspu/7lkS0rM4lFHvjtU+KpeSZL15AdX24wkG6?=
 =?us-ascii?Q?Eezbfoe+y87NRX5YPwS0cNKN8C6iaDvAg/MFIvkQJZJsi0EbVZ+/BdciIhVY?=
 =?us-ascii?Q?1+hvdllT9DgCp3hH2kBLmxgshZXzgPpwfn1vxWPrYzE/R6zKdXsmomxhalOb?=
 =?us-ascii?Q?sdBucQFvWSUfYUUWIKELPZSNJW3KJ+VLBUBoBhEyKVkEODkSmM+RpGPVk4J5?=
 =?us-ascii?Q?sbVFy04VxngjW6tIjiOnVjzb+Yib0aoYpW3eoWZnTGak71o7z9iNtQcIJLoZ?=
 =?us-ascii?Q?QF0fqeakxPgDWafoZIr2kZNSSr9fzjIdlj3FdvDkV41S3kvOHJ8/EGtTRTIR?=
 =?us-ascii?Q?A7rcKiuNSlhrGQaocbxjxdn7MMwfLiR/60Ga7SMlOr2i3cKz5UGpzQS87D8j?=
 =?us-ascii?Q?c+MBOG/k4PMYq9y9xr9z69w8RusgIJbIXLkm6vJr2ftnj2Tts6vUmseGDIrU?=
 =?us-ascii?Q?gHzhgQ07XYiTY0tzqMuxZbxEVVEnisxUMvSQgZIbeGgDmFYaIHy9698wIkcv?=
 =?us-ascii?Q?j/+5OzW1sGHvcGMr2Apib0hK02uHb8cHaNA8r/R/Wy7PEvKSnWZdaH9n/b+I?=
 =?us-ascii?Q?nDQMPKvGIvEq4hrWiTGopGmktxcc8F7nWuks5Bt4bVaTyPlLN2kTdl8W/Wro?=
 =?us-ascii?Q?nQLjr04bsICDHc3YyoC5oeIl+wHszlaJ7N2EinlUqCv5BU+PLWQBM+QbRNjR?=
 =?us-ascii?Q?OEnrLLtCG/ZWIBpODiN46/CBLktgSBMthC1B+PUumsk1xAYY28uMbao+dXKh?=
 =?us-ascii?Q?gnueMuQVVP23N8407/73P6xFiRF+sXgxLWzS9j/liyMciMTSm/AuTxHgkRDB?=
 =?us-ascii?Q?AOUN4DM5/aPTo4KAica8euTqOzXmNF5/Ucia5Ias9IlFwUg4BGG/nBC3UyWS?=
 =?us-ascii?Q?pfCylmxI9SggbSrSxuobXSsei1q4yxKZrQNAbI96uf/dflteFJs3OGjPWxJR?=
 =?us-ascii?Q?LkDSxEsKI02N0fyj90QP+oih6HYDzcjsfPDZLuqIh4lX3ANGrPN1rESOPAyk?=
 =?us-ascii?Q?rT9a+wH1nnK7NcEccdhqQ0vEI6ZpgjV2UEZOYKccElqgsgnZUKsjtiVlHuBK?=
 =?us-ascii?Q?FT3RZZe9Tof8Mtk5N50kq+4LqYyfceCGifoy5yV7IW3yQFpBTe9yWhh3wC21?=
 =?us-ascii?Q?yrNy2WNby0AW36Qe3ErW3MZayN1tk0yUWUdYqCGDETEPNs3FB+D7ihEiKcBz?=
 =?us-ascii?Q?Z8/IUqrwiRQENmoNDYDsQOUVvUXvdsojPEOE8W65gpprXVDDNtb2KsGTiznh?=
 =?us-ascii?Q?/CNsxgG/6SfB4Rvl+c7y5KnWFFgtz6ZwEpRnrRf4RCN0nf2ajXnN?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ce8c0235-bf69-4d4e-f893-08df5d26e95f
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 16:49:41.6390
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kyvvSapKcD1crWYxLQgzUYqvaPPDrOhIhulqLbkxBFzt+Ko0l46wv8f4C9VAVUH604MJ/UV+Y1o+vbflMza3E1OfVKctt5PQb7pQ1KVN3pet0LKEZlneRrZ/IcTPOKjX
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR04MB7809

On Fri, Dec 18, 2026 at 12:20:00PM +0530, Lakshay Piplani wrote:
> An ENTDAA device behind a hub is discovered and registered by the physical
> parent controller, because i3c_hub_do_daa() forwards discovery there. Its
> firmware node, however, is a child of a target-port bus, not of the parent
> controller, so the parent never parses it. The parent therefore cannot
> match the PID it reads during discovery, cannot apply the requested
> "assigned-address" with SETNEWDA when that address is available, and
> cannot associate the firmware node with the device it creates.
>
> Describe those devices to the parent with
> i3c_master_add_entdaa_boardinfo_locked(), from the same Device Tree scan
> that reserves the other downstream addresses, so the parent recognizes the
> device it is about to discover.
>
> The description belongs to the parent and is kept for its whole lifetime.
> It survives a later node in the scan failing and the hub being unbound, and
> a subsequent probe of the same topology finds it by firmware node and
> reuses it, which makes a partially failed scan and a rebind safe to retry.
>
> A device the parent discovered before the hub was probed is already
> registered without this description. Rediscovering it restores PID matching
> and the preferred address, but not the firmware node, since only
> i3c_master_register_new_i3c_devs() associates one, when it creates the
> device. Probing the hub before the downstream buses are reachable, the
> normal case, avoids this.
>
> Signed-off-by: Lakshay Piplani <lakshay.piplani@nxp.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/i3c/hub.c | 34 ++++++++++++++++++++++++++++++++--
>  1 file changed, 32 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/i3c/hub.c b/drivers/i3c/hub.c
> index d7b88ef8b654..dbed88456624 100644
> --- a/drivers/i3c/hub.c
> +++ b/drivers/i3c/hub.c
> @@ -1350,6 +1350,23 @@ static int i3c_hub_reserve_dt_addr(struct i3c_hub *hub,
>   * controller is registered, so a node accepted here can still be rejected
>   * later, after earlier ports have been registered.
>   *
> + * ENTDAA devices are also described to the parent controller so it can
> + * recognize the PID, associate the firmware node, and apply any requested
> + * "assigned-address" with SETNEWDA once the device has shown up, when that
> + * address is still available and the command succeeds
> + * (see i3c_master_add_entdaa_boardinfo_locked()).
> + * That description belongs to the parent and is kept for its whole lifetime:
> + * it survives a later node in this scan failing and the hub being unbound, and
> + * a subsequent probe of the same topology finds it by firmware node and reuses
> + * it, which makes a partially failed scan and a rebind safe to retry.
> + *
> + * Limitation: a device the parent discovered before the hub was probed is
> + * already registered without this description. Rediscovering it restores PID
> + * matching and the preferred address, but not the firmware node, since only
> + * i3c_master_register_new_i3c_devs() associates one, when it creates the
> + * device. Probing the hub before the downstream buses are reachable, the
> + * normal case, avoids this.
> + *
>   * Only the addresses firmware describes are protected.
>   *
>   * Return: 0 on success, or a negative error code.
> @@ -1401,10 +1418,23 @@ int i3c_hub_reserve_parent_addrslots_from_dt(struct i3c_hub_controller *hubc,
>
>  		/*
>  		 * ENTDAA: the address is a preference, not a commitment, so
> -		 * the slot stays free and nothing is reserved here.
> +		 * the slot stays free. Hand the parent the description it
> +		 * needs to recognize the device it will discover.
>  		 */
> -		if (dt_dev.mode == I3C_HUB_DT_ENTDAA)
> +		if (dt_dev.mode == I3C_HUB_DT_ENTDAA) {
> +			struct fwnode_handle *fwnode = of_fwnode_handle(child);
> +
> +			ret = i3c_master_add_entdaa_boardinfo_locked(parent,
> +								     fwnode);
> +			if (ret) {
> +				dev_err(&parent->dev,
> +					"%pOF: cannot describe downstream ENTDAA device (%d)\n",
> +					child, ret);
> +				break;
> +			}
> +
>  			continue;
> +		}
>
>  		ret = i3c_hub_reserve_dt_addr(hub, parent, child,
>  					      dt_dev.init_dyn_addr);
> --
> 2.25.1
>
