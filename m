Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796836236;
	b=AAnE0MFmqHcnzGNCyEtPo1uxOv5042QHIq2UoTrinzAmRkOX8WAdbImp2T/RDZke8RVX
	 tO6Tl1LabHjRWI6yLJwLM4tCmyVRBJ4P0/kdg4cMxVsBewV4vtR3++18f2Mm2vVrlmElH
	 G4VDuGmGd4xHWbRxpUed1tZuz0L3p7KQMuyPBRw85FQDSqBMiasF1QdvXsLhsi92VMb6T
	 DqYvcA432qSGgOL1aVZ0qpyHQ/SsV2qcM4OqjDVzDKZj5p6MR5+I80y0Q+PFyHa78k3z5
	 SvoOGdGjpjU5IBqkvdJaorGvfLviMbP4r0Znri9/ffgFjxun76faiQUVmD6RPHdFIlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836236;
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
	bh=CdWp6/dVSXF2FXROoGw3AlG8diD/wkMYEjoMsqxiruo=;
	b=UCTObEW38P5SuBBdvcEtrH/syzZc0GmDn9a/CYzmw6lY4PAt8PzGwBI3IW3kYwfQW8xu
	 u7RaoX2DXLPgs9TXgZDi96S+bLgEm5HdbPFnSiVYKhKhDyJXJRcZu5HWlSD8a06S/N4QA
	 X+VPUn6KOL6lcdru+SBVYtr9Z3SRpI6QP3QjWwPnEyP0jd42gKz1atOsqmC2RISTFFNan
	 J7eQd64mFdTd3SY+7fACPohiYbciti/jsFpk8CnskxSmvp9QWDb+4EnIv1h5bcAXDaUXz
	 v5K7AaCDtlRZ1LQEqWA+emcpeyIaQ/Wro+EkApFy3kD4htNRblDvrId0fBjDDn2gLew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=P8TZfPAH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.23
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011023.outbound.protection.outlook.com [40.107.130.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52BA6606A31D;
	Wed,  9 Dec 2026 17:10:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52BA6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=P8TZfPAH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PWqCtrVV/E9fsdhqY2KEznOFGMQ+oy5LFNCIhwS+o6HhBba9pkyoBjIoeTo8cSTss4jm4pShGu8XeKKu7b2+PiPi/NjCNEJHzej8C7iXNG3pcB1tIR/fa0dx8VCgkXHDGrJn+f3XhEjEIEJofaKHWIvpdUty7KDbUTfP8CHsus9ADrS+9l4zCl0Bf/1YeosxKFLaVSUOOgl9XdknszsEz+6Z62LdM5Vmxak6gOBRAgW3iI5os5N/rO0f7bJQnWjopGmo8qshECLlesQdIurCdQITG9RtSzkgu/QVhOXzrWcLYD9LxiRum89RjhKQFZqJjkXTt8HgHYJ/5vxUCXPnVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CdWp6/dVSXF2FXROoGw3AlG8diD/wkMYEjoMsqxiruo=;
 b=M8gkJP25B3e9cs2EUhDE5M+W+1VeJczOvhZnpYxhkrNcpeod2TyI9FDUBHBLLbbkl+bdGj5rDKh0NrxeaktZoLbijtVtBtlsl0MlP2xanYjo/lgxATa2cLphgktMxPQC48vgRcZUXkigh5cXFK4KEQ112O2UFls6yCuqBT2cUfEt1VNJtXr32spLDEVPcFZn3vj5y8vEnZB9yGS2B7FM11oKD874bGaQhuIv0YMMQfdDoIwPqob3exJWefSUeUFP+lFiOgiJrmKLQQCaqbm1jDsOePNCrYx+y73HI71HJYSktnRoWdcFeOEX/AfRaUtJ+B4JAMxAZ0TfTSsbicxKow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CdWp6/dVSXF2FXROoGw3AlG8diD/wkMYEjoMsqxiruo=;
 b=P8TZfPAH4qfbbdHhxZrz1oCo/WmlauWrMwya/MhIMFwonfBi2eQ4sSu3hJDlCbo4evOZymAn5oWQczzhLOtFUxDXRIvoUF/wN/az+K4EX3O+RLdSGgQ6Q9LEPQlJxVzZY6YI8bSUjNxaNRmHzxeMsuRqE+/ptYS8+U39+n2W8/KdbwbrYnP0joqKCsJ6g1pk6TyCQYA/kRwyFwp9g/uT5ua47aj9mDTkTRUXjRx2Azi5LJ5YAtNSt22PEHAxIYR/fVBRoVcDpPZP+KIlGwYRVdZ4pi2Epid+tbFlJIYGxJaf3l/NfFf4Im6h2wpKVMQxIMQ9sZRHvPZ/AjPqIpqDxA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DB9PR04MB8431.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 17:10:23 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 17:10:23 +0000
Date: Wed, 9 Dec 2026 12:10:11 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Sam Agazaryan <samagazaryan@google.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-i3c@lists.infradead.org,
	Vitor Soares <vitor.soares@toradex.com>,
	Frank Li <Frank.Li@nxp.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Meagan Lloyd <meaganlloyd@linux.microsoft.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Asutosh Pathak <asutosh.pathak@linux.intel.com>,
	Oleksandr Shulzhenko <oleksandr.shulzhenko.viktorovych@intel.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Jorge Marques <jorge.marques@analog.com>,
	=?utf-8?Q?Przemys=C5=82aw?= Gaj <pgaj@cadence.com>,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Jeremy Kerr <jk@codeconstruct.com.au>,
	Matt Johnston <matt@codeconstruct.com.au>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, netdev@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Subject: Re: [PATCH v6 2/4] i3c: add i3cdev module to expose i3c dev in /dev
Message-ID: <axmLc_vtDOeFzthQ@lizhi-Precision-Tower-5810>
References: <20261208002704.2542659-1-samagazaryan@google.com>
 <20261208002704.2542659-3-samagazaryan@google.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208002704.2542659-3-samagazaryan@google.com>
X-ClientProxiedBy: PH7PR03CA0014.namprd03.prod.outlook.com
 (2603:10b6:510:339::10) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DB9PR04MB8431:EE_
X-MS-PublicTrafficType: Email
client-request-id: a23e3f74-33cd-4a60-a456-3d89f6aacf42
request-id: aa84c1ff-0743-40d9-2203-08df56174fae
X-MS-Office365-Filtering-Correlation-Id: aa84c1ff-0743-40d9-2203-08df56174fae
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|19092799006|22082099003|261026140227099003|261021121427099003|261009223027099003|261102123227099003|261021123027099003|261022105027099003|261028144727099003|261022075727099003|261026121527099003|261022115727099003|10067099003|18002099003|4143699003|11063799006|56012099006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	YoZluBJ4aPGc8ZbqGu8Boe92JTzUd4vJMi5kSsP4vjixCAMOa/tcul1dVrgCHYdvQiJ0eYn+VX0Rco8SUJQOZRB+lrh9fS1i+Sc+0JV9Yul7qx/QBoKQqC3yI74rBO9QVjp+llR8DWMUZbI8ooaN0h5gBzXtHUmqj2ukaeDuZsczQ5V34/VHIvLw8ZJcNnMJiQA7NgoznZhSI+EqKCiKTpzUx8Uje5FaUW1ZuLxqIx6mS6UJRijKg+QnbNDisPpf99d40/glt44YOS8+XeHoUSWz2pUAAl1Yat+v6IVc93dafaCggCZBKem668mgeWjKxSjlohy5tdeDm4wJCTpMx+4rqmkn6WG9ID/BVJaTZf+GRYwxEIoTKHWUvPZrXMUwT1Gvjuf58v/2nPY05f4/MqLgKfg3UmG6MthVRqRcsQri4Q7aaE6OsOg0Ujq29k/7+nAvyUSROJ+Up3azbheVlpCog+OKRCYlD0PUg6fivJO02uaWT7/VQx5EixYwu6yKylvKZlzwpyYrPyaCB4FqUvqeoHguPuL8MvH0e6GuJzPv5mpB3Nf6WUNtOzIELcSPsvLU/qaWLZBLEfVroFhaM/GICh+3ye5Uqs3ayqBfj2mg5JxGeIISr3/+PDGTcAAIuVYuorSFYeDgWQ3KmigAYpmtNyxcmoO6NkGwZN2O/Lg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(19092799006)(22082099003)(261026140227099003)(261021121427099003)(261009223027099003)(261102123227099003)(261021123027099003)(261022105027099003)(261028144727099003)(261022075727099003)(261026121527099003)(261022115727099003)(10067099003)(18002099003)(4143699003)(11063799006)(56012099006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?X5/yN9sNyjQXn9O3LKVaZ7KQ2biDJhXkHo3dkG1xMdhEYzNNrIgx3PBF5SyO?=
 =?us-ascii?Q?wddEXiJo5Xy4R7dfzz08tQHTwjZwW+NOE2OA0eA+Z2s8vhVnn8kIBMq56mM5?=
 =?us-ascii?Q?jP2IbD07y0vU7r87/mCDRcyeuDeuYc0Mgu45YhsbFJNrHL5xyvHH0vh/tSDR?=
 =?us-ascii?Q?wV6t/Lf9j96lHdx2C4wUiaziPl87bwu9xHOKBUc3noRb2gF7nVFMzNtkNyaQ?=
 =?us-ascii?Q?bR8HP06sux8mfD20HfCpMD241fk41C9p2lX6vqG9jDrp3HYWhGuoplsVhdHK?=
 =?us-ascii?Q?hVoSeBSPbJKR04uEhlZqwFBYNne5NmYTB6R7nFJI7OcP8oEWC+R69OVtwDbi?=
 =?us-ascii?Q?1IZkZ+bFy0vCiSh5aDsUTcdJUgujTgCDnopvdKwOsUTelrzJkWFLs1b1kQ6n?=
 =?us-ascii?Q?8aSysquzen9nw5583XPUJrxSrXo7xj8TtPQ4dy9ioIr8VufVf0ffghxDh2xb?=
 =?us-ascii?Q?LgePhIJQuO3AJnqwEsQtBGAzAi/cAcxW9PpKxe5bWHMk5kXlglkRQD7CATeU?=
 =?us-ascii?Q?xps7ZVeboKsUsvB2veyc02Ft7dHJtSDFQ69WBH1tGFy2IChHbK2aUhmntDiS?=
 =?us-ascii?Q?5PAxH96Jg3OtgVTz+Y8X8uAz9/pfTNmFrNSP6E7d8psDO3ryzrrBlIiOkT4y?=
 =?us-ascii?Q?nGr8BxL8aLDVG3goA01+fSTNO1HY56qjJJjNaVd9XO3b/jmQ123z1dUaWmZg?=
 =?us-ascii?Q?Xvuo63qcsUvnbyTBOm99/Jt6CynRYfVSbGDL0Bb0YeVAADzNdjIQLUuUkYUU?=
 =?us-ascii?Q?AzQLLfin5rfg/z18niOxT2vFzD/aatxSxxNeeAT+7Ew1MIEY8HgTWLkjd1IL?=
 =?us-ascii?Q?r+uGKPIIzswbrk1d6cxyC5oLcbKFR31KUuUmCOSoE1dYfvPcbE1pH+ZDzr4+?=
 =?us-ascii?Q?wtunmpr2BEQEqnWTkRDu4REk/iNarJur/QWEPCSdUOzppjCxmmVYG5K6Drco?=
 =?us-ascii?Q?ttL2RHG+ACSnObgOpHn0zNyheqJK49IkjVOEV2dKz1u2+JXNkddYSrGYorqB?=
 =?us-ascii?Q?FPawJ58hYCDOOkhMHsHEYfpiItFZ9DBgeXlu2WHPVW56ewDo1IvEhKucujhW?=
 =?us-ascii?Q?g6ACG7bH4hkSVcMWfC8aM4xv3n+MvYYJYhtjsd4epyGbS71dtjuAGE5K+N5V?=
 =?us-ascii?Q?TBDzAQ4wZd4gjxi2OR24BWkbcHigiWQcKFK/JI3hn7bUqeBKDttMkqLMMYRn?=
 =?us-ascii?Q?Pqq4klUGiE5H0+FvNaUnJ1SkY9rAOaMm5gox7XRHUaOJvtqIN1Y1Znk4IF/1?=
 =?us-ascii?Q?VcvWuk4sDoYr0mpDARCsZsqQc4a9+EDmONKUt6OEKYITILwhGMqAuHMJs95G?=
 =?us-ascii?Q?2uGcpvk4MG+kDkeglWzOAh0Xxqms1Vy6fJ8fYMtRovPEnIq0pQeO2kbpmd9j?=
 =?us-ascii?Q?Jbwk6nzhX01xRHDdu3Qy9TiwFMXu0+wx4vs0LgwRI86q4NC4U3yrhsaAyCk8?=
 =?us-ascii?Q?IDArynaIRcagPtmkBrNvXlflcW+zt03QOPZH06KgMMur0Wne8KE5RJ+5830n?=
 =?us-ascii?Q?fB3Fjh/DOGEGlbALBfIrHgYnbZoqR1xsSWYbwmURrqlAQV937+6AqQ9aD9hr?=
 =?us-ascii?Q?jSU5YkiDyht8yBoZbtAutOhUht0aI6KOHpsJjkGj0dbHf9a1VsSyB+iB0kKW?=
 =?us-ascii?Q?lT4F+PY559KF2GFk7pAxsN8E7ZNL3rogQKjJrlQ1wpnDYAwOD9Us00nm/Mom?=
 =?us-ascii?Q?6DrZL1cypdclUFbi6ak3+Gqxe8rM+Jg+NK3f8eh5dH7cM1U5ywV3Vfudi1vv?=
 =?us-ascii?Q?oXbeKNYulxjncjG++nx0El6OqyNxVVmouAbQvXTQci8mEXax3PD+?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aa84c1ff-0743-40d9-2203-08df56174fae
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 17:10:23.2185
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /7fJyIC3v106M7rnuFmwM+WESLqo86I5gxumNfUed6zsrAvtaIXv2eEojlhlEUsl6Eh2HMCR9ynlm+h9ISKvV3eyi7SWgGjhbWzEEFa5zdGB2YytExHyPTPHMFl8I2QL
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB8431

On Tue, Dec 08, 2026 at 12:27:02AM +0000, Sam Agazaryan wrote:
> From: Vitor Soares <vitor.soares@toradex.com>
>
> Add a character device interface that gives userspace access to
> selected I3C targets. It is meant for targets whose protocol is best
> handled in userspace, such as OCP Secure Firmware Recovery: the
> recovery agent on the management controller decides when to recover a
> device and which images to load, and it follows new revisions of the
> spec without kernel changes.
>
> I3C targets identify themselves, unlike I2C devices. During dynamic
> address assignment (DAA), each target reports a 48-bit Provisioned ID
> (PID), a Bus Characteristics Register (BCR) and a Device
> Characteristics Register (DCR), and the I3C core matches drivers on the
> DCR or the PID. i3cdev is an ordinary I3C device driver in that model:
> it binds only to targets that match its ID table, which starts with the
> DCR assigned to OCP recovery targets (0xBD), and creates one character
> device per bound target. MODULE_DEVICE_TABLE lets the module load when
> such a target appears. Where i2c-dev exposes a whole adapter and lets
> userspace address any device on it, i3cdev never exposes the
> controller, CCCs or DAA, and cannot reach targets bound to other
> drivers.
>
> Each bound target gets a /dev/bus/i3c/<bus>-<pid> node in the i3cdev
> class, so udev rules can grant access per target. The node supports:
>
> - read() and write(), each a single private SDR transfer.
> - I3C_IOC_XFER(N), which issues N SDR or HDR transfers as one sequence,
>   with a repeated START between SDR transfers. OCP recovery needs this
>   to read a register: a write of the command code, then a read. Reads
>   report the number of bytes received in actual_len.
> - I3C_IOC_GET_CAPS, which fills in a size-prefixed, extensible
>   structure with the supported features, the transfer modes usable
>   with the target, the limits of one I3C_IOC_XFER call and the
>   longest SDR write and read the target and its controller allow.
>
> One I3C_IOC_XFER call can carry at most 64 transfers and 64 KiB of
> data, which bounds the memory a call can allocate. SDR writes longer
> than i3c_device_get_max_write_xfer_bytes() allows fail with -EMSGSIZE,
> since the target is not required to accept writes longer than its MWL
> and the controller cannot move more than its buffers hold. SDR reads
> in I3C_IOC_XFER are checked the same way against
> i3c_device_get_max_read_xfer_bytes(), while read() asks for at most
> that many bytes, since it may return fewer than requested anyway.
> write() also fails with -EMSGSIZE above 65535 bytes instead of
> sending a truncated message. enum i3c_xfer_mode moves to the UAPI
> header so the kernel and userspace share one definition.
>
> When the target goes away, its node is removed and calls on file
> descriptors that are still open fail with -ENODEV.
>
> Signed-off-by: Vitor Soares <vitor.soares@toradex.com>
> Co-developed-by: Oleksandr Shulzhenko <oleksandr.shulzhenko.viktorovych@intel.com>
> Signed-off-by: Oleksandr Shulzhenko <oleksandr.shulzhenko.viktorovych@intel.com>
> Co-developed-by: Sam Agazaryan <samagazaryan@google.com>
> Signed-off-by: Sam Agazaryan <samagazaryan@google.com>
> ---
>  .../driver-api/i3c/device-driver-api.rst      |   3 +
>  .../userspace-api/ioctl/ioctl-number.rst      |   1 +
>  MAINTAINERS                                   |   1 +
>  drivers/i3c/Kconfig                           |  16 +
>  drivers/i3c/Makefile                          |   1 +
>  drivers/i3c/i3cdev.c                          | 550 ++++++++++++++++++
>  include/linux/i3c/device.h                    |  17 +-
>  include/uapi/linux/i3c/i3cdev.h               | 112 ++++
>  8 files changed, 685 insertions(+), 16 deletions(-)
>  create mode 100644 drivers/i3c/i3cdev.c
>  create mode 100644 include/uapi/linux/i3c/i3cdev.h
>
> diff --git a/Documentation/driver-api/i3c/device-driver-api.rst b/Documentation/driver-api/i3c/device-driver-api.rst
> index 85bc3381cd3e..4f0ab70e9a91 100644
> --- a/Documentation/driver-api/i3c/device-driver-api.rst
> +++ b/Documentation/driver-api/i3c/device-driver-api.rst
> @@ -6,4 +6,7 @@ I3C device driver API
>
>  .. kernel-doc:: include/linux/i3c/device.h
>
> +.. kernel-doc:: include/uapi/linux/i3c/i3cdev.h
> +   :identifiers: i3c_xfer_mode
> +
>  .. kernel-doc:: drivers/i3c/device.c
...
> +
> +static int i3cdev_ioc_xfer(struct i3cdev_data *i3cdev, unsigned int cmd,
> +			   struct i3c_ioc_xfer __user *u_xfers)
> +{
> +	unsigned int nxfers, i;
> +	u8 **bufs;
> +	int ret;
> +
> +	if (_IOC_SIZE(cmd) % sizeof(*u_xfers))
> +		return -EINVAL;
> +
> +	nxfers = _IOC_SIZE(cmd) / sizeof(*u_xfers);
> +	if (!nxfers || nxfers > I3CDEV_MAX_XFERS)
> +		return -EINVAL;
> +
> +	struct i3c_ioc_xfer *xfers __free(kfree) =
> +		memdup_user(u_xfers, nxfers * sizeof(*u_xfers));
> +	if (IS_ERR(xfers))
> +		return PTR_ERR(xfers);
> +
> +	ret = i3cdev_check_xfers(xfers, nxfers);
> +	if (ret)
> +		return ret;
> +
> +	/* Allocate the kernel transfers and their buffer pointers together */
> +	struct i3c_xfer *k_xfers __free(kfree) =
> +		kcalloc(nxfers, sizeof(*k_xfers) + sizeof(*bufs), GFP_KERNEL);

Can use new struct, which embeded i3c_xfer, if need a addition pointer.
And why need additional pointer, can you direct use k_xfers.data?

> +	if (!k_xfers)
> +		return -ENOMEM;
> +
> +	bufs = (u8 **)(k_xfers + nxfers);
> +
> +	ret = i3cdev_prep_xfers(xfers, k_xfers, bufs, nxfers);
> +	if (ret)
> +		return ret;
> +
> +	ret = i3cdev_do_xfers(i3cdev, k_xfers, nxfers, xfers[0].mode);
> +	if (!ret) {
> +		for (i = 0; i < nxfers; i++) {
> +			if (!i3cdev_xfer_is_read(&xfers[i]))
> +				continue;
> +
> +			if (copy_to_user(u64_to_user_ptr(xfers[i].data),
> +					 bufs[i], k_xfers[i].actual_len) ||
> +			    put_user(k_xfers[i].actual_len,
> +				     &u_xfers[i].actual_len)) {
> +				ret = -EFAULT;
> +				break;
> +			}
> +		}
> +	}
> +
> +	i3cdev_free_bufs(bufs, nxfers);
> +	return ret;
> +}
> +

...

> -enum i3c_xfer_mode {
> -	/* The below 3 value (I3C_HDR*) must match GETCAP1 Byte bit position */
> -	I3C_HDR_DDR = 0,
> -	I3C_HDR_TSP = 1,
> -	I3C_HDR_TSL = 2,
> -	/* Use for default SDR transfer mode */
> -	I3C_SDR = 31,
> -};
> -

Use prepare patch to do such movement


Frank
