Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796415741;
	b=IL6K5WLXPpwmDIwV4paTJg014PtHFGE3RZSbkcnwkXnr26e0Fg+QXUnyihabPRyhSnVK
	 H28N60Nrhl0+iUeIXOlSl0v9/eYn/ej9sn5TZWYU/gV75tFrXCfjJFVxs8dH9Yi+1leDb
	 UwQ67Gshbc4BRCtaEHBbouEtfIpri9cDSGRaTMZuUmvrIAsFaB4WX3s4FU0SfaIFLSRNw
	 voWqGFEtEMDkmbVi1oxdeXWzhh5KHsiyRDSCrvjiBHg4Wd2dEdI+1qGXuDPNl4TNswE4e
	 bU5wMphuHhiD3QlrsEeoPttGCLl9WBzKlNV0pnFq4dsY+sDnMCr8udWAFnEMtW23oFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796415741;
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
	bh=zNEUxICaDRVzUQoc8wD80HotIqCC1GSE2t+NCCLHPQc=;
	b=trjRSX/46cJHyzaxar5VW61WgzjD/9+yHdzLFFrSqJnk+1bSO+cGQINMXXFEGnynclT2
	 +T8M1fDM3NEdncobmBXxEn69vuxsenq86egy1TIf8sR+keaqpMlIxV4EA5UC1bC6cQW/9
	 u0EAzDLfu3Ydcof6rpUPeiBDz3+AoXWLGabZ99M2LoZkk7EfkWgbPuDBBIjc+SEUN8qms
	 RdUV8PiNMYHy6xgVsD+kxwQs1hKzfDpPq1VT3MNGgRQ9Bxm+0EKI3wZHsYq9C+jMDwo9m
	 e/NZJ9+f6o7NaD3Hy2rWgP++JxXBCyzeV0dAIaUDumxkscN3zKQheImqbsG6afa8C0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=v1sPt7BU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.62
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011062.outbound.protection.outlook.com [40.107.130.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7557A606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 20:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7557A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=v1sPt7BU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Sv/Srg5Q9Cd3yrnalGtHNLzniFyFMQCJhlKqFWcNw2KNczdv0SS7MJscmt9rjwT9/Bdk93+rojSe327ZzLEe5eUg0kY2jbAI8jt2AJ0eDamEYcfmVh8jUpCEQ0whUVq/fO5ael2vls3MklWtNOr9UYX+ctVBjzL20UHzx0W8MeWS8F1Ywf2rC1djUl4St1HpG9ERrGdpk7ITn0GdEqLQsmqcyJOkCUeXY+uRa8wQ5xn2dUP3eqfd3uVwTHdsgaBNeRignWjDCT86lM3WUI+Zr91CJbA9cB90+wibq9v9ftKILkGDRo5ZBKk3K6KqB/v2Hu2hS92tzGSvLR9/hQt7cQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zNEUxICaDRVzUQoc8wD80HotIqCC1GSE2t+NCCLHPQc=;
 b=ekykVywXNQlqgEhL+gw72w03Tbfs/GDut65CfREarJgAHkUzpev1bTWIXZUPo7Sy9lxLvYPoLkLAC4z2eBlQJSTeOSSkZLL1g8imTm+RqdR/LoVyfv3mS6UenkBiqVfmXb9HcNETmC/ek+4u9do2UAn5KzBWp7odOY+HM4Ga9F8UeITLzN7YWOl1x/DXWOHzuQ6UMphHdkUbcSk4tzkPEBfTTzmovRs1FrhuiSl3hmW9f2V+VVqjWI8psuPRP44OkL3MiD8I2tBQs//a9nlsin1jSLpU9ySiAcTPa5pXcexokJEkUbFnwoHZcb9bfhjy+VFA/puyq0Q8jW7/R2OGdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zNEUxICaDRVzUQoc8wD80HotIqCC1GSE2t+NCCLHPQc=;
 b=v1sPt7BUdQEeOmku88wZIfdaof/HfZ9HQv25IWpJSYRDoYvsgxEWcBp8nOG2zZGNJyw/B39h8p7f1a0l4U/j9BWuarcjXMLn18yfIdFEiJJdu8tBy2bxf2olqRw9cVEFNhvA+2W+Lj6Eqbn4q5n21OgkXrXlqGAyHoYx2GJ8PhrvXhZXWNTY8nn3pIuV9unZOsVAEpee4/p+FiVFGgqDR4Xjl2TyBk19cP99sFeoGcJqPu4iNxWn39fju8hzkSasBLjXtLTHMsWIYK7vrQpMxZOIEqvJGatzs72+h2h4O7oULDmoFBAj4xBW9ODWFcKYUjl5QqSGCYsCTrTSBHIhSQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV1PR04MB9214.eurprd04.prod.outlook.com (2603:10a6:150:29::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 20:22:16 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 20:22:16 +0000
Date: Fri, 4 Dec 2026 15:22:11 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Manikandan Muralidharan <manikandan.m@microchip.com>
Cc: alexandre.belloni@bootlin.com, Frank.Li@nxp.com,
	adrian.hunter@intel.com, Jm_Liao@asmedia.com.tw,
	Patrick_Yen@asmedia.com.tw, linux-kernel@vger.kernel.org,
	linux-i3c@lists.infradead.org
Subject: Re: [PATCH 1/3] i3c: mipi-i3c-hci: move shared SCL timing register
 offsets to hci.h
Message-ID: <axMg80bUtXd6cdnq@lizhi-Precision-Tower-5810>
References: <20261204083449.933526-1-manikandan.m@microchip.com>
 <20261204083449.933526-2-manikandan.m@microchip.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204083449.933526-2-manikandan.m@microchip.com>
X-ClientProxiedBy: CPBP307CA0022.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:2::11) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV1PR04MB9214:EE_
X-MS-Office365-Filtering-Correlation-Id: 6e2565e0-4aff-468e-a728-08df52444a26
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|19092799006|22082099003|18002099003|10067099003|56012099006|261021123027099003|261102123227099003|261022075727099003|261026121527099003|261021121427099003|261009223027099003|261009221227099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	nelvqQkCgKh7ZZnUJT1xVUmmwQTn8RR+dyAmdiqT/rSfrNAcLYhQfGz89BKzNESFEsboN1tWgRJm9xEPltI/1O7IhVXXaHRH4SrpYFCB7wtG6vLz+pc8VwXBeAEhF7A2xWSZvaCWwtDBYAbnkmWBrPcON53b4jKbDJTkKsZDlx+5+5Oud0m2LdBsWONZ2jxUW9CpU3Cs/N+jnARJc6i7t0QfHpP/F48Fx9hapctMce9VPvPNBm0yAvP+iGC0MWDokktxzYC34G0IM3viF9dUJYiXKQ9mwElDNPxzapgAZydryk39EQncEpPlG9DG4Jv6T72fcNyTDqa6nsWzARe21dN+GLWPzXcR+ucxoSTtDkDjS8mSCsxTXYz086W9uojCgwVLGtBHJQr8jWi662wLwfiPi7OWD5mJGw9ZuTriizUKYHX2aSN76+egyaVWbfpNJV+7AF34br+gmLwhF2zOptkQAxtucTTsLeqHy6kxhPCBAM2mFid3GfpZyWyRCwZ3dua6lCbreU9bWNXeW1gv5XDMQ86xrzhTFDf/0sh1X7ToR7GghSBb8aO4msAey6W6+O00vcqEenMbiCvck7utyxZ4p4nPYcEnDe5Dry2Ei+JD/EeLSiMSCOjjJNNA6qnNIo74iaJvhDYL5UbjjGlzWunpKT+3m4RQvkCCFevqxqQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(19092799006)(22082099003)(18002099003)(10067099003)(56012099006)(261021123027099003)(261102123227099003)(261022075727099003)(261026121527099003)(261021121427099003)(261009223027099003)(261009221227099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?FHxVvn+MECSVqu8OkvUFpOikpobhIAuXzWYOko71HZ+ZYa9KPyxumQIAEq6C?=
 =?us-ascii?Q?jZoQ8zflIeeyh+rp5UhH2iHhTbgTq5QM5Cx/stGsLh40UuPt7VnX92JU2lIk?=
 =?us-ascii?Q?jgKQY1nDOdLkan2uHvEV8RtdZ7UeYrFBQ7/HGQmeQTkraRAqWBBF2CScgrkV?=
 =?us-ascii?Q?9tY8z8ihBOeirnHNiD90Q7O29Wdr8EPAaXWmccRPYm4hQgeFzsKhCFGTj3Nn?=
 =?us-ascii?Q?5JNzbhPdqlYYFOToYmSVFjbnxvpPyAugP3ytgDczMCvTOnJuNNnSnINpJCkD?=
 =?us-ascii?Q?6IcCpLah8Qw5/dhdPO90K/vUBxTkQFpH+vusHlD0g6OcjQWDwl4ANesIVJL0?=
 =?us-ascii?Q?OsShpVM7qe6IBv79gQNrb7MY7aaT/OwNCW2inzXf+CnC65UE3Kija0Si+3Sf?=
 =?us-ascii?Q?uGEmWFrV9LuSDAy7ypm19HEi+ITICM816VFZlR9i0Y12JjVzelSscGREuADX?=
 =?us-ascii?Q?fxN6/9QvxqDGFg7eQnyDhn6SLUWYuJ/bdNYnGXUDXfE5pkf+/q2vsYNPcVo8?=
 =?us-ascii?Q?tSH/v/09pgM1yvQQPZ4zRjXzRufx6RqBeNfiMqIHp3Koqn8/fSr1ibMoDwQl?=
 =?us-ascii?Q?/dt5u8/AGzHJMdhd4yT7rjk2svR6zGqHGo6FB86P4ZnB5wXo7rP4gqqS2t3o?=
 =?us-ascii?Q?FxLFanx20++ENfUhv4X3e5dUc5B+Og+J7+N+0nzJZdHsI0i+YjtAsn7fv3zp?=
 =?us-ascii?Q?3TRMCTBqNN7kYwUWxsap03O8zm/n3IudJDvF1Ft8lbn+V8rLGRsd/vxxJG0T?=
 =?us-ascii?Q?bzwQQ8d7VVCu0iQAADXDsZEoNy3k3Er7cTvS7y0B7TsII7XIYQ9tKI+JYP8u?=
 =?us-ascii?Q?0KA8YO7PL5Gd73PTzORER2AzowUo1nrv86sUK6I21k3+SitYBkXNjN1Cn6YD?=
 =?us-ascii?Q?BLjtpuv50JoaeQltiTKZtsucGV4I5QvoJwCro7lmy0SuqkbkoRU7szJExUJG?=
 =?us-ascii?Q?F2O8e0VcP6KJIy97kbRINipYSJ7V68I1kLE0xmpqB9RTJi7RQaiJsm5QWadC?=
 =?us-ascii?Q?M2PBK7hwfPe+dqpdreDWt4qLvIpGk/qj5azN/P6T4KeXekMiVwO5rv7sW53u?=
 =?us-ascii?Q?duZl1lkGi05UPW1IK9CedL/cxhNjSZNLidiXNHGzXGlCibgqESALE2eE37Ww?=
 =?us-ascii?Q?7njtUsROO4aGK2wN6ASEpGVIwyKWglWThdbPLIpWS66chMxLxBDgFkmLVFJ9?=
 =?us-ascii?Q?i8KF6CgGQ7u9s9cWSW9RNsNvhKTz3fyU+OWBFnI1xkAuK53sUvZncWcSlVcU?=
 =?us-ascii?Q?IXsjh7bNHVBxcENimEkokWB+K5wDdTfdq5pNr5Ha+d9cgMjgzweRb4Ad1Xcz?=
 =?us-ascii?Q?ZQNVFNDCp8vm5Yk0MZvLOunzYqDvEjINOgBTPZCv9s/KPuaxQnyoQPYbQgnl?=
 =?us-ascii?Q?Ysxn3Vjxh5bXFcOv8b63EtcaPRwSkkW2OSwnb9aRgE1y9gvf26rfd/TeLZCO?=
 =?us-ascii?Q?2GGyqqAheOWSoixaKMx6Jlk9edbcDgPs6NYchWVrL9wmfWdGYtC4CvvgKrOH?=
 =?us-ascii?Q?Vl0PebdaEvNDwmTJg6vmF1kT0NBltRyFLSC2tnifVo+3lp7vVO5261P6KEj3?=
 =?us-ascii?Q?ZRhqhoNtNLKONQmA650w/1argz/T34g3EmcQs7x0N5Cj+nahNB3MUY/X9SN9?=
 =?us-ascii?Q?8+AmuS3YpCCH1UDhLb0F8DGwKnrO0goEBEykGToVC37IL+5NYlIaaENGTtBV?=
 =?us-ascii?Q?EkhTh6qwbuHqAhke8QYrCSW6oTro/RPdzFM1PsWDMFcRqEfDOr+auXHFmBVm?=
 =?us-ascii?Q?cilhzlKLJ5L6oDjkVNKlw7NpcI2vP+XRWqMbqCrynqOdLw0iHqrH?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6e2565e0-4aff-468e-a728-08df52444a26
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 20:22:16.5959
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jPJ8p5NeIG0w20STB9QItvQ7z3VFb8zxilIp/x6sIp5aAS6zPzx3zksWNqn8hbE2ARK8jukxnFILkbJYkD7KLmulYxBaKzzhF6TAe32ufRbhDuhDkBZ0AZQRPzo/o1Dt
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB9214

On Fri, Dec 04, 2026 at 02:04:47PM +0530, Manikandan Muralidharan wrote:
> HCI_SCL_I3C_OD_TIMING and HCI_SCL_I3C_PP_TIMING are vendor-specific
> registers that will be programmed by both the AMD and Microchip quirk
> code. Move them from hci_quirks.c to hci.h to avoid duplicate
> definitions.
>
> No functional change.
>
> Signed-off-by: Manikandan Muralidharan <manikandan.m@microchip.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/i3c/master/mipi-i3c-hci/hci.h        | 4 ++++
>  drivers/i3c/master/mipi-i3c-hci/hci_quirks.c | 3 ---
>  2 files changed, 4 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/i3c/master/mipi-i3c-hci/hci.h b/drivers/i3c/master/mipi-i3c-hci/hci.h
> index 4288a1b5b491..6a5b1f9875e1 100644
> --- a/drivers/i3c/master/mipi-i3c-hci/hci.h
> +++ b/drivers/i3c/master/mipi-i3c-hci/hci.h
> @@ -179,6 +179,10 @@ struct i3c_hci_dev_data {
>  #define HCI_QUIRK_DMA_ABORT_REQUIRES_PIO_RESET	BIT(8)  /* Do PIO queue SW resets after DMA abort */
>  #define HCI_QUIRK_DMA_REQUIRES_HC_ABORT		BIT(9)  /* Use HC_CONTROL ABORT to abort DMA */
>
> +/* Vendor-specific SCL timing registers shared by the quirk files */
> +#define HCI_SCL_I3C_OD_TIMING		0x214
> +#define HCI_SCL_I3C_PP_TIMING		0x218
> +
>  /* global functions */
>  void mipi_i3c_hci_resume(struct i3c_hci *hci);
>  void mipi_i3c_hci_abort(struct i3c_hci *hci);
> diff --git a/drivers/i3c/master/mipi-i3c-hci/hci_quirks.c b/drivers/i3c/master/mipi-i3c-hci/hci_quirks.c
> index 3b9c6e76c536..646de0d9f5c5 100644
> --- a/drivers/i3c/master/mipi-i3c-hci/hci_quirks.c
> +++ b/drivers/i3c/master/mipi-i3c-hci/hci_quirks.c
> @@ -11,9 +11,6 @@
>  #include <linux/i3c/master.h>
>  #include "hci.h"
>
> -/* Timing registers */
> -#define HCI_SCL_I3C_OD_TIMING          0x214
> -#define HCI_SCL_I3C_PP_TIMING          0x218
>  #define HCI_SDA_HOLD_SWITCH_DLY_TIMING 0x230
>
>  /* Timing values to configure 9MHz frequency */
> --
> 2.43.0
>
