Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797523108;
	b=Luh0FiDMh9YZ34mHnXbjNAJHp1p74HA2WJRZupW1xmI2R9ZDb9/bRsAjP2nkMdJfi7Ic
	 KzzeRaotxzxAHLAd5NWq+yUk0kvDQIJ8RBe4ePQLHkDirm59s6LjoOPTBTvt294bFHSoB
	 yzEU4dLXuKsvt7io4e38TY/DZeZS/CeAywr+f+STooIsBvwEcX9qWQviJV0zw7heyDJDX
	 IQq8nKKYg2W37AfzdT0B9//3SZRwvsnler2vEY/YAqvq6UqwT/yvQrKr00/WHNu7K6rhl
	 8981rc2LappVEN160SEU3VUXE4c+zkiSJtWfyIvc2MjKFTbmo9MTid0gqZfX6XNSvRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523108;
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
	bh=oIf8v7LqkAmuLJdu05uj3wliHpNS0MBxYWhe789aZCA=;
	b=BascLZ9tAVchpih9Qreizlca+Aa6pzgs+Ix15Ce8w91IRMTbI3Se8JVv82fppLQhoCfE
	 QbAzuG/hLZEZbaB6NuJxxN8efEVlWQxTpUFlRaVlCnYb0UKSc3tgKjq6I479N8UUjgW13
	 hURTPvhSoOFjUxjt0Pyu5Jvh8zuoGuj1kCoRarDBpzjT5+4YQTsYQSQsg4eDbOzkBeYes
	 FqNXB8zEVtS2vc+oYFQ0BP2awtMENT2BMDFTtW1r87KFr2WUFfLFfpjYe8C5+7jxzCLLe
	 hl5QicgwDUt0hAAAnAuJnS+rD1sMcBVFIeMsxbs6TM+U0ac75yVMuzeqLcSWdM4Evhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=tGLvyldq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.47
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013047.outbound.protection.outlook.com [40.107.159.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF4B6606A681
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF4B6606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=tGLvyldq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rpwfKIO7GARbSkdQmQFx/u3Tc3TjR/iK9XPV6+bMoif+VyQd/mHUlnvcFhl2+M8D49QsIG8t3aMngtp/y7ih7FkQfKvahfBaXORPYWBbcC3VV5pLGkRtW9+njXxP5WBVOdGtCHLPlOH6fJLDjrXFEYCgirnzirdy6mRnf+cblfkkjc9jie77YnuSOKgsV+c9HYR2XJnlemEHwyhLgHT+V7seoW+nLEfN0r+XSsyXObjJTbs+V8LhMjIcCzWpnH2hAhEWUkPp0QVTipnLGKVH9zOX+LjAZrGSNDWry3yMUrPyWOCZ3WgghyvavXqDMLk5ZcqQYage2igbyJa/xz3vIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oIf8v7LqkAmuLJdu05uj3wliHpNS0MBxYWhe789aZCA=;
 b=IyDqXQRr62pDlQwMqnpR8ugEsV/9aY09OdIjxAGt/DdywbR5sLwrR81LVLmYKZ+qMotg+XxyZ89eroc9+Br7PDXr8Ds7P4IBgGKYKqGsBh0BpKpinhM2tK7ZUsfzK7dyyRvHQAbEM4iywwXAKeo5700GjlMIBejbyr3ky2lkfdqSneDExIfmXDQbfGlk+B0i4yEZc6E7BeBFDiSLhUBgzOE4AYVqMm5eY8CDpmh47FJHYWlTLl9t22RPLJsbNGxELMOm00KJcTP8RnejaduLlhqDAGlVY0XIN4pQk+Sq6qNrseM2QEjdbJs7pPa10/+WXZl0LvtPCCXofxw6suLp6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oIf8v7LqkAmuLJdu05uj3wliHpNS0MBxYWhe789aZCA=;
 b=tGLvyldqVCvo6rF5h5BgOdX2b3QP1ZOnreGJjVxYNPfGkU60yKui3C+luSFkSuTFSKMBj8ymO83PjMSxoN1XtC43wonCuWVo9DyiQKjWhcSbRt2sGEQox0xMxba+h1ZYmREITNqxE/ebEDf+A6jiY7ywM7KlXt1ZlzLvXyCb8DNYb2UlZHjpx+jttJLRLjXhbicZ9KkCvJ4UNP3Xc/Shyn24AgY5+Uh6+2AOz533h0IDUy71F8XMaHjb1loO3HNNWwHGCexzU/cBHZj0fMvuzZeMX7Q536zH04RLdc+/5Nea7jAIa6I4kf1wPmJkZqdRWmS5EH8DZc5hkJueL9zh8Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DBBPR04MB7722.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 15:58:24 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 15:58:24 +0000
Date: Thu, 17 Dec 2026 10:58:18 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Dineshkumar Parameswaran <Dineshkumar.Parameswaran@synopsys.com>
Cc: alexandre.belloni@bootlin.com, Frank.Li@nxp.com,
	linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
	Jose.Abreu@synopsys.com, Nelson.Costa@synopsys.com
Subject: Re: [PATCH v4] i3c: master: dw-i3c-master: Add HDR-DDR support to
 Designware Controller.
Message-ID: <ayQGmviZ_zdkr63D@lizhi-Precision-Tower-5810>
References: <20261126061502.4771-1-parame@synopsys.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126061502.4771-1-parame@synopsys.com>
X-ClientProxiedBy: CPCP307CA0005.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::14)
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DBBPR04MB7722:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5fd6669a-4a73-482f-82f0-93f9304c1b93
request-id: fd93aa81-4508-4729-ea0a-08df5c569471
X-MS-Office365-Filtering-Correlation-Id: fd93aa81-4508-4729-ea0a-08df5c569471
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|1800799024|23010399003|376014|11063799006|261009223027099003|261009221727099003|3023799007|261009221227099003|261009220027099003|261009223327099003|22082099003|18002099003|56012099006|261026121527099003|261021123027099003|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Ow51DX++AZZ+ZW3KNzdvZkzVMC8fjS0/y0m0tmWYDnfyEx2z9uqqUANio7yNSnmIH9zPxt413g2M4xgYENt55yy+yzZP+VktZ4ped9j99BWouVQ81oHKZqO8Mfo2Bsa6hLvpfOAhcD04E+Hw1pHYWTYgr8cVE5aFnqaKVOLjKa4Fh1oNk0JRcFYYxD4Gq8IL/Dkgl2zU+XwLMEPNeUXzPqKK4tuveT120y+v3/DdQFiQ6A/M0j99sZi+N9CQHczH+hNRjytgsMPFV0kz90blT6sfwltc9trm7xO4oT0KAvbgFTMj07Zmq/evijREPtfY0zuLXrnpEbihi/bRSMUrZbnEObi/Zhaa9OegZ11TsGkzjbJI7flkfdaOQ/RkOvMujLrclVMs6eDvR3vJpkN38e1KMWWZHWrtEQje85VsGN2JrKiK6kjAcCgHuVr8nMLCYsfVTSrQlOAzTXJBHBAQTdp/NUKRQPn50WaMaKVk5XBUmUHXYHHJQ7DDVpoF11qH4FhPlDOX6bZHIBVjwiCmaviRNP1K7E8/MFn5ZKunvsp2FohVt4RXPD4tGK1b3jTHmh6N+N2g2jcwbcJRxigA48fedRzpV6HKsqKNx9wIYdzE9MI80PcXjcH2SATnjx7ikeBdsgc/lrjSVR8Z2LlYtUu0e8sJBbpc4faYiR4ug3w=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(1800799024)(23010399003)(376014)(11063799006)(261009223027099003)(261009221727099003)(3023799007)(261009221227099003)(261009220027099003)(261009223327099003)(22082099003)(18002099003)(56012099006)(261026121527099003)(261021123027099003)(261102123227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?tmZM4MoszmGkQBwIPfxPORcQAAJDhDOlHcLsjfeOSU5erxGYC40JkLvNQYHB?=
 =?us-ascii?Q?RbrKyLJMNKGANsArJIIa18CAKmEzy9dv4XaMHhthCAwI+dAvfVeDM6XJhaT5?=
 =?us-ascii?Q?kN6H1yiDraTiXozQzh9pOSQK+4Vz/yASiF1Tbhyjw+kSa6a/8cNnQiDuOCc8?=
 =?us-ascii?Q?Ho9FEE70rRd5Kp2l2mTEDdOURCvMv4dxncDMqwTmtrZUtplKf1DWryp7F33o?=
 =?us-ascii?Q?pq5h+rL5IAqMyYoWqxmBes885BLECe8hHYwz3dlzDnYvyOIyqO0aEB+L1ujB?=
 =?us-ascii?Q?PJBxNbmadd5qSIm++E3gy6+ToB5RFHi9N4St0VEA3H1MByfD+J+h9TMkXAMF?=
 =?us-ascii?Q?L5+VKKgIRsuGYxZtVCDtWLh1425Nx9htck1Eih4PSM5rOM1p6k/g6LaCYxVa?=
 =?us-ascii?Q?BrpNNk54vVFgpnuJRj+E95BQs2HBd2j3s85EzwKh0Y7BREoj5+xhaHhQuMU/?=
 =?us-ascii?Q?ZT5J42BB3XGFMqjObF8ifUwqXnvD5EKiQsNALyRTwXbNd1ZTudAR+OEpS2Ej?=
 =?us-ascii?Q?IPpSWaPNrl25bvEu8smx7TLFvWpkXmDxgXDWydfqAFqlEa/Si9vY/d3feTod?=
 =?us-ascii?Q?UhRBcWQ5e9c/6DzsD2qIHc8KIf1vYB7krJHXsc8EC/vHaoiDc/enLdmt82ta?=
 =?us-ascii?Q?exepBCct2Q7Y/rHCp1Tl6YAWU94M33Ud9zyHxC2xKNWkiiG6SgSIpneUqVSZ?=
 =?us-ascii?Q?5hGeDgyfhnSKXJ10Q5bJu3zv1Eu2w+j+EXuPKDvzVh8qMCzHGfiFLBOtBVWl?=
 =?us-ascii?Q?hM081zn7w3nez17DfRk20P920SWKSCpC0/hE8PWxk+9yFnABe/Bb8XQHNNbt?=
 =?us-ascii?Q?npGrjrs5cSdo2Pis0mD2Xo3vGG0YkoN9zHv3RuPc5wqxZrqsqYYbDPOTcSNe?=
 =?us-ascii?Q?C+nKuHWlw9pWNIjUU6u/PSC205onDHGq/pTojalbd0yhk3XqP6/c4KKo2GT5?=
 =?us-ascii?Q?NYcr0G4sYrTa9yrFGZpz6mYT0oLzyQ1WnRSbnzlUfyYnBew9tL67XDMEzTnM?=
 =?us-ascii?Q?5ZXV6A6nSbImEOQUcW/TdFEFOB9iM5rW3lSutxnwu4yYpXudru5yQ6QAGIs9?=
 =?us-ascii?Q?u12dVOAxw7oSfx/Zxz1VHGjN6CMyKrtEz9OVqNmS8CeBFfwYWhIxtmKGncLA?=
 =?us-ascii?Q?qh441YF/wYw0GG5wIJ7l316K85DUg7Cy5kmGU+TKTX0z77igTvi+94MAsCCi?=
 =?us-ascii?Q?tu0w7H1sk56rqBNSKxr63MxOgVMtllIKjkj3UW1t7antPK9OxqBUSqvD3E+q?=
 =?us-ascii?Q?iHqpd5f2zKszuU/AtyPRbaJbY4yckcneJ9LWsaDYJIK0rDGZQw7KFIHPkooP?=
 =?us-ascii?Q?xLEENXk5beKr2yPMHr42yKLEUJ12hXKWzBPN+n9WhtnJQGFDcOSFijGYGb/L?=
 =?us-ascii?Q?VEeqFpCWUdQaqfFPFHlCf+omAj/2tSP5WFpuxEfjmZrZYkRLwOBCELhYUcR+?=
 =?us-ascii?Q?a30ghMOdAMyKIcjrMW3Boxwbn9niMflmM0pEJWb2TW1afHsU04iiw0H0qcA0?=
 =?us-ascii?Q?H3hYDODhCGtI3tRu/CxzHgOQYGWZyz5OQYGRcF1ouJ7D92auskpmeJwNrN4X?=
 =?us-ascii?Q?9BJCcIvzqcIMWhlWW3oR6N1E1rvvrCIcKWJfqGIIW5pDyHSsTAyV8+BNo0cr?=
 =?us-ascii?Q?PMgqL+acOvC1t8lfQIhkODYppLki0Ke2aaIH8rKrUTSX4wl3Zzjx/M6Kqdzq?=
 =?us-ascii?Q?kUiKb2qQXi8+83ukOQcQ1TEW3njFyCJJ7fH1MToXc3RMI6vZ9hXJDpNi6lJ6?=
 =?us-ascii?Q?vEWWoic5Kl5d5xLnE5LxK20Ejb0taxpIEDe04gd6aDoYD2vf6eET?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fd93aa81-4508-4729-ea0a-08df5c569471
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 15:58:24.0991
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pnZENW/dxM7woOa/cJ2c9mg8r1/sosVHDbE2j0QR5kfwlHtclSbTfUXBZoNIijwPc1WxrLJG3C0x9PkKEKnRV0cTuDEnEbOO+QU9isSJXvqDGc19wr6afw9e9hKyHAgW
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR04MB7722

On Thu, Nov 26, 2026 at 11:45:02AM +0530, Dineshkumar Parameswaran wrote:
> Implement HDR-DDR transfer support for the DesignWare Controller.
> Only support for private transfers and does not support sending CCC
> commands in HDR mode.
>
> Key differences:
> - Sets the speed to HDR_DDR_SPEED(6) and COMMAND_PORT_CP to do
> data transfer in HDR-DDR mode. Hardware will generate the ENTHDR0
> based on this.
> - HDR exit pattern will generated from the hardware when it sees
> the TOC on HDR-DDR mode.
>
> Signed-off-by: Dineshkumar Parameswaran <parame@synopsys.com>
> ---
> changes in v4:
> - Fixed using HDR-DDR cmd direction instead of using rnw directly.
>
>  drivers/i3c/master/dw-i3c-master.c | 41 ++++++++++++++++++++++++------
>  1 file changed, 33 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/i3c/master/dw-i3c-master.c b/drivers/i3c/master/dw-i3c-master.c
> index 05584ddaf104..d94e7a6d28f9 100644
> --- a/drivers/i3c/master/dw-i3c-master.c
> +++ b/drivers/i3c/master/dw-i3c-master.c
> @@ -65,6 +65,8 @@
>  #define COMMAND_PORT_DEV_COUNT(x)	(((x) << 21) & GENMASK(25, 21))
>  #define COMMAND_PORT_ADDR_ASSGN_CMD	0x03
>
> +#define HDR_DDR_CMD_READ		0x80
> +
>  #define RESPONSE_QUEUE_PORT		0x10
>  #define RESPONSE_PORT_ERR_STATUS(x)	(((x) & GENMASK(31, 28)) >> 28)
>  #define RESPONSE_NO_ERROR		0
> @@ -232,6 +234,8 @@
>  #define I3C_BUS_I2C_FMP_TLOW_MIN_NS	500
>  #define I3C_BUS_THIGH_MAX_NS		41
>
> +#define DW_I3C_HDR_DDR_SPEED	6
> +
>  #define XFER_TIMEOUT (msecs_to_jiffies(1000))
>  #define RPM_AUTOSUSPEND_TIMEOUT 1000 /* ms */
>
> @@ -381,6 +385,11 @@ static void dw_i3c_master_read_ibi_fifo(struct dw_i3c_master *master,
>  	i3c_readl_fifo(master->regs + IBI_QUEUE_STATUS, bytes, nbytes);
>  }
>
> +static bool dw_cmd_is_read(u32 rnw_cmd, enum i3c_xfer_mode mode)
> +{
> +	return (mode == I3C_HDR_DDR) ? (rnw_cmd & HDR_DDR_CMD_READ) : rnw_cmd;
> +}
> +
>  static struct dw_i3c_xfer *
>  dw_i3c_master_alloc_xfer(struct dw_i3c_master *master, unsigned int ncmds)
>  {
> @@ -726,6 +735,8 @@ static int dw_i3c_master_bus_init(struct i3c_master_controller *m)
>  	memset(&info, 0, sizeof(info));
>  	info.dyn_addr = ret;
>
> +	info.hdr_cap = I3C_CCC_HDR_MODE(I3C_HDR_DDR);
> +
>  	ret = i3c_master_set_info(&master->base, &info);
>  	if (ret)
>  		goto rpm_out;
> @@ -962,7 +973,8 @@ static int dw_i3c_master_i3c_xfers(struct i3c_dev_desc *dev,
>  	struct dw_i3c_i2c_dev_data *data = i3c_dev_get_master_data(dev);
>  	struct i3c_master_controller *m = i3c_dev_get_master(dev);
>  	struct dw_i3c_master *master = to_dw_i3c_master(m);
> -	unsigned int nrxwords = 0, ntxwords = 0;
> +	unsigned int nrxwords = 0, ntxwords = 0, rnw_cmd;
> +	bool rnw;
>  	int i, ret = 0;
>
>  	if (!i3c_nxfers)
> @@ -972,7 +984,10 @@ static int dw_i3c_master_i3c_xfers(struct i3c_dev_desc *dev,
>  		return -EOPNOTSUPP;
>
>  	for (i = 0; i < i3c_nxfers; i++) {
> -		if (i3c_xfers[i].rnw)
> +		rnw_cmd = (mode == I3C_SDR) ? i3c_xfers[i].rnw : i3c_xfers[i].cmd;
> +		rnw = dw_cmd_is_read(rnw_cmd, mode);

Can you pass i3x_xfer[i], so needn't everywhere check SDR

	if (dw_cmd_is_read(&i3c_xfers[i], mode))

Frank

> +
> +		if (rnw)
>  			nrxwords += DIV_ROUND_UP(i3c_xfers[i].len, 4);
>  		else
>  			ntxwords += DIV_ROUND_UP(i3c_xfers[i].len, 4);
> @@ -995,28 +1010,36 @@ static int dw_i3c_master_i3c_xfers(struct i3c_dev_desc *dev,
>  	}
>
>  	for (i = 0; i < i3c_nxfers; i++) {
> +		rnw_cmd = (mode == I3C_SDR) ? i3c_xfers[i].rnw : i3c_xfers[i].cmd;
> +		rnw = dw_cmd_is_read(rnw_cmd, mode);
>  		struct dw_i3c_cmd *cmd = &xfer->cmds[i];
>
>  		cmd->cmd_hi = COMMAND_PORT_ARG_DATA_LEN(i3c_xfers[i].len) |
>  			COMMAND_PORT_TRANSFER_ARG;
>
> -		if (i3c_xfers[i].rnw) {
> +		if (rnw) {
>  			cmd->rx_buf = i3c_xfers[i].data.in;
>  			cmd->rx_len = i3c_xfers[i].len;
> -			cmd->cmd_lo = COMMAND_PORT_READ_TRANSFER |
> -				      COMMAND_PORT_SPEED(dev->info.max_read_ds);
> +			cmd->cmd_lo = COMMAND_PORT_READ_TRANSFER;
>
>  		} else {
>  			cmd->tx_buf = i3c_xfers[i].data.out;
>  			cmd->tx_len = i3c_xfers[i].len;
> -			cmd->cmd_lo =
> -				COMMAND_PORT_SPEED(dev->info.max_write_ds);
>  		}
>
>  		cmd->cmd_lo |= COMMAND_PORT_TID(i) |
>  			       COMMAND_PORT_DEV_INDEX(data->index) |
>  			       COMMAND_PORT_ROC;
>
> +		if (mode == I3C_HDR_DDR) {
> +			cmd->cmd_lo |= COMMAND_PORT_CMD(rnw_cmd) | COMMAND_PORT_CP |
> +				COMMAND_PORT_SPEED(DW_I3C_HDR_DDR_SPEED);
> +		} else {
> +			cmd->cmd_lo |= (i3c_xfers[i].rnw) ?
> +				COMMAND_PORT_SPEED(dev->info.max_read_ds) :
> +				COMMAND_PORT_SPEED(dev->info.max_write_ds);
> +		}
> +
>  		if (i == (i3c_nxfers - 1))
>  			cmd->cmd_lo |= COMMAND_PORT_TOC;
>  	}
> @@ -1027,8 +1050,10 @@ static int dw_i3c_master_i3c_xfers(struct i3c_dev_desc *dev,
>
>  	for (i = 0; i < i3c_nxfers; i++) {
>  		struct dw_i3c_cmd *cmd = &xfer->cmds[i];
> +		rnw_cmd = (mode == I3C_SDR) ? i3c_xfers[i].rnw : i3c_xfers[i].cmd;
> +		rnw = dw_cmd_is_read(rnw_cmd, mode);
>
> -		if (i3c_xfers[i].rnw)
> +		if (rnw)
>  			i3c_xfers[i].len = cmd->rx_len;
>  	}
>
> --
> 2.34.1
>
