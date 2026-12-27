Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798394575;
	b=aadpD9XdqAP4+MpSLCpBm35er+Vw00sW1+qXUBlGRosRa9PR5NkZfO5nlsacIGNfDQTB
	 ti9EPt3HRxT6zWzUGS711eYqnZKNgVxVLoesWvbpGNHuwv7NZHNliNeczXHQU9K2YLjmP
	 Dh1VWB4gyEGvQaFHJHMcENUQ0NnkevmLlPahLVUawlG2nl/EO1U2Em1xqd1G9KVBYYEeI
	 hIX/ZEyf4KIA5iaWoisFIfhWd6n/rLB2eN3OX92zg7Cd18Jk0lTmr0Z+LjyzPVgNyUemW
	 2qO3K5ilQgPIdqVEn8/ue2yf0I8U4BTWdMHO+VRKRtDtWXt9il3vvVp57f4ztPgCsgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798394575;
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
	bh=9nCNrIPgYzpd++El35rUh/+FxCsnr5/2hsLtjq/ifX4=;
	b=CTLak6rlAoCGIg1eu9W1Ubn9HxQ1F0pEbYWIgBepnxdponSVv919Viy4Go8lq4+ga87g
	 HdcT64+x7yJyME8KI5e0Hm14wIbnklz3obpamgFqy/tUH5rYzUiGh9CZ7pr0riFA88UMW
	 FmWNvagp8HQAkzZWP8dy7w6v59yJUvDRExFP3uN/wGGCHk+2ZPSOoOwm5oBNe5s7P8cwe
	 ZSpe+9y+RaBYyAawv4ht+xUJ0SSnVVmj4U4YY2qtklqI5jJSdo5hOK1aaRZhrgMARp9R4
	 pYdZuZ4ubXDaJ1bsd4bU+jHw2zH4PdLZCYkszeVSDbg98lowISPwxEw8u4SfpBQUeZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NqQ++QvP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.58
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012058.outbound.protection.outlook.com [40.107.200.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22005606A31A;
	Sun, 27 Dec 2026 18:02:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22005606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NqQ++QvP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QzGcVuDhxMCUwPxPSJcO7yP1zSlr03YYR3/vovEhiTV62hMBEAXCYJeNncIS+BlP1/hcTU86d5lngkQUrxJIjwSNT1aCtTMGshG7S7aRmy2vQjWuGfo0KMxJ1f59t3kiiuqMu7ucWES/zbHPCpAwCEOQiQRRfpA9DfzVTPSJYgwfzXYvJfAA0HFHxPctfffTrWrclS4sP1khsTOv7zbFaT8hugbkBAivgM6Y3sv4KiHFkrPqS3si8fFFL+iG+eXeg7NlUsftVTuZ0OBwp4Mx0gsJto68XaMSVD5H9tvDR/nq8VPoS1QStgdFeGn0qDBWJweRgZjR+hWIN0EUsdfmJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9nCNrIPgYzpd++El35rUh/+FxCsnr5/2hsLtjq/ifX4=;
 b=s7X7HRh/P1VqG2q+p19CRVQfDDhpyOGBd+V/G2sb4pq/3UQlFRtKx6IiBwXw9sn8YEKj9q9t7qQtTq4+CZgUPv/QO6RZzATM6XHke2yLSKWihyzQy4zjp37B6Cycu0689xgc2IvHOkDsL1Nu6xHLN7d2awHalaiJWmzPI2qpRNeUmDqLiCv2NRLJq8VNxLIQSf6V4Ksa5A/wpS/wT33OgJf1lQm/XN2nh1ed4+LZLn81aa0uSqWWDAFl4NJCU5JYuCp6jEBxWVvl9LEb5NYHJvqrdetybnEbPE7r6j5O68qewpNmsSeFe7lZIdBhUhVMaKs1MVb56BbwfSuKaaXQLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9nCNrIPgYzpd++El35rUh/+FxCsnr5/2hsLtjq/ifX4=;
 b=NqQ++QvPtRTeVSmjA0PrnncXBxzMlX3u1q7iMTkMi3BDJqTl5q0cIJmg/Xt+Fls74lIRgtdtv10xVnn0BaPEtUC1okBkp/q/Qei+/X0HzbXtGlUKy72NbBXxcCrkWTmKTPJooihq4Ou/fwkdPcb8pOFjcMgCG1rw2e44C7iup2OyTmv8D6kvHZj2cFMWMzVmC7w+9LO3rC0k4zpfXBXmhOh4Oed3H7JqqNZWWCQN9Deapw5ETVFXrOdiXqndYZG6SnScUfxK1Lepp/DVNMVnNfekK8Ev6WddSu07zF1kGSDw9CP1+P3cDZlPusUYtSQGSEtv8r3tRYphrWxBc7M1Xw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by MW6PR12MB8915.namprd12.prod.outlook.com (2603:10b6:303:23e::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sun, 27 Dec
 2026 18:02:51 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0755.013; Sun, 27 Dec 2026
 18:02:51 +0000
Date: Sun, 27 Dec 2026 20:02:43 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Ralf Lici <ralf@mandelbit.com>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, linux-kernel@vger.kernel.org,
	Antonio Quartulli <antonio@mandelbit.com>,
	Andrea Mayer <andrea.mayer@uniroma2.it>
Subject: Re: [PATCH net-next 2/4] ipv6: take the netns of a nexthop-object
 dst from its ops
Message-ID: <20261227180243.GA35815@shredder>
References: <cover.1797513940.git.ralf@mandelbit.com>
 <06beff525a923468fbcb7594b0a0ccfdc14a7c0a.1797513940.git.ralf@mandelbit.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <06beff525a923468fbcb7594b0a0ccfdc14a7c0a.1797513940.git.ralf@mandelbit.com>
X-ClientProxiedBy: TL0P290CA0005.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::16) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|MW6PR12MB8915:EE_
X-MS-Office365-Filtering-Correlation-Id: 65f97977-e703-440e-6783-08df64439f61
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|261223233116899003|22082099003|18002099003|10067099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	7UFm546tWcIhot3nIf7T87/8g0N3pU7kMzUHlIlALK2t3Sa671KpHrott94UsKfzX5GtqY6ag2B0JZoA3CqiIyUUCLLcAQG6AzlWpvMZAubQqzPk2Fp0R6erYwF0260mFuOIwt72VTZQ/QMoWFewyHlE0uGFqbyN0uWBJ024sZbelcSZzrRYrJLInuPY2lo0/zn6YKNui0legW9ddE3n1I6Zrf1QRwKSSW22wHVq07KhZx7oO8h9q8reLarFDsk+h/A6bqxIfG15t3l4e5MF/oESO+VjLiSsrh5TAtk7cYN7X3c1N3lSuBq29Yz13X6uw2jWHOUseV43Gg9Pa7apynLG2s6EOuKFwgFbBcci9mCSK1w/4G6vhzhJTJayJOYwSo4F36c2in5pnKut25M+ALwEUxqtoZVjuTNSNrSx4oG2gO+L3hnQm9oewBjfYiUsyZ5T+DibrEpFnM31/IkmJmaQU56+Od6FUr0BCQpR88ozQ7k7Z+l8V/Z7XjbI6FN0Vjyge93U5+8RCh7Ftc+M1c2cXMIMzCtbouJuA+3Dg9tIskqwfQszGYgjtYaJXO1WjSh3TfcHISRibPiKDfo79KnULYzCGSGR/06UhWSkqsK2g/lGq1lU6LZah0vyAFISqogN0Y9WQBXtvvQEb+svRxiU3tbWZWO6QauMxxebV5A=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?fk4VRL1GxKH5CKT4EGm3Livb6l+1eH+U4x8dsZ4esUilGQx0zvO9W6hWzM9U?=
 =?us-ascii?Q?Z3xus1UAKjvJuGM5STO9PR6IKejEc6P8LlehFtlTB8EFy0IkLh+hip+V0i5e?=
 =?us-ascii?Q?wb99pEWOXWybSwj1nA4NmzLHUPyilE4fprCzOPE5Q2L3gd5whpWW96D8egCZ?=
 =?us-ascii?Q?9xIOWMhwaQ5jNt48FUt6nB5dBuCjpPVO7EsGpSBHQsMbl2kkE4LpPKDdTDbn?=
 =?us-ascii?Q?PXVGRjgfnfdb4ejqI4faraa1e2TtetqJ+k79OcUp01fxZQM1vv5CfVZQSTTT?=
 =?us-ascii?Q?A6XWY2jr0Ds1NBSG0F4IRw2CIb8SIdsdxR5XbTzCaOYWhRc0kW/hprWZg4lt?=
 =?us-ascii?Q?zg0ZSLfvr6xDcRjjxr1o1Uw31/Yb2+Ayv/BkMvdAJBkL6ZQUDzKgpjbBitBh?=
 =?us-ascii?Q?XSzWCJ/gUJ+pNqLRdVgSWbS07WlkkX8RySfNKc8QMoDFvoA3hxxS8HFWD8Dq?=
 =?us-ascii?Q?msa9mzZUI4t+H38yPJucmcYY4DiGwjlugMw3obzSmg8y/oXtG2SaMFEQIfSB?=
 =?us-ascii?Q?9/bVkyOfkd8PtCXbZPKRjPXgUERpHWvgELgdqdYAeabPejiCNc4XC2s8j9E6?=
 =?us-ascii?Q?2SEi2+9rNRxbRxgc3ENtUsYLEyoEuYEzfcnKXaKFyxApcFTjsk89/zexcNbQ?=
 =?us-ascii?Q?SMyTry6cY7ZLq0DNNqhZ+62vH0SeVpVlC3PCVZs7TaJhtxwGIVOt67cMzJ8u?=
 =?us-ascii?Q?u7FmXHMbEnvh2Z7g0SH9gOIu6lCde4H68pWr+ECWSGlgSlwPE4CzcKprgKN0?=
 =?us-ascii?Q?OMrOzYg5KuDU8tXzQ2Dc+XMEdqjgUuYMgyoHR9ClUckqL9G6LZ3zcJA2+ZUQ?=
 =?us-ascii?Q?KSQvdcNGy8h8qw9RqwTZwM7kVjKTF/BQFqMbmLD3uq9JUSHOT502Y//KRGbE?=
 =?us-ascii?Q?24gcBXRWvUVb0i6ncPnzwdAOIUq60wBrIPd6fNXhZTSWIBZ2GtcPQKw36l7W?=
 =?us-ascii?Q?MAzALANytQc44OOzKUVe/EbZ84JYOhOoE3f7pE9kLKzWycS9DtHLS2PfnQ4V?=
 =?us-ascii?Q?OA07ZWOFkd9+5PiIACLMmXWQmAjJdrC6880Ahbos8L1R15GI55HkIydiO8Us?=
 =?us-ascii?Q?IuhtOr+1nVhBZ91Z29Z8mnMcRmVldKVIbmHZTTBhUyp5GqMq6zZly5Fae7fu?=
 =?us-ascii?Q?4m9uzEjoUN1xqUKzRaB8n43ODZpfC+sSNtEwV6RvRfZQhaY0c8E/ZECXUeE7?=
 =?us-ascii?Q?HMocqiB64gR32JVoYlymuX4F//lKPBW2b51C8LzYDMQmZbzymFjAuxzZRsNx?=
 =?us-ascii?Q?ddE51hg9PZqA3g0vXNXYIBK4EeD834AVT//1dnOcfOIC9q2lwutNjz8fg52v?=
 =?us-ascii?Q?PDKf9GOV0Wv27lu0vPZ4UgcTK3eo8VOD/NoxwwXQUZzcRhdXJEgB0P5J+2Lt?=
 =?us-ascii?Q?WyVNJ7ov0pY368/J/2NkEv4nZHEnR3XHYkRQyMnUCctieWS3s56+nGe/qpeE?=
 =?us-ascii?Q?JcHoEC62g3SFPcUX/V1oGFJOitdK2tcJE+Jx3A2Ppon1NCByGkZHptyc28ki?=
 =?us-ascii?Q?BNBkfH6uxoRO91Mv6seASy/iewIrCJdWYuT7mavL2bVwibMYLxOez5UdEMD2?=
 =?us-ascii?Q?HiC43/DQLoxacz3grG7bH8pvPTpsVj/wJo4YGHNqth21EVQHUtGL99xRATeq?=
 =?us-ascii?Q?nFklKCgCGyRkVXg5vGlCZxQ+QB86HfgpzmDE+D+qNA/eX9V4kfCL14qyRkbU?=
 =?us-ascii?Q?exXFml0VrFbT25rzGdavB0PUnYUVpafI8ri3IcqDdqlvk2UQ2w0hB8bcuYTN?=
 =?us-ascii?Q?asZ0q7uGkg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 65f97977-e703-440e-6783-08df64439f61
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Dec 2026 18:02:51.0336
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 75pu6msTan2iwttVKmerGx4UiR8D8AcIsHjfzhFW1/ZnJ9vJ994QDMYB1zu1Eg0+/w2pfwT+W/q2Q4CU7edJgA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB8915

On Thu, Dec 17, 2026 at 02:47:24PM +0100, Ralf Lici wrote:
> +/* Return the netns the dst was allocated in, which owns the fib6 table of
> + * its route. Exceptions are accounted to it, ip6_link_failure() advances its
> + * generation and rt6_is_valid() checks nexthop-object dsts against it.
> + * Unlike dev_net(dst->dev), it does not change when the device moves to
> + * another netns or when dst_dev_put() points the dst to blackhole_netdev.
> + *
> + * Only valid for dsts allocated with the ops of a netns: those of
> + * ip6_blackhole_route() use the global ip6_dst_blackhole_ops, but have
> + * neither a route nor a sernum, so no caller gets one.
> + */
> +static struct net *rt6_exception_net(const struct rt6_info *rt)
> +{
> +	return container_of(rt->dst.ops, struct net, ipv6.ip6_dst_ops);
> +}

Assuming we go with my suggestion regarding the validation of exception
/ uncached dst entries, we would need to use this helper in
rt6_get_cookie(). Might make sense to move the helper to
include/net/ip6_fib.h and use a more generic name (e.g., rt6_dst_net()).
It will need IS_ENABLED(CONFIG_IPV6).
