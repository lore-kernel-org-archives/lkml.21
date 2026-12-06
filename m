Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796571151;
	b=zTc/75byaBEPFq5Uw4lgQL/SbAdU6biT9P0f2vjKFisWSMcYE5A5A8Xi5UrqGlQv9G19
	 YcIN5nikAfGyhKQDEG3GOhQkYHbqGCnaht0QAOashL9dxlIp7/6/w4oTSva4hhYk8SX1o
	 PN21R6NX1k8guEUE2+rFBNl6aTRomLsMeIO+FpVi9eT2BJgl0Iqp9GMQRLzm0lNbWImLj
	 AsqgkFVLfhRY4zX0jplUpn0LuhckiiBFt4jIHDNJ31OWy4fF6NRVdwt9YDzaTW5ctxWdX
	 LO/QPxATGenFuRwOqKnaBwo6EcRsioUnnCpldZs56Kbu8GebwqVIkT/YiJhWvLSWTkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796571151;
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
	bh=dy60PxxoAvWBCvLpX2Isu+aWUt9bYzTVM84nbjXWuuA=;
	b=lpnNxG6KOsEnxKEE1jBrjyAJQFw38FHDdve6pKVZ4kXQg1GukLs5DUrtBCGLl8dVbqBE
	 areiBIKUVy5Y4ccuO0Bq71LBoDMztwhBylJ15ee5l+DjnwKEE0PDFHroaI5HcaeFrh5nS
	 oZkw2J+wZzwRpunqgdTpHkdsXhstENCLz9C1kSgUiuIoyGqYPvTU6hJudbAVlIFR4gcVa
	 vM+lPWvocOmukVDE9MNuYWxL5WDyZ/EsdtpzwfTukrypLs3LnAt4AOcZ85bc5YtrjMWPV
	 uOxRocjW1XX3V5HocuoDQ0WlOgedpFczeAc8eTr9yea7QvQ054UvQa8WlCt0T2JbrkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EW1Cp+Yd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.66
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011066.outbound.protection.outlook.com [52.101.57.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1172A606A321;
	Sun,  6 Dec 2026 15:32:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1172A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EW1Cp+Yd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iFXQieqXXqwVNcDLTaa7y27F0WMLHfc06xTznUXiedXyO/cYRBpLdTMKajwmzgWj7tzAugK9FQjSZENhXefsi5A0rJ3jlFeYDSfkg8v5XeriYhYOhJvmGRfV3f4Ci7ildXeaquR74ll7G8cqx6zn3qTgrRPgtekY5kfo+U/d4+GJuJjoFzbyhscEq84/k5R1jgASGr8b9oSjAkFrwW73d+jtnUgufJZEZa0nvfOoR02CRTPQndEnxXlFfDTZJzeHPqTPHD7orR+G9pwMrc235YM5Cp+t3M6o7tETBgKnJkFOM803UjalLS3RaHe3ZWuwkgeWYA3Xz3td/LWj029YlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dy60PxxoAvWBCvLpX2Isu+aWUt9bYzTVM84nbjXWuuA=;
 b=KFE89LeTZ1rzCp9JMWLxWNRN1b9J+6DRM5M7AQIBEr9ylkRdp/iI5Resn4OMcND+gCjUY0JEFBH097n8iZPkqJ00X0RMtfvFuXOwQEjXk8pFzZfl7R1QC5dbETaJH6nfxpu7cxhaBtdwKne3g/R8Skf+uDwcmbsaHD5plBn93FyC8NdtRxQOYLl/JyoxIIOGsUhRNRCW0aSLdDWI/lQtuxbW6YtHgClkGOgFXIi3ImUPy8UbojYC2VtRfW031RmF0z5uPoljLzluGIydi25cEOYWZ7At1sWFLkxrF833fzbNOpZGrRVBdQyWyGSYsIVQbTLZ4/ktn9Q4vL92jThgcw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dy60PxxoAvWBCvLpX2Isu+aWUt9bYzTVM84nbjXWuuA=;
 b=EW1Cp+YdMqKge7Ft0cXIUdu2pMK+L0YvxpmKTy1A2yeYY81OAZsOgIRKubcKIzfbDVox0e9oFgmZgOga6ezosDyFC9RdcbPa75vJqJg6y0dHF8eEMMm2JTm9oN7eM2JkkINNgQDzeVpedv5vy+YSyU9oMQEmxw/l3L9RzjMefTZ3t875PQLO+IDxjvFbMqizZDl+VwjFCgRdHWnzDxflSgJCYzTzA4nPsTexlV12o/3dW6M5/WtVD2p2t7j1fuzN50rFJZzFCDf53ArxhBTqEUfJbHs4+jUFfoTxamEoXNLOq63Q3GdeRFy3r2Ip+yQ52B7M8BHXUTSvEN+C2JkW3g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by DS0PR12MB7876.namprd12.prod.outlook.com (2603:10b6:8:148::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 15:32:27 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Sun, 6 Dec 2026
 15:32:26 +0000
Date: Sun, 6 Dec 2026 17:32:16 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: james@jamessawyer.co.uk
Cc: David Ahern <dsahern@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Stefano Brivio <sbrivio@redhat.com>,
	Sabrina Dubroca <sd@queasysnail.net>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] ipv4: do not trust ICMP-locked PMTU while forwarding
Message-ID: <20261206153216.GA157583@shredder>
References: <20261203-ipv4-fwd-icmp-locked-pmtu-v1-1-e5f48573bbf0@jamessawyer.co.uk>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-ipv4-fwd-icmp-locked-pmtu-v1-1-e5f48573bbf0@jamessawyer.co.uk>
X-ClientProxiedBy: TL2P290CA0007.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:2::9)
 To LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|DS0PR12MB7876:EE_
X-MS-Office365-Filtering-Correlation-Id: 0785c30d-f4ff-43a4-09db-08df53ae2196
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|376014|23010399003|366016|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	qVm1xvUOxC6+aVlWtkZ9g4hymfzE9MEKc9kPUbD/zGozppejhs9M7ZNGPyqD9oGbWAbgBJ38Ev+4iCiP6nTHX++CFF6mMPWW5Jh2yGFEbPSjKZzpl6A9WWEt419qiSrXp5iCftNACQOEQRafRUWfdGxYTcg3GeMFJ2tiSrS2Yw1OlKkdowNz8vwXGU8NLJO/D0Z68JuJ1JxnxKP1gQ44Yn7B8qBPNCXMMoQPSMlR95v8lj+fEPBnnRqUAVLUooHXzgmklNiHGZDNR0op5/1doSCplQJyS1daIixO1EvAfUEjLMJzsOanCOd8H0N7txK8ELjhRE7Rbl9JiEAeC/+VxDwDfU822nW4+TCv4lyn2taZbB56gwLtZvNyU8ajBx0dVQQW0Tsc1iPSkcfhzOVmbxeHzQbjuEJYJ2gfmDeRGpHMOLn+WGTijb6pNpknfqYMIYJFzsD+f11Fi5pPWQNwI64/Q6b4lFhprC92P0rzVYvp1QUkPUsmvc+H7eesCRBFjeG70ayu9oa6nq8zHIWWmMsCkPkGwFkMgvHxMgRCb6b6LpBqdAMuP7ZjTg5D1WrBv+Xx3TSJm0ogKyUKeRa6VlcYpy/i4HmEiArb9vJw7hUAY3eprK74IrthazU7U74ATwQtwiXTLpC5RzwwONgXRJo3BgQwPgfGTFrRWQd4nN4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(23010399003)(366016)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?t5x812zomVovHS5QC2i85LTWuMM5R/+VepxENgUctFuto7bIsTYHo81gSHje?=
 =?us-ascii?Q?gaCMplFbupmJPP9b1pI509PMZQyFBiINOKeer1XkocJ5Z0496f+IpRI5U+k/?=
 =?us-ascii?Q?AwNwMWiYNaEaTi0A4sKuh9Lc9ElJwTFSZzuqQrJE8bCBIVHfKaFmTQtgu6iw?=
 =?us-ascii?Q?oI4HJEbUgnzd7Kh4zv9ITBvRN8CKGl6pNY3asq3ZIIWGmEHvC/dEv0FPmim2?=
 =?us-ascii?Q?FvWtT15qIHKwzuCxeKvCYeAFwfd7Es2TtJZI6HzBQLnTsXtB7xgPGpr7hVP0?=
 =?us-ascii?Q?4aqrImLYdP63VruWVMMiUeJ+M/eWbr8ZjfBX8yWkkeFcfDCSz2yVr7z3i6My?=
 =?us-ascii?Q?x0DQ6XXSX7bwU9HV6WXKunf2/WfClgmofUA7N+kw9Yngoc1QOMb9dHSrtNQW?=
 =?us-ascii?Q?2Ex1b+mxFeKFyrH96QiQxw1ZuKbqPKaFnda2gbEBujw7gDh4hq1AHXCPQUUj?=
 =?us-ascii?Q?EpVXlJfPLvYuwGFlLyy2hovgiMUvNiP7ZB5EkpEuQmNoKSiUDGv77ki81n+m?=
 =?us-ascii?Q?DIVEn9gxzoelyRfzTUndKL3dTnSF1NdfunwKuU8fivrgMm4ozVRzNq25i6St?=
 =?us-ascii?Q?tjK4AC1AzIQ/9GxBbRB6citm698eKco0gfQYtljreu7wFbfgLCpDcc0n/VoI?=
 =?us-ascii?Q?npCdgHN3t3xoxLWReRw/IBGc0jNB4pNWzutWTlqMgX2vwISZ1HXY8bdp2mTL?=
 =?us-ascii?Q?KCmIpsKDbL1fz7FFDoS0TLuJ/fjQY/fUqUPBGKAWB+QVWrAZ24+WgXBfel7Z?=
 =?us-ascii?Q?V/y/3BwITuWu9N/ofLd3iapPtMjxA1JPfJParWQSh2wjf6mheWqt61U6byYn?=
 =?us-ascii?Q?x/a70LQRhU9423J6a7aksTVhZL4XImV2gj83RQOA40TmjMjREivLGvc3rV9r?=
 =?us-ascii?Q?OGIIY4sAIozwrWqGElyrn/rnKZKv2j+ROtF39+QMbyYBH0YVZqRe6pnLQ4H1?=
 =?us-ascii?Q?pO5tBY4oT4IyJ7W3IUtb2V5+0G28wo5unP5NCJJSQxxEd6zq9w1u0Fw7L9lR?=
 =?us-ascii?Q?hAMXpJvaCs6CjgnTyGnWCRVutsXs6Z4ajKpfE3oLDygqTT13Cn5EGsL518Ka?=
 =?us-ascii?Q?FmONwkxFbrqYnxtjmzcIH8ALxAvCjWaH3yqpKmNLkYWBCn2jds+Gqn3zlHqD?=
 =?us-ascii?Q?9Z55TqRp/RCyqNO2okOjS+f7JTZIX3hj2PD3xU7lKxgazWBFVKXWee7qQEkq?=
 =?us-ascii?Q?XELhgS3EHpcGoOIBkr/NxgjXp4mKXBfNv7U3CUUO/Y6jZ6JuhmM0JA1eHxyQ?=
 =?us-ascii?Q?iA8faviy7OZQhv5velPqJxOC1tAbKGp7jC2iRBYL5G59ta0zYxzHu5Ll49vW?=
 =?us-ascii?Q?S/b9C8L2TL4oeJPG2sKNYM1OlfiNg/aM1pfQNJVY5lVLY9+VVSKFduKMz3yN?=
 =?us-ascii?Q?aqdb2NFigH3NSwweabhK2wUk4AVUEqOZ8xlB9Az6jdUYNPGadcBI6jpfcX+0?=
 =?us-ascii?Q?LQgO2dAAYjbrPR00n8pmSkQhXx7wTFeACRX1axOwYm9i+n8mHcTB7ECW9DHA?=
 =?us-ascii?Q?LbQGyBH0oOL1CWViDVDHFIcNdqVo4N16/bCdwD6/zvktY4ZMZ/UYjZW2wuHz?=
 =?us-ascii?Q?qPv8Ec6Q6SCEepWUXNPI7DaWMfgw/PJfIOkpVZgSkVXCH7451AFHLMCsJQLm?=
 =?us-ascii?Q?Ju8JeNbSV2fpKTtSNfd5k+ZYUrLsULCF6ya9VyK30GHvrMDI23aLU2VmgITO?=
 =?us-ascii?Q?OHjCwYlpHsxRDiSVfgZDhMzLuMgg95Gw5KkQf9lX5nRgRbY+?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0785c30d-f4ff-43a4-09db-08df53ae2196
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 15:32:26.4947
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hjJ9g9+7hIs6oxuAtZndgQDkauyVNEN/uKKUloVa6wX5LkIMA15idbME6fARARO+n9b8G25Wmx4gDsJl3MoWnA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7876

On Thu, Dec 03, 2026 at 11:59:01AM +0000, James Sawyer via B4 Relay wrote:
> From: James Sawyer <james@jamessawyer.co.uk>
> 
> Commit f87c10a8aa1e ("ipv4: introduce ip_dst_mtu_maybe_forward and
> protect forwarding path against pmtu spoofing") made the forwarding
> path ignore path MTUs learned from ICMP, because they can be forged,
> and only honour an MTU the administrator locked on the route.
> 
> Commit d52e5a7e7ca4 ("ipv4: lock mtu in fnhe when received PMTU <
> net.ipv4.route.min_pmtu") made ICMP-learned values below min_pmtu
> "locked" as well, so the host stops setting DF on its own packets, and
> switched ip_dst_mtu_maybe_forward() to ip_mtu_locked(). As a result the
> only learned PMTU that forwarding still trusts is a value below
> min_pmtu, which is the value an off-path attacker would pick.
> 
> One ICMP fragmentation-needed message sent to a router, quoting a UDP
> packet from the router to a destination D with an MTU below 552, makes
> the router clamp to 552 every DF packet it forwards to D, for 600 s,
> renewable. Hosts behind the router get frag-needed (mtu = 552) from
> their gateway, and DF traffic larger than that (for example QUIC, which
> needs 1200 bytes) to D fails; their TCP MSS to D drops to 500. No socket
> has to match the quoted packet: a quoted ICMP echo reply reaches
> ipv4_update_pmtu() through icmp_err(), and a quoted UDP packet does so
> through udp_err_update_exception().
> 
> While forwarding, trust only the administrative lock again, in both
> places the helper tests it; the 576-byte clamp for gateway routes
> further down must not apply to an ICMP-induced lock either. Local
> traffic keeps the 2018 behaviour (no DF on its own packets).
> 
> Reproduced on 7.0.0-43-generic (Ubuntu 26.04) with network namespaces:
> a NAT gateway with two inside hosts, an attacker that can reach only
> the gateway's public address and D, and UDP 1200-byte payloads with
> IP_PMTUDISC_DO and IP_PMTUDISC_PROBE from both inside hosts: 0 of 3
> delivered after one forged message with MTU 551 (3 runs); delivered
> after a forged MTU of 1000 (unlocked) and with net.ipv4.route.min_pmtu=68
> (the same value stored unlocked). Quoting an echo reply instead of UDP
> gave the same result. The same worked from an inside host against a
> gateway whose input policy trusts its LAN. An independent reproduction
> on a second VM with separately written scripts matched every case.
> 
> Tested on v7.4-rc1 in QEMU with the same setup: unpatched, one forged
> MTU 551 left 0 of 3 DF datagrams delivered from each inside host; with
> this patch the exception is still stored ("mtu lock 552") but forwarded
> traffic is unaffected (3 of 3, ping -M do 1400 passes), and the
> router's own output still honours the stored PMTU. Built with W=1
> (ip_forward.o, ip_output.o) without warnings.
> 
> The netfilter flowtable uses the same helper and is covered by this
> change. IPVS (dst_mtu() in ip_vs_xmit.c) and ipmr have their own MTU
> logic and are not changed here. A reproducer is available on request.
> 
> This issue was found and the fix written with AI assistance.
> 
> Fixes: d52e5a7e7ca4 ("ipv4: lock mtu in fnhe when received PMTU < net.ipv4.route.min_pmtu")
> Signed-off-by: James Sawyer <james@jamessawyer.co.uk>

Reviewed-by: Ido Schimmel <idosch@nvidia.com>
