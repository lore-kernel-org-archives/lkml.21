Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797250760;
	b=hKmcEQjD7JOZgHC1AUMpMUTjrgV5Jy3i7NmLmzkss6u0+GEz2njEWGCh9bgz73IRFBaQ
	 GRooOEgw0rpu1opbXYu0hL0u2nJbIxrv6kR/yZe2xMbDJDmGJH9AY1g7h0VF6OkmmVRKx
	 36ywNvxH7iDwVivZzC9YYXhkBiceaphjoSxSvE98V4DUeUgZj9fPC4slxE7xkW0yKUAk5
	 NBdslcioWu34Qx1FpyAUZH164Mj8mL6OiEvoRCcyAFksq91VR5SsPSc01qHXacPxM6fgz
	 FchUI/XQWpE05qiqu9N5TEzeMxuxED0wmdsbYV0/lANY2Iq+SqUIcp4plZV7V8sJ52A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250760;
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
	bh=Navhh90/uU9Vv15Gv8N9mmYfgMbWQp6ONafkV1QjuF8=;
	b=LHM/ii6KP8HaeeSde0ciFzKXoUdgkKWtTgvsy8tuH2sbyh1UonjptCLduzU7zCWfAre/
	 VwjxiQSxJifFgKlUWnm/JB0GuK4rx9bkRCQo1KsSrqqJX2oN5KgDRE0msjI/xEuyAN4Tz
	 IAQioLvlBm9sK+MA3IW+1eeJ1Hl3fqqh5t83tKiGLLGZ2k6b3MqxfthC7uqMH2PvhAMLH
	 KA/mZ6J6iavPIGimnFIZeNcq/mxJRbHOvGk8qUTpdGXgoqI0BYJqoK3ieX4bqPZqsbClL
	 laXeN1vOYVpP4RK5RE2N9ZNfaWykZWjxVZiIspEuk+wimk7ONh9/LOizvWiJQ0Npm0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=eylp1j4w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.31
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010031.outbound.protection.outlook.com [40.93.198.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08DB6606A31D;
	Mon, 14 Dec 2026 12:19:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08DB6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=eylp1j4w
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UdzaLs+0vVPGSbCFUnF5rxc4YiLv9t7etP/P2CEI1Of95BMjiTSTL5F/dXXlFQn/UeVTQjC0ORgVwu/2vwBq9rfOAMiLFyDMHJzFFZPlFMRgrlMr6BYxJBrwrnEaPt1RBCwXJ8C5uW2xhpzNhGihMchhc08Defo0PX5+72F6SRcl7YFW1fP+ejYLcTZCzzbS1KBtGuVrpSukM15QESRwQgxl801yGoY0437Gwff4eVVmKPIq9U5VmQaLinn1owXBdI/R9DpZ2XQ4UctKvdsye5rzqoAwMtgMDzxH6hfbx8u6wiq+KFaS162wFZXm2ZrkuNdqsgme/SX9upyhOhhACA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Navhh90/uU9Vv15Gv8N9mmYfgMbWQp6ONafkV1QjuF8=;
 b=sLCJlHch7p9hGUWS2Lu5tcOIhHvQaUCQ12iqqlFZBDY3ZW7WBiKa6I1V8EUErDsJUR/yg63IiIo8mdGvT8mxQPfnbnps3s3G62sstwWOfQBVjLWyrn3GdmgO2j0yBMK2yCGc/AJho3jTXzum7BoHhZxjJpfrA/snmXwxazP92UokywDp4tZLCPtNgxLRX2xoh5n8jbP5DgI3eZ5486EHDEhH052XU9ph6d5WADM0fR7R3sf99OC4UH2wcmYPgdVY+xSokO43gI/YRnOImzbOmks1dRWo4Xm/DtE2oE9KFQv9SwzAxHCpzidQxpcsvpNlx4iQOKkA8nWbLTrslaNavQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Navhh90/uU9Vv15Gv8N9mmYfgMbWQp6ONafkV1QjuF8=;
 b=eylp1j4w/w10D3hlBPc0FzBmWohrybg7dR2mpOtRw5iwvenpxG8WDGZ8bSpnS7RrxSwGY4Z3vTDsJFbYnhLcc6SLADZ57Ipm0YLHyO3yKlw7ZYQqzVQvQazLbXiJf/KI/j46JUsrJ2Jz4bKqedC19KAcw/VvX86dhgt6+e+GFn4sc/qNabU9GChH0GKUxUTUY8/HQsrDW8R1xy5I8T0c5L1Bj7OaPp4Ai0/rciZY2iXdrHfZjI5n+0HJATwVfZDjuyMtsY+gdqJI9JbneiX/jPh9UytzVHyDxsenMMaprYAeoUOYLoHwXXIV6Nwvnl4y4vQqQns24dnEogJmoLWU+w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by BL1PR12MB5993.namprd12.prod.outlook.com (2603:10b6:208:399::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 12:19:15 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 12:19:15 +0000
Date: Mon, 14 Dec 2026 14:19:08 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Ralf Lici <ralf@mandelbit.com>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, linux-kernel@vger.kernel.org,
	Antonio Quartulli <antonio@mandelbit.com>,
	David Ahern <dahern@nvidia.com>,
	Andrea Mayer <andrea.mayer@uniroma2.it>
Subject: Re: [PATCH net-next v3 0/4] ipv6: move superseded pcpu dsts to the
 uncached list
Message-ID: <20261214121908.GB1131791@shredder>
References: <cover.1796977900.git.ralf@mandelbit.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1796977900.git.ralf@mandelbit.com>
X-ClientProxiedBy: TL2P290CA0029.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::19) To LV8PR12MB9407.namprd12.prod.outlook.com
 (2603:10b6:408:1f9::13)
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|BL1PR12MB5993:EE_
X-MS-Office365-Filtering-Correlation-Id: ea425224-ee4a-4c47-03ec-08df59dc7866
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|56012099006|11063799006|18002099003|22082099003|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ATFxOeafO/L9eYzTXWQuxRHpnbnvrVULi8FufDnVWBDfPCDWjIUmyP+C0rtkMKIHy2tpojADhAEzZtMopzB+vvEB5LTmNnsasnh+X+f8jv87SNOGlf2NrPvWTyjh3A1v7uwYLz2+JNsIAtoZnnHWB4RfPNriqgytVztHruoYrXnmSytNyVYlLzaiQ9HwagJc1yfB3wuZ4W86hOe7fDoOiEJC8THv2HZvYnNa8Tm6wOLOFXm0Fvc0upXKx4+N4BLZPP5Sgp5AaUUTe3dnRBzehCIr4R3sK/983LUPy/j9kYsqi/PQKItpkiK+CGEIhRJ9LltGhTt7YaiJl1eYHOrcosXOS7yX7v5WA8L3hOXrrUhwbGqJcp9Nap9uFjBA3UTF4z4S6104In7MtY1JPfk8snhQY2WnpvaRAQr6L7XhJm6KbevaCqRtdCP/ac63lKiGTVkpVOVxzotGkR3ZWY/ZcgnMXSQPhIUgfs+wOc+c7qdW7uCReXTU2Z3PES0nOTQimelECqKViFDzC1PoBJRXe62vsal43L+Pu1BjqpaMdBDAQjJ8k6erfMzGBBi/9I0qv2fDWY9TX87c3M5j9X3KRNR0Xwcxlo85p/V3qgpG0iQY0+jgoXxGuAFIPs9JmHIRbGhVmq9W6tQ2IDaxCCjZleprBEHGRU0V7+JxBStTXZY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(56012099006)(11063799006)(18002099003)(22082099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?LXzxdj8RpGrvcpL5JJ2QnsVLigBGKbtfayZYjJNRrjCKQy0SiVOLG8U99aLC?=
 =?us-ascii?Q?iYw+cjmrcxKR4EyXpCGm+4sUpE7b3Z2Kjcim/NPLDND0ASyHTJlZtgHPmRXW?=
 =?us-ascii?Q?rhJrbF7tZgJVHLFxg4y+OWg8QTPPWWEokh3gj/OZ3zfkg8ypuyK/lE3cxgCp?=
 =?us-ascii?Q?F/BS5slmCA0/LANikw1STbENkJ2mly2Q8C3+633UYE1UK30sGpkP9Ww2iHHp?=
 =?us-ascii?Q?i8GS1fHm0C1b1zTzXXiPTZpVQP0OxRBSC0BbRWn6+Ysur6o5ZV3qpRg0Zy88?=
 =?us-ascii?Q?0MFwm/dbUl8qEMS4xh77wdxrLiVt86NS+f5fDYX5eK73yTJ5wsTkvauTjlc9?=
 =?us-ascii?Q?2yeixTekKYzhLfPHOM0LyiOeWsVmRGMSOnI6hv0izacw6/fEAyUd3+Wf3Fpp?=
 =?us-ascii?Q?O5ViSIRtW/0ux1JN18zb1Aj7wI2kPn3OflXSkLHUOx2HxcFOj6wpt/jm4IqH?=
 =?us-ascii?Q?QABt+/IYAUl1fsPRJNDnV0kL0aq4EsO6V3NMg3sniFI1keCisCD4m92iCY/b?=
 =?us-ascii?Q?5xRv/l9bHNestObMRNwEeCBIz6VBMxZ+8F/giibkL+qZPMKxlTCtqfmQiWsH?=
 =?us-ascii?Q?2h7EPZLoM8RqGJ+eppy38cMSaeEYgHjMzLyhfTpd3Tvwt5FNdmtzden/Nb9K?=
 =?us-ascii?Q?hIY856mdkg5mjIQYWSoOoxCnMJtMnQMAJom0Iark3RCh/13Fh2UZMnIQ2Dod?=
 =?us-ascii?Q?2QT1N0yS9jOSbtMHe85fno3WnjKgThKKISAPCg3lZBdDvTuDPTMdUgEUlpot?=
 =?us-ascii?Q?6rhjW6i+kIf/ZJmQzGqD3UmHb5X2TyTy9uz/uzppdeqyghGmN219VZasKlj+?=
 =?us-ascii?Q?H+kgCnxZka5JXTT4bfixjpfBWI8QRZe80zG7mNXILxjsba7Xfxz50yF0WWmj?=
 =?us-ascii?Q?R84spuvc4KHuvhowh1DfcxnRGd70CvyYz28bA6h7qO9K1YgMC9cNyAAFR93C?=
 =?us-ascii?Q?6smJj/kH2rAxB/8LSgaMusPSF4G0VVL+p252JhgX089/FHzwC0KkwNJcPmTS?=
 =?us-ascii?Q?auYoeaaOaBXP6R8rRjnDsOhbafuDU3Z4ughmpwUiZXdPrBzQm1yzet6oBrpI?=
 =?us-ascii?Q?sSYI1eTUBJI+SQxveuX9PV7IQfw4cNqu5GvNyihrHsjYzOWrmAw2Bkfm/tW4?=
 =?us-ascii?Q?e5Od5X4RcMFRtR+iD4MMowwzaxILqe8FO00ZR/CgFPKNJrtHWzJyL6RKZTwF?=
 =?us-ascii?Q?aw1MQksBLzahOIeSfdUfqeP7u6z2Sbvuhebta5hN6rnEmY+Y81e8HbdK6xJQ?=
 =?us-ascii?Q?kdMAaVCYgaA7Fo0nuTZ4rpiAD9U0gXW9eUwAEyuhPnSLtlwkyLqv1O/NqUwt?=
 =?us-ascii?Q?ydXp1GETBOHugy0VLrR5zT36jHfJYod5UnnW52xYD0L6PNSzMxLDYf5WhgDM?=
 =?us-ascii?Q?DGaFOFlC9nQbL9cdJmD4MDKyjrcZRshOvQWUSlKMeNb8EkNjLThdquYtzrkj?=
 =?us-ascii?Q?GxOTKmmDSk3cERxqv/zG7Irtrtp0s3Y0T+0KEj5SihAvJrUAX7/xlAYeipJI?=
 =?us-ascii?Q?8Ec9epo6NM9ynwRrmyie4GKVrLOxfPxYNRN9df/1KzqaO8HN/lllhTl2Yw5+?=
 =?us-ascii?Q?W7eNR1d5GR5lZPduqlwbl+ZDxD4WtqRQ+fR27BIYMBQi0SLul6dOPDgXT/f0?=
 =?us-ascii?Q?a+CS0UGczm91lrFErmZycoE7bZj6Fm5knlXyLWftdNmVQhW5py0PJHAIzGHd?=
 =?us-ascii?Q?poygF9Z1NmHbJ8wrS/9X6NrTN9asumZ7fbl5QhOvc98nEyH2?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ea425224-ee4a-4c47-03ec-08df59dc7866
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:19:15.8454
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AdYVDfi5JCielYnQhr1FVpLLC6jP15TqwKDiC8GQ6rD5aBhT+6e6Rr+0P8XSU5QEVcBPw1nwdL5S4KCPE6l1YQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5993

On Fri, Dec 11, 2026 at 10:37:40AM +0100, Ralf Lici wrote:
> Hi,
> 
> When rt6_get_pcpu_route finds that the per-CPU dst of a route using a
> nexthop object is stale, it calls dst_dev_put on it, so the packets of
> holders that have not checked it again yet are dropped. IPv4 fixed the
> same problem by putting such routes on the uncached list in commits
> 5018c59607a5 ("ipv4: fix race condition between route lookup and
> invalidation") and ae89f2724db1 ("ipv4: route: don't blackhole in-use
> routes when retiring fnhe routes").
> 
> In IPv6, membership in the uncached list also tells the callers of
> RT6_LOOKUP_F_DST_NOREF lookups whether they own a reference, so patch 1
> bases the ownership on the flag alone, as Ido suggested [1]. Patch 2
> validates nexthop-object dsts under RCU and rejects them once their
> route is gone, which also covers a stale dst flushed from the uncached
> list, and lets the lookup replace such a dst in its slot. Patch 3 makes
> dst_destroy release the route at the end of an xfrm bundle after a
> grace period, so that a lookup without a reference cannot lose a route
> that a table released right away. Patch 4, from David's series [2], then
> puts the stale dst on the uncached list.
> 
> These are needed by the respin of "ipv6: tie dst validation to the
> lookup that returned the dst" [3], which replaces the per-CPU dsts of
> all routes this way.

Reviewed-by: Ido Schimmel <idosch@nvidia.com>
