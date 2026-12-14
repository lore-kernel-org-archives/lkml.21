Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797279308;
	b=mH+JeQHnsv3BAbnr+y6CHE03G6DMOyno/GyGVOSoZ8EjQVfKBupcPdaDusWuXbMzFTSi
	 j+RL5CpDDjLwL5FePvsgKsfZ8KddDeETkkkZHwKFhkRQTiqdzA2tEgLu6P6Bpiw+lkkS6
	 9s/PwVx7eru0wVu0Xbb9lXhYKAkH6/7Tz/KydXcYamQXiESdKstczTNpmej8/8tq+1XOy
	 L0YZ6j9HYGafnsLDDecIxreKTawmvEn0nXnB0tswWKlLcmM4O+NbUQ4ptR0npsRxIMZSC
	 KVm3GAcPt/GsJ94d1ozlcJr6OsQHCAxFSUBk3nfKEtIN6rejeHuafzpWs034w6oQ4NQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279308;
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
	bh=CoiREqu+XHCMbawVko0heiCPxiQBRnjCn8nkWwWh2vI=;
	b=nG8+1q9/sGdaWWpKaOaxCm1n5vGcQ4vGIHBYw2Nj0N3gRCNBemC1w5HuGSYoAdpV6Tg4
	 1AGR4wXVQFNfOaonUpu7IaBgYhfV+Ab3WUy9oZ/x4/ccPe54rYm88WQ4pTNRWFzRLAB8k
	 lGQNL7HEDizSj6AJYYelksOllDfLl773kGZvDGGS58QSL+PzoS4lF+NvhW6XUOueuWM+j
	 td+0kuUT6vcli1QLRVrcuILVIOJftJw+lOa3F3Q2Ns/SzSc+BltV3l8RFW0g70HGfcz3n
	 r41cLcE3TPEhFcRawRYfKZNQl7JV5B0mvxFRSiNWAss4m8vgS4EwSxSLwXAMiQSjUow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=exSuOoAd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.52
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013052.outbound.protection.outlook.com [52.101.72.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39124606A31F;
	Mon, 14 Dec 2026 20:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39124606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=exSuOoAd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aASkPbZnA15uh8j8HFdnd1PsMqewqeuZvZVSn2M7083vLDWpUtNflbTJD2PvMpOwMdqxwAEo+rzVknw0DvOCTwkaGMdToAjF2uInomHQ+aWdMCXRvEHO6cnqQu48NGL03Vl6m+0nMrRScToj9GyNTXo1M8b3I8y8LVwXZsoKD7sXdhpO/NW+l0eeAGj1xW/EXoHtGVhOtq0PnI1M49W9Jz+G3n0ZPVnyjXcbbLxxOJ/y+by4AopoHNuDWB+EmBv2cQuEkjJv30I3Ai3MqzX5M85HrRkTyhX4FlyUJTPI5CCWbnUcVUTssTGdPBuJR7T6oodrQ+kS3X61ZHSUtGg9Dw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CoiREqu+XHCMbawVko0heiCPxiQBRnjCn8nkWwWh2vI=;
 b=RRtLMsaquMSEc8mlrVXHyhSgmmbz1Lx38gK+1k8WzJdK4v5QkIkkC6eSekWLgSDJtXiEi58Cb8BJGWpbUcWU9Il+hjhBupjIswVHFU4tMHRNgfGBf3wLt2yWRlko9E5FBzYoxCPg+xBYsYzSBWcoQVHjQxU+qzQfpMajih70BAtswjrX/oVQdp2v+5LHw+b7pkNCHSn2Locbpiw1j8wuSArCh86DFCp/0NsGLRG2ukISibxV4YXMI7vqdikZ0dAle08+wDoC+q2fOYwAClCGaqEoqF/RESx988XP0GHvrAbeU+0tc2ULRFkbHRKWQ/9bLk+emI64vurCgKNLBt56mw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CoiREqu+XHCMbawVko0heiCPxiQBRnjCn8nkWwWh2vI=;
 b=exSuOoAdaQ1q/bqxAW5+H35ZhCUMGSejIhu68zo+ScgrqS0xgwNK0870yCwZ0jTbESKaq92pjervKZojQJ40ayWIkEUaJCLP7ko3Ux3Dcc9OetLoINfuEuSPhwWHXSjroUlrJvWI5TXRmJ3YXsuRGKidEhfgsK64Jh5ydgHBT4aWQzfINeFzvpXGkIiROHYySHH1WRpjemtTdammmAr4k4JuGY528ycWor9u28nWenbYCuW16w/WKMSE/Noc0xWXl1KskwhbAeioCLxvTwaDM0fcUt/TAKRVK/2tvRaqACh4nKsq24QUSaZ88da4c+umwdEuCj7S63nAp3e87ejxsA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by OSMPR04MB11294.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 20:15:02 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 20:15:02 +0000
Date: Mon, 14 Dec 2026 15:14:53 -0500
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
Subject: Re: [PATCH net-next v2 2/3] net: mctp: i3c: don't deadlock bus
 removal against a pending TX
Message-ID: <ayBOPZWzYDsfBemp@lizhi-Precision-Tower-5810>
References: <20261213-net-mctp-i3c-v2-0-f9e8ad8b04b0@microsoft.com>
 <20261213-net-mctp-i3c-v2-2-f9e8ad8b04b0@microsoft.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213-net-mctp-i3c-v2-2-f9e8ad8b04b0@microsoft.com>
X-ClientProxiedBy: PH8P221CA0055.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:349::8) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|OSMPR04MB11294:EE_
X-MS-PublicTrafficType: Email
client-request-id: fb36f5f3-79b5-481b-8149-3538cd20282b
request-id: 3f38e818-1a02-49ff-48c0-08df5a1eef85
X-MS-Office365-Filtering-Correlation-Id: 3f38e818-1a02-49ff-48c0-08df5a1eef85
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|19092799006|22082099003|18002099003|10067099003|261021123027099003|261009223027099003|261102123227099003|261026140227099003|261026121527099003|261021121427099003|261022105027099003|261028144727099003|261022075727099003|6133799003|5023799004|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	Rykr9VT3UxlPoi4QzhqCWOk+82Ht8HKOVCQi8r82YjrZ/xuh4dpOtQ08FeAVGqBUPMmV/IUsfeQmaQqMc7RE8zEtaEYz0NBy9N7WshNBXUJ36nopse0jV3beAvM6S/DwS+XcTHoo050DtrV1SUIkoLCiHzM1kp6BCXVdo0SC8mepfDKsw6/0EFlotWoUGe3ZN12ubq0MZ4Tkw09MtabG8MsPaUekitra2XHEJAF861pFemiQnNktSV01qi/S2Qc/0EupFC+ad7uFKzOR/4dsj+Lto1ACB/6vLWBC37Jl+fMfn73Gl/dgxvHok+jAQ2rDGSBhF4deIF7FRmtav7w/DPXlsaUb+27cQu12M2Jb71Iqs60vREGmCqS4A1xjXEgCD0T7gCZL291LrYJ4Ihjwx7XYojP0cnhlQIytWOrSJutq5oBFQq8x5B5AEw66XTywC3Vnw0f7ndGGtQ/Q/UIbvyBXrks88ajrENnrkVO3pM3R4nv0jxFsBeUXbBqD3fjt9yveix95fbBlv70L411IyO9Wto6bPKwoyK1/u+1apmmavmhOTPuyh9ebz5wwYXzZtAehLgfJ1MqnVHMzDMtkZp0rofCZYyKFV7KAIlXge+N7VhtqRl7W8MJUwm5QkmVJtWqsvEJdiUMyL3NmpW5ZD7Bxv6sXtLRhOTaxXIi1E24=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(19092799006)(22082099003)(18002099003)(10067099003)(261021123027099003)(261009223027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022105027099003)(261028144727099003)(261022075727099003)(6133799003)(5023799004)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ev2QLUpEVvqxfeI+9F4tIRqDL3qJv02Fx2eLB8oB2vJBoP8nx/2+UI2CDZAs?=
 =?us-ascii?Q?zZ0m2xn16BlrTFcMC5uKjBiTAL4tWUvoGkJsESubMxJv+X+jOm9uyml4VWCc?=
 =?us-ascii?Q?n4txf4lZBvtMlDYzKdHSnAHkJWcq1fsclp0hKvH0ZGyfsLvDH/wh71lsXzzG?=
 =?us-ascii?Q?+unNhJluQ78xB55xSBzLJhB3mftxyINAir7CeoXXIgOfAJOy62xSkG4ed7Op?=
 =?us-ascii?Q?G8x0KGUC4xx1eI8Nqi59lJaCHR7s8J54aACZg67cmVaQfwb6R6jm2O/hZNbg?=
 =?us-ascii?Q?DlXGc8UajK4cExJXHykb5nlykSgzvF23LFVh9QImWRKHVsWCb7RT3RhEGxGT?=
 =?us-ascii?Q?VCNONTbU4rr8LfNsrbcBotPJaKP1l53baLzNCEhkRc0E4pPKrwJxN4z5tPpu?=
 =?us-ascii?Q?uam/0DSMRZkyFc94pvV7tCD8vu0Tdj354j4BgZ1pt8tUq9zKVUpmhOhVNBuI?=
 =?us-ascii?Q?7XGqIQFmXI4hxbYSEqqDaqkOghzDelQkgFwwiSCN40aVXhJot4YKQOaxKybO?=
 =?us-ascii?Q?GA9wbGPaKBJTvFyBSHJp2hfrD3v1m4FCu3eGmJ87F0i/WUrljGrRH0Lx3g0w?=
 =?us-ascii?Q?i8H1Dy7Y2w5p/VpgCOa7YmaeG4untccAy4f7NoVTv5ig/KqJDMOcACfcWiSz?=
 =?us-ascii?Q?eEGOWjku5OlfwYhdyXxlDiGhJPzBt5fGSoXjT8VfA9eD5erzCsyJ0vVx6Yjd?=
 =?us-ascii?Q?7pn+HDX2zCZ0KV4XvixRj0hf9E0IiaRMID9eoIDtCUFPPtvDhd83f50WsHq/?=
 =?us-ascii?Q?Y5zVqtMMwRwPf+v70ncFU6A0UpvqS6wbs7kM856+yl1Ol4AIzn89vl561fY8?=
 =?us-ascii?Q?3tIX0Ls/lvW/jyICmzWd86FYK7f9j9+1+HS+pPYG+oRtc9gK5huhRnwlakup?=
 =?us-ascii?Q?LLETmCVQY1DnkeSVHz4rTGj9hynlsDakyjOnvl0+bSpwwUGnrUhdegntJF+W?=
 =?us-ascii?Q?G8cnonoUb+CfD3neZY4W42KNVm/eA9cmBO+SAY2CjA4qF6QB614KXbL7hxD6?=
 =?us-ascii?Q?lha5QBYwjwYEpsWLDJIW+Tsg1jZvh/FovvGfovV3Igo+9V7B69jTeFPAQMtu?=
 =?us-ascii?Q?BaM3D3u/NuAF5a0tyPMZIqlxf8EL8rCWLUV93TYG79KxWc5IF2Av6RMVYJOs?=
 =?us-ascii?Q?KFxyEK7LCs2VdMj1oKjnSBfbqSYHqam4UU+YKLCc2JZSg/HE7P0IEj9l1+U6?=
 =?us-ascii?Q?ZVG8CF6UClb4WFL7Tn4FhLRf3iTrYYP2O7b7do48LL6Ig2gyA3nTVnJZZwd3?=
 =?us-ascii?Q?bHH28kopqTN+yRhDSjCO0fRGgR0wdX6Ar7PGOjYz1uuLoQ8NzA/8wvtl4ZAi?=
 =?us-ascii?Q?g1zqdS5LZIweZAFGaW1zjBFa6ahxNHBjDno2Ecysm6m8iyRQfNbHD1178rWu?=
 =?us-ascii?Q?WRecM5Iadp1uTqFhl0OMpPtdp7j1ZUedD4RsNruuWw6VLv5rwgLbelUeyScq?=
 =?us-ascii?Q?UwCMXpPoszqbnQDk+mghnuVibjb0tplHmcxfa2TsqdYwiNdkvS4AZhcaVu9k?=
 =?us-ascii?Q?WGl5pEUNq3kXaiu+2xzrqSltaeGqoH1rVN84c2+O+iqvYlk9TeZwSablAZM+?=
 =?us-ascii?Q?YSsUnpgVKX6k4/ARs/XTm8vEdYs7idFNqIwdDxfoCwvAYUbjmYvXSae76U40?=
 =?us-ascii?Q?nptpwY8GUhrkwKwTpf46D1zBkW0i17S7UVrMzBK3KxcqqCd9kCqo1TlF+ZFq?=
 =?us-ascii?Q?Ui56x27YOnBdf+zuJjnPM6ll5W23N6J8Ax8qO1ufanvwRUwTH7we/8cnWxJw?=
 =?us-ascii?Q?Inexdy/K1QdSTjqxVDacXG13RkHI/wKT/vjsDBta3kU3k/JVbUgm?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f38e818-1a02-49ff-48c0-08df5a1eef85
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 20:15:02.4803
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5H5DYPskMu3l4XFqgnBUZPSRul2Kna57G530bGl06+8ja/NqxFlBbQH8/vU9fg96MhSKlN4t2WzErkETCExL+QxqQOINGlX17PFHlz9XXthmsWoczhsOIIEVwnFhWtCr
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSMPR04MB11294

On Sun, Dec 13, 2026 at 01:21:26PM +0100, Felix Marti wrote:
> Bus removal holds busdevs_lock while it unregisters the netdev:
>
>   mctp_i3c_notify_bus_remove()            /* takes busdevs_lock */
>     mctp_i3c_bus_remove()
>       mctp_unregister_netdev()
>         mctp_i3c_ndo_uninit()
>           mctp_i3c_bus_free()
>             kthread_stop(mbus->tx_thread)
>
> If the TX thread has just taken an skb, it calls mctp_i3c_lookup(),
> which waits for busdevs_lock. kthread_stop() then waits for the TX
> thread forever, and bus removal hangs. Module unload, which goes
> through mctp_i3c_bus_remove_all(), has the same problem.
>
> Since commit a7c01fa93aeb ("signal: break out of wait loops on
> kthread_stop()"), kthread_stop() makes signal_pending() true for the
> thread being stopped. Take busdevs_lock in mctp_i3c_lookup() with
> mutex_lock_interruptible() and return NULL when interrupted. The caller
> already drops the packet when the lookup fails, and the TX loop then
> sees kthread_should_stop() and exits.
>
> busdevs_lock is shared by all buses, so a TX thread can still wait
> while another bus is being added or removed. Cross-bus serialization
> and the locking around IBI draining are unchanged by this patch.
>
> The hang was found during an AI-assisted code audit (GitHub Copilot),

Need this sentense, just descript problem itself.

> which also drafted this fix and the test module used below. I
> reproduced it in QEMU (ast2600-evb, PROVE_LOCKING) with an out-of-tree

Reproduce in QEMU ...

> module that registers a mock I3C controller. The module holds RTNL so
> that bus removal waits with busdevs_lock held, queues a packet, and
> then releases RTNL.

can simple write key part of your out-of-tree module C code.

Frank
> Without this patch, the hung task dump shows the TX
> thread waiting for busdevs_lock and the remover waiting in
> kthread_stop() while holding that mutex and RTNL. With it, all 25
> removals completed; the module did not count how many lookups were
> interrupted.
>
> Fixes: c8755b29b58e ("mctp i3c: MCTP I3C driver")
> Signed-off-by: Felix Marti <felixmarti@microsoft.com>
> ---
>  drivers/net/mctp/mctp-i3c.c | 9 +++++++--
>  1 file changed, 7 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/net/mctp/mctp-i3c.c b/drivers/net/mctp/mctp-i3c.c
> index f21ef8d82c30..f2ba4217c877 100644
> --- a/drivers/net/mctp/mctp-i3c.c
> +++ b/drivers/net/mctp/mctp-i3c.c
> @@ -344,13 +344,18 @@ static void mctp_i3c_remove(struct i3c_device *i3c)
>  	mutex_unlock(&busdevs_lock);
>  }
>
> -/* Returns the device for an address, with mi->lock held */
> +/* Returns the device for an address, with mi->lock held.
> + * Returns NULL if no device matches, or if kthread_stop() interrupts the
> + * wait for busdevs_lock. The bus removal path holds busdevs_lock while it
> + * stops this thread.
> + */
>  static struct mctp_i3c_device *
>  mctp_i3c_lookup(struct mctp_i3c_bus *mbus, u64 pid)
>  {
>  	struct mctp_i3c_device *mi = NULL, *ret = NULL;
>
> -	mutex_lock(&busdevs_lock);
> +	if (mutex_lock_interruptible(&busdevs_lock))
> +		return NULL;
>  	list_for_each_entry(mi, &mbus->devs, list)
>  		if (mi->pid == pid) {
>  			ret = mi;
>
> --
> Git-157)
>
