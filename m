Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797610342;
	b=rT7q32QPVIZnEOmu0wGDRbt5QiXHnSBzEKFsGpuqUaJQbUMYpzRpobrSWMwUPACRY1dy
	 x6NJaEtmEVMFDjlGzXnlLDvjqRrxEPl21qLXshVY+AmFRAB9S/N1mGzOqOqGwcy9ju5/3
	 MwFFWVWkRRiNUaNgIpKoM3IcPewE/PF5fOmpNe/TPJTUToOsIPACx6gIpH3YSE9ueaPPH
	 dfkmnLSvsCgfOtqQbQv/GfOWnFx8LRq3DvwCJRHVzdsHsKgJA2Plfpj2K+/RZGBEQVIAt
	 aeB0P2u6dQh/P+U87yLsveMa+3xJpOkL8V9GeMRJo8uBbhyI/WRa8J/1790aYy/UlIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610342;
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
	bh=LphZTo/p/hOzTFo/D6WeR2DNDU4PxftiDAt2ASryGaE=;
	b=LXJzsCK6Ily7o/cpobsZ82wm/e9AO9kdumHxn2PHRNnXm+9TqZ8n2broM+ue8demkvsV
	 KwQs9boGI689JgIGNVFP+1eT0L9dofICDvv8UL+yzg0RV5ycrrn3KswqPwSghaDkQCbgG
	 igoD4HvK0XKo05blECWgxxHXSKDCSIyA15IdSWqEk+fnI3yVJatWu/IjrI97tM+9K6m2M
	 FanIN8ABSGDK2nFCFv2FtFv13/4KYpUZhhAprb06Bd10usqJ4/gcJ160atQ2p4MdWaT+D
	 qaHHy6YdkD2nwSJULaIaSUMV5bp56Pt3T+TsLEwrNifypwGijonNZ7hzVoxp6D0SdmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Dh8qE6X+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.42
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011042.outbound.protection.outlook.com [52.101.65.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 253C9606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:12:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 253C9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Dh8qE6X+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gnFLDEMrcx5Xzlv+Q+VdnE0eQcAONO44uEJUtAgq5f2s8W8R/WcU6eVFoT8uc44zIrve3HT7YKVRFsT3Q07AoPTDQtsSm78VyihiIv/sKlChU1SFv/27C8rgZ1mVJ5hNM6QMPWPxkj8u41TaLkKsBPXDgksytdt4jvjzps2Dk3vvs/FtZ8OKNlqU8v3cid1DXeQrurETc0BF2BgQ1jWK+zSiFOqwsx0y0xjnTAObAqDxwPlURDHcNIomi1zwQur066qckFjY5n219KYhgCmRrrYfUq6Gk4LNbGnDMChtMrBLXc6BL88JsCn4Frsbwtxzusz87RSrccPWUjhGpaBq3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LphZTo/p/hOzTFo/D6WeR2DNDU4PxftiDAt2ASryGaE=;
 b=ucMwTUytCX9JftzLMoFsKToSKNiWVwerGi5ZOJ2kggwoUDU+yztiue+a3DzTnVVm7Lz9Amt9eX5t0x3BVYrpMNLDZzI8oCPncnO3a4nX6OozPtgZU1Y7+oa+5L7q3LXD/Ox8EFRLYKnOQId7eS1/gINICU64/ptjJlNCEVwSU+LP9myhmWIGTAf61PBRUE5FwQRBBffAevNsBwcpPo8LMot/o6iOtJbzXgm2emdA5TLLTLALgBNyR85DleAfF25jV5z0FbFHbtp4PrW/WT5cTFmOqQDkHPkc/fcjvLBXgfukoopopECmtPbaxGgtz1TGZMOq6c47KddCZkSfcqNYQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LphZTo/p/hOzTFo/D6WeR2DNDU4PxftiDAt2ASryGaE=;
 b=Dh8qE6X+GHIphy1ZwBH4wVJJcT0FBjllSnsA9ZFXXhLA5LJPntTLCu/oZX4wgIJOk693AUtvAsK/+vhUEpiywzblPrrZ8zpYMblMYt3IJfu330T25zPk6tMDbtdirOdqV0QbvYDa6CFI2zI8q4EfCnSFvCK5Ik2Mt49VQC35uZ59f2UCqU0ZPs44xBJC++K6+ej0FkJXe2dil1auUGruknZLlTX4zK4kVrGv//6x3OJBaE5IaddWCoZaLW3/oMC6DilMBdlbmhEMIMTfMuHkxf7sK8UFUAFBHQtz6r2eN0jquIP69rUzGkgSvzvMgoOb99OMc1cHUwDhPBZmPMpykw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV4PR04MB11449.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 16:12:17 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 16:12:17 +0000
Date: Fri, 18 Dec 2026 11:12:08 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Lakshay Piplani <lakshay.piplani@nxp.com>
Cc: linux-kernel@vger.kernel.org, linux-i3c@lists.infradead.org,
	alexandre.belloni@bootlin.com, broonie@kernel.org,
	mfd@lists.linux.dev, lee@kernel.org, Frank.Li@nxp.com,
	lgirdwood@gmail.com, vikash.bansal@nxp.com, priyanka.jain@nxp.com,
	aman.kumarpandey@nxp.com
Subject: Re: [PATCH v24 02/11] i3c: master: Fix firmware node reference
 ownership
Message-ID: <ayVbWKZfhy1A3unP@lizhi-Precision-Tower-5810>
References: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
 <20261218065004.3915317-3-lakshay.piplani@nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218065004.3915317-3-lakshay.piplani@nxp.com>
X-ClientProxiedBy: PH8PR02CA0050.namprd02.prod.outlook.com
 (2603:10b6:510:2da::19) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV4PR04MB11449:EE_
X-MS-PublicTrafficType: Email
client-request-id: a455c467-20cb-474d-abea-9f5c15d143c2
request-id: 8adb1347-6b0b-480c-a325-08df5d21af74
X-MS-Office365-Filtering-Correlation-Id: 8adb1347-6b0b-480c-a325-08df5d21af74
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|1800799024|376014|366016|23010399003|56012099006|11063799006|4143699003|5023799004|22082099003|18002099003|261026121527099003|261022075727099003|261028144727099003|261021123027099003|261026140227099003|261021121427099003|261022105027099003|261009221727099003|261009220027099003|261102123227099003|261009221227099003|261009223027099003|261009223327099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	2HuudAYtAK4/k2eZMp9U8w0hJrlePcSVQHWrO1AALHCJ1ZKTcYMDonhbXZoDGquscqPhadMqWx4Cp7eAiCSQYAsS0naA5MJzO9NvMwwzzKdREqCv8FLLcS1SjY+DvGnTy1Zf+5VibV4iqxLz6tCW4WHI80iLwRZk2CLBQRHfwFT+IiI35pg5kTU9xz+X3VIxjyjqqwDLXI9oCL4k0SjiU2UzAyQt2v2xehaOAJj4om9q9OmM5UIfWIynWZrD+a3eRY7Tc10oq5woAxlNsKYeIn2uG9RBXoReV92iDvvfyx/4i1mrGpSTtiOPl0s7smyx+3vDDyaKi3EMpuebsDz4jvBy9JuI1FRqS8MH0ap3jSRe9bprqcxyH7bTOiwlMFIqJCZiMr4hxJ92z1WFyKGlJoJpBJAwVyxnonUuMyMTEBIbVHhDzuJ0WRLrGqY9kmDPBi44jCD62xZgb5b78zr9aZs6mC3Be/c8vg+/pN09CCw+zk8/hB2QsWWujFFrlzx0LhxKZtQOM0ND+kbB2eXv3bOjy1DiTR5JTLsKtrqXuAxjthyaQQbVCe2aBcaMgLxIPKHUSErPRHQjv+287Gg1EdkuOhpknMxNd5vG2Bpjb+8mkEvjqv3dtWHl3UFPlEVVGLhj7UVCT670u150tIS035rtPHCIDnZ8/JTF4rjaB3I=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(376014)(366016)(23010399003)(56012099006)(11063799006)(4143699003)(5023799004)(22082099003)(18002099003)(261026121527099003)(261022075727099003)(261028144727099003)(261021123027099003)(261026140227099003)(261021121427099003)(261022105027099003)(261009221727099003)(261009220027099003)(261102123227099003)(261009221227099003)(261009223027099003)(261009223327099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?KXs/uvslELl+mLNaDfNNlbVudI2WZzY3UIaO6XMKEPUyAWXyT6EBBGb0guwd?=
 =?us-ascii?Q?MKIL0fypnKcehkYGIkn67cl0IEBKNPVi3T3q7MQJiGS6aVhXTozy/tzqCMor?=
 =?us-ascii?Q?PEd3hGiEvB4XVFY+bvcvf/7f2mipm3HDcdHXieuAYHhIkxrIFJ2eIXMiTHBv?=
 =?us-ascii?Q?O7Yo+MpBvqakYcv0UbNbO6qSbnyslDGOTAhgwmBbdsQJbUgOySsYbCS+ggSi?=
 =?us-ascii?Q?SzhyL90pDsRr4YyXzENXSWRpxHySC2lCbUsS3dFg8XIV6akAwwaH+s7spPNM?=
 =?us-ascii?Q?j+KwHpoo2ZVpuDoxrdMcVqgikE1vsK7AA+Rnb1p/p2bNSbkckipdB7h7qtT3?=
 =?us-ascii?Q?gBemiyxEK5qF7FEHLbhHHcRqwuNubbXit/28PhmNhyMIC2ECi0FSeOwAqI9x?=
 =?us-ascii?Q?usWEznmR+OCA8eaOiKE/uUsKbw8m3AT86r+SSqumGA2r6x+CrG9rFuYh18+8?=
 =?us-ascii?Q?wJ+RQ/7pBGCUJnkpLIxcD0Lw96PE57NbZw9U3cRuwJXi5MDyvQsqyKaCX9ic?=
 =?us-ascii?Q?66wFDatpuomNJsQDhqXwkMaHLW+x4pQfHw8y1/FswWranFmPhwWC0YVHOShI?=
 =?us-ascii?Q?VtK/hYUF0YFPr6itb0lo5RtzKiPDcgiEJnlETDBZLMP/UDi+kLz+7JbdacGn?=
 =?us-ascii?Q?CQySWSNVxPc/PuNDaP2L1GCXY7N3HWOD37RSxonD0mCJbs5vISWwZYikTYdk?=
 =?us-ascii?Q?qfk/o08WglZwed+t3fzveKw//idcIu13fMr+D5ritTFaxzWNRlaHhfhiJW54?=
 =?us-ascii?Q?TMX0bCGhdvyt7R7BzF/n6dEcXSab9VxkGVIxzqMevd/aCI1A1BMlq7ZnYy59?=
 =?us-ascii?Q?KRrFq6NNzymFRFdTdKd64S71yn9FAsoDvNr07ceXlpIu5vuBIbyc8vXcuHvo?=
 =?us-ascii?Q?gDHiJNR9pz2lED9/vy6MezNiwKJK+Ae9B7jhySRdw4AkPZa49ZyZweQ2GdOf?=
 =?us-ascii?Q?AMfHSDxj+jKeb6loqSbSMfYGeqw+XEeR7B6dXetojdrHkPSn28tLBtJY9ugA?=
 =?us-ascii?Q?n7DiSfFDt/FUjPn8MTtIMz7vf2GNehX1xuPCd60W2qEl/soPArWQ/Z/4xfCs?=
 =?us-ascii?Q?Z9N6h0Vwrukw/MrRN70X5VBmRqdiv2wt9cj9EpeRzX8Ydu4+Lq0DOUr5cF5j?=
 =?us-ascii?Q?SkooBr7DJQvHcOTP8d4rNosclmufGQgdnHhxMCyXxmc6zE1WFwNyhyT1vPXy?=
 =?us-ascii?Q?OkDlf+mMqfBsV25ixGl3PAURRLBKh1wVlQuAoP6wPaLG7CKqKz4Boj2VxrYz?=
 =?us-ascii?Q?H2rIjd7nm57BbUQMaCAgpJ3FzqrHFBqd9ZMfdn5Ze3hpnZmdWrVraVsZ3Gxq?=
 =?us-ascii?Q?KQdtKu3TvSM45SxGi3zbLgpvhwaj0IVjJqK41mnm3RkjRDeG6JO3M+eTbD6l?=
 =?us-ascii?Q?MR+C4s+LRoqR7n26UcN6sjpGQTxO4Snan7rEpMV/Xg9rraqmr4bHNNBP3gQe?=
 =?us-ascii?Q?U8BZrGSswyXCz3viUQnV81ISvrh4b+t18gbCfxhQYEiIMZ32wPa5yt5111um?=
 =?us-ascii?Q?NxNT6pKDsDBIrRZWofPjhspLJGJu+bphA7WFvajVGTwB/lU8s2HWwiUfUyUi?=
 =?us-ascii?Q?srd/gfbNaZXBlDLNZGIwoe/am7hngiBrNgOIbZ4QOC9jvxoxB6HXjqdv5kgG?=
 =?us-ascii?Q?JSOfyZrtA3KdH5fSEdyPdTTs5FiVONG7g7mzzkYqrw7I0PC7GibjQ1FB+xow?=
 =?us-ascii?Q?4i3Sb71pYZmTfI9IXxhLBMWnkoyLKRB2Ntini1GOFJhKGVS9jLPSEzBYp5/U?=
 =?us-ascii?Q?acOuPcRoMfqwPaEj/bG1hk36I6pf4yV0+ppQv5Q7jgixnEN+Xgrt?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8adb1347-6b0b-480c-a325-08df5d21af74
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 16:12:16.9801
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UtgbaIFgrdKtsoBkhyUuuV8/vbY5e7tau+TiQypkZMmuLKztGTIjA3QTbgi0cprxfgkVktaZaEBq82TJgd5LShOFF877DGBsI57anHA+uOiB08AW++h9MD4R9SIi3YxP
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR04MB11449

On Fri, Dec 18, 2026 at 12:19:55PM +0530, Lakshay Piplani wrote:
> A boardinfo entry stores the firmware node of the device it describes and
> hands that node on to the device in i3c_master_register_new_i3c_devs().
> Two reference counting bugs follow from that.
>
> device_set_node() does not take a reference, but i3c_device_release()
> drops one. The device therefore releases a reference it never acquired,
> so the node is put once per device registration.
>
> The reference the entry itself takes in i3c_master_add_i3c_boardinfo() is
> never released. A boardinfo entry is allocated with devm on the
> controller and lives as long as the controller does, so nothing ever
> drops that reference.
>
> Take a reference when handing the node to the device, and register a
> devres action that releases the entry's own reference. Register the
> action after the entry is allocated so that devres, which unwinds in
> reverse, runs it before that memory is freed.
>
> Move the reference acquisition and list insertion into
> i3c_master_publish_i3c_boardinfo() so that every publisher of a boardinfo
> entry gets the same reference handling.
>
> Free the entry when publication fails, so that a failed publication
> leaves nothing allocated and nothing on the list.
>
> Fixes: ee170021bee1 ("i3c: master: Use unified device property interface")
> Signed-off-by: Lakshay Piplani <lakshay.piplani@nxp.com>
> ---
>  drivers/i3c/master.c | 61 +++++++++++++++++++++++++++++++++++++++++---
>  1 file changed, 58 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
> index 38cabd832783..1be196661b92 100644
> --- a/drivers/i3c/master.c
> +++ b/drivers/i3c/master.c
> @@ -2243,8 +2243,13 @@ i3c_master_register_new_i3c_devs(struct i3c_master_controller *master)
>  			dev_set_name(&desc->dev->dev, "%d-%02x", master->bus.id,
>  				     desc->info.static_addr);
>
> +		/*
> +		 * device_set_node() does not take a reference while
> +		 * i3c_device_release() drops one, so take it here.
> +		 */

Nit: needn't such comments.

>  		if (desc->boardinfo)
> -			device_set_node(&desc->dev->dev, desc->boardinfo->fwnode);
> +			device_set_node(&desc->dev->dev,
> +					fwnode_handle_get(desc->boardinfo->fwnode));
>
>  		/* If the device has IBI capability, set as wakeup capable */
>  		if (master->ibi_wakeup && (desc->info.bcr & I3C_BCR_IBI_REQ_CAP))
> @@ -3165,6 +3170,51 @@ i3c_master_add_i2c_boardinfo(struct i3c_master_controller *master,
>  	return 0;
>  }
>
> +static void i3c_master_put_boardinfo_fwnode(void *data)
> +{
> +	struct i3c_dev_boardinfo *boardinfo = data;
> +
> +	fwnode_handle_put(boardinfo->fwnode);
> +}
> +
> +/**
> + * i3c_master_publish_i3c_boardinfo() - Make a boardinfo entry visible
> + * @master: Controller the entry describes a device of.
> + * @boardinfo: Entry allocated with devm on @master, already filled in.
> + * @fwnode: Firmware node @boardinfo describes.
> + *
> + * Take the firmware node reference the entry keeps, arrange for it to be
> + * released, and add the entry to @master's list. An entry needs its own
> + * reference because it may outlive the device it describes and hands the node
> + * on to it in i3c_master_register_new_i3c_devs(). The release action is
> + * registered after @boardinfo is allocated so that devres, which unwinds in
> + * reverse, runs it before that memory is freed.
> + *
> + * Context: The caller must hold @master's bus maintenance lock, or be in a
> + *	    bus registration path where no concurrent access is possible.
> + *
> + * Return: 0 on success, or a negative error code, in which case nothing has
> + *	   been published and the reference has already been dropped.
> + */
> +static int i3c_master_publish_i3c_boardinfo(struct i3c_master_controller *master,
> +					    struct i3c_dev_boardinfo *boardinfo,
> +					    struct fwnode_handle *fwnode)
> +{
> +	struct device *dev = &master->dev;
> +	int ret;
> +
> +	boardinfo->fwnode = fwnode_handle_get(fwnode);
> +
> +	ret = devm_add_action_or_reset(dev, i3c_master_put_boardinfo_fwnode,
> +				       boardinfo);
> +	if (ret)
> +		return ret;
> +
> +	list_add_tail(&boardinfo->node, &master->boardinfo.i3c);
> +
> +	return 0;
> +}
> +
>  static int
>  i3c_master_add_i3c_boardinfo(struct i3c_master_controller *master,
>  			     struct fwnode_handle *fwnode, u32 *reg)
> @@ -3173,6 +3223,7 @@ i3c_master_add_i3c_boardinfo(struct i3c_master_controller *master,
>  	struct device *dev = &master->dev;
>  	enum i3c_addr_slot_status addrstatus;
>  	u32 init_dyn_addr = 0, static_addr_method = 0;
> +	int ret;
>
>  	boardinfo = devm_kzalloc_obj(dev, *boardinfo);
>  	if (!boardinfo)
> @@ -3234,8 +3285,12 @@ i3c_master_add_i3c_boardinfo(struct i3c_master_controller *master,
>  	}
>
>  	boardinfo->init_dyn_addr = init_dyn_addr;
> -	boardinfo->fwnode = fwnode_handle_get(fwnode);
> -	list_add_tail(&boardinfo->node, &master->boardinfo.i3c);
> +
> +	ret = i3c_master_publish_i3c_boardinfo(master, boardinfo, fwnode);
> +	if (ret) {
> +		devm_kfree(dev, boardinfo);

This this function only call from probe, needn't devm_free(). If call
from other place, should not use devm_ version.

Frank

> +		return ret;
> +	}
>
>  	return 0;
>  }
> --
> 2.25.1
>
