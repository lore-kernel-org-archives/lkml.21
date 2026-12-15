Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797362071;
	b=K7FF4yXfvJ/DLj955IiaR0isf+m7qtkIQ7NCusrCbk8xfiO8a/a+aJ4auJeD8TrDs5X1
	 rE2Iu29r8GuQmbD97OA7fu4kvPMPqpQ9xFXbvu3dSwejv7WHY1bYqXao3Tqtnt9Lef/Gw
	 JVg+hBcAEEjynrcsgWzkpbIg6WN3HDEkEk22gX8N6HDsQQWrPEkQa2jzUNOY6s/Y8R4AC
	 5GGJFvf2wM7qRGImOU5xaIqfkRw1i2NzNuydT1yyOCcuVT4LQsKt/3A13Lk7C45irxywm
	 cxDvvc94vuExrjWi5FQkplU4eicT1K7cPeI3DQA2kndCZ779uTMAdHDxpaZonf670hQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362071;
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
	bh=o4DKPZNkhueAlUKK2I0F+exzbYBiaU+sEslGu6hPyxY=;
	b=f7OBoVmsbzPGPom2GZuB0agC+4Nk/wCiCEu1wtBv3lKpZhFUoDKisfRvCY8E2oiy37iq
	 LZTwfboNzwaFCSJfheyb2OZcauv0dVkQPu8E5BZ0aiNuWQcO7tMwBFVpXB76VWOAsEVZF
	 Xu+BjOPsHeyWZtkMWiHaWRAUMOtzvFUrojc9Wry97r56tMVK3G5B8OwDxn0KDf+974oFm
	 bekPFE62e3Uqlt4ge24gVlJ0qypwr19dekgkskK+m2g9QYXtBe/rm0X1zud9M0p4xmV/T
	 SoIVu+Q7YtaI3RovRGScmblQFuhjzmZpHoqAa+OPaY3e1wYbZe8ZuXZdSGaJRHp7tJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=j5ef3+GZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.25
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013025.outbound.protection.outlook.com [40.107.159.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE2BB606A31D;
	Tue, 15 Dec 2026 19:14:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE2BB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=j5ef3+GZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Rizpm95vZKScjv/GmmT8UlUK0EpxOXS1/eSs2jKR4uBzu/JUfPGBQC9M/eZmw/EVIQ6ETiyqA6NyZSLqcguKfwZNnWeAquIshPtdoLftoxr7e4k4wsd3XY6aasNOrfxuSYohwW8DiGD2DfWUoYBtxESlOG2ojBfh+sQpfftt43OEk85ZLcPkvgf+buNsHmxRz6X6ZziFAZJHFGcq2iRsF7pQc1+XnrqtIW+njwFH6pCWatds54t1IMPLOfrk03bmU1dAQayrP4YWaFENquJyVeGusQMuLQ0QbDY8BYc9yBME6PyYxWmeReyOXKHXm5h3wmRGM3O4F+y9nQ3CWfBjZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o4DKPZNkhueAlUKK2I0F+exzbYBiaU+sEslGu6hPyxY=;
 b=kZl24eit2Xu7i2btSi3nKQ1N/hmgMKYZ5Ouk1SmCl4R7XFX+J7EFMb4ugPgmhMUhN7zCmv9FmJwV0g23Q/po5b48ADOdBoQ81QPFngmD9CClsTZ8keIlUhzaUVcgGyYYQ+85p+d3R5F12QChE2jRD1GLMNqk+Cal223vrat7n3bs1xmjY2oLhiWGbFfiKZfSyYMAlDlyO/JTeChPlCnJGiWrgVmXEwARx6RCJ6CCyseb1UKPzeiyRDA7PpoWWSXFs/wLkDCbLUYgN5WVju+w9AKkMw4bFypYgSEm4YiChQnHU3e/8h0zxf3OSMe31UTJ4HeJYmHQ+keZJIoAE35RNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o4DKPZNkhueAlUKK2I0F+exzbYBiaU+sEslGu6hPyxY=;
 b=j5ef3+GZuJ6TO58wCOkSnp02s8ZQE72BKxJDPNLOIFZ0cySEYbiy31dtnMBZIHT2PfTO64z9rwpelx+vztoxzgsp0QIhkZG3mqw2brw0BiMEfC6keuhzNaPbosXqpjLF1HXBYH9bPjhRR3Frwg9KFB5RJsg+1Gphr75FLlqzwS7jUcLFpegZYEwEwX/9ndhmyk6gNk9LIQ8JVjrsjg5Auh79cj5s2ynj9HAvHFu37EJ/1dQszy80mPF0yR7d+LcrySs5klMd511SE39C+r2GI2m+wBKhNEWTRvcdtiHo9xzCXCV5n5agyIJSAj418+9sS0H1u8XfrH3TOnyM7as8Rg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PAWPR04MB9910.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 19:14:26 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 19:14:26 +0000
Date: Tue, 15 Dec 2026 14:14:20 -0500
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
Subject: Re: [PATCH net-next v3 3/3] net: mctp: i3c: don't free mi while the
 TX thread is still unlocking it
Message-ID: <ayGRjMOhNCy1kOEz@lizhi-Precision-Tower-5810>
References: <20261214-net-mctp-i3c-v3-0-1a2e037c7a35@microsoft.com>
 <20261214-net-mctp-i3c-v3-3-1a2e037c7a35@microsoft.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-net-mctp-i3c-v3-3-1a2e037c7a35@microsoft.com>
X-ClientProxiedBy: CPH1EPF00000550.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::65a) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PAWPR04MB9910:EE_
X-MS-PublicTrafficType: Email
client-request-id: 17988585-8993-44d3-8739-da8e747bf5ab
request-id: 56eb0c2b-ab32-4f9c-0df5-08df5adfa2e5
X-MS-Office365-Filtering-Correlation-Id: 56eb0c2b-ab32-4f9c-0df5-08df5adfa2e5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|19092799006|18002099003|22082099003|261022105027099003|10067099003|261102123227099003|261026140227099003|261028144727099003|261026121527099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	QcFm/c7i8DJeTSup2gDGlL2pW/MWdXdEhHafeHt1bBCSbrJrwaWeO8TjdZSLEeZp4OM/6sJNg5CclqIPFcDYmFlc6l8fGrADT7A/7z8LIM4aUiwZ6z9BZ0TW0HLKz0WOku4LN0vG+6SpXbtCOzttxix63ThDL5qDpW3h0bQTw4MMurWvm8GKhLaRvA1SgJCmeG7IeDghLsykGFjzDY8SQ0f6HRq7hmm/61L+qzA6mNJDfZhDOOZx9KRDUkEOK/oeh8UpNkgwPWgJJYu8AR5Cxs6gGpXHniTh8HCyIhmILkl7VlkIPrrSOVj3FI75wWPi6NwvuYv4EiAWIfW152FeuUf+VmO+q4DuPPVGWIQkOOQ3i9NnfeQbSqE77hLgG3V13U0jVtP15v3mJhjDEqsWkUrorAeTBWdrm+o+fvwiAf7NmSmJXmNPYpQY5ZgNY0ua+4VSmkyE1K5zJOhr+5ypSgXIPB5KjgGOw3z5s27LXdbMbWVVHogdQuX8aiFynCaSI+3PF6b0uzPIDxSjRfYI/BZDd/oYHL8nTU6yy4ZT9Gh+CCB6/E5fbJAv7q4PeIIRZ1yjhraHNHSX6PJnnF46+0qK/wEHEyoCuohpcg6GQMmblzMI6/PVCn2rBP/vndQTJ0XlNEbVcc79CQu14CpW5XCPyD56BvZoLAKP0LzYrkk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(19092799006)(18002099003)(22082099003)(261022105027099003)(10067099003)(261102123227099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?MSWuumX/5KeHBAOD6BxGKncLPedzGa/iMU4XyrpIuwstD1lS+jCvEn69efNZ?=
 =?us-ascii?Q?zMEQlk0hKQYqu95qXmoo4iw+FkvUqfvcSvtDpVoI6fAYwLa4dDNUADBC7+9X?=
 =?us-ascii?Q?lJWouN2JzJ5okNOOFgdzrJlUbmHTKMcmeGG0xbmXXTHhubgBcuN/a2UD39Na?=
 =?us-ascii?Q?HcT5Jd7qbPOzAlqbEA36ezMU40C2XNwSlIFlcAfCvFyMDzWCzyGFtZ+jSzZI?=
 =?us-ascii?Q?ukWT7ANIdOhjdL1nVhpKod75mWXT69RT8qUlYI9QTAg97p/6SG2Mp9EyJ8vL?=
 =?us-ascii?Q?vwF4aZfDLX0MFboaiHOsW/Gz0jPhffHdjQA7xoMzhrCuFdNIsZ/dfHffSTZg?=
 =?us-ascii?Q?HNm3E+wmmM7RMu9NKgzEH72nSEaLI8/1I1tSC9LFZQf+SKPnFYjWDlZyjrdr?=
 =?us-ascii?Q?H8yFg0nPlwz0aIeb2/VlLofV4ZC7Azdhkogd8Z1xxTKSuo3+xsU2y7bGmsT2?=
 =?us-ascii?Q?HHoWWqtO/38ZRfdphj+hT0G08CD5vFhu8AjDc185zyg0c9rTgSZ5hGP3YSBP?=
 =?us-ascii?Q?79pbQtbPZAc28T+FVnU04rEVOcOhUOsXWlX/S16t7OAmA07c4UdKOBrPa5oG?=
 =?us-ascii?Q?/kAcak9aH7EbQ3TwwHqHUdVvKoQR+G7J35L4EafOCWbhu3NtrGz4MALM2ylB?=
 =?us-ascii?Q?bqFlKBdgAYfZgQOcxbaZPMBGlG/u2KwDKEuNQUHXgigVSbXDWwAeCCFnlUjA?=
 =?us-ascii?Q?Eco3PBLy8CM2VXJwBqBetMi8Q4egPj5t8LIFs4el6J0hHbuF0BBq+HLUPBFn?=
 =?us-ascii?Q?u5pziTmUq2qmpHNSuNEkWPipP0Lw1NUJoIHD/dzqqQoVGV2F4zq8oLkRZIno?=
 =?us-ascii?Q?tHH3+F0hH31Axg5c5ytq/NeuzTgsbk8q6xWsAcNma0ZOeldQm9RvyghiFMjc?=
 =?us-ascii?Q?uOj1gtXSlHCe2G1U0r5OZIQOtE1xiZBdWc8YbSU4TkUqHpPIwiFf3vjvCbnf?=
 =?us-ascii?Q?xwQPonVKg8+5QcnNx1gDAbny0pfkGcfe9Ir9h0fKyTFUnDaxtqlyqgFgVFLK?=
 =?us-ascii?Q?h0pTgIFQcpe/gjmJxp1GzYeNcQqhvZe1rtwq8LCrtD7Qlzda66GXktGS4ZfL?=
 =?us-ascii?Q?YSFd5oq6EBXFC7sBNZqxuAvzF2SX2btdCsJ1oUpT55Fjw+x7Jmg2FzTtb3hZ?=
 =?us-ascii?Q?an7n0LBbKWXHEzuLlMlqdk2m6/yLTqPIZLX8nFqeoMvCeRhYZwfoosUggCiZ?=
 =?us-ascii?Q?M4tc6BLVU+vb/lEAhYqRbR2iOoma+aEluA3BEbAzDGUu3EoibFvdDTlFqmVb?=
 =?us-ascii?Q?On4s/vIi74svC1bu+/+fHWO1HW/oQHPfG4bPERor1O3OiVb8zYrXiwLj0BYK?=
 =?us-ascii?Q?iZtJBnaqKVRi0ZoPeV8WXrcojYQF95NOuhavOyzViqya74Tb5QPnDAKl/j+C?=
 =?us-ascii?Q?TyLqCIKHnmbV0OBNeKRmgQC1QdNPnDxeomza8Susr837pgL9muYomLyVRy8H?=
 =?us-ascii?Q?HqmfGQcxqb8GTS4Vg0GS8z5iKrNi7xLt/rlIdeoe0vOEuqG0DyE97G7wumw5?=
 =?us-ascii?Q?0ZvvSK3F6KCs0IVvA8TRQ/q5V/q0dD8jVPbsAO2mVqSh9D7jYz9CY8HF/0cX?=
 =?us-ascii?Q?gogi7B7BjeJ8SrZ7DqP8TKpxspQXCLUgbXkdDFxmV4myinT+iFd5ejDnMUgA?=
 =?us-ascii?Q?7uDq8g9nVQhB5TQp7sN3+m6SkttyhgzuH3M/rYqaUkUTxSt9x7QqkyvTNE+D?=
 =?us-ascii?Q?cXqP6hni7KjjvrWFoaDzTBfdQb8iHZZsv/kOWtCfmU98s70SUz4Z5qwgWPCV?=
 =?us-ascii?Q?krPp8GbvILZxrWAf5S//py+P9g0qnpHACxrwQazYQgpNz6zDDd8n?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 56eb0c2b-ab32-4f9c-0df5-08df5adfa2e5
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 19:14:26.7848
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RJKv89LFcGrXagg5L9+ex6J32N6Vb3k46cklIgysz5IQHL/7FbVaPC+SsKOVqDlLeJQy1bVjX9mI09W9z3U+viqG/7L/9AY8Q3GYXarYhbAZ6Wst/X8kkfmcWekhXESm
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR04MB9910

On Mon, Dec 14, 2026 at 10:56:23PM +0100, Felix Marti wrote:
> mctp_i3c_remove_device() waits for the TX thread by taking and
> releasing mi->lock, and then frees mi. That is not enough. In the
> contended, non-handoff case, the unlocking TX thread clears the owner
> and then still uses the mutex: it takes lock->wait_lock to wake the
> waiter. Disabling preemption on the unlocking CPU does not stop a
> remover on another CPU from acquiring the mutex and freeing mi in that
> window. Documentation/locking/mutex-design.rst says that callers of
> mutex_unlock() must keep the mutex alive until mutex_unlock() has
> returned.
>
> Bus removal is not affected, since mctp_i3c_bus_free() stops the TX
> thread before it removes the devices. Driver unbind is affected:
> mctp_i3c_remove() runs while the TX thread is still active, both for
> an unbind of one device and for module unload, which unregisters the
> driver before it removes the buses.
>
> Give mctp_i3c_device a reference count. The bus device list owns one
> reference. mctp_i3c_lookup() takes another under busdevs_lock, and
> mctp_i3c_xmit() drops it after mutex_unlock() has returned.
> mctp_i3c_remove_device() keeps the lock handshake that waits for an
> in-flight transfer, but drops the list reference instead of freeing mi
> directly.
>
> Sashiko pointed this out on v1 of this series. The fix was drafted with
> GitHub Copilot and reviewed by me. I tested it in QEMU (ast2600-evb, not
> physical hardware) with an out-of-tree module that starts an endpoint
> unbind after a TX transfer has reached a mock I3C controller. Across
> five boots, 100 unbinds and 25 bus removals completed with KASAN and
> lockdep enabled and no errors reported. The test did not determine
> which thread dropped the last reference, and the original
> use-after-free was not reproduced.
>
> Fixes: c8755b29b58e ("mctp i3c: MCTP I3C driver")
> Reviewed-by: Matt Johnston <matt@codeconstruct.com.au>
> Signed-off-by: Felix Marti <felixmarti@microsoft.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/net/mctp/mctp-i3c.c | 26 +++++++++++++++++++++++---
>  1 file changed, 23 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/net/mctp/mctp-i3c.c b/drivers/net/mctp/mctp-i3c.c
> index f2ba4217c877..37e5d2213e85 100644
> --- a/drivers/net/mctp/mctp-i3c.c
> +++ b/drivers/net/mctp/mctp-i3c.c
> @@ -10,6 +10,7 @@
>
>  #include <linux/module.h>
>  #include <linux/netdevice.h>
> +#include <linux/refcount.h>
>  #include <linux/i3c/device.h>
>  #include <linux/i3c/master.h>
>  #include <linux/if_arp.h>
> @@ -76,6 +77,8 @@ struct mctp_i3c_device {
>
>  	/* Held while tx_thread is using this device */
>  	struct mutex lock;
> +	/* One ref for the list, one held by TX until mutex_unlock() returns */
> +	refcount_t refs;
>
>  	/* Whether BCR indicates MDB is present in IBI */
>  	bool have_mdb;
> @@ -266,6 +269,7 @@ __must_hold(&busdevs_lock)
>  	mi->mbus = mbus;
>  	mi->i3c = i3c;
>  	mutex_init(&mi->lock);
> +	refcount_set(&mi->refs, 1);
>  	list_add(&mi->list, &mbus->devs);
>
>  	i3cdev_set_drvdata(i3c, mi);
> @@ -308,6 +312,17 @@ static int mctp_i3c_probe(struct i3c_device *i3c)
>  	return rc;
>  }
>
> +static void mctp_i3c_device_get(struct mctp_i3c_device *mi)
> +{
> +	refcount_inc(&mi->refs);
> +}
> +
> +static void mctp_i3c_device_put(struct mctp_i3c_device *mi)
> +{
> +	if (refcount_dec_and_test(&mi->refs))
> +		kfree(mi);
> +}
> +
>  static void mctp_i3c_remove_device(struct mctp_i3c_device *mi)
>  __must_hold(&busdevs_lock)
>  {
> @@ -327,7 +342,8 @@ __must_hold(&busdevs_lock)
>
>  	/* Safe to unlock after removing from the list */
>  	mutex_unlock(&mi->lock);
> -	kfree(mi);
> +	/* tx_thread may still be returning from mutex_unlock(&mi->lock) */
> +	mctp_i3c_device_put(mi);
>  }
>
>  static void mctp_i3c_remove(struct i3c_device *i3c)
> @@ -344,7 +360,8 @@ static void mctp_i3c_remove(struct i3c_device *i3c)
>  	mutex_unlock(&busdevs_lock);
>  }
>
> -/* Returns the device for an address, with mi->lock held.
> +/* Returns the device for an address, with mi->lock held and a reference
> + * that the caller drops with mctp_i3c_device_put() after unlocking.
>   * Returns NULL if no device matches, or if kthread_stop() interrupts the
>   * wait for busdevs_lock. The bus removal path holds busdevs_lock while it
>   * stops this thread.
> @@ -359,6 +376,7 @@ mctp_i3c_lookup(struct mctp_i3c_bus *mbus, u64 pid)
>  	list_for_each_entry(mi, &mbus->devs, list)
>  		if (mi->pid == pid) {
>  			ret = mi;
> +			mctp_i3c_device_get(mi);
>  			mutex_lock(&mi->lock);
>  			break;
>  		}
> @@ -427,8 +445,10 @@ static void mctp_i3c_xmit(struct mctp_i3c_bus *mbus, struct sk_buff *skb)
>  	}
>
>  out:
> -	if (mi)
> +	if (mi) {
>  		mutex_unlock(&mi->lock);
> +		mctp_i3c_device_put(mi);
> +	}
>  }
>
>  static int mctp_i3c_tx_thread(void *data)
>
> --
> Git-157)
>
