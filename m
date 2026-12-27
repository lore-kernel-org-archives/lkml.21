Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798394708;
	b=YazeE1+9zwQiB5Yf5Ql5mVYOifkxS0f9Lvkx0UwWqSEuAwATRIdMvJaI1m9+Cd3kzBV7
	 IhTn0NUUiranvsZT4l36Ab80ltNH1XpJHXpuVYvIMDn82yOWAP9T5bDN27ZesFybUXJXD
	 oygQq84UAiJMcha3CendHeZcF0hjT6pbsf9WZPyNTwVyIl6/Y0v2765sd6oYC2MKFaSbM
	 wqWVfwbDlO2e8D4sQ5UMAXvrb6yU8YtLxB0E2waRfZFBlZQ693UqkBH4nodJ1ho8wDiLx
	 OCxNWEIFSknuriuwxvxANTR6OEJWEjzXndnXQvDCirq1rIDPXj6UeLlmsrA/lCfKkHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798394708;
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
	bh=9ZnQln49PfKNzZumclMVfs2eua7oB/9GDbyXNOEWrKc=;
	b=SMmaKmz9cWdUJUcQbKwbpz/XERg87bupGfR9HQvkTplb39Xdne8Xz/ZXnLjTIXrYuU+h
	 iZIy90yLDHW+PMx3CpVy2Kn0EjVh7l1ceXVI83OfisD7xQCb3+/1Qt/jtbSlM6yPQurf3
	 8+OCCVBt/cdcFZc5WEdYXQ4JR9mcPbmFwmGVeuwxY9YWDfzwh9geC0h2tS0EXXXtRyPRp
	 AQBUUm+drwD/y2PFKHKPKV42Nl+h+jYhU8icqWmbQQ8h8tSzWjBXqeroaHai2tgkZdY0d
	 DbIHSeTQQPfI38NY4aasAF2yDUsKCRFYulCAClIeHbzoRwrsoNn0+ZB7CvP/6f3R26w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RmlVOqjF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.51
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013051.outbound.protection.outlook.com [40.107.201.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C55606A31A;
	Sun, 27 Dec 2026 18:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39C55606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=RmlVOqjF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TCLGRhD67k3mBsvWD/6BhOo52KW8Csogd8eyUjx/+SXcA/hsxsI1jFzSBbuT9HzX7F/3Z2XjKJHJm0XBOenXE0jvY8BXZQQRWpMnLZmrojmn8cwgXgWJLEup7/QM5nWAcRGUc0KhnmTJv89QaSsFTe15xueZg/kCj5oLkHShkjAffMjwOYyq6vEyov3ySmwSA+FI/4bg+ji0QEhSIz6qz2NiktJfrfqD/0FFQbIZVt4N0/HT4Vez24w2ZBOyVkIsUAE99xuTlpOzF0lC2nbubAvTnQ6Lr7qirUsfelEKc6GEsyjUN39fmJeWjnU7jbwM+0FUymb1mLYYUOv6GcCIWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9ZnQln49PfKNzZumclMVfs2eua7oB/9GDbyXNOEWrKc=;
 b=U/eHoFDgvz0zldfK8hLISVEK+LsEvq7Ha3XUzMUUt9ncftypmQBOy3PsfvpJXbp2Jug9OG5I0Uu3eoVtYpvd9p1mY4Q+IgZuQuhlBx4CPbyQoPcdSicGi3jyzbLgttqAQfG+jdokw6P3eBhnbHUUE1CWjEUcYfABixikI7PXxx71sJ1LZLU9Gbbbi6Ai45/oRj6lAPF9+qWdplb1o0HxfIstpcXISyryRcsu9TJm1q8KB9UqbYMUJtTBTlNcmmrAKsfSNppvM5I/uk6MHmIhzqcZUvNNO9JwIlMK1I3H46BZPDsVFFetpqxUNXk3/mEaSuGAez/RT+6gP3KfrW4vKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9ZnQln49PfKNzZumclMVfs2eua7oB/9GDbyXNOEWrKc=;
 b=RmlVOqjFS1Bf3MFlnpCjKte/xhpSbm48Ms/IpCGLrMgmfHs29cVpFpFfBBE+cqzUWXKNVDXs5oRnooJDFFnThDt40XysFMNCTZPoMKgRDT8SYcEySxBasD7GjYI1sKoLaqN/HB4CNTiyzXhMP/81UBpXGKmIOCGM9gq/eLiQezvCFNNVm3Q3h8KjKYyO7EVGRsK8vqsyRQv2S19DaBxjvLd/yQ1VDXYKq4t7uB0ePQEDRyiKdMndjvfN+eBIfs5f/G/cNba0yB00Gol9S6KUHb9ZZCjuelefM9YkFpkWogKdItaFUCjM4sJR+eFkiLuoRrDBRSiBk+Udrb0fFPOqfg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by MW6PR12MB8915.namprd12.prod.outlook.com (2603:10b6:303:23e::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sun, 27 Dec
 2026 18:05:04 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0755.013; Sun, 27 Dec 2026
 18:05:03 +0000
Date: Sun, 27 Dec 2026 20:04:53 +0200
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
Subject: Re: [PATCH net-next 1/4] ipv6: advance the generation when a
 nexthop-object route is deleted
Message-ID: <20261227180453.GB35815@shredder>
References: <cover.1797513940.git.ralf@mandelbit.com>
 <609eaf1082df24964e5ef91b4bb9b9ea356a028d.1797513940.git.ralf@mandelbit.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <609eaf1082df24964e5ef91b4bb9b9ea356a028d.1797513940.git.ralf@mandelbit.com>
X-ClientProxiedBy: TL0P290CA0004.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::17) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: f462b9e2-c035-4eea-482b-08df6443ee22
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|261223233116899003|22082099003|18002099003|10067099003|261021123027099003|261026121527099003|261009223027099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	i8NyoJq/co+DLu3y7rclt/qZpW37vQv/jWaxbhUOjyfGi7QngHZndDD7iZY6R2uTkUYW1SXiu4ZS4xvBzULt8sOwYn7Mi7WYat0L/msOfCYkTSBcChZ15xdUzQ5nYcruuER8xbpvH73/FJp6qPiVOi4mpkSZ57yJ27utlvTVyUy3pSZ+loKMLe7VrIyuRfuMbElKPuB4muxtw7e6qEspe1yPHqkFNwwFmWGpNMsnvYJ9kGzktyOdTZDQDpDyX5DpE7m1jnNIUT9nYfC1Tk86TDLU77cgH8xHyb/dsfCP0sH/v0QVFpEWeLZZWw0C5b9k/bqejWxe1VzhvpMhj0lXOMOH1AdkR61if3gg6Y6kCn//ANqN5NcX30i19NG/sQUNAuSygcoxZjVI5y11sbR1DVDQmWth3am/Hw4EBc8EqaIYaVLKTjmLqv/C8hzCgrxY2mYQDPct2bBTWOSK3QUF9neVyGx0eC7U+6u6+q0B+4mabnP4QrI1d8OCYKZN6K0mBQvA/20N3p41GAdTD7tge4gxdbZtnv+67Og6Bg7hElt9e3usWDNGbXRzcDgAn1SOhkVFgcvFlgUlANP5NwlMFs/fVes2FkOKvJqeshwLFioM6IWCJcryS2eSWGzmU5kLnXLwOvafoctsH5o6hoNysPTGB7l96/wr7JB9y8rSCRo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261021123027099003)(261026121527099003)(261009223027099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?lqttgWQQzgeUAa6Wij8yV2vtuJMRRcPP5dbPnDexHs0r3L2JIfB7J62n1hoM?=
 =?us-ascii?Q?8zNe2szlRDKNkjNAG6RNTZtcjdc38gjBHT2cPkHdYTlor1IRrSmVBz07Huvl?=
 =?us-ascii?Q?UZSyZ6vpPiiVM3H4/YKpzj2pU46L/bAYGJHYcJ6hosFBfVFguOui1PwPtnNw?=
 =?us-ascii?Q?lVWVIVepZJBhC1gQ6+8UXrUS7J08x3Q3arWgA3RuKJO7RP1u4pPdBi1j/Rp1?=
 =?us-ascii?Q?Ft1maLDgvDi+GdEAd7UjoXs2zmsZGl7EapmheiIKhfVWajvma3Nn7Ka+MPY0?=
 =?us-ascii?Q?HWfecXPRxKxzVEaiyQuPf2HieTPsw4KaiUImaXiqDbNICMm38O+57++6ZufG?=
 =?us-ascii?Q?kBWJeL9G98tiKJfOtSHrqmXt4MG8z1v8pHeJPC+VritrTyY7EcjXRcr2DF2O?=
 =?us-ascii?Q?SgiiBm/OlxOMzriaNJupEpAwj9yLFeEKyj/1y52F4copdwJtWf9p1BvQpJPF?=
 =?us-ascii?Q?pUS9oNYijv2WhzRpzoBpLZZDgkR5LHrbNG7z6z2KQFbQCx++xuCJ9PT01OzD?=
 =?us-ascii?Q?yPL75QhjTmVTapk67d5uBaBkwsRE+t1Ln/VlzOCzZJygPQU/MaK7FNt8M6mR?=
 =?us-ascii?Q?f5Hzg5o5zpEUSUi1f887ORFX8TwD/6cC0k0hMrwKO5K402jt3qPi75QdG6DA?=
 =?us-ascii?Q?9yrzp+cgcKP3gzq6/zCvgKzJjXimalhj23ELts51epglcbL+jB1jVVccaX5a?=
 =?us-ascii?Q?UYxbC7abPw6USUj0WOqPJAZyS34ivPU89Iq24dGq28e1QwM4M3L0aXCiZn8X?=
 =?us-ascii?Q?hvMNNNJGqBmFYtVrkTJQpVXdRn8usFMDAhaQm6t2P02lMdf7+IIc7JUJ1K8V?=
 =?us-ascii?Q?V7yLK1sOkRCrLS8F99RJu8gCT1zED/GDEW925n80eYehFoXGu1iYH3GixN7W?=
 =?us-ascii?Q?mSA2qzJlB+1LuiyN7S45WW4MX7OovpAdzNsylOegDS0KUfT+KLLIV43PxA6y?=
 =?us-ascii?Q?b9ij4iBO3ZFCG+aJPJLpUG1iQ+XoR0Oq/UUd+sl0lIHt+Dc0gSROK9kqqvcv?=
 =?us-ascii?Q?QsC+Py2ggS0Te2OhVUbXzT9YgF5Pk7n13MKr6eJXDKVx7QQ+7FbO3EH8Mth9?=
 =?us-ascii?Q?cuqOrixAN4Tk3UTynlNIkntggEqbdevFWms2iIlj+BpFE4eHFO7Qk8rzp5EB?=
 =?us-ascii?Q?+fu82Xcenw0LpImWlmOmo32knOOyNfq4AfACfnFE6kdqyUjCENhuGkvd1eP6?=
 =?us-ascii?Q?zdhtGsEgxDkuUR38CQmCGY5OT3v5XgaPNfxOxKu1uKMSNJwQm+hMg7QxEdui?=
 =?us-ascii?Q?wDLwsyNW97kC006vxbGOstmE95k+1e6S5xMotsqRmAOPYMg17gKmmxuQLIXl?=
 =?us-ascii?Q?BpnVa2IkC5ceuuNAGABBxewSHI+cNo0+/quKbLFFuMoCl2e3bD8HvojrBCMF?=
 =?us-ascii?Q?WoxKG73cUD6NnUAzYdTrVmF6R5trXOxwR3sfceW473ls3zGrY+s4ISp7+YA3?=
 =?us-ascii?Q?elAYshwnln1C4Y0T9jo8OBzlLedrOpSUEBsxf8EtD5kk9YWhF9/49GFe9XxX?=
 =?us-ascii?Q?hKjphmzOuVb0+3wgLu0Xrs4lcNTrL+c0jMP0hzo9zcdEy58McLId6A8pbU1X?=
 =?us-ascii?Q?BD9J5QtCY5prX469mlg9iZRJE6C6vkQOKECN64ayiINtJ3k2ogsJSxu1qTCD?=
 =?us-ascii?Q?m5Z5jqQ2lhx+abQBeqiMocWTz4Y1XtI8g6hsmJG1fElZZrCPUS1Vwauo2RtY?=
 =?us-ascii?Q?Qhm6gu9kssg5cj8mGkcfPMWmxg2Za67dFcAD9cv1f756pPgEA624PIHlYggh?=
 =?us-ascii?Q?EJCcUko9Rg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f462b9e2-c035-4eea-482b-08df6443ee22
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Dec 2026 18:05:03.1447
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dPggwOqvkutMIfZezse56t007pvbWIZw5TW27UiR9DsYi+v3oKXXPTlU336Ga1IOjpYJZ/AI+A/ZkQ+9CGT7oQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB8915

On Thu, Dec 17, 2026 at 02:47:23PM +0100, Ralf Lici wrote:
> Routes that use a nexthop object share the nexthop's per-CPU dst cache,
> so a single cached dst can be used by sockets that matched different
> routes. That dst is validated by checking that rt->from is still set and
> that its sernum matches the netns FIB generation (rt_genid_ipv6).
> 
> Because rt->from can only point to the one route that allocated the dst,
> deleting any other route using the same nexthop leaves rt->from intact.
> Adding a route advances the generation, but deleting one currently does
> not. As a result, a socket that cached the shared dst through the
> deleted route keeps sending traffic through that nexthop until some
> unrelated FIB change happens to advance the generation.
> 
> Advance the FIB generation in fib6_del_route when the deleted route
> uses a nexthop object, matching IPv4, which flushes its route cache when
> a route is deleted.
> 
> Suggested-by: Ido Schimmel <idosch@nvidia.com>
> Link: https://lore.kernel.org/netdev/20261215085143.GA1449774@shredder/
> Signed-off-by: Ralf Lici <ralf@mandelbit.com>

Reviewed-by: Ido Schimmel <idosch@nvidia.com>
