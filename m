Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797954524;
	b=OfH3z4zCurOLXoG85eAA6BDxGkVpDnH3ikHeJiliHdtHrvnJA0A2xk9/+PqRaL1/UOBV
	 otxtaDZJfMi8+EPkv30w1nHYd/bUim58f91t26SoATeQqQCNhb07gOPGgmzVad7U3pqCK
	 FkC4e43zNJVa5WQ+FcdMjgdxGWeYxivz5KWtuymJZgT/mydsYHs8zo6ODiS8BU9si5fm/
	 UqaXJHaPfY72Axj9buKh6JKnyuVGyVYBA669qjbBzFL7sMht/OuYMgs7jgztTJjA55kSM
	 UlbT2MidAvPD4gctmt/yGh+tEXbSQdBBw7h2z4eW8A4b7WP42KTgD1wYjBP3T1bMkZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954524;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	bh=1TxX8R3CRMAAeRRyxNrUBmWNaUCyPNcnMpvZGNZL7Ys=;
	b=d18UXlQTTx+uh3WE4y3hpI/cnxbwu86/cy3JxmLlQ1yhyakUNGqoekMjSix7AbKIqDX5
	 dZ2XnO329hNMQES5SQr4+TDUO0Ywt/ksXS7VDWnK0c6XlJxxYZbMij9JfJvym6fIxGXkp
	 qDMqR/MS2OKoz6Z8ZX2nMLyraIWDLva3otYQ4KCJAjohpSC2foMxr5fuNuvqmm8tD6KML
	 LVbtPEu+jDB2NfL4AyTKk6ztvUuBmraYIxcihHDnX6N3O48F2AEG5d7aTL8MybSbqEPxR
	 vGxh/vJ1M5c2ISxeIUrytE7UfrFtWq7MiekmNoeRFVwdlNJ6fXbovaVHJ1LlLRtvwlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=l85BcJHE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.71
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011071.outbound.protection.outlook.com [40.107.74.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29993606A6B5;
	Tue, 22 Dec 2026 15:48:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29993606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=l85BcJHE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZFZSKWJ3hMFASG8HwgJBIh1uRlolfcRkdUnwoiqna1TP4/UwzMKQhiNJrKM31J3tceSrN2lYRgrJEncjIHZaz3m7cHOYcOxOfjRFPe0InO0XlxUexD1Lgm5f6SZDDt7dp3STUaUG91rWWvXOgN7MjX+5ZVMEx/vfB0m8A1oG4KPA5zBkN9KyU4THdZS6k4ufnCvY+zUPUZ22fY45vMPbSQLYGYON/YHa4qCEfPU7b+mq49JegEdJrt+wmob1XW/ziVEkk3MM1ZxvSN8J9r9KyvFw6n7AYKf8Sa0+9QN7ETooEsnYikuke3iJCGTh0DkZi95tmtk5Wag3AVcrX8c41A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1TxX8R3CRMAAeRRyxNrUBmWNaUCyPNcnMpvZGNZL7Ys=;
 b=EQknSophuBHyS+4XHdw6HEmXZuj30LuYvExIWYWlrkC2/zob0g741ZhBcnhct6QUZf0DnHmoZCAWndQRbm9zpRF1454PJbLq8/zMEJKz6NrKBATo5pxc/DBXY4JqIrIFTEMbOA8zkBN5r+B3KWarmSHZDoFXVEfqQNGwZAtKb37vNiP0a5nwPST+OIcE7kmxd12G6gohJiIskptE+pE59OLkgZQcTOOWKaxiRvNqZi7TwaCrFB6pZafVwpLlZ7wpTwOxe4o5ysjIu+yCAMo/ZLjnzAxOW3lMYNJ6ExK9tSAIC6YQcLlJIph5MnjuHf5FPTtZ5FAixheZmf3APY0Wug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1TxX8R3CRMAAeRRyxNrUBmWNaUCyPNcnMpvZGNZL7Ys=;
 b=l85BcJHEyRMh50SQaPHC88HrQehpXdRc2gI9tHwSMJSWYoaDi4PmCJE1OYJlfjzK9xUJUjUftczZg1kcFfrwQjOFg5IYeL0WkTIbko2T3STweMyVci3IP7awubWXVARASvJphFoLPpW9OhfJNe5AxPxpyVhYa0WnS4Pm2gn72xY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYWPR01MB11960.jpnprd01.prod.outlook.com
 (2603:1096:400:3fd::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 15:48:40 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 15:48:40 +0000
Date: Tue, 22 Dec 2026 16:48:23 +0100
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: tomm.merciai@gmail.com, prabhakar.mahadev-lad.rj@bp.renesas.com
Cc: linux-renesas-soc@vger.kernel.org, biju.das.jz@bp.renesas.com,
	Peter Rosin <peda@lysator.liu.se>,
	Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/1] mux: rzv2h-vbenctl: Add suspend and resume support
Message-ID: <ayqbx_yVeVoRLoQ9@tom-desktop>
References: <cover.1795078440.git.tommaso.merciai.xr@bp.renesas.com>
 <0792bbd48110d5cc2c53ab67d8c8bcf6a02e1a74.1795078440.git.tommaso.merciai.xr@bp.renesas.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <0792bbd48110d5cc2c53ab67d8c8bcf6a02e1a74.1795078440.git.tommaso.merciai.xr@bp.renesas.com>
X-ClientProxiedBy: LO4P123CA0511.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:272::12) To OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15)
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|TYWPR01MB11960:EE_
X-MS-Office365-Filtering-Correlation-Id: 21eabaef-8f27-43f4-cf3e-08df60430cab
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|52116014|23010399003|10067099003|22082099003|261009223027099003|18002099003|261022105027099003|261021121427099003|261022075727099003|261026140227099003|261028144727099003|4143699003|11063799006|56012099006|260925021911599003|260925021311599003|260925022911599003|38350700014|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	htG4X9TBmeNzBv9BZ839bS7ZVEydEV89+AafE3+jOJ0plvJ4/rMYoPJXuhy2pWrHt4bN7cp5cNjRPcIpztLKRuwUZLie9VZDxrRZc9ap/N99Q8YHjHFpZ4mfYMNbOVcJ2nHFnJGdpZdLM6lHbIcK6qH/HnAtcKMxWiTTYumrRN/nNKsa7BfPvP7W08ch8t5hYnDpms1OxQjJnilzARbmh9WI0IrGvfMqeo/J1105kMKxnDRTCY8MIRSb2RwKG4ze03AnYQ/SrxAhMKXwzCotWymWHQ3CH/WXH4qpXxa4cVYmpF/8p8JpdqYkErTZAZJfi2JlnSao7ZN0PhK4BptJpUma8vd9g8n4x9QHyeUYsugnaiPQQgiWEdiGGdFv1uTjXPoalTTWuenuWD5M9UxA/lJvVTWhyzFQznFaFHddq2VFUGxeiGOrCFLV/buATapm2HOmg4MwbWOJQFI3DIumB3n7RRC/koukOvU78XwaqgsLJWrkg5Vredx4Jdr0yVAaMkZyUHpBWlLgNY3jNy7mcA+IMlDPJ670mMrbLtYrgne3Pknjgit7PsFr1Ft8fx7E2kb1a6pAJ+mvJOsLgod3r0RmmbJrXg9YkO2/DmlBnJNSS5Qx+wPYr+u/XOROefsCOgL6JMTxxl6SM/6+QCsZ0PcEhhEhTTWZ2//pPGN5AA54UOc4IAepbw2UucsdnJnOEIDMJCIw8kmZHbd9f0zvg1Oa3/EA+DimtF8lIIhwuco=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(52116014)(23010399003)(10067099003)(22082099003)(261009223027099003)(18002099003)(261022105027099003)(261021121427099003)(261022075727099003)(261026140227099003)(261028144727099003)(4143699003)(11063799006)(56012099006)(260925021911599003)(260925021311599003)(260925022911599003)(38350700014)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UGxlaWI4RmUwaGxVRllVTzV4WTJSNXlOZTZCSVc0N0M4UWNhYWk5am1Tbkxz?=
 =?utf-8?B?NzY5M3N2SlZucHBBK281VCtmM21lU0k2NVY5WndXbVBsNWpGd2tpNXpxb2hs?=
 =?utf-8?B?eGkzaFduV25DbHBHUXVKN3pwMFRCVllhQUNEdnEyczBtK09WSjdnWDlCZWxs?=
 =?utf-8?B?NTk4bGdueVNOenJXL1NTVzdHenNid3NvT1dtZ0VxS2J6SXl3bWo3bEVTT3lm?=
 =?utf-8?B?T1dySlN5Ti9Kd3RRVHN4dmoyMk54YzR3M21Wek5qS29SQW43MVlqbFlqSmpn?=
 =?utf-8?B?L3NuTkl3MW1pRWxrdU1zSGdaRVZ2NWNGR3o5ck1yNDZST3I3dUZOZ01GL3pD?=
 =?utf-8?B?TVRPK1VIRWk4ZVZzZEdyTWUvWEZ3RXNHUCt3eHZaS0poVEJZMk1VWXJ4TS9q?=
 =?utf-8?B?MDJuOVVMMml2bTJGVVY4ZWE1TUFwRVJ0VHp2NENqOUVpOUJmWkVYZjlkeDFk?=
 =?utf-8?B?RmtLckZHVUxsMkdCQWgycDFiQVZPbERzTWZsdXBmYnVhUnlFMFdZWTU0U05z?=
 =?utf-8?B?QllELzV0eUFSYTFxNG9SRlBYZ3ByNWpoVjRWTm45SUJGVEwyVzkrQVMvZFNU?=
 =?utf-8?B?ejFOUHByZyt3L1gxQjZJRXFSMXA5UEtVSXovNFZYWVRJNmlzWnVla1d6QmJT?=
 =?utf-8?B?SnczQk14dzNMZHRRNExLMkNicEZJNXZ2QVhzVTV4MEZBaFFhSWtzQy93aVRv?=
 =?utf-8?B?SnRDSzJESjVURDAyZHMxa09uWlJmZENoMjFhamVwcnRaeDQ1c0kzTXNlelFo?=
 =?utf-8?B?WCsvNTZYSXhHalZyMXVHaUNYTTJWMExXYTNIZ0wrYzE5ZFRxc0pudWdEVzZj?=
 =?utf-8?B?RlE1SUk2TForMkxFZ0wyN1lWRjEzTTZHMzB0YVNYVDdxVVJsM1BBeVJFSkRB?=
 =?utf-8?B?YkVHZ2VRSDVLbmdqQWZ4VEJJa3NkR3BTcVNiSzZtQkRLVUs5L3dSVFlUZkxw?=
 =?utf-8?B?WkN6STZlNVp2MisvZE5wSXFiaUxFS1BSOXpkdEEzNTZuZWNsdmp0M3FXWWlt?=
 =?utf-8?B?aWdEMXE5amtaZXI2NzJwbDhLeGtIc0kvOEVCQW1hZTl3Ymw0bjJPVXBFbUl2?=
 =?utf-8?B?cFJQZVRUZVkyS2JReWhsaEpXWkN0Q0xxRGY0WEZKa0ozWGt5UzlYRFZxZEJy?=
 =?utf-8?B?aFJnRzc5TFlWSmNJM1BaMyt3K1IvWXdIcEdKSzdkeGc0K0FZWnpxcDJacEZ2?=
 =?utf-8?B?T0g5RmhTYmg0ckVtWUdwNHM3WWIxVDFqZko0VHBPU2p3VVMwTUxGdE96WWIr?=
 =?utf-8?B?WXBQaWRFQWxDN3VQOE9qVE9oTHpyOEg1K1RmdDNwcUpkWFBuRnJFaTNHbzJO?=
 =?utf-8?B?RlduT2YyQVJWaFN3NkZoYktzSDRhKzNEdExzOFFFV0ZPeEZhRlZPM21QOW1h?=
 =?utf-8?B?ZGxRdlEzV0RLQzNyTWoyZlRCV3U0ejNwUkZ2VzZhRVRqaG1TV0luWFNEOHV3?=
 =?utf-8?B?c0JxLzlsUmJCWEduUHg3dTNuUDNBNmF5YU5NbS9KQmVoeU40QnVkanVKV0RH?=
 =?utf-8?B?TFF4UVE1NzFHMS93OTNFWkVTWHZPVjYxNktmbTdWUFFocitjdTVnd05UdmJQ?=
 =?utf-8?B?VkwraC8yMm52K0xvQ0U5WGNDWithaERCb0t2QjlYTnRzbncrRWx1WjNtYkpB?=
 =?utf-8?B?SVdsT3NpcUlzOWl5aVkrVnBIQ3JTZlNNdGRqUzZSQkpaZVBjMGVuczYrQWxF?=
 =?utf-8?B?TmVJUDl2ME5VenAyU3ZVTFpmaXFKQS9NNURtWTViUVh0ZmVrTlBudTVZRWtE?=
 =?utf-8?B?cFJObVJHRi9RV1I1Nlp2MWQ5Y1VZNG42RnRXZkhCS3Nla1RBdjEyRmI4R1Nh?=
 =?utf-8?B?Qk11clFNbjZ4SGkrYlM2WmFyclRIZVZ3Z3B5YWI4K0JzV24wRk9SMmZrWi9V?=
 =?utf-8?B?Q0UwcHVYaDlOOU1EWGYvK0lFNjB3WHM3YkNxVE5EelpGK0tUR0FZc1NtdmNL?=
 =?utf-8?B?SFUwZUVoZnZuNFJyZDBDMmVsQ2ZmbTFqVVRGb3ZPVVV3ZFJqcW8yUU9CZ1FG?=
 =?utf-8?B?eWU0TURxYTVrbDlqcXgzSlBKTGo0QlcyVC9PQ2lTVjNSUHNZM0pHN25Yc2Ro?=
 =?utf-8?B?ak5yWWQ5VEhnVG9wZGk3Y3lCYnV3TzhIdkphN2xIeGptME9Gd1RnNk5MQldo?=
 =?utf-8?B?bjdVeGFJQ0VsV3JUWjU2ai9NY1RxeldjcDNvekhRVCtjUzNlb2dBbHRSUys2?=
 =?utf-8?B?M2FhWkVtL1VLUjJQOUVINjNVcHdOcklQRXkwUk5hMzlFay9zSSs5T0hXS3JG?=
 =?utf-8?B?QlkrNEM4K0pxOXJMM2JuZkFZM1Y5cERlL0UwSkErNUZScTEyRE91US84OU5s?=
 =?utf-8?B?eXArUVdBZTUyMm9KbnJhcEYyTGd2aitKaHdiSTFaTFM5SExGM2p0Z0QvdVZj?=
 =?utf-8?Q?O5BYWzxcn0MBofcuaUQXi+3zjgTjynXg6rW3g?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 21eabaef-8f27-43f4-cf3e-08df60430cab
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 15:48:40.2387
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LgfVqsq8pJkQL3Bs7gmLyYlYUBGEtQCZYY62DXlQ8nE7la0BDOB7z8pa28ANmcKPWZe49sofwrXdqN85zd4wyKQkklqnibOJpe585s6QkgiwkEatN4HB6FXdzCpc1Ux2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYWPR01MB11960

Hi,

On Thu, Nov 19, 2026 at 10:11:24AM +0100, Tommaso Merciai wrote:
> On deep sleep the USB2PHY block loses power and the VBUS_SEL bit is
> cleared. The mux state is read during suspend and stored in the private
> memory of the mux_chip. Then the state is restored during resume.
> 
> Reviewed-by: Alvin Šipraga <alvin.sipraga@analog.com>
> Signed-off-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
> ---
> v1->v2:
>  - Collected tag

Polite ping.

Kind regards,
Tommaso

> 
>  drivers/mux/rzv2h-vbenctl.c | 24 ++++++++++++++++++++++++
>  1 file changed, 24 insertions(+)
> 
> diff --git a/drivers/mux/rzv2h-vbenctl.c b/drivers/mux/rzv2h-vbenctl.c
> index 2699458045f3..d088ac3cab2a 100644
> --- a/drivers/mux/rzv2h-vbenctl.c
> +++ b/drivers/mux/rzv2h-vbenctl.c
> @@ -15,6 +15,7 @@
>  
>  struct mux_rzv2h_vbenctl_priv {
>  	struct regmap_field *field;
> +	unsigned int hardware_state;
>  };
>  
>  static int mux_rzv2h_vbenctl_set(struct mux_control *mux, int state)
> @@ -60,9 +61,29 @@ static int mux_rzv2h_vbenctl_probe(struct auxiliary_device *adev,
>  	if (ret < 0)
>  		return dev_err_probe(dev, ret, "Failed to register mux chip\n");
>  
> +	auxiliary_set_drvdata(adev, priv);
> +
>  	return 0;
>  }
>  
> +static int mux_rzv2h_vbenctl_suspend(struct device *dev)
> +{
> +	struct mux_rzv2h_vbenctl_priv *priv = dev_get_drvdata(dev);
> +
> +	return regmap_field_read(priv->field, &priv->hardware_state);
> +}
> +
> +static int mux_rzv2h_vbenctl_resume(struct device *dev)
> +{
> +	struct mux_rzv2h_vbenctl_priv *priv = dev_get_drvdata(dev);
> +
> +	return regmap_field_write(priv->field, priv->hardware_state);
> +}
> +
> +static DEFINE_SIMPLE_DEV_PM_OPS(mux_rzv2h_vbenctl_pm_ops,
> +				mux_rzv2h_vbenctl_suspend,
> +				mux_rzv2h_vbenctl_resume);
> +
>  static const struct auxiliary_device_id mux_rzv2h_vbenctl_ids[] = {
>  	{ .name = "rzv2h_usb2phy_reset.vbenctl" },
>  	{ /* sentinel */ }
> @@ -73,6 +94,9 @@ static struct auxiliary_driver mux_rzv2h_vbenctl_driver = {
>  	.name		= "vbenctl",
>  	.probe		= mux_rzv2h_vbenctl_probe,
>  	.id_table	= mux_rzv2h_vbenctl_ids,
> +	.driver		= {
> +		.pm	= pm_sleep_ptr(&mux_rzv2h_vbenctl_pm_ops),
> +	},
>  };
>  module_auxiliary_driver(mux_rzv2h_vbenctl_driver);
>  
> -- 
> 2.54.0
> 
