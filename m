Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797609253;
	b=Tg3pffvAFMfHtfez0eIsbNV33k2bSS4xOaw/6fxz9wckPk3md0uH0/C3ALAJkQ8nEIcN
	 qzisSp98LNhQItSJXg8a6bV9VChO6sA0v5ZQL6h7PomEzTKLso/z0ubQ/V8ALBBx30X9S
	 uTYqdSnAnkno3YkXlcmZUHHGaHK33sEjP5CW9b1BSvEH2kG9e4SlxqeQivXZyNmOjdLAg
	 kTXqPB7lJokl9WAYT2QLttoHM2nYvSWH77sygu/sYGT88xfckwfdHpUCjV8eaEf3HZyaC
	 AIdKlUn1iF0tpw90zt/yUAkU9zO0BW9U1NyHkXQjrHqlaXM86fPPSJozkbx/1+T+2ow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609253;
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
	bh=JU45O9eX7ewgXht+DAqVvsuxfwux5B233xqf8jYFeHQ=;
	b=gFCPUlKPCbbueZQSplsbLJu3qjDbB7HrMlYOUBXvhnrakjmaLo1qJ8TkpHI3WXzFxdcT
	 UG2KKZlVv58+6/f73qYjmhErbAxGlzgrODEuufOAGiTqwMxyfXSnFM8p7otPWavPfWxD1
	 a6VU3oLaoia92iNuJ5D13mPlsOJ3fHGyyShHdE2j7HNxvzcapZU7L00YjiIqsgtdmWjj+
	 lkmqPgSHpSDGPjwHDYNdmTnejYsUfz9oGi27LPfB8VjGCgZmAnAKomcm2FMA+xlR0MZAI
	 nZA09xuqYYuBdKwrqHegy3KfHAJKhV+DDVkjuEGNcQSrsHNJJuQNirWSkaseCxgJhMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=nJSKofXA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.42
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010042.outbound.protection.outlook.com [52.101.69.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A98606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:54:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3A98606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=nJSKofXA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q00wA8oRUjUIPAc8nrPN7f0toBbjFBL6TqyapYtdKeAIRu2P3FgHY9U9++1XFKWZGE592C5hFJcsUzUDcGDd26D6NR5fumfaYB83Xlh+qcwPwZZdCkpPMFssdYYnor0vxIrLDRKaqughXkq0kwQyEzRQd3vAouIiJB9p7wxhjJZA4bF0zjnoTHfLbFhRNKRZgaU0roOXzva+1NfTcXhe0PuyvdEs3m+G+8Ue+lzc5oCoYxo+UpkfWfudcY20ya9FH86DNfljPSpG62o3RcHybvidCWkaxB0k89+xnr+kDEOEFUhJZIjU+HwvYvsnFswBr1gZ7B4rE5I2sqwkc//zDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JU45O9eX7ewgXht+DAqVvsuxfwux5B233xqf8jYFeHQ=;
 b=YokDv8ZV4pDLFQQ2qUo6ynrACv3GIQNpFm3PAm/1LBJBxqqCMR9Xjs3uLyykjT0YRK0H/m+nIzvQ0pwiuRXNjvsGkKARC/Wlgg79dcKDAJpd5CfZcAZURKd/yPAtRuln/tsJZdTulA7sYPGphzXkj617Jwz06eaWFZivv3lIRMC6m/tRtKTkcdYD4jCSjeK2xW7aHepS2FMt33BARz02ZaboUl8yGgqIjPZazg4TdPulVzCN1rCdRZf+kQOZQZQYOJ4rLJXD3K5S8oIWOGwDJbORoqnQuHXGJbohEfzlF3+cxnypggZlWpnbtga7dZGSL6BAKmc+awwsOOlhcFsJXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JU45O9eX7ewgXht+DAqVvsuxfwux5B233xqf8jYFeHQ=;
 b=nJSKofXAO7kfsFULIJIBiNeRVkvuFo9IcAYdA3H+GHddLQM+ED/B2wX8xY1khuNwti38mhHq1QmTjMW/dWZVYwrKP6D16F+t3yJSC5PqkESUDxEU5wdEjaJF4UpHkOakxVnDSN0PyHl49EpDp32dFaHZxzdBDVfh+L2X8Vl1vRBL3pe3stic8kB4w3AxwxMzFavDK/nPC4tsL0TTyg5NZVdZ79tIfMRjWUCbkRHLDsBg+7YczR1ay09PUGl3oGN4XZAOBZbM3Q61AOqLe0YKZb1ikqOIXPCT0VCjt16YYUGybdEf9zDFyHgvNfnwXJxRNMM5jP8cYZfABMPlUXAbXQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by MI9PR04MB022814.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 15:54:09 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 15:54:09 +0000
Date: Fri, 18 Dec 2026 09:54:03 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: "Patil, Shubham Sanjay" <shubpati@amd.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Frank Li <Frank.Li@nxp.com>, linux-i3c@lists.infradead.org,
	linux-kernel@vger.kernel.org, michal.simek@amd.com, git@amd.com,
	Shubham Patil <shubhamsanjay.patil@amd.com>
Subject: Re: [PATCH v6 2/2] i3c: master: amd: Add hot-join support
Message-ID: <ayVXG-cKAdrGNiS8@SMW015318>
References: <20261217114818.3323126-1-shubhamsanjay.patil@amd.com>
 <20261217114818.3323126-3-shubhamsanjay.patil@amd.com>
 <ayQJf4PrgqAfysQT@lizhi-Precision-Tower-5810>
 <de843669-32dc-4804-822a-b6611eb2bfe8@amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <de843669-32dc-4804-822a-b6611eb2bfe8@amd.com>
X-ClientProxiedBy: CPH2EPF0000012B.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::605) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|MI9PR04MB022814:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8c8b1e2f-17da-4c7a-b1ed-a9162c577e34
request-id: d0392ed7-f3ef-4ecc-6435-08df5d1f2716
X-MS-Office365-Filtering-Correlation-Id: d0392ed7-f3ef-4ecc-6435-08df5d1f2716
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|19092799006|376014|18002099003|22082099003|10067099003|261028144727099003|261009221227099003|261102123227099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261026140227099003|261009223027099003|261026121527099003|6133799003|56012099006|4143699003|11063799006|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info:
	zsMDnx4DRyJeyv5xgL7z3tYRZLITP5BnHgNZfKe5F7M/xIJ7xDmEXGnyg7hPB6HJcCJcO5lLiHoSO3bTZ1Qm88kUkBpphwhuWJ8FKIrWPtRq9ySojKrNuoncRB47OVSYSfG4cAbUba1I4FEKHIma5DspkfxiaAlPJNnUX10RU/AA11k7RYhLVXgSId41DUPVpPpZFOMW0XqNpnNn6S/JIAjfaI3aOHAMC8MRpH/EWRkWR7I3I4UdC1W8sBxzFJeDdmik7syDtLmG2TlXmGC2ThpjQp3l7oHXVu/DAsfJDE2tafN2DXy73SEqLhLcah2k/EVwSAr9YnyOo49pf8IBqvZfM0BI+lDUZBedTsu7aJumlFh3Hdon7M1+NqCU4CXLiLR7+uPHCdzt1ccCS1K1e0RA7bcrhVe5agFgxhhQqHpsOj7pqwd3Fkenp7zLrb5lQ5X+1vdb4wao57q4nWUC2Pfq3w3EdjPiLn0nU9WxbPrJ6e3HW/Hhlhf/uWUcSloYrI+iPrKwYtNVd1zPEiFQPTrgxco+3Rx5/aF8NYUZ4sLMzuq+qEaWLWBPTqb/PveP8oR3NJIQW3qkncrMG9DVVfqZz97Lob79kID9B9HA2Zk3J9p+tuHXhwUxEojJI+6qpF1nV5RgElO9KVAiw5mNQTvrzYh9wEV85M9i6ponD6M=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(19092799006)(376014)(18002099003)(22082099003)(10067099003)(261028144727099003)(261009221227099003)(261102123227099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261009223027099003)(261026121527099003)(6133799003)(56012099006)(4143699003)(11063799006)(5023799004)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?fJ3pxxzej7gKBUk63IHta+TbwvzBLsyAQ/INTroD0Hbwo1TsN/hgz8bVcgBC?=
 =?us-ascii?Q?Isv2FAYSFa7wWOF+zRR7UiVUKbGz1vW8YsKvqDouyONQqWqioITkkNVdGGnj?=
 =?us-ascii?Q?T0l8MiNIuESxbX95h7TnFDlXFVmhfQjFuG++A/2N7kw/WQ9DtHSUmQbXAmnC?=
 =?us-ascii?Q?T2sf7TQLDkrdJnphksNORN2639nLFwt3xM4HJr8Too5K7XdVMtErchfF3vzQ?=
 =?us-ascii?Q?z1wO3kUeagYuLiiiegmvfS5Tky9FzpTUaoO6iiJzHyQj1uNKoA/U+KoXUSFO?=
 =?us-ascii?Q?Os52jggCGm3t5T7eVtVqFmiEEHiTLV9mVIDC3hd7gGilg8bT15HRsYILY9s5?=
 =?us-ascii?Q?pg/RX1Iq841dAsbxzC7WcOq9UigzRrdGmlftOgw3jhUdLdJ3Gwy8mjhR0UF+?=
 =?us-ascii?Q?0Z9oQHPCcmsPm7L88fVuayQ6i1flsnKtxe2TZVrTFCXbVPxqBZQh00N9lhE1?=
 =?us-ascii?Q?/9jQ2RLHDEZ2LpP933/mE7h0fOY0Ch00Ij2OCX3itEXAVnDPtRqv2CGZr0lz?=
 =?us-ascii?Q?TkHIXWppFi/p7uXpzWKMVkqnzHaMElidNGfwZQ1rieiTyAj+xohMOGsQ0RGR?=
 =?us-ascii?Q?wD249fUUOVFtWGe3lGB042UW0ClBKzvsmHq0l1GkJmb6sFaZcvzbG5WBrp9q?=
 =?us-ascii?Q?qASuWe6lGREBnPKWL5ero2w2/mRWZ7BbIN+Tl+3HqdfQlOzLOK15uYCEpPgv?=
 =?us-ascii?Q?sTf0/h1luHgr1F9zdMP9DS6jJXoz+nf7127H/IO2qM2e5wTAXe2i+AaK20Mv?=
 =?us-ascii?Q?qDYWLcA594mVCWWu9KCcoaUQ5xfq8BY93YftNGNq0JvDPbKHzyvrarHmE0YE?=
 =?us-ascii?Q?f8kYs9KJLd7q0k4vMuHA5mLe+y4VG1rcDbsbBAuLSZmL3zYXNg6Z+XjvBo3W?=
 =?us-ascii?Q?G+cNqJWRA9mvMFW0fuB3l0hDiFEO1CBTcVC/K5hgYFVUzfnA1yTLHVQnuJ3N?=
 =?us-ascii?Q?Nq4++7xEuCqICG2QdnDXxM9S8c9zzRhiXZ3Sxm4/T3xojtSkDZkriR512yJI?=
 =?us-ascii?Q?PECgXFVwdUAgi3bfv9tpgUosVI8qL04YC4gqo9u+1NdnNbFwCwFcZ/PNLwnc?=
 =?us-ascii?Q?aFER9SAYbkotICSSW72MlrEmQF1rRl4/ir1U8WhNOeKgzJQtlNOxBmuuPdXQ?=
 =?us-ascii?Q?It148zVew5b+D1A76gIEWP87YWEzZqEKu+MG8xl5HiJFPx7qC8GzYEWE5Yvt?=
 =?us-ascii?Q?dPsuKUo37yMJdYaBQmOyVEXR9cqttlZgtS7BSaR1uWNlLwHwkVI5jcZ/ObyK?=
 =?us-ascii?Q?JHbX8I2nBb2J3z/LgBHx0njAz3aDxufJXJcH3bbeIT6QYcZp7NNEGxLE+kpx?=
 =?us-ascii?Q?7+6WoodE0Qq330URJ9MMCggsVECuDFJkiS8+ktHZmlulUt+05pjRJiwYxOEC?=
 =?us-ascii?Q?sGvlO4EV3IUOr1dqCePUFKUSUrIOaOhGwQBlnFm0aU7WTeNjcWaAxmQIGq5N?=
 =?us-ascii?Q?gBSnQ7Tp3COyADjn75Dtz3v/X7cI0pWuAaT2FnVkQQw0UocWA3R8Ujzfk2cn?=
 =?us-ascii?Q?l94lWCCACyN8dakFhaRxEApEPnM9RTaJNKCMzPF4EdyPhgoIUee9db4v7cv0?=
 =?us-ascii?Q?4mjI9Mj4CLJd1PiKlQjfaw0slH/dsvajSb1hwtRe4jpXCRngEAJfkHo1calN?=
 =?us-ascii?Q?/qge5Zulkktawi2Zo8N/UIn9F5/2xFxNULKJ2LHcTUi404LskZP6JeKopRL6?=
 =?us-ascii?Q?IwWAbXdqtJ6EwuMTVYSEIGbQ9z5Km0BNUSB7h6fIbCPZFXe8MiGL0M1ggiw7?=
 =?us-ascii?Q?SNckN3O11oqWSKYIb6UdwgWa36hZ86PRv5YJOnabPkwuwVp4+PiD?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d0392ed7-f3ef-4ecc-6435-08df5d1f2716
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 15:54:09.3133
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lEl4lEeA3e3x+e0+s8RVIL1r4U5iUo7Y1gTKKHZ1ORKu4eQls+8QPHhJAp4bFfwK9UW3PzMPmJ/hTjVisql5E3+cvAcnO6mB+U1ezTBrS1nTE3krCuD9+hZ9N3nJ6H1r
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9PR04MB022814

On Fri, Dec 18, 2026 at 09:48:24AM +0530, Patil, Shubham Sanjay wrote:
>
>
> On 12/17/2026 9:40 PM, Frank Li wrote:
> > Caution: This message originated from an External Source. Use proper caution when opening attachments, clicking links, or responding.
> >
> >
> > On Thu, Dec 17, 2026 at 05:18:18PM +0530, Shubham Patil wrote:
> > > Add hot-join support for the AMD AXI I3C master controller.
> > > By default, the hot-join acknowledgment is disabled. Users can use the
> > > sysfs entry to enable it. A hot-join event is handed to the i3c core
> > > with i3c_master_queue_hotjoin(), which runs DAA from the core workqueue
> > > so the new device is enumerated.
> > >
> > > Register Hot-Join callbacks only when a controller interrupt is
> > > available and the Hot-Join ACK-enable bit reads back as set.
> > > Runtime enable/disable stays on the controller ops / sysfs.
> > >
> > > Signed-off-by: Shubham Patil <shubhamsanjay.patil@amd.com>
> > > ---
> > > Changes in V6:
> > > - Unmask the Hot-Join interrupt before enabling Hot-Join ACK. Disable
> > >    ACK before masking the interrupt, so the controller only accepts
> > >    requests while the interrupt is unmasked.
> > >
> > > Changes in V5:
> > > - Detect Hot-Join support by writing the Hot-Join ACK-enable bit and
> > >    reading it back. Register Hot-Join callbacks only when an IRQ is
> > >    available and the bit reads back as 1.
> > > - Update the commit desciption accordingly.
> > >
> > > Changes in V4:
> > > - Probe "xlnx,hot-join-capable" again, matching the restored v2 binding.
> > > - Update the commit desciption accordingly.
> > >
> > > Changes in V3:
> > > - Probe "hot-join-capable" instead of the xlnx, property.
> > > - Update the commit description accordingly.
> > >
> > > Changes in V2:
> > > - Use the core's i3c_master_queue_hotjoin() instead of a private work
> > >    item, and only queue when hj_capable is set; the core owns the work
> > >    and cancels it on unregister.
> > > - Update the commit description accordingly.
> > > ---
> > >   drivers/i3c/master/amd-i3c-master.c | 51 +++++++++++++++++++++++++----
> > >   1 file changed, 44 insertions(+), 7 deletions(-)
> > >
> > > diff --git a/drivers/i3c/master/amd-i3c-master.c b/drivers/i3c/master/amd-i3c-master.c
> > > index 6ae28f9740e7..3c769a67dc8a 100644
> > > --- a/drivers/i3c/master/amd-i3c-master.c
> > > +++ b/drivers/i3c/master/amd-i3c-master.c
> > > @@ -56,10 +56,12 @@
> > >   #define XI3C_CR_EN_MASK                              BIT(0)  /* Core Enable */
> > >   #define XI3C_CR_RESUME_MASK                  BIT(2)  /* Core Resume */
> > >   #define XI3C_CR_IBI_MASK                     BIT(3)  /* IBI ACK enable */
> > > +#define XI3C_CR_HJ_MASK                              BIT(4)  /* Hot-Join ACK enable */
> > >   #define XI3C_SR_RESP_NOT_EMPTY_MASK          BIT(4)  /* Resp Fifo not empty status mask */
> > >   #define XI3C_SR_IBI_STS_MASK                 BIT(7)  /* IBI in progress */
> > >   #define XI3C_RD_FIFO_NOT_EMPTY_MASK          BIT(15) /* Read Fifo not empty status mask */
> > >   #define XI3C_INTR_IBI_MASK                   BIT(7)  /* IBI event (INTR status/enable) */
> > > +#define XI3C_INTR_HJ_MASK                    BIT(8)  /* Hot-Join event */
> > >
> > >   #define XI3C_BCR_MASK                                GENMASK(23, 16)
> > >   #define XI3C_DCR_MASK                                GENMASK(31, 24)
> > > @@ -190,10 +192,11 @@ struct xi3c_xfer {
> > >    *                been taken from the shared response FIFO. Guarded by @lock.
> > >    * @xfer_resp: Response word claimed for the transfer in flight; valid while
> > >    *          @xfer_resp_valid is set. Guarded by @lock.
> > > - * @irq: Controller interrupt line, used for IBI events; 0 when the controller
> > > - *    has none and runs in polling mode only.
> > > + * @irq: Controller interrupt line, used for IBI/Hot-Join events; 0 when the
> > > + *    controller has none and runs in polling mode only.
> > >    * @ops: Controller ops handed to the framework, assembled at probe time from
> > > - *    the base ops plus, when @irq is available, the IBI callbacks.
> > > + *    the base ops plus the supported IBI and Hot-Join callbacks when
> > > + *    @irq is available.
> > >    * @ibi: In-Band Interrupt slot tracking.
> > >    * @ibi.lock: Protects @ibi.slots against the IBI handler.
> > >    * @ibi.slots: Per-device IBI registration, indexed by slot.
> > > @@ -1268,14 +1271,15 @@ static void xi3c_master_bus_cleanup(struct i3c_master_controller *m)
> > >        struct xi3c_master *master = to_xi3c_master(m);
> > >
> > >        /*
> > > -      * Disarm all interrupt sources and the IBI ACK so the controller can't
> > > -      * assert once disabled; reset the refcount that tracks them.
> > > +      * Disarm the interrupts and the IBI/Hot-Join ACKs so nothing is left
> > > +      * armed for a later bus_init(); reset the refcount that tracks them.
> > >         */
> > >        scoped_guard(spinlock_irqsave, &master->reg_lock) {
> > >                iowrite32(0, master->membase + XI3C_INTR_FE_OFFSET);
> > >                iowrite32(0, master->membase + XI3C_INTR_RE_OFFSET);
> > >                iowrite32(ioread32(master->membase + XI3C_CR_OFFSET) &
> > > -                       ~XI3C_CR_IBI_MASK, master->membase + XI3C_CR_OFFSET);
> > > +                       ~(XI3C_CR_IBI_MASK | XI3C_CR_HJ_MASK),
> > > +                       master->membase + XI3C_CR_OFFSET);
> > >                master->ibi.enabled_count = 0;
> > >        }
> > >
> > > @@ -1590,6 +1594,32 @@ static void xi3c_master_process_ibi(struct xi3c_master *master, u32 resp, u8 da)
> > >                xi3c_master_resume(master);
> > >   }
> > >
> > > +static int xi3c_master_enable_hotjoin(struct i3c_master_controller *m)
> > > +{
> > > +     struct xi3c_master *master = to_xi3c_master(m);
> > > +
> > > +     guard(spinlock_irqsave)(&master->reg_lock);
> > > +     iowrite32(ioread32(master->membase + XI3C_INTR_RE_OFFSET) |
> > > +               XI3C_INTR_HJ_MASK, master->membase + XI3C_INTR_RE_OFFSET);
> > > +     iowrite32(ioread32(master->membase + XI3C_CR_OFFSET) | XI3C_CR_HJ_MASK,
> > > +               master->membase + XI3C_CR_OFFSET);
> > > +
> > > +     return 0;
> > > +}
> > > +
> > > +static int xi3c_master_disable_hotjoin(struct i3c_master_controller *m)
> > > +{
> > > +     struct xi3c_master *master = to_xi3c_master(m);
> > > +
> > > +     guard(spinlock_irqsave)(&master->reg_lock);
> > > +     iowrite32(ioread32(master->membase + XI3C_CR_OFFSET) & ~XI3C_CR_HJ_MASK,
> > > +               master->membase + XI3C_CR_OFFSET);
> > > +     iowrite32(ioread32(master->membase + XI3C_INTR_RE_OFFSET) &
> > > +               ~XI3C_INTR_HJ_MASK, master->membase + XI3C_INTR_RE_OFFSET);
> > > +
> > > +     return 0;
> > > +}
> > > +
> > >   static irqreturn_t xi3c_master_irq_handler(int irq, void *dev_id)
> > >   {
> > >        struct xi3c_master *master = dev_id;
> > > @@ -1610,6 +1640,9 @@ static irqreturn_t xi3c_master_irq_handler(int irq, void *dev_id)
> > >                        xi3c_master_handle_ibi(master);
> > >        }
> > >
> > > +     if (status & XI3C_INTR_HJ_MASK)
> > > +             i3c_master_queue_hotjoin(&master->base);
> > > +
> > >        return IRQ_HANDLED;
> > >   }
> > >
> > > @@ -1632,6 +1665,10 @@ static void xi3c_master_init_event_ops(struct xi3c_master *master, u32 caps)
> > >                master->ops.disable_ibi = xi3c_master_disable_ibi;
> > >                master->ops.recycle_ibi_slot = xi3c_master_recycle_ibi_slot;
> > >        }
> > > +     if (caps & XI3C_CR_HJ_MASK) {
> > > +             master->ops.enable_hotjoin = xi3c_master_enable_hotjoin;
> > > +             master->ops.disable_hotjoin = xi3c_master_disable_hotjoin;
> > > +     }
> > >   }
> > >
> > >   static int xi3c_master_probe(struct platform_device *pdev)
> > > @@ -1690,7 +1727,7 @@ static int xi3c_master_probe(struct platform_device *pdev)
> > >                                             "Failed to request IRQ\n");
> > >
> > >                /* With the core disabled, read back which ACK bits exist. */
> > > -             iowrite32(XI3C_CR_IBI_MASK,
> > > +             iowrite32(XI3C_CR_HJ_MASK | XI3C_CR_IBI_MASK,
> > >                          master->membase + XI3C_CR_OFFSET);
> >
> > Did you set i3c_master_controller::hotjoin to true? if not, framework
> > think your controller don't support hj.
> >
> > Frank
>
> The driver leaves master->hotjoin false at probe so Hot-Join starts
> disabled. It registers both Hot-Join callbacks when an IRQ is available and
> the ACK bit reads back as set. i3c_set_hotjoin() checks those callbacks and
> sets master->hotjoin to true after a successful enable through sysfs.

Yes, I forget it.

Frank

>
> Thanks,
> Shubham
>
>
> >
> > >                caps = ioread32(master->membase + XI3C_CR_OFFSET);
> > >                iowrite32(0, master->membase + XI3C_CR_OFFSET);
> > > --
> > > 2.34.1
> > >
>
