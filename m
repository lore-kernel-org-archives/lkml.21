Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265692;
	b=KgJWBORnYOWe13IEDNlcUSqy7PFnji2nzOSvRqGA5DUTiDC7cIbGIhFmXX7eXNpS/LHO
	 ukVTeLdqTufk7NFl3BBU3vOwIp8IGctfKJykie0Hmf3xMdBnM/LjOusXyfXSnYUhcblfT
	 cvSIUEEJcDc+JKByeZbCLduXFJVDQDMw3GOVigqxcDcHZt8yHdFs/fHRkKmmla9wuIbMj
	 1ufIq+fhh3cx6wdqT9SIATpbzibQAg73cXVYYCudpTn1ZfuaIrkkbDnxavYcnZ171KG9C
	 d6U5lH+GO4UtchlsZ5U7FMjB+Wo6K1pT+dJHbZr8OqmTkgiaiC0Z9OJ8+oU60JjtvxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265692;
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
	bh=w3BmRbaUYNcTmRQswmaeB+BhRmEpEKwFT7jT59Ywarw=;
	b=1pGWAHBXIkjoE8yRDCk9P3BkGkmQTdhAvZfn0t2dI0vvEj25B2vqZY3oCakfdPjceURF
	 MxhKJDIiEVv2W7sDjZRw2V6VisCdiyaFDxpDgpO16n8vTrtMuvF6TaNlGpMbPYk9KTkKv
	 y+R4Ytsphq8CHvghYBxUBGUCyKGz66dXv6lnf2CbEd59QB1HlT3MWju2expwS7fRaolyT
	 xbRbsMwQf8k8KjKSyuwz5VtI22V8Pi0qY3MZVFrGg1UxXd7qcjjXspEbBkAbTdjuNAF/m
	 5MVre22rDcP/IdXNzb/LVj9gc4mvek+lOY4C8VvckjTdY3HE1YA+Ync4xXtYpr3X/Hw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=m2AOaFxN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.65
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013065.outbound.protection.outlook.com [52.101.83.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38879606A327;
	Mon, 14 Dec 2026 16:28:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38879606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=m2AOaFxN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=INwde6QdZ77NT3v1v4/FwzSUhZQ8YS9N4f8xYUR5kqmIqEALYUiuKfbBpFC87LiR6ki9q1YEoxNXAG4ojc89dUjFbcasqyH49qTvyk7K2n0BJAU30FW1nhMTiRpivFj2SMsYJCeoUGlVFOh20aCY47ZImge3PxXWjVlzh6jV4+AQ0Q6t+yxpyhC0kqPAXZU4FTWdBSly3nNX6PfswHROtiau+eS0g6WxmYSvJ1CHVb3LeOzmauQqY6vq/a1IAgNcrgzYtHe22iFOiBSwdm7kSMgMf7ck2dRdixJaYBvxXQQnnWgdxAcXo4oFiMaHUuwko8lOVADPUP0QX/geyRZHhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=w3BmRbaUYNcTmRQswmaeB+BhRmEpEKwFT7jT59Ywarw=;
 b=VI5257HwUkV2g1VchxMrYXUIuqSKGoZyoB1n1aemenTUoRmHv+R8VtdXeE0Gt1L9M+UFAPhJheNpmvRrBk0SJJZ1myOjCJE3IvtpIIv5utH6Kpzvm6moMfxJtejA7vSH5iV1EKYel+3msCeXij9NYpLZsULRIjWQhlurnCvqvAS1l+D4MBQzO6yd9+AmQk0lzBofF3FmK2WKY5jzKWQwfx/ULyHnTo+/RThY2PiAUENpuQhJWcLkB0Sx2MAiLizw3PbZVKspx/GEg1jLNSYopFF+lbsWtiiZTRNoZ0ICqDeJSfi3DlewMRYXd9OP8Hh5DskI6Pu8oMWJJpN/iMwh4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=w3BmRbaUYNcTmRQswmaeB+BhRmEpEKwFT7jT59Ywarw=;
 b=m2AOaFxNlYAtSnQbrUaoUjp5L8/hjhSvngJzH9YVOnF+Zj5JoF+sznq2NQOfWazH7z7lL7zHSLVPzAmA1pu6JsTOd1YgPGAcBYGGa8d2CDSuHBYo7yWsStxEsVh+GC5aG+xcV8Knoa8ReZot+jCRTNLNJoHQGKocIRi7UaDNIttL3sYxBm40BwnhGEUjz2JCBu+BMyjC/a2C9rsNlz0FydmYPzigZGbVLwwSzg7uLfC5NDTcrFBJL1wCO8bCRCkosZkfsihdukDDqjvDIxNXfMzkHtHiMotER0BfTyeANtnt/eRMX4Kx4Nmyj5O5AriVtQva6xo/AcqB9+ztSXWiEQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM0PR04MB6900.eurprd04.prod.outlook.com (2603:10a6:208:17d::10)
 by DB9PR04MB8155.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 16:28:07 +0000
Received: from AM0PR04MB6900.eurprd04.prod.outlook.com
 ([fe80::7fda:8431:ca1b:b023]) by AM0PR04MB6900.eurprd04.prod.outlook.com
 ([fe80::7fda:8431:ca1b:b023%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 16:28:07 +0000
Date: Mon, 14 Dec 2026 18:28:02 +0200
From: Vladimir Oltean <vladimir.oltean@nxp.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: davem@davemloft.net, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@kernel.org>, 
	Willem de Bruijn <willemb@google.com>, Paolo Abeni <pabeni@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Marek =?utf-8?B?QmVow7pu?= <kabel@kernel.org>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, Gregory Clement <gregory.clement@bootlin.com>, 
	Heiner Kallweit <hkallweit1@gmail.com>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, thomas.petazzoni@bootlin.com, devicetree@vger.kernel.org, 
	Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Rob Herring <robh@kernel.org>, Christophe Leroy <christophe.leroy@csgroup.eu>, 
	Herve Codina <herve.codina@bootlin.com>, Florian Fainelli <f.fainelli@gmail.com>, 
	=?utf-8?B?S8O2cnk=?= Maincent <kory.maincent@bootlin.com>, Oleksij Rempel <o.rempel@pengutronix.de>, 
	=?utf-8?Q?Nicol=C3=B2?= Veronese <nicveronese@gmail.com>, Simon Horman <horms@kernel.org>, marcin.s.wojtas@gmail.com, 
	Daniel Golle <daniel@makrotopia.org>, Dimitri Fedrau <dimitri.fedrau@liebherr.com>, 
	Frank Wunderlich <frank.wunderlich@linux.dev>, Pietro Ameruoso <p.ameruoso@live.it>, 
	Aleksei Sviridkin <f@lex.la>
Subject: Re: [PATCH net-next 02/12] net: phy: Introduce phy_mux, a MII
 multiplexer representation
Message-ID: <ayAX7Ez3dl1UGSiH@lxl00025.wbi.nxp.com>
References: <20261204110622.1106492-1-maxime.chevallier@bootlin.com>
 <20261204110622.1106492-1-maxime.chevallier@bootlin.com>
 <20261204110622.1106492-3-maxime.chevallier@bootlin.com>
 <20261204110622.1106492-3-maxime.chevallier@bootlin.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204110622.1106492-3-maxime.chevallier@bootlin.com>
 <20261204110622.1106492-3-maxime.chevallier@bootlin.com>
X-ClientProxiedBy: AS4P189CA0055.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:659::22) To AM0PR04MB6900.eurprd04.prod.outlook.com
 (2603:10a6:208:17d::10)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM0PR04MB6900:EE_|DB9PR04MB8155:EE_
X-MS-PublicTrafficType: Email
client-request-id: e19b5fa0-914f-4d3c-bf9f-8987b9a43813
request-id: fead9200-3fff-4979-fad3-08df59ff3c5b
X-MS-Office365-Filtering-Correlation-Id: fead9200-3fff-4979-fad3-08df59ff3c5b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|1800799024|7416014|376014|5023799004|56012099006|11063799006|4143699003|3023799007|18002099003|22082099003|261022075727099003|261028144727099003|261102123227099003|261026140227099003|261021121427099003|261022105027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	48Hx+I7EadtXNpBJ+m7BGMUVW+3GLA3IiobtwHTvsrFY2Yq7wOzwEo2y5YpdeHXoUV+B2eKkxweuKdGbsaghB5jkVG/O6fS9r3tWmZx89EfFH9x9T+nfrQz2602zZkwxi7Wd/8/7mPcz1JZDdXmCGOa03Lc+P1viT0NAS3sNDiR9I/qiTf/iJSp3nbkN3Q9CQKbdmio0+Q61ZRSIjJHuRXGjaCL2n9kgS9OuDBlU9WdEIBy6ZabUgzClJEKZ2vA4yyl92fwiKFSRZl5gDfWofXfJz1FpIJ2Z9SOPil4h1MSdKo5f+YJJI4ovNq51VNX87qwE2aEQ7jPSXLzwX2ZKhpbzy+CHaZcaq3aTbWCTJFQoVv9VWtQap4HWQlCLQk8a6Eglcfc+O/VnUeaYyaZIL46Pu5eWwVkcPiMo6DrfkBbwiFSiEiT71Xi+doJUAb4qcHtg6DPr9Jfu8KtodPqWaXszWX3978VcZ2mcGJFngKXVsu2xJLlpETpcUu3/US4Mr6xJgMI0VnGdRA7aRlI/b8jHpFFWJrchOEVXq/ryr+8l6Qe7T36l6HOl7UlsU3c77+vaBCYg1p9z8+2gZOpCzFGpS4Y1hN6z/98XVhtbXQtCNjhC/Tfo3hkXKu4Fmjwc5jGqBARiWhDj3WhLDBOo6hsMkZduau+tGH1plIAH+lI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(7416014)(376014)(5023799004)(56012099006)(11063799006)(4143699003)(3023799007)(18002099003)(22082099003)(261022075727099003)(261028144727099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022105027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?iKw+VAVYs3F8yeBYBnBazO3I1ISNmanWv+yPqjaAsJhUfMG4MGISXZpn/VFw?=
 =?us-ascii?Q?LBD1swQdzloPIKH5pc9d03DWhFgSrsgixZVy+uvSOc9fq9qfrPwk1sihy0kJ?=
 =?us-ascii?Q?YCw3LN6fk110D/8CIrYn8N1R7cqXO0h0T3b/Re4TC48aAb2lscIG9UWnaBVn?=
 =?us-ascii?Q?W5Q/YI0jQ3RkwoF4CJZk177Coe8QFfooH0NjdYZcCF30zvoNl8TGKY2qhqhe?=
 =?us-ascii?Q?DNtI5ZCGeee8XL5gMDcSEXv10dXp/KwkNVu9mxmpy92FYZdRyEfZj2JRMMoI?=
 =?us-ascii?Q?DsmaCGk60yrSr1dQy78ycakO6cvSIk60odvxf/dq5cvTT2SYwtnn7XBAEnXJ?=
 =?us-ascii?Q?n8ubxZdHqTVMxznzE7MLvD/JTjpg+foH6HQLmw7F+BPOv4hGgF53lTVpc3qU?=
 =?us-ascii?Q?YnWRsbicavFt1ucHengKm6bh1TUpZ94sdcsQvwAWEP/nqP3mPfnVKQWxMGob?=
 =?us-ascii?Q?imAIab1/Yi9V3BSWK/ZStgxgRrfNR5XnUBX2Yx7YZLMgY2u6WQK1sE5efWPe?=
 =?us-ascii?Q?OlARF1KtBWC4cMEtXKD6UCnbPzdWEmVn+GEuqm44VmD4wq7UI+0Kw6KpPxMf?=
 =?us-ascii?Q?wcsBZf1PYOvXqelrV1V8qGB08uIkmQM8ObzjSqOdrRs1IC6kGMC1jULSb8/v?=
 =?us-ascii?Q?ltMKIAljiA3HzYt3JrJp2ovIBbTQo0gPtQGIW1Wvppl9qtC1C49bL/IFnZTr?=
 =?us-ascii?Q?qU2yeX85hgbjt5nY7ibxQrSW8eD7dmQFdJb1OW7ymd4ih+liaOGuPR3tKZED?=
 =?us-ascii?Q?xyL1cL+MWGotaNwQvRsWNd4Xx58ziEh/kv1srkgNCyHTeaesw52yIVp3J5rs?=
 =?us-ascii?Q?A1EVl1Dh+Q9pErZyIKXf4FW3JPllMFDJxSbyWxV7c62VIg6gQuhuJwA14Plt?=
 =?us-ascii?Q?1JG2tO4xVo5B2wyJ4w7XnGT1nHZ9WClGnu1UktNT6dDkUwB6c9sCyF2bLzXF?=
 =?us-ascii?Q?j+6BZjDe1rIwuLYUqUslOd+mmjI8MVLvbB7suiW8+R3K7SGpEfcgUt4l8C7T?=
 =?us-ascii?Q?sT62WW17xxy4oSSBlwVpUVgS03AsC3V5fWVALZgAzIUh7gGmGrh9lPEXfnJO?=
 =?us-ascii?Q?fqnOON587fP7PfZznRO2bulSluQ6/nk3TKyu3QfPkgLlN3WxRjKja+IkXGvv?=
 =?us-ascii?Q?wFwIEPLBrBbMnvSysmzEGuz9JoScRjYHb+KkmKsxuuebttNZav0bpyEdebDA?=
 =?us-ascii?Q?DT0LnVqID8Z03F/00SBzbfZ316bAWd4QPuhfJLnaFb7dZY5n/oM8kdM3x2YB?=
 =?us-ascii?Q?GYFQYi6nVev4h2OEwPdPSEC5cdji/zdzo2evvVkVsgRTz5T9X8KBn1PBGNP+?=
 =?us-ascii?Q?hBpnHMR4II4p90Wqs5pjJCoYSRS1tgEL1avtjS+pePaFP/RbDfRHpUqhWOnd?=
 =?us-ascii?Q?QlNF5F24haEawAjuhKjXpHHzqu1HuaoXQ8q+H7eDnKjJuTsuLCOJlgEdQ/vr?=
 =?us-ascii?Q?m4Uq2iS2NJa16/c+yrEPd1P8IDqQYqAuSXsf1StAyAZLZIXDqNM6jxKkrNSz?=
 =?us-ascii?Q?fTuj+Beirwi2ufVKfZlH/I3hO1nNNOnhgTFXieJeuI74VXepSZScNHJpEEIs?=
 =?us-ascii?Q?4qq4FoSd7Hh1qASa7su+Fg50QdFR1/OVLTtflEBWhMSRE33POGDXYjCUNjBs?=
 =?us-ascii?Q?3XaNiWbAkpbm/6Jm9/voq4q15rLQN8PRINLmFpXFUqiSz6rwnVqfZmUZF8vO?=
 =?us-ascii?Q?/ZOGvG+dSzppsCs3HwSPY42XHkTAtfruTR4f2wlmn3sRf6I6yqhzjrlTCBAK?=
 =?us-ascii?Q?7cKuCfJ+oA=3D=3D?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fead9200-3fff-4979-fad3-08df59ff3c5b
X-MS-Exchange-CrossTenant-AuthSource: AM0PR04MB6900.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:28:07.6338
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: y25Wix7fT+hxcd1sz3DfxJ6cZ93axLy5TA3Q9sqzQPzTdRiRZtNnNcjQ9O34rSv5GDvcAWU5vuJPZA5VGF/BuQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB8155

Hi Maxime,

On Fri, Dec 04, 2026 at 12:06:11PM +0100, Maxime Chevallier wrote:
> The implementation of combo-port and multi-PHY interfaces can be done
> either by having the MAC's MII interface muxed to 2 different
> destinations, or by having a PHY with 2 outputs.
> 
> Let's introduce a framework to deal with the first case: muxing the MII
> bus. Here again, we can mux it with different techniques:
> 
>  - A Mux block in the SoC, after the MAC, MMIO-mapped like we have on
>    banana Pi R4 for example
> 
>  - A gpio-driven Mux, can be some high speed analog switch for example.
>    Here again, we have 2 options:
>     - The switch can be controlled by Linux
>     - The switch is controlled through another means, that's the case
>       for Turris Omnia for example, the control pin is tied to the SFP
>       cage's mod_def0 pin that indicates if a module is present
> 
>  - No mux at all, the mux is just the MII going to 2 PHYs, one of them
>    needing to isolate its MII.
> 
> The plan is to support all these cases, with the uAPI interface being
> phy_port as it'll also allow supporting phy-driven muxes.
> 
> Introduce the framework for the muxes, named phy_mux, for now without
> users, they'll be added in the next commits.
> 
> The mux is represented in DT, and is parsed using the fwnode logic.
> 
> A mux has multiple "ports" represented by "struct phy_mux_port", that
> correspond to the PHY-side MII busses, only one of these can be active
> at any given time.
> 
> Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
> ---

This isn't really a comment about the code, but I'm preemptively worried
about a naming clash with the Generic PHY subsystem. A problem which,
AFAIK, exists there, is that a Generic PHY (like SerDes lane) can be
connected to one of several consumers in the same SoC. When that is
addressed, I suspect the "phy_mux" name will also come up there :)

Could your data structure be renamed mii_mux without losing any of its
intended scope?
