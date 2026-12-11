Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797017655;
	b=vfG4fEQeIw8QFhFVS4rUPAoFnnPRFP21NWyYMGW6p5pMuNwEbayw9Ze03nlR8GDXP3tc
	 xyllzFuDjeGp8aOJrcFfCpx0lX0qwwLL6oZ1RdCagE9RQ3H4TvWFasV6YWTkHD0h65+c+
	 4Tce187HasaHmBHjQcj7sYQpjA1MHQsurW9lJXnFA7UuLmsw98xiYlIkkj++6+mSLxNhB
	 9wFLoNk0kQVTB4S2dLco9snUHFNbheQgq7UcfHHiZjjFsCIeswi0VkICbLskhKS9hP0GW
	 WPa1Sae+33oN6CxjWDm9ufKtBGJxACpk36XozLv6EJOGxemNmxWhH+DHFItYJtGk5aA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017655;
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
	bh=MWkE2mU2x9waKLABNq3rM/Gupz3a/p5in6FNNj0E7lA=;
	b=MbWEvDp8q6mCO9gNtKpxdbwaC+5ddff0iEWsosyxGnaoXZ5xbpo+ViviZhhD//teiBN2
	 ZPfmATb270zk2kjR/4l68pKo1lxZj4zz1oAWeTuZ1njDWeHveHuL7ySRGiv+FLQ50+cOD
	 gInAzwxGWr3STd7eHls4Qq9Ih6Ad3pncUeSxiDG/oBwbiAiUoBBYVSTgr7Mwo33lSUkld
	 NnprIhk1a9JjHSXn7WPjm1J25FGq0ukLyhBUxU4SaB4NHqZ0qDbq2LDEf8RcybBL6T84p
	 jlfsr/P/W1a0vO4MLTILTfhM7KlwOQMEO8QuxP0UrMJz2eB0ggJU9IPulXlRw1wa+/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=A4mPMa7n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.23
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012023.outbound.protection.outlook.com [52.101.66.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE62D606A31D;
	Fri, 11 Dec 2026 19:34:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE62D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=A4mPMa7n
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yQlfst2v8Z2IwB8RQSFK9bbwz0WU1gaUvNzrZ3c8OjUC3v6V98GJgnjVGLLjC32uquu8+6zXW4071XPlLk7xGjWnUfubVSsE0UN42Mq+m8DNbHnxoAADxRTrCYUlkmvNCgMf7uxjT3W5SMV1ITKnQywHOBkb1MqPKBEUlHuz0f6oJcyK8VZ9YL9yEsFjGoiFGEyY87LuY7Mpl7H1yxsQ70M7WuM8/Hk6mE+/BRIyn6PcQNd5SLDXnd8TWNcafAH/MIUyV+gvD3/VTWNyc8t2HLARwR4aUqvzhrKxRi1yxxG+c04fkJTDNFfituf0MIw1MlZ0uLQIhaVtC6ozRMTrrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MWkE2mU2x9waKLABNq3rM/Gupz3a/p5in6FNNj0E7lA=;
 b=RaJmY9xLiKaSfQnNSxI4ZmD7MS1xEEyy8vsROp+sldLefyimzIzQdVXzjEj0Y1ZsQ/VWoxjYQgg25xpm8pRJAgTGYRQ1ZvKW2dVyudNQfmJpX2jPQho7nBHLyoBtTdQ5C6ohwTGD7Mg8tmTfjxlq5MhUD0l7uqRNf/QeBGTwAVmjgHy6gMGJPRQyg5UTeSeDZL7Yexq5CwvZ81C9AWxLNm+w9jJQEedJqHOFn5s0KS4kD4Krfrppv7zgKhfMnIoG/5ieTSjjg+o94GdPXdw0RzW7df+qE3nMKdvgRxGDat5ws9V5RLtTHZRxyxbB9BDfSKxTFBMlZxFD0JFIODKMcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MWkE2mU2x9waKLABNq3rM/Gupz3a/p5in6FNNj0E7lA=;
 b=A4mPMa7nUIjJnn9cRgiU3eqYRPs/a4yGVY1xRc2AhPAtcD9I2MY2LsdbEKjFPQrj2grA/RO3AgwS6wqgKf7kdeDn+DtHwxBsrpUZ8n3c41roZrqdZdZNl3FYQ6uFUCzmcrq8y/VtdhKafYMa7jl09sEzhh8f2FVvV8yNLV1Am3zMnplCYnKu8x6VzVwNxz7C078RwT2msapR+2BQDvvMCC/mbcLk1GetRRS6vqV0zCvXLtoQ1/ij0j/oMxwms1zDL3MIvGoXGFB9eW1OTPFkQ0/zZCU15tQVT3dDUe9L0z7/jIIiWxiaEymdLHfz9VjSYEipbBulrxU5AhsQquRswQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by WA4PR04MB530977.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 19:34:11 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 19:34:10 +0000
Date: Fri, 11 Dec 2026 14:34:02 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Billy Tsai <billy_tsai@aspeedtech.com>
Cc: "Shulzhenko, Oleksandr" <oleksandr.shulzhenko@linux.intel.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	"tbevis@amazon.com" <tbevis@amazon.com>,
	"linux-i3c@lists.infradead.org" <linux-i3c@lists.infradead.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"linux-aspeed@lists.ozlabs.org" <linux-aspeed@lists.ozlabs.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: =?utf-8?B?5Zue6KaGOiBbUEFUQ0ggdjMgMDEv?= =?utf-8?B?MTBd?=
 dt-bindings: i3c: Document generic bus timing properties
Message-ID: <axxQKtm2ZI6FIpPs@lizhi-Precision-Tower-5810>
References: <20261203-b4-i3c-hci-ast2700-v3-0-e8b9553560ed@aspeedtech.com>
 <20261203-b4-i3c-hci-ast2700-v3-1-e8b9553560ed@aspeedtech.com>
 <c8c02595-f61b-419d-8f71-3f540e3299ee@linux.intel.com>
 <OSQPR06MB7252AC140445A0B26107E9DF8B532@OSQPR06MB7252.apcprd06.prod.outlook.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <OSQPR06MB7252AC140445A0B26107E9DF8B532@OSQPR06MB7252.apcprd06.prod.outlook.com>
X-ClientProxiedBy: PH8P221CA0058.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:349::7) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|WA4PR04MB530977:EE_
X-MS-PublicTrafficType: Email
client-request-id: 99685792-b26e-4e9c-9711-07b6422de485
request-id: 07633e9e-9e88-4a0d-4070-08df57bdbaf9
X-MS-Office365-Filtering-Correlation-Id: 07633e9e-9e88-4a0d-4070-08df57bdbaf9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|19092799006|18002099003|22082099003|10067099003|261028144727099003|261022105027099003|261026140227099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	EICH0sKNJSaNENiMoawHyfYTUQE6E1nFeEs2ATmTuiuqeFzi5S5Ht03NgwjSJxLz2DvFphuD4iTRtjeowEaZYIZabZu3pop03KLfU60mWE3eyCuJ4wsxfGCtSyXf6lFqHpLVp7Sgv+Q4bqQ7p4hKfyj/iDMHpmgr4P2Q/47BiWmaj8vQVtpcPZqrKucgaEemOTA3ZkiJA5drhXttaBXwXrvgyFDiVD0jaLMNviY3OspUIi19a3Xkaj/FQowGEpsOqAnbp5P7Ufu6GMK8L7NiYC34uQAC+nt0KrkENTSny3ixLrsdyQfsPA9HAWTbfsqu08rPqIaEDuBj+IOTfsjgWWt2dJZfOTCDAUBqAR6GA35V4FPBSctcXeXM/ffn3dltQckBgMkldSoyZ5f21rHdXGtDGzdI8JhtBKD7VaV3MEKgQo3Vnn7NrHgJ1wuzylqKttpCDm+XQm95EBhRvKal8wt6DlucHBgW+EelA49HBPFjAVq+sg2gTtxpw91hLEF+tJUoGyud7L/RikLtgMJQNt5ogFmteqUzGJqgL4NxuMUf0+LVrPqITz10T1lUy2gzX/6dqDA1LJ4zYNKwAO+5kL17Zjqa4ieOraQ2mVJ/n3HeGU9OGUm4a2OF3BlyLDNPbKpAVJFmcoKyHcDiqU1EpUplGoKiLkXgMJu3PqIS1hY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(19092799006)(18002099003)(22082099003)(10067099003)(261028144727099003)(261022105027099003)(261026140227099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?P6y8QylpNxtlYJM5yXpf8tDtUZzk0F7lLk4erydluzhDc//Xyk2bSW5MB0Ie?=
 =?us-ascii?Q?xLNB/n4qTlTxzDqaTHptuPPhCLkawrqqpCP9GGBzcNccZ8IxgDZIkBCoz9kI?=
 =?us-ascii?Q?xhhdxsjX0Scb26tid4QtFHWA4Qv+B5BD3gdQJ5KJxl2eTOlFNSM9G/qitlG5?=
 =?us-ascii?Q?8c5R+t04UbKl1LLTrPD+tY3cKw6iRNtUACg5TH8c7AT6G03g0A9tR4yodGGt?=
 =?us-ascii?Q?ruM/fT3lZaPkLAMJHTARwXhhqvQJM/0/7Wiz2z1nVTmekH0lPg9p98B7Tjkd?=
 =?us-ascii?Q?OcL667ywvt4gfupCgKjvbTWuUUNBy7xNYm2OEIHZGTjzWQ9HKPccA/aBHp15?=
 =?us-ascii?Q?juaUaTrzpsfKouTgqO/g7HbNgNwALTV/hG0wwcDsWLKTr+g3cSpVKaUjMQVa?=
 =?us-ascii?Q?lVA+hoNhFDVjQnEEUpFYuCGkj4eIVQRu9LNK4UnIIWMyMLaqmC77pcTrNLrk?=
 =?us-ascii?Q?dJYxOexnslz+/wytc+kB7opHGouDsApwTvKXYuXL8MPfwhqEr0n9c8WPicH7?=
 =?us-ascii?Q?lM69Z/BI0oNSlCthK8RJA/1NtC3enyHOQigoK0Th3stYiTXlgyftixR7ruEs?=
 =?us-ascii?Q?6Bz6vKis8D0CwYvDDliOK4pjj50SF9IABqXY7SAaX3SCBRa63S+kA8GJHGW2?=
 =?us-ascii?Q?kjsh38hH8xDtpqJNmP4QhPy1X1T1ZUNA5/+GFzWRPtH3/pgYpNP5NhyRFpbc?=
 =?us-ascii?Q?sSm7n4DvDyFq1UpHW8wsrvo6QWVJujAsmzoxEGs5ljgSgHJVQBKIkQxiVq/A?=
 =?us-ascii?Q?WPLdFzV55ThWwhh+fLUBqJQEjsmfxZjyRbXUAIXEdGNHJ6Scn/FK0g9gKfr9?=
 =?us-ascii?Q?GHm+FxIYUjmnfNsDUgA6T4UB4FuhAwqHtFNHYiPswXdon1JnhV2wku2yti8O?=
 =?us-ascii?Q?2UR1/CSCTJvPjvNnw72BELTxM2QKEkbxC8urZeZJsK0+qL+a2/9MuBQV1vx/?=
 =?us-ascii?Q?mDkO7d+vxAdg5kq2GJ7lbdnbqDAFeFbAa9ftEhgLTz+dXaEcovVHHhuN1E7E?=
 =?us-ascii?Q?a4s06Ayw+zjir0Y4Uv+RORWVjJbdKIrwVIOYJ2ymhvNMEB81k4OJj+XLKMdv?=
 =?us-ascii?Q?6M342fbhi1XAbaAl1TvBJi3+63jMAlw9vmk+tT8Bfy8MtyPaQHt3ltMxyNeQ?=
 =?us-ascii?Q?q7N+JcMTTvjEMaFbOu/mmu70/TCeLAptSfIV+zG6VemCxv5xwWR7ChxiCYqP?=
 =?us-ascii?Q?XnkwKiiMCiaiOCMOl8E0lGz2JoJT1V7eW7qKg50QBEn9uGmKwsIZD28Tk/JR?=
 =?us-ascii?Q?92snM2lmZpY+GziqZFtpypP5yWOKUKPkA9YN6ulPbnEPXPlngMERh89z08xq?=
 =?us-ascii?Q?bm2StW4aDSVW/V71yPsflhY168FfOhiQpjtMEATJVsWrDyQ2klVTFM2QkBil?=
 =?us-ascii?Q?qlFX6EPfrIozg+xnLhzruVYHhQjcMDcodr+yDOb2NHDjSEepju9d85QUneWg?=
 =?us-ascii?Q?DrbCr2nhtFteNUM0+Ltbactc/fG2GpAw/Ip5A/4LWcujFM4d7J7Mjd9c+PS5?=
 =?us-ascii?Q?8VDSoZu/77E/hMpp+KzgwBOM7QWE40Gt99NeNpdN67Ny1jgS4NR0xWwEp6TB?=
 =?us-ascii?Q?LEMTd184Dg9eXRUhOIkdwrJbXSQt7SygEVrZjQl0YwuZYPpkmqL/rJQsVWaI?=
 =?us-ascii?Q?w5zgCDpVfgTNl+sjFOkuDgsFZafThxG1M6jutCV3XRPISVpFKfrtuQhYyWX1?=
 =?us-ascii?Q?6C5ulCjMF+PoRCIbk3edBbrhfHxXS3z+hplj5l5IXWJqZ3iLsW2NbXhZaVFY?=
 =?us-ascii?Q?klP6KCMbyqM+7pZNS8qUNKkTxcZbw3uo9mto4hAziTKUrvcXYfGs?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 07633e9e-9e88-4a0d-4070-08df57bdbaf9
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 19:34:10.8557
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +CgE/ZL2UslOOYTk7swZIdV0m5uzuuWf23KpKAzI2AepC9tjRs4N8i5iWAgd56efYMKTK8MK2LwWTDeoXetf748Tv/G4t7PawkAXaT5a76caLkn9SlQ3jhfuZDMH4w4n
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WA4PR04MB530977

On Fri, Dec 11, 2026 at 10:45:24AM +0000, Billy Tsai wrote:
> On 12/11/2026, Shulzhenko, Oleksandr wrote:
> > Hi, would you mind submitting this binding separately?
>
> Sure. I'll post it on its own, with Frank's Reviewed-by and the
> description style fix he asked for, and Cc you. The AST2700 series will
> then depend on it.

Needn't post it single one if not other person depend on that.

Frank

>
> Thanks
> Billy Tsai
