Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797358069;
	b=CFP+jxMObAngipa67xU9sh9e3REMGHsi/6qPrxpq4m29y1iUmFy2upgXkoofs+9Vm8XI
	 b8i0ngR7oQE524PD6xjhnwPOKLDYmOkyZNqnYFMerLehuUrxb4dKyIr2VWKiNmUxqOgup
	 I6kcH1dRnHS9kwWqOcqunoMEJ8s+U1ukTQZR/JwjGui7Z8Isc+T8ICHyP36LkPn+fAp3G
	 TyvveGXL516QMunYwQ2UaIgp8hPko+ErufqXmEmYTzVceKG/e1QcEAKUL+bsq+Px1cG+0
	 jvj2NMD+yz3WcdKemf2PobHNPtjHwzf+BFp7WYw0C9nDSMIh9vj9j47w0crR8yo/8EQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358069;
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
	bh=NmR1OntZvL68/LAqFsQKv8h1MGsivERDmMqmnE0hg7w=;
	b=FBqtnAu+ZtVmyX1gIEzg1JuxwvrLI5DHtB8qlIqh/kOSWAkGzF4CqMET0DzS8IUyojRy
	 rWQLq3YyJDmd6FZXED0Pl6SkRUDHSOzc/T+vCV2pzD73xJLKUmz+BVgiNZmSMxf0p27Pw
	 ub8jToXiu20MI9+/frdQGdHYkQL7ec7Cl7ZLahX1E9cIEKyZV48krf3iCWHI2LYR7POWD
	 5c1aH7aWWSzFQM51Jp+eqXkSLNBZNulQteYJXRQF8DR69eo06nzWvVkb536JmWnfwtl5x
	 u+yyoatIitMbz4WGVdNR8lSBzFr9PzoRyDhSLJ9dxHFs9x1nTp414YV++tR6f0Y1Csw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=w6dXSq2J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.20
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010020.outbound.protection.outlook.com [52.101.69.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EB78606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EB78606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=w6dXSq2J
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lfMe4coJHLX6koWTlonBaEIsoaNpEtj3zcANoyo8NFRjSbD8cfzBICeq62yohYryDe1o4EgwszDOlrnVyXgtB1LaaAYkefh4ovmz18NBbOTTBcKgd4OXUPW1c9eeCfHcnwu7Sy4B3jPn+fRw7cPYWFstEfNMEVKN4G8fk5cKQ5HCsqv/+KKhWljrucb6jcc+vRCR/PLvIj+u7ORn4K0m4ltv0IFodD+l4BD1D9jR8N+LpaGi5Xs0wO23xcDFDzgb0EE9RqB15fX2M4ehmwu4QPyn5KXMNorQQkDaCrwTgCN/pp9JDYBD1x1LJFKb+rDiDVNbtWUNkVqdWZrb6I8+vQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NmR1OntZvL68/LAqFsQKv8h1MGsivERDmMqmnE0hg7w=;
 b=e8H/WNjqfwhpPksDdOCjLqXE2K5fYaBEtGEyemBVYMSHVeQyDMvHnijsg5iPY6Tfrw0VJFysGtHZTl3xShb0T0t1wHoZXrrn1JQ6k3LdhkhP7ZpQaH3GOpeZ0eoGYnuGtMoFFUzjXOgEWiDK0CyqfhOBATgO+es0Qszh/CDeCfodCG13FJhZv96VQye1kQOPOKXuCc2MmCJPX/pLXkM3BG4DPljR46DsF6VYpO9MAn+ozcvBlZ/6ipOBGO7NWOkHmK2FANC6l/tHuIjlpbJAUuaB+qADAHoxUue9ABssL4g5X5Cye2rU0JI+YP02CxsdmDeIfX3HUNqeu2+q2oNlTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NmR1OntZvL68/LAqFsQKv8h1MGsivERDmMqmnE0hg7w=;
 b=w6dXSq2Jf8EibnjUMuHGbVLfyXFHiK8PSCHT8mq+L++Txh9w8O1OhljrISOWPSJlsiWfuwCj9C9hafMoMol8/peIsLkj624b5KEfJs1lnuiVUgpC/gMy9Yp0ZchFlVDlMcnR1yBqBkiqLStDdHCIFCM03FdDOCV6dAeZxQUUlK9rA1hTy0LCajAnONvbQNnMx1vsV6VolbefdAWYmpuLy3xJuBGwKA+hsjreJ8P2oK4A16RXy+/dM+FCkSOVryPyTZVbg71opG6nuu6b+EulWVChnGasMgZASfAbVyUSnfKCgX/ZgVrSIokG7+HSlLobSVjTtGldLUBd+RvQhtcS1g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS8PR04MB8229.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 18:07:46 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 18:07:45 +0000
Date: Tue, 15 Dec 2026 13:07:38 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: "Patil, Shubham Sanjay" <shubpati@amd.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Frank Li <Frank.Li@nxp.com>, linux-i3c@lists.infradead.org,
	linux-kernel@vger.kernel.org, michal.simek@amd.com, git@amd.com,
	Shubham Patil <shubhamsanjay.patil@amd.com>
Subject: Re: [PATCH v5 0/2] i3c: master: amd: Add IBI and hot-join support
Message-ID: <ayGB6kq3xZh3zoxa@lizhi-Precision-Tower-5810>
References: <20261206161251.3043714-1-shubhamsanjay.patil@amd.com>
 <0b2d6e05-bd9b-43be-b9ce-eea8bee33a41@amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0b2d6e05-bd9b-43be-b9ce-eea8bee33a41@amd.com>
X-ClientProxiedBy: PH7P220CA0065.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:32c::22) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS8PR04MB8229:EE_
X-MS-PublicTrafficType: Email
client-request-id: ae65af9c-54d9-4fb2-81d2-39313d14f130
request-id: 90abc7a6-0cfe-4edf-77a2-08df5ad6522a
X-MS-Office365-Filtering-Correlation-Id: 90abc7a6-0cfe-4edf-77a2-08df5ad6522a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|19092799006|22082099003|18002099003|10067099003|261026140227099003|261026121527099003|261022075727099003|261021123027099003|261022105027099003|261021121427099003|261028144727099003|261102123227099003|261009221227099003|261009223027099003|6133799003|5023799004|4143699003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	WpyMIOEbiSIdwG/EwaDl/CZoCXUNpyb4n9ibIQTb20FkaQLGNWF/CAJ3Xt7GBsFkqQeSpsMBdL6qWb84ZrVt5r3HpUE17mx0Njn3c95UaJZP/u0o4whudSH8PPSjtvFQfbfZABYlFCP6UgCKvI6TH1THMx/7DkQ8muZTJLn9gbdoP8qL7/pMEDgPqD7CTrA5q+wxkTkyzvQq4diDPqCxwb5tnlVSfP4KljVuY3CG/GUTPYWzQHJ0cs0XmKi/d5e730Id+u2movjYUOUw5p40emIz3L5I+fNWZqKJaM/qiidqOOeMzTr4LbRwb9VZfpiCIEcbFy01CHT6pP1QpkHDLIL8mMCtvfID0DdftFiElRfDNDAuVdZLmGt4IaQXzPtFY2KFh8Vs56G1852ZN0pPqHmMexf1dDjpaYl2kIKBd5fIIdDRk6Gvq4XMASiWjSfNUdJ/OqsY2U3ltJO2xA3riY5O2VCqmjMw5q/jTOz/eFxxrgiTm/Kypfrm3Ktc7p+vpL7I2/3GmBYdSLHdnZowkISFL1zAVsPYNXHAnv+bX9Q6Hs57Y940M2MmvSt6WWNGRPk0D8v288KNH+V6rKP6mxeLALFU556xw1HcIlMWX2Q=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(19092799006)(22082099003)(18002099003)(10067099003)(261026140227099003)(261026121527099003)(261022075727099003)(261021123027099003)(261022105027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261009221227099003)(261009223027099003)(6133799003)(5023799004)(4143699003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?fixuW4sQCBB361K3OyjXs+/61X5DKgmEbLuvljHU1QWFLOsrmVuV6QVatK0x?=
 =?us-ascii?Q?zrCcW2hBeCvWJNETSLhgDlF26u54LVJ0JGBJoTDheN7d9r+pVB6KeTePymDB?=
 =?us-ascii?Q?WIhuq6RzG5j8kFrCfnOXiR8aPiiddGCq3YXI0aXZkG1L4dzN1y/1Bjglx0Qc?=
 =?us-ascii?Q?xVEHYH0afb8zLTsc4fjEC5Mc89SN702S4msdVlYzb+StFC6Aw077CNHfjUKq?=
 =?us-ascii?Q?jB/wLfDeI38YPvoVjkOBMEArfmDSQD17hpvBVVIsm0SoRJTi/gAxKd7yty7/?=
 =?us-ascii?Q?LcTlcDmwoddqXl8EzUjjGz1UtOL+j9J4zQkw3gOHTOiIFv76/wRSk0ygTKIf?=
 =?us-ascii?Q?TG8NJzGJiHyLJ90MYcGuSgMRvEKvM+5yUrB2nJnz5SlUVBQn3yJjkkfbS6C3?=
 =?us-ascii?Q?v2f8aXfuiwP60vsxq0+D8TcK8AHNJHvooOkYIIiBS9ag3MrNW28c1dRdB/w1?=
 =?us-ascii?Q?iAGKxC1q6wVAzWk31/xf6Xx/aH6X1T+8z/BD82+uTCJDvcG/5b1+t86ImNAE?=
 =?us-ascii?Q?DENRMEFSPADoWFX6pI4DPMU5WbBwGJtrvVfM1w/KxibNDY616w7sMqstin5s?=
 =?us-ascii?Q?vJiKIsetd6IoxjMSOJgpQrqpZwOSao1Y1hgZQAOH4jPufUlLPETySytWwCfN?=
 =?us-ascii?Q?/9R6bW+ZqcEr12XiDL+iV8nG1VPsp3vmIMY+AvwnrPk4HPkA2NY2Vw5xQirZ?=
 =?us-ascii?Q?+UApWWQGFkiGPmg/QQk7x64UUk7ElXZ8D3yuWEHHrp8mozNe9RO18a8Aq4nL?=
 =?us-ascii?Q?Ys0yVIiiToMiICX75BUBRzisxCwfguURt2qMJMxIySyPqxuG7uEaPhIKNvMX?=
 =?us-ascii?Q?LM9I7C9hycibo+XrdhmnFKIe93d1Z3TmmcEJQER72g0LMTEvS41WbmlSmP9a?=
 =?us-ascii?Q?XjFFV4uERuGiHdVAlN126afJb8IwU51w2Ff/gfEDWc/7TBYe+JrY+f8axxgH?=
 =?us-ascii?Q?mZBElEGMcI4zRH69Uwur/rx/apnpej8W2ruqfut/IjRHGED0ON08P3BFYgXB?=
 =?us-ascii?Q?nQuPP3CAh2pp1NGVgiaQyfrdCCMRjT0Y7NgsYlhQBkJWe4m8z3VDd2UAKS3Z?=
 =?us-ascii?Q?d4uPRIUchnvX4AXAo6EoT3kYSJhW4Fs7+YFwPwFudLdAjASuwwUJypuS3C44?=
 =?us-ascii?Q?kd0+1nBlKffMBvHn4sn16Xdl8HsmG5hlBiKL3i255mtLXxplj/vaVcn65MIK?=
 =?us-ascii?Q?v9PavkSkBBkDK+lGe4nx7FHXhiPQRspANmKrcov4djDiGG9Cwid+X8nUoG9B?=
 =?us-ascii?Q?Fz//kN1P0smp4ZBhLLdqK+OhgaVIUTKABvRlTwmmMwD/S9NtjmnMQetPSwNu?=
 =?us-ascii?Q?r3FwrLko3Z6oN10wynRL265wZzJn7PT/SnTSOEgMRI4EJfumfuopimZZK+LW?=
 =?us-ascii?Q?OQ+SodDXwVoaBpLVlZJfap3NLvXFVzTrnWJ+DGl/N/zKz/AUNvKtjkXigtfj?=
 =?us-ascii?Q?jSzngOlT4te/J/sTUTtSm3Mz6L0OAIjKXYi4sjHSxg9nVeaJjl98qRQL9qhC?=
 =?us-ascii?Q?ZRBvb52n1/rLYeJQfr1M2EfMovWi9oUtHdB9p10v8sTtoZvFB+IuC4m6r2fS?=
 =?us-ascii?Q?72cXkS+o4/rIMc6n/W4Dnm585D0V+KMHFbygMYNNOZH4n+Zb1P0/b35E1IlH?=
 =?us-ascii?Q?FZHhwsm4jdExr/hOi4dFbcRJ3B8AhKuLdY4eFx3DgFh3IVKo0eFP0eeUUvI1?=
 =?us-ascii?Q?IleaRSZgXESXowOAI7fmt4aBo7w99bVI5DonsbuJI7S15D+PfYinSrRl9CuG?=
 =?us-ascii?Q?BJLu0WRM1v8UwgUKdWwyF1rAGEvXd6QM/3LeGsbaLRLrLC8Q86Y7?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 90abc7a6-0cfe-4edf-77a2-08df5ad6522a
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 18:07:45.8911
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: djw0Oo23HjdBNA4r3TsNMvE8V09mIL4Rm4ftjDFewXjX1BeDPcBPUi9a9lckUk7I87OzU3dk7qWrbu89TzSM56CYDgSReUMFBpZ7XVGZWsXZxYaH0DkFbc6SUbYt91/T
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB8229

On Tue, Dec 15, 2026 at 12:03:23PM +0530, Patil, Shubham Sanjay wrote:
> Hi Frank,
>
> I am addressing sashiko review comments [1] [2] on this series, let me know
> any comments from your side. I will combine the fixes and share next
> version.
>
> [1]: https://sashiko.dev/#/patchset/20261206161251.3043714-1-shubhamsanjay.patil@amd.com?part=1
> [2]: https://sashiko.dev/#/patchset/20261206161251.3043714-1-shubhamsanjay.patil@amd.com?part=2

You needn't wait for me before address sashiko issues.  sashiko issue
should be reduced to reasonable level firstly.

Frank

>
> Thanks,
> Shubham
>
> On 12/6/2026 9:42 PM, Shubham Patil wrote:
> > This series adds In-Band Interrupt (IBI) and Hot-Join support to the
> > AMD AXI I3C master controller.
> >
> > The controller interrupt remains optional. IBI and Hot-Join callbacks
> > are registered only when an IRQ is available, preserving polling
> > operation for existing configurations without interrupts.
> >
> > Patch 1 adds IBI reception, per-device slot management and recovery.
> > Patch 2 adds Hot-Join support through i3c_master_queue_hotjoin().
> > Hot-Join acknowledgment is disabled by default and can be enabled
> > through the I3C core's sysfs interface.
> >
> > Changes in v5:
> > - Drop the capability-property binding patch; keep interrupts optional.
> > - Register IBI and Hot-Join callbacks only when an IRQ is available.
> > - Handle IBI completion on the falling edge and recover from errors.
> > - Fix IBI enable accounting, early-termination handling and FIFO draining.
> >
> > Link to v4:
> > https://lore.kernel.org/all/20260909071340.3649271-1-shubhamsanjay.patil@amd.com/
> >
> > Changes in v4:
> > - Patch 1: Restore v2 DT. Keep xlnx,in-band-interrupt-capable and
> >    xlnx,hot-join-capable in the AMD binding; do not move them into
> >    i3c.yaml.
> > - Added Acked-by: Conor Dooley tag.
> > - Patch 2: Probe "xlnx,in-band-interrupt-capable" again.
> > - Patch 3: Probe "xlnx,hot-join-capable" again.
> >
> > Link to v3:
> > https://lore.kernel.org/all/20260908094257.3196120-1-shubhamsanjay.patil@amd.com/
> >
> > Changes in v3:
> > - Patch 1: Move in-band-interrupt-capable and hot-join-capable into
> >    i3c.yaml and drop the xlnx, prefix. Keep the HJ-depends-on-IBI and
> >    IBI-requires-interrupts constraints in the AMD binding.
> > - Patch 2: In xi3c_xfer_resp_available(), read IBI_TARGET_ADDR before
> >    popping RESP_STATUS_FIFO so a raced IBI is not paired with the next
> >    address. Call i3c_dev_set_master_data() before publishing the IBI.
> > - Patch 3: Probe the generic hot-join-capable property.
> >
> > Link to v2:
> > https://lore.kernel.org/all/20260824044835.2924141-1-shubhamsanjay.patil@amd.com/
> >
> > Changes in v2:
> > - Patch 1: Renamed the properties to "xlnx,in-band-interrupt-capable"
> >    and "xlnx,hot-join-capable" and expanded their descriptions; expressed
> >    the interrupt requirement with dependencies: instead of an
> >    allOf/if-then clause.
> > - Patch 2: Do not lose an IBI raced with a transfer - the IBI ACK is now
> >    held off for the duration of a transfer so the target retries, and one
> >    accepted just before that is delivered through the normal IBI path
> >    instead of being drained, which could also consume the transfer's read
> >    data. disable_ibi() returns early on DISEC failure instead of
> >    disarming and desyncing ibi.enabled_count from the core. Added
> >    synchronize_irq() before disable_ibi() returns and before free_ibi()
> >    frees the pool. Reworded commit message accordingly.
> > - Patch 3: Use the core's i3c_master_queue_hotjoin() instead of a
> >    private work item, and only queue when the design is hot-join capable;
> >    the core owns the work and cancels it on unregister. Reworded commit
> >    message accordingly.
> >
> > Link to v1:
> > https://lore.kernel.org/all/20260814115155.3974988-1-shubhamsanjay.patil@amd.com/
> >
> > Shubham Patil (2):
> >    i3c: master: amd: Add support for in-band interrupts
> >    i3c: master: amd: Add hot-join support
> >
> >   drivers/i3c/master/amd-i3c-master.c | 640 +++++++++++++++++++++++++++-
> >   1 file changed, 620 insertions(+), 20 deletions(-)
> >
> >
> > base-commit: 1b9e6e5a451a0d3b74b6cad85920b77bcf32e221
>
