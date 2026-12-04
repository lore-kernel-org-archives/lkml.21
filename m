Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796416449;
	b=HJFlFG6gu2Nf8FdYAXUFvbKkZ0CP/hPTFFJq9DWq9TxclqGlv+EvKKi7KIvRXIBjQa2a
	 /GDJjtvWu3YRoMFkNurqK23T1c+vk+49ZNs+cTt2Jeh9L6xy67tORxlYHUJyKQgZ735mI
	 +AFFzRlo63EAFSEA/jzTVHU0QUneJIZGzUOo3jpFeTe/16qJcGSavaoBWU3gFEI0Qiw/P
	 cMHaGLkTThbjnDZoIUnNiFfDxHsyo11giCMkhbzHlWxP1e2hlgCubu2EWiSiuf8eHKkjL
	 XZ73PqOj6CYEoI4kFVgdqoxQ73u5G92wHspdsQTpd5LaiC7VTi7oL50kIO7CE5kIMgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416449;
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
	bh=M9x105OhSAZWG9Rzu2omFbT8MCjKYwjs9svcRmwNyQY=;
	b=N1l4ceYkdI2cEvV8toF521XuMRxkxec/4AXXYCqo8zfc18iyznxtBC/CIqhYkjGkZ5qj
	 xviKhjZvrWXGqm5LZvnbrTdj27RxdlGl1vtKczes9wtxKIIvzqUuSsJUpnt+WcjFSXDYI
	 kZNlEQkSvd2AwoHNwWAnWDb7eEtw6r9mSmhoC75qn0M/0YcxIyu5Rq+XvczaI6JWHJvTG
	 5JeyfkvuvpqUEdoCACQGcqiQh9cNoLySObGPfYlFzSQCT67qXCJyOuakdCsWi38xEitYi
	 ya1GtpkBT+jh6PLyAsM2DSimLJCEyhoI4Lq+IH79IxfrqBqsIMFbDpgFiH/nztqRITw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=kYdaWmA1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.33
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013033.outbound.protection.outlook.com [52.101.83.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C302606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 20:34:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C302606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=kYdaWmA1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vQxnYcGCnVYw7ToyW0k0EFpGnucX4MKYv4Qgz0DQRz9Kk5y0k+PUxiufQcFrD7HMIQjOKrH0bZfBnAVWfg9YkY4aT79bo03ulCGXfIDyY/MpSMSVAIkcLXXzaFldC9pyLk5W0J8YYKESJTIEIiwKO9IBZh5K/WlHocUNBMsm660xH/I0WYNtzcWKgrCY3eVroq74Iituy2euH1IvJaNyCujeSU9BbSkgsAJr6HMDrqe8hwyVQ8SexgGhzmaL2Nm2EouWRk9bLxNSYXSptzhJw7HEybkJ8kfmURgO1iBlBvVCIdoSGhoOe8/0C/6gpN60hslZhrIiuGdDNtat4DLDhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M9x105OhSAZWG9Rzu2omFbT8MCjKYwjs9svcRmwNyQY=;
 b=K3XXgDGdmDufvqx0hQc6JmypskNSC6p2+mBHUUxmunhi2k8YCigHvf694F+YsNuigAdfMJs/IyguPX/+A2+Eow4KLKbZnuGx33EtXeeyVPCJ47wp00sB6wQn8ke/ALDNwJ+7616Jf6Tuvi3tK8vnxYMYVEFL47heVGXP0S8szgbNu1iE3X8g5hj19lZmzcky1Vjq0ELbFFyA10euFZhYqPiekCimp7IGWjXDjDsppKWZfYFFeVuBlBkrdDfZWz6UOO/ILy093H+02F3mgfKAimz8zim/bmiPPOmTbhLuXFwkwQ1ospUEnDZ5Hu+j1/vPzE+3gt78bBNA06l4TGftRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=M9x105OhSAZWG9Rzu2omFbT8MCjKYwjs9svcRmwNyQY=;
 b=kYdaWmA1iSm1iEbdtFMPp86jF/uJYc6XMaWgGpwyBVpE58prD5FSIDgLsVANWxjE5cjbVgSAzP1Kz9gn9zdGr33ytmA6sFI2M93VBTXQYPLPfv/E6F9+03uL+jxon/m7vlYPSVt6scEC/NnF7sodGEYJZogMR3twV5YgMyqtUJ9qGrAXSv7TKmSlTjX/hrknPo74qwKt5B1wIaXx544DQaXsx3NnxNUP76Zahgr7rahLJ2v7aLdsnrJyFNe+OlCFVVTML9/Cppy3JiELgKyN7wjuIGAE7QHTYXlXLYzs+0mNja9zPTOm0mKygrL6hpZm/d6sU35fJY6wp2AZJLBwDQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM9PR04MB8698.eurprd04.prod.outlook.com (2603:10a6:20b:43d::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 20:34:05 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 20:34:05 +0000
Date: Fri, 4 Dec 2026 15:34:00 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Manikandan Muralidharan <manikandan.m@microchip.com>
Cc: alexandre.belloni@bootlin.com, Frank.Li@nxp.com,
	adrian.hunter@intel.com, Jm_Liao@asmedia.com.tw,
	Patrick_Yen@asmedia.com.tw, linux-kernel@vger.kernel.org,
	linux-i3c@lists.infradead.org
Subject: Re: [PATCH 3/3] i3c: mipi-i3c-hci: add Microchip quirk to set
 response buffer threshold
Message-ID: <axMjuCpig4vGZTzh@lizhi-Precision-Tower-5810>
References: <20261204083449.933526-1-manikandan.m@microchip.com>
 <20261204083449.933526-4-manikandan.m@microchip.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204083449.933526-4-manikandan.m@microchip.com>
X-ClientProxiedBy: CPAP307CA0005.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:3::13) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM9PR04MB8698:EE_
X-MS-Office365-Filtering-Correlation-Id: c12ac674-4b1c-4e0d-bba2-08df5245f0bd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|19092799006|1800799024|10067099003|56012099006|261021121427099003|261026121527099003|261021123027099003|261022075727099003|261102123227099003|261009223027099003|261009221227099003|261009221727099003|261009220027099003|261009223327099003|18002099003|22082099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	2ciyT0kPfNDtzA7zyBj/HMFXC85ERU5TYW6yhBV+pKWdSWhFpGbCbouO1ohEgU+6JQ82a7oImgoVwHIzu5ZJdpavyNMBjFgwZFU52LSsdHWIEthUhZqaj5CkAU3D6Trk3SzvPWOBg32qr9VkPz6ynQ19X0FbJX4OmJjAqD+VTcoUImvj+NDWSmnpyXYjbZWvr6Vos8vtbX7MZe7R+jeZYokOdmiGqbIyrIPJNc8LLtdwLyUdvMZyMlIK4W4YihCaW/jtS4XSD5lICw1xjNFGyiijPv9JyRh6mhNu/9Lqs9+wT903FxVXZ59/h+XygFFH49imCGfDa51szq4BTDNQwXJyX1pom8gB+yk+GPKvxv5QRiQDIFbucKX/PHC8VQKT3DxRkpcvFcYAFciTxtQ0VGPphDGjV3Urm5b5a23s0dLviLGAUkhfNBAczz436z6icIyY3moBKRhStaS9yFu06SzD1G39M4+ZbGM+05kCIOYfZJQ3cu69TJx1U4wAkD0WhD6QvznM9n0cHKg27xWiK8q2Qk+SQ5aVebCRK4vf4sEODBnnrt8VxdGdxVJFEbk/EPT6DYjjmiPb8yBOArjq38WuPcHqK/9+wKgntjlK8ZozKZmj7DdlKoViO6ifzz1RLuWIegUxsNvyl0nC4k+iZo8/Ub7mjpextbND8SGHI+I=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(19092799006)(1800799024)(10067099003)(56012099006)(261021121427099003)(261026121527099003)(261021123027099003)(261022075727099003)(261102123227099003)(261009223027099003)(261009221227099003)(261009221727099003)(261009220027099003)(261009223327099003)(18002099003)(22082099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?mbDZJy9bkZqLKp8djFfR81tZUhXxleYiWrngxt3qKEWdGwp/lLJesO8X/OV2?=
 =?us-ascii?Q?DwsFjbCnTPdGu70iPlGd25VKhf5KtidZrrY559B7C0E+I/OufVayUrFOI//b?=
 =?us-ascii?Q?5Y9nFAYDZF6ub9XmS7U2Ofje35ZoEpimtoiVR4Jv3fHQop/X2ufCIeFFbqoa?=
 =?us-ascii?Q?ErjrEhW+f0WQh2v6jQ10A4R83V/MdwBhOVqlLwId2w1yyCVJxQvk0iYUu7M+?=
 =?us-ascii?Q?OXhXhu90biFLeqvJEEHkND5sqV6vUiEV8TlESzpfSsVMOq567i4jtBNpBdbD?=
 =?us-ascii?Q?m7+pyVaEL4hJ5SsV8AvJtLQnnqtIcGmyk7ARrenQ0yutTbhcb30qDIl0bhnF?=
 =?us-ascii?Q?o+YdvS6lLFBjY5IzSyZC3v5rRWEm6XmdrO0t0L4ujY0xD7Dj9btrvfOPTTQQ?=
 =?us-ascii?Q?eB4FltuJpoMMpccU0MQ/daAczhP+IYUyY5rWLKdGIsSkH8RiT9czQtgS7Nv9?=
 =?us-ascii?Q?3n2VGnAmr4tJstwxHYG22npNlectAMvmn/6bzht1KPzXxKRRl+dnJupkETgn?=
 =?us-ascii?Q?Zs3B3ORhbYdPUwH3nVGq6MsdM5RObJxhhUrh6MPHuPyRVUCkrH9HkITaLyQP?=
 =?us-ascii?Q?4v3Nfb/S7GmoQMBka3hJqfRAiI+VRHIH55SAw8lyEI0DJVbaQSAQpb1pa0+Q?=
 =?us-ascii?Q?Kf5lEGjCdRGtaYkbwTe/WxWvEBiHlyUgW+WqkftfME9l1fSgZ3I3yWp3hbCC?=
 =?us-ascii?Q?2K+xPP7nJsMzurbra1hdIZ3Tt/nChhiw34T+OjShjgP/bOy+gymQz4gU1Aal?=
 =?us-ascii?Q?n41CiBOgSKtCJLlRxJ/7GCy48R+TXaYv6H8umnPCYyq1TKMk80jSGSMxgkJK?=
 =?us-ascii?Q?PsivHX9wAE1j4biH1v5WyIA8S/K6WMcuZBiGThpHzP+H5R5DooKcxviVwQDX?=
 =?us-ascii?Q?sSEvzoulHK8iXsW0VgFbYbnZSZKbEHJmhW85qflpdCa3By45NvEeySqgdgkO?=
 =?us-ascii?Q?Fc0KgVcrRY77+Or+AhqELomuO59maWuAfDOWKP3y+OWksQ+cHiGiFD+ODiDN?=
 =?us-ascii?Q?ECN1gT4lPnx5IUgiUh5zScTexdnfz97UixrRUJoGbxcMn8rG4orBbkyjJDFX?=
 =?us-ascii?Q?+Nrmy1EBBpLBhiHPGsSaK15mxnIrXAOmG8OBCF3TnFR/mR801E641wZmGHqN?=
 =?us-ascii?Q?Odo6oO30GadhmPrMyf7LHhjU6Voq0o0MtoXJkLPrlvF1rHnhUTtYkDtQpho6?=
 =?us-ascii?Q?baH9Ge45d4OsON5DYpqmVW6L0VhoF5DVwRUnNNzIjE6pY7eXdFVr3ZBZ+1rO?=
 =?us-ascii?Q?BvB6ogCWcQIA3vG54eZlF7Z31bhQA8rYKECS3GOl283ozPmtfHaWv9vXwpWL?=
 =?us-ascii?Q?eNFqU2V4WMi/yvUi0KyplWDaIokmYpgxC4Eld0avx0kfQxOoIojUyOdsqYkO?=
 =?us-ascii?Q?h37IhNrRDJsdoWFqjnDK2HabBPkrF5PWAv3fQXsKgVS84ZHD2EN00DG8jxMF?=
 =?us-ascii?Q?WgFBoH7OtxU4Onr53jjGguMybru8n18cdBV7WabjIYoVDQJShOnOb8PibtfN?=
 =?us-ascii?Q?QJXvNPo9UcTvnnW7zInr7SsOw2z+DWw1Dxa124mczrltmEeyItujjQpUw/Kd?=
 =?us-ascii?Q?61WbXWLkHwQaXQvMLr85zjbf6u00XDLwAAr2VGHHFl95+nI+bshsbY2VOcxD?=
 =?us-ascii?Q?KUUa5wTHNMnaSZmGUB0zqddYOmz7MPpcCRK9ytgRZK8dV9L9uaIHDoAIjxuV?=
 =?us-ascii?Q?nTVuKQ9ujpk1CmkvfhHetY8BkjX58Vk+E88Xl2i3DoP946pHIXWnXbT1Ni3x?=
 =?us-ascii?Q?tprM4ekApKbZg+rrMHXauikbxQjpnPLjy2gZ+4CUqn2Iu47FF5Ac?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c12ac674-4b1c-4e0d-bba2-08df5245f0bd
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 20:34:05.5881
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: R8+kaqP1CjlfQC5vthgyYOqj0nhRU6QXMnEw+vShXa0Szm1/hvbGQjsY3W7U83F2PX+BLaOvbRLsO1HhBFWrnI6XrY3PRqWXLTdF8pGcyOgcsrM/p2AqbAi+blzSYHZh
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8698

On Fri, Dec 04, 2026 at 02:04:49PM +0530, Manikandan Muralidharan wrote:
> The SAMA7D65 I3C controller interprets RESP_BUF_THLD in QUEUE_THLD_CTRL
> as N+1 entries, so the default threshold of 1 delays the response
> interrupt until two responses are queued. It must be set to 0 to get an
> interrupt after every transfer completion.
>
> Add HCI_QUIRK_MCHP_RESP_BUF_THLD and select the response threshold
> directly in __hci_pio_init(), so that the register and its cached copy
> stay consistent across IBI threshold updates, runtime resume and
> controller reset and restore.
>
> Signed-off-by: Manikandan Muralidharan <manikandan.m@microchip.com>
> ---
>  drivers/i3c/master/mipi-i3c-hci/core.c | 2 +-
>  drivers/i3c/master/mipi-i3c-hci/hci.h  | 1 +
>  drivers/i3c/master/mipi-i3c-hci/pio.c  | 8 ++++++--
>  3 files changed, 8 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/i3c/master/mipi-i3c-hci/core.c b/drivers/i3c/master/mipi-i3c-hci/core.c
> index bc71871be2f0..159645b21362 100644
> --- a/drivers/i3c/master/mipi-i3c-hci/core.c
> +++ b/drivers/i3c/master/mipi-i3c-hci/core.c
> @@ -1284,7 +1284,7 @@ static const __maybe_unused struct of_device_id i3c_hci_of_match[] = {
>  	{ .compatible = "mipi-i3c-hci", },
>  	{ .compatible = "microchip,sama7d65-i3c-hci",
>  	  .data = (void *)(ulong)(HCI_QUIRK_PIO_MODE | HCI_QUIRK_MCHP_OD_PP_TIMING |
> -				  HCI_QUIRK_RESP_BUF_THLD) },
> +				  HCI_QUIRK_MCHP_RESP_BUF_THLD) },

It worth to change to drvdata like

struct
{
	u32 flags;
	int buf_thld;
}

Frank
>  	{},
>  };
>  MODULE_DEVICE_TABLE(of, i3c_hci_of_match);
> diff --git a/drivers/i3c/master/mipi-i3c-hci/hci.h b/drivers/i3c/master/mipi-i3c-hci/hci.h
> index 0137c91e84cf..10015a43cc7e 100644
> --- a/drivers/i3c/master/mipi-i3c-hci/hci.h
> +++ b/drivers/i3c/master/mipi-i3c-hci/hci.h
> @@ -181,6 +181,7 @@ struct i3c_hci_dev_data {
>  #define HCI_QUIRK_DMA_ABORT_REQUIRES_PIO_RESET	BIT(8)  /* Do PIO queue SW resets after DMA abort */
>  #define HCI_QUIRK_DMA_REQUIRES_HC_ABORT		BIT(9)  /* Use HC_CONTROL ABORT to abort DMA */
>  #define HCI_QUIRK_MCHP_OD_PP_TIMING	BIT(10) /* Set OD and PP timings from gclk for Microchip */
> +#define HCI_QUIRK_MCHP_RESP_BUF_THLD	BIT(11) /* Set resp buf thld to 0 for Microchip platforms */
>
>  /* Vendor-specific SCL timing registers shared by the quirk files */
>  #define HCI_SCL_I3C_OD_TIMING		0x214
> diff --git a/drivers/i3c/master/mipi-i3c-hci/pio.c b/drivers/i3c/master/mipi-i3c-hci/pio.c
> index 439578a6eb54..cf6e97711ea2 100644
> --- a/drivers/i3c/master/mipi-i3c-hci/pio.c
> +++ b/drivers/i3c/master/mipi-i3c-hci/pio.c
> @@ -146,7 +146,7 @@ struct hci_pio_data {
>
>  static void __hci_pio_init(struct i3c_hci *hci, u32 *size_val_ptr)
>  {
> -	u32 val, size_val, rx_thresh, tx_thresh, ibi_val;
> +	u32 val, size_val, rx_thresh, tx_thresh, resp_thresh, ibi_val;
>  	struct hci_pio_data *pio = hci->io_data;
>
>  	size_val = pio_reg_read(QUEUE_SIZE);
> @@ -192,9 +192,13 @@ static void __hci_pio_init(struct i3c_hci *hci, u32 *size_val_ptr)
>  	}
>
>  	pio->max_ibi_thresh = clamp_val(ibi_val/2, 1, 63);
> +
> +	/* Microchip encodes RESP_BUF_THLD as N+1, so 0 means one response */
> +	resp_thresh = (hci->quirks & HCI_QUIRK_MCHP_RESP_BUF_THLD) ? 0 : 1;
> +
>  	val = FIELD_PREP(QUEUE_IBI_STATUS_THLD, 1) |
>  	      FIELD_PREP(QUEUE_IBI_DATA_THLD, pio->max_ibi_thresh) |
> -	      FIELD_PREP(QUEUE_RESP_BUF_THLD, 1) |
> +	      FIELD_PREP(QUEUE_RESP_BUF_THLD, resp_thresh) |
>  	      FIELD_PREP(QUEUE_CMD_EMPTY_BUF_THLD, 1);
>  	pio_reg_write(QUEUE_THLD_CTRL, val);
>  	pio->reg_queue_thresh = val;
> --
> 2.43.0
>
