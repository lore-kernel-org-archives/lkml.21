Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797361898;
	b=Au4YFobqYZR5RxHufW66IsYDy6XE2BZH9AscESl8A0zHp1txeZYR7AJeQNmDUwmsEJic
	 7LYjBR7kWYgPx3ufHg0Xw5BudAhmtqf7D7XJiUq4NNVqNrXF89oXCgkS0jAPp3/0HBrxu
	 FH2MvhKFDN/2kSwBWG0KR4UNI1TL6GuZwv84vdI7OkMiGjXioIIWTi2jRE/3AQ4ImsDaL
	 uuiIAkRZvqEK4kQVck/DrZNrobu3fgS5iVTD2PvEDEdrGaSw8Mak3OXiiNYQhhY5y8ufF
	 2XeYIYN2DgiFRDdkHgLpbeJUleh0rZzIhNNOWHTT5Ryyp/BLi65OT2UDtxhtJaIafrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361898;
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
	bh=/rG4lRzWV7OV6sZY2wcWVlHSbW+r7bCNb3JdxnMt74g=;
	b=KDZuavYuCS7czicV0rVVEVFmZlz1RMjl+1SJwFdwwf643qZE2m8ctQFy80b2L4i+h94b
	 mZGHi3zaLh2azLNh67wA+PeLNu7w9/TTCGf6fkomabBRciQVqobroloIjqvZEVMBdkvj0
	 mG5oLfBrLHRfCZUeMc59x5RB+Va1k4cw84Qe/qxwMSOwFXfXezysfD4rjD/r49Mn3UJ+4
	 ZieZGvQezZu53IaJgpOax/pmyO4WtQ5BL+Yb2xHKu9BqzLN78oVAWPE3/dzI1pJ9g5yXn
	 peFaXoSv7vTcBw0M7KPMGwglpCkANCAD2rnECvv/IBFfRrztKSpBKO1iZNpo81eRlFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=efjcD9zb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.53
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013053.outbound.protection.outlook.com [40.107.159.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C485606A31D;
	Tue, 15 Dec 2026 19:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C485606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=efjcD9zb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EMffPyJIJPNQcssZVt0D+3WXfYSlblTR+UtfLyiQkaZKqNY+lTOR5sCVKBV9Lcvpxmk8PlkoavV7FnshGstLymYbGZw4MMvB2wN+RwROqN2eRl/ZRP7hHzW8nhfyroFJQFJw9ioVKTfpyCjzx4/FjzuDznvai3rVO5dMELdKVsSJBlhgG+hBkZs8qOrRWEJZh8d06rpWy2rUpRRFYP+NppjSZgvHji6jFMd9719CPwOqV8M09Nxh1pr4eUnMW7aVMgP9cWz6NTXvOUks8zccIWKrxCT3IBCsJpsvta/fJaelBujruZmL0erC1csGUGKJAbsBXXvTXtvp//4B9gEpOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/rG4lRzWV7OV6sZY2wcWVlHSbW+r7bCNb3JdxnMt74g=;
 b=wCy01wdrsWhEn6QXC7uhtXgYuRmJCZGkUFmP8R/zEgMQZ5gGyih96jQ+mn7rHL37/GzfFpbdgF3aJbJCmYMTU0vUeAI/gcjWrXL6L9eLmbZX2H21lVRnibS6b4jI42dZ050cajLUMvxHp/BG0q/W/APUbHOPGH7+1rvJ/NI4BW9+HXkpPvbihTdZTa3aP8r03fzTRfpdxCkMZs8wLuNakuKhl7fBR1gUhaVRqHqbwqdN52rOJZ1SFt1xryfwrEw8CsxQ5FRxgKRGt8Qjv8lZTxdfGKFiKUVsrEnt3r5FzPKc/PXqP/HLk95OkRybqPVnOseuSbKJYhmICtbdBa5T3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/rG4lRzWV7OV6sZY2wcWVlHSbW+r7bCNb3JdxnMt74g=;
 b=efjcD9zbmEgqVIt43+R5mLEOf2ZScJZxzwpAUKfdeSsluavY6KgcRN5EtdSzbkacjQ3Yyd/YPOoLO/a4F9EN1ifntPdGOjVyQScmWrRShl2DdCiyhyzcnFa4UHLGdDcmuAxSM09h36lyfkPm7WpHT2bXWQkcNvI0ZKbXYD1F/05WWm2+sEKu6YMLRVQT0hqh5j9WVJoVzd3e6+DWqyifrqOwemd01hLvO93ScIg3/rthwyUoiZ7W8KgaqXFcN1krPlgwayzOIghVWd1shNApqVA9s4DvTKcaqEFfpVvdyem6WdDLy04e9HohWuIJVEAQhXDzafnS+kmssKpnkl4pug==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV1PR04MB9516.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 19:11:31 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 19:11:31 +0000
Date: Tue, 15 Dec 2026 14:11:25 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Felix Marti <felixmarti@microsoft.com>
Cc: Jeremy Kerr <jk@codeconstruct.com.au>,
	Matt Johnston <matt@codeconstruct.com.au>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Sam Agazaryan <samagazaryan@google.com>,
	Frank Li <Frank.Li@nxp.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-i3c@lists.infradead.org, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v3 1/3] net: mctp: i3c: read drvdata under
 busdevs_lock in mctp_i3c_remove()
Message-ID: <ayGQ3T-OrPnqIbJ8@lizhi-Precision-Tower-5810>
References: <20261214-net-mctp-i3c-v3-0-1a2e037c7a35@microsoft.com>
 <20261214-net-mctp-i3c-v3-1-1a2e037c7a35@microsoft.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-net-mctp-i3c-v3-1-1a2e037c7a35@microsoft.com>
X-ClientProxiedBy: CPCP307CA0008.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::10)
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV1PR04MB9516:EE_
X-MS-PublicTrafficType: Email
client-request-id: cc5a8c13-e9d3-4055-8f46-3dbf2a21e541
request-id: dcc5485e-cc57-4f65-4ab5-08df5adf3a5e
X-MS-Office365-Filtering-Correlation-Id: dcc5485e-cc57-4f65-4ab5-08df5adf3a5e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|19092799006|10067099003|261102123227099003|261028144727099003|261021121427099003|261009223027099003|261022105027099003|261021123027099003|261026140227099003|261022075727099003|22082099003|18002099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	9YbwL5p8MI2lCb1hljBqnOR6ueJIkEg9PXv1M/n3CEwLk743vEW9Gp0qEBkQRePdD+TBxZI7XShhdm66hP6thFVauRaop0Tto+w6/rYuAzmiGjVXlio5E85kPJC9aznGB845LaQvWKxyU2PNGq8pvXANf9aWWgjCpU16eCrCaJU7/A+D39P1RQzrSLpEqeKPlmeRw4H4zjGAyR2QP7+e1F59MXuC8YPw869EoMdGhS3NOBmApX+r0jZRCwl3G73OHqDeriuBPfERinr37c/irE8pAsJQiy1T69ZtXLfsRS3Len3YbBCDXAQy+wBFcYM31pHN9t9MQcRjsX9Ekr5JK6cEGkAyKbm6tZBVIAfP+yYVI+Rq1xgEA8APSZ5/czws2+J/2WsSJtrySyyzWQBokq6YsQJFtn9qzlCVPb+ltniyPCrOx4qvvZcsxbJ2OS5khKQ2aJ2iBfoZ0Wow6kx+vG2PLomMDXFSx2wnIVV0PK3bQ9pb2Owz1hG3/tWEcJ4J5juCtXgHgiKSQ1si9N/QXcKOyxMOoGB2bBkpjFj0hejwrGTaa5Pfp6oPsQSobwzv5LWw161DudjxnEKuCrZUyK51dfbFZzt/JZWqBQOqR3iLHC4C0Hkf9uLTS/+pmXefuI31hD6ixdf+xtV3A7+xFPK3O7r4ph9ZqN8ftYBlCU4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(19092799006)(10067099003)(261102123227099003)(261028144727099003)(261021121427099003)(261009223027099003)(261022105027099003)(261021123027099003)(261026140227099003)(261022075727099003)(22082099003)(18002099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?yUZOc/1S89PlhqUCbkRLZh9HpSb8fmbuHd4spTsFbGL3Q5wLOK4RsuC9Obhm?=
 =?us-ascii?Q?zqVruCmRDStign+oMoxjcgUyRGaDXJ2FE6Pc9L/qXbZxsKJuVujSsEYwFn26?=
 =?us-ascii?Q?H0x/CzOLAwz6StJq+3mibvZ7mzWx9phmUZiXuaCQZnXYGu2MR8CyavedoMhr?=
 =?us-ascii?Q?opSY+KUs4Yccf5GUzh66KOO48CG/ZkL8nC76CpTYpfCN5a/Mk8whcXhsowuF?=
 =?us-ascii?Q?ItsSFuig4/v8l4Xo4ILTE2AW0u61TJeV5yDYeLPgh3F4A2f/WMHiKbzABp7L?=
 =?us-ascii?Q?Nqafcu+o+ox6PhR0OQXt9uMfbhgO4ZUbUXsusUOt0t4zMLUTvAWdGv/AAoBw?=
 =?us-ascii?Q?OPPvsm8aM7+3yTkuMiD2hk/3T/kHDZa+uv80mKXofupSsdcHb8+IVbD4mSLn?=
 =?us-ascii?Q?zI9eCSFz8xYKdZL0c9wbNll1luNxF1k1HOoo5gK23aKNBn0kh2OFdFlXAzxH?=
 =?us-ascii?Q?+I7bEl2ndP98BKx0Fx32c+hV4AJ0H4ywLD3YL2L4BnXF/DsUIMCFGvBocw7+?=
 =?us-ascii?Q?iO9pzLa7sv6zv9coWByuQ8fxt0Kp4u37sgHpQ5jlEHk4KUleLYtsaQaLDgYS?=
 =?us-ascii?Q?ZShGPfIq+UhYdRQI6WsLzbkl+nXNY/+BHaYWQ0ldCnW38OC/HN9NvebINtMz?=
 =?us-ascii?Q?/dLjZS0o4vYQrs4AbKL0RyFTTkIYUmZsL24RA2TvWG+lPsIAUJ9cjd+gksX9?=
 =?us-ascii?Q?d/U/445szhOtX3p0LvCu/eMK4ZcXWL1TdWHxOP9Np/VRNHkLF+yYRq4ftdU5?=
 =?us-ascii?Q?RF0Gh8lULurbsX3TUOuKkme5ImkAl+MUuRu1UhxpN9NQKqz4V5zNmpHd0lpJ?=
 =?us-ascii?Q?1CakzegBkeaXoGH5LCw5NSc6OJDe7zYHUXm9kf3yKoiHDTuyMZrwzLTFmdHx?=
 =?us-ascii?Q?+t0B2J/PRP3cvmD18+zNCsQGr6++isXB/Icf17b8NiThzop4wALTziDnlmk9?=
 =?us-ascii?Q?tdH2yaY367hMjdRyDwKWojZV4knljcPLkuR2Q3+3RP9M/Ql5vBxCP2XQD4w+?=
 =?us-ascii?Q?wCBRdH/cGRAXmoJ90rKssqbJAD2rUTGF2PLSR7UtFLmzi7sxJ/FT7gfgavkc?=
 =?us-ascii?Q?DdSqJNtdHTRxwH9WaTkEDwyGmhsx4OznHiHA5mQsVZcW7mP4OLvvCnGEiJGE?=
 =?us-ascii?Q?uEJt6izeW7uw7veTIZy9lPfRkItFreCsMSu+pw8aseT4vOSih7ZIRnVIDWLY?=
 =?us-ascii?Q?j4vc7rcWALPipGJkXzfTxeCe9WumLgK6NVVhYoUygcbGxBcPOel5NjQx4QZL?=
 =?us-ascii?Q?r6no6iPAtODW16lzcmkWa9rZIL6cPWhQmyHSpzO50pm8Wl7kZ66q1GCZm22Q?=
 =?us-ascii?Q?K1TRr1xjV1h+Ok8DaTStatWTB8HpnkE/5WI6yq8FupsnzoLKPbVQC2O2RUuA?=
 =?us-ascii?Q?FDF7D2VJGXqRQPyA5kuBElk+5e0EumAPTw2Kc7ccanAhg43i60kx94dk0hhZ?=
 =?us-ascii?Q?A8jzcHTzSxvPq/KRKCJSyq+ndMGtOEjHPtdhRHE+q197SHoGmhwM4TvF9TK9?=
 =?us-ascii?Q?ez15QCouKcxlwwGA6FSmIZJrdOgKjRrmOeAOFDOihv5OdPHutoFNcTYaNz8z?=
 =?us-ascii?Q?NUMBQDy2raYha1kF4CbWtxb6wtqDkUi/jwcS6JmDZdLRc6GIPOHLx8J/kDUc?=
 =?us-ascii?Q?Wi4HrfDaQmKRa5gkxFyXVVJd2sytOZzYQkxT1uVMKnJSzjU/nuaZ56BFg03J?=
 =?us-ascii?Q?E26tvTgIsybWVgGcwYGGxtEY9WAmwC5R/BuqvzmSr0r5Dj7o9AcJzwlsKdCI?=
 =?us-ascii?Q?r1i/qYY/3PELIIFvyPq8PljT/8AeslPPFdpId8DHa579rYSJHIBD?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dcc5485e-cc57-4f65-4ab5-08df5adf3a5e
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 19:11:31.4585
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CTHEQAzKD8SmFLwURWFRjE0rUalhlTybfLanc1EIW3Neu9w8Np4zjaSMHDpNfeo1CR2W+mA024FCPsSVC0xw5Xj3NoLXZ4uP+xH+dqChFw517M6hjBxRb0jOSjbHDT1H
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB9516

On Mon, Dec 14, 2026 at 10:56:21PM +0100, Felix Marti wrote:
> mctp_i3c_remove() reads the drvdata before taking busdevs_lock. An
> I3C_NOTIFY_BUS_REMOVE for the same bus also removes the device, under
> busdevs_lock: mctp_i3c_remove_device() clears the drvdata and frees mi.
> If that runs between the read and mutex_lock(), mctp_i3c_remove() uses
> the freed mi.
>
> The I3C core sends the bus remove notify before it unregisters the
> devices, from the same thread, so the two only overlap when the driver
> is unbound from the device at the same time. One example is unloading
> mctp-i3c: i3c_driver_unregister() runs mctp_i3c_remove() while the bus
> notifier is still registered, so the controller can be removed
> concurrently.
>
> Read the drvdata after taking busdevs_lock. The notify path clears it
> under the same lock, so it is either still valid or already NULL.
>
> A GitHub Copilot audit identified the race. The locking was checked by
> inspection and the fix was compile-tested with W=1; the concurrent
> unbind was not reproduced or tested on hardware.
>
> Fixes: c8755b29b58e ("mctp i3c: MCTP I3C driver")
> Reviewed-by: Matt Johnston <matt@codeconstruct.com.au>
> Signed-off-by: Felix Marti <felixmarti@microsoft.com>
> ---
> Notes: the audit that found this was AI-assisted (GitHub Copilot),
> and Copilot also drafted the fix. I checked the ordering by reading the
> code and compile-tested the change with W=1 using GCC and Clang.
> ---
>  drivers/net/mctp/mctp-i3c.c | 13 ++++++-------
>  1 file changed, 6 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/net/mctp/mctp-i3c.c b/drivers/net/mctp/mctp-i3c.c
> index 978238434c0d..f21ef8d82c30 100644
> --- a/drivers/net/mctp/mctp-i3c.c
> +++ b/drivers/net/mctp/mctp-i3c.c

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> @@ -332,16 +332,15 @@ __must_hold(&busdevs_lock)
>
>  static void mctp_i3c_remove(struct i3c_device *i3c)
>  {
> -	struct mctp_i3c_device *mi = i3cdev_get_drvdata(i3c);
> +	struct mctp_i3c_device *mi;
>
> -	/* We my have received a Bus Remove notify prior to device remove,
> -	 * so mi will already be removed.
> +	/* A Bus Remove notify may have already removed and freed mi. Read
> +	 * drvdata under busdevs_lock so that cannot happen after the check.
>  	 */
> -	if (!mi)
> -		return;
> -
>  	mutex_lock(&busdevs_lock);
> -	mctp_i3c_remove_device(mi);
> +	mi = i3cdev_get_drvdata(i3c);
> +	if (mi)
> +		mctp_i3c_remove_device(mi);
>  	mutex_unlock(&busdevs_lock);
>  }
>
>
> --
> Git-157)
>
