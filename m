Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798395546;
	b=0PjsGgNQtwnibYVWNCT/hpWk3dQfm4FaRo1dQo0Heg3AE7zFhCGKfQkJg65T+mWMInlt
	 JBs82teKicoTgDB/fz2Kc0BmfErP91LWLvvQjfNycZnfGKeP9BMwpv3gGaBXWW8VJVfUS
	 kmASYZizLcZCjG0g0M58ttOYMgykMTGGR9+r+WuJJbkjccuadBDKrtY9svV1qBpZyGiK8
	 60UI34h6j19CdshR+8be00Qnz3RI7SNMpM0d8MDLYRq5gP4sjowXX+doHEIShrTKy78y3
	 A+ra20ghN4/nPeCPKYFIhBgPSS2C9zEkbckbxSICeTmOzIH37hmsNaCsVkyNb2gKStg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798395546;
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
	bh=ZsKXFqodSHdeqk21wsgERdawfYjuyOiExnXZdOSG3Wk=;
	b=nxkrBWGAM8gwg2nh8UZ6WipJjKAUx0/kaWdANKDWramh6i0Mjqx7jJhGYTBshm3xN1oM
	 e4Kp+LtNSuSf5jxhG/LUxDEA0k96ojtu+ViUKte8hoBBqvPk+y5YO/oECjOMzawPs0AUK
	 +O16Xl2lYPcuWDhMFv3qPON5IJsb8Epf5IItLVjiHydwlTnpGgZAsR/v3t9B8ZuvA8YON
	 2hZRlVKaelkPlCVk4uxLaGGiL5YS245AaNArwJLyZnCKaDxDn7uBnjgy4PXoWFSTOiCek
	 aTfELb2bAe1d1R49ZffXFNXTeqs3nF3y2A+jNW2VTS3qUoS2fpeQ8dOP5JTX8jRXPxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PDA2keRr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.62
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013062.outbound.protection.outlook.com [40.93.201.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 352D3606A31A;
	Sun, 27 Dec 2026 18:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 352D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=PDA2keRr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RBOWgK8a6UQezbTQ2NVPnXR9jHl3A+R4nP4FbQA7bij9hiSx4NmtTHy9qV5qKDCc2ElIxmGoBRYCZqklK/DXkkioVT4xcnGz/uc75W/o4xdnnPsvOaBg7YdXk6w3M5kfYf7qkx7g6Rd5GSEv8xgV/0hcZZ0Xlz0QkWlPyKG4EY+CNgi+R2RTFK5rUtrLxYttK78z/XxgBMD85juCDXyhH94E9mIMkJRYzclDYCgVrHd9Vp+jsum2TJ2o0oUwN5XNTAmA712UD1nGdXqzRZkz7I33WLlZfBqQBO5a1J8vpzpTyWo1CedArqmfXLlRJN8OZW3cidPNuCqzN9n+wU+3ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZsKXFqodSHdeqk21wsgERdawfYjuyOiExnXZdOSG3Wk=;
 b=CBDR9WUcyTbkkGAMjNJDcNTnEl7fcuCDXNM8FCQLLOA0TpcUlEVvi1QYRAawvxFxxxhgmGKppwnXFhd92ZDg2Rr1FWc3Bn0k4qcJ38F+RC80Fu0aO/2BwZhnxXl0yLbhrN4PxG9XehbvjUQXH+yZzEb9nWn9kBtwuG4KK9dsl88VBfylarWZyCpdA/9mm2q6HqdbX3BAAChUEngc+7f6wfBexhmab/BMfz493ZK59B7LoGTxQonkVPYaaA6DYyDCO0DggI6zo6FA0VjQfVsB46tzn20TVTO6RXKG4ymD9kYHmoAaogkw+H0jtO8ZMh5N5E4mIpKSU3Bk5QOwVWQSqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZsKXFqodSHdeqk21wsgERdawfYjuyOiExnXZdOSG3Wk=;
 b=PDA2keRryGPOqBAmnOY2AwGJTFLJraDaljUzJeS046HIphmCZNAHB5GWxDJIca34yuSQJ0GgDfRKAk4WyfegKkYKy8WTmzJ8mN6SLxEiYF/ZR7iGsNcTcE7tLada05brsDcmtxdFno1wA75mT+NgTNRRfjBDJeCAdnXYEhj5uFUjsvJ2FQGLBZwnTMCteyBGP3xr/XUIrK2oD9WE2aSsGLZVHKqKMZlliY0X/hw8tXqaghMFrP84A8AhMrKRu0GSsCxMPrYXt+Tf4YckwShv0xlXTHv4i+TFsx6MwBr0tiqWXe+kzb0w0F704MZzXHUYf/2VkV2q2kQqcQ6lKaD3iA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by MW4PR12MB7030.namprd12.prod.outlook.com (2603:10b6:303:20a::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Sun, 27 Dec
 2026 18:19:01 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0755.013; Sun, 27 Dec 2026
 18:19:01 +0000
Date: Sun, 27 Dec 2026 20:18:52 +0200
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
Subject: Re: [PATCH net-next 4/4] net: dst: fix the comment on a bundle's
 route child
Message-ID: <20261227181852.GA55582@shredder>
References: <cover.1797513940.git.ralf@mandelbit.com>
 <6d9ed2aabbb6998196a7696faf829ca71126ca2b.1797513940.git.ralf@mandelbit.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6d9ed2aabbb6998196a7696faf829ca71126ca2b.1797513940.git.ralf@mandelbit.com>
X-ClientProxiedBy: TL2P290CA0001.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::19) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|MW4PR12MB7030:EE_
X-MS-Office365-Filtering-Correlation-Id: e9b9e1c4-9b35-4d86-34b5-08df6445e1be
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|1800799024|366016|376014|23010399003|261223233116899003|10067099003|22082099003|18002099003|261022105027099003|261026140227099003|261021123027099003|261028144727099003|261026121527099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	1C4w04t+2/mD0R5ZqhVUwokuU/G9yWEF7s97K4TdWYUfu23s+lT6ymbB3VBe3zRIxSLiuxG/dlOn3Z4cDKznsRRvWXjchuUdmTExgT5Vg5ErAiEiSCFYEkdzsuxECgGXGoBeVv1BentjEAQgBRkejK/bWeaW8+ZqziQGi65ObPnz/mCIHz5IXWGCjagS2kJBNVxKXnupb9YgvACR60VIZ2nSyxxLSckO/w3CbRUcAoShCkYafcEbObPe4x9BABhHmDIjPYg01SDQn6HpO96xTvc/KlS1RlFPWQFlFx4tNqSYvAqAdd0aqsL4Ak1BasktYBDVWM7N6hoMa6Ug3WbYBnPabHyS466O160uxOZNzpaYRm8+9N+UHm7XKjnQDfjOccOiCbtJEY7Oe01lotAAKWJPQZeqFwG10yAow9E4keVmYItlql2xi6iKhcJUcR/wETndeV+RDQ6xIKLx3pTM7MN4Y0zZPFWxMC159MTQ7rBZcF8PFQ42eFewrttpd3pgDuvHo4XCdrYuvGFGLEgQJAjbmpQt4qD2vdEMdBU9GM+xRpdKWPhUeAkaQRx2UYULisuXEcan8wgny2QbMcdAYOe8LfifhP3d8Nb5+A9+EIS8I/I+LOLUCYmUfMZ0VyGCBBmQpio7gZjEg/xzIZ7Jyx2qJRKTCVmobn8XJxAD/Ng=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(1800799024)(366016)(376014)(23010399003)(261223233116899003)(10067099003)(22082099003)(18002099003)(261022105027099003)(261026140227099003)(261021123027099003)(261028144727099003)(261026121527099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?X8RU8dAlw92KKDAgHce+KF90dognJ4se+cEdlj17xWaidvjfBjU9OfpQdTBN?=
 =?us-ascii?Q?c/Lrv9EYIXE+2YLnXi5fSRjaJr0ztZvvFClSklj50/Jb4RZm9T8ML3p0acGP?=
 =?us-ascii?Q?pngxzeJ4qvwiME0+gYhzngvyaqSibg1+XFCLdHwFt0NVRffmAXpn2DU6CSkt?=
 =?us-ascii?Q?ja7Gwyy3FEq9CsB+exLuYJaFTZEvZnL9jQUJ0aUBKbW7ZzNVXYQblEsoTc9i?=
 =?us-ascii?Q?tbBbb1iy21ITejbl05vE5WfzDGeFr4C2OGlgUAhxUjhAF6Ut6lNk9gd60NHN?=
 =?us-ascii?Q?WhlwRf04l++IQOC46L/YZgsUyVt1C1ek6AIL5nrxkNv3X9nL63UYvf8RtS64?=
 =?us-ascii?Q?rOuVuF47+zyyuLcxTfEZTFsfTuwBJUxk2Mul/5rFFNU7EZwhwG92WyAiYdwD?=
 =?us-ascii?Q?H5kkqetmCAZIUaUzhnoNiB5fcYOlkbuDaXqBKnsb17ecUxnISns1LAbmRspL?=
 =?us-ascii?Q?p3ssP5hpMxM3rQWI4cqd+3Rf5JglWs3JQdCo/hKmV6f/Dk51qFSZMuEs9KOD?=
 =?us-ascii?Q?1vlYtNqPBQBVkmCyVQ3U+YA4tzW032nIezuVg3FKwpl6OKrsUG5Otu3Ufr0I?=
 =?us-ascii?Q?acsHYAmW24QDtA19ymFSGg9Cc8QrS4ceWztDoYG16laMX904I/xFXZVSVj29?=
 =?us-ascii?Q?0/fOyZ3R+8xMLjA5ikem+U5ByO0FsCEh21QfrlVHKNIbUWJeG9cahL+UrvOX?=
 =?us-ascii?Q?EI4tNK/BcOYBOIfJ6TTq0BArr1rlbVTpDZJm2oOxuwrDeotW1LvpL+aZ1x/A?=
 =?us-ascii?Q?fz62wzlNPa3HoEIfnBkTXoG6wHLw9GzKTWe1rPQLIeZJ0gbIupNcIMIKCwjT?=
 =?us-ascii?Q?G2Xfko4OPJPYVDXSr/0DetCOD70XXkpwcdcwaWGjN2/Co36wJ4/+vYrEpmyv?=
 =?us-ascii?Q?K5NBBTkErEsOcnwSQP/Pct6rCzNaJvWsI7tOKooqmQuDTOB7R5gV996Svk1p?=
 =?us-ascii?Q?zGluCzZBILK+2XUVqZUFf41J8JvfIiB/jmtF3dVgL/AY6OTo3EykLHXtSx9W?=
 =?us-ascii?Q?WU20ZeNB/srWEf4yiWPayOyhX3ppGsaYBxhGl330WsyBnSbWgLdUMTXjHoeI?=
 =?us-ascii?Q?Xja2BvC6vYY2H7OP4G1bdkDPzpAnr2AZsasQquysza/0MNgbYIYt5eWUZML3?=
 =?us-ascii?Q?E29ZSpCn26yXrbku/SKbarzBMbrKXCgRD3g2nfy1xWCk/sUM49u/xT4MktoZ?=
 =?us-ascii?Q?OqVHrWfKIjs0P/em4RUwfwnKXO0PIvrnvMFSGbKaOzIK6epQPg8edIKCo/yz?=
 =?us-ascii?Q?MUxZxpdOOXqB/KrQ+c1JqmTTwy/Fq1YGNLc9+i9ibq98mbiBJRY0pKioic6j?=
 =?us-ascii?Q?OoBsoZ64OynfaVRjHfsQQ9LqsBftxoO7JVSk1+cGYWWBIPrthXPp6NMxTQ5v?=
 =?us-ascii?Q?LhqOD8tsWTYViYcT94F42kkMGKV/l8451BECqE93mlL1hgpULzrOXDozQkVn?=
 =?us-ascii?Q?nrvlJpslnMpOXbyBxpYmbDP/oncsYWgvlJJO/WvJodQPbBOUjFUZyHTAgdTQ?=
 =?us-ascii?Q?OF+LDowQb7WiGemO8gyKURFcaEDJ9LlrUmS8ngsjhmpm2wAlHo9R7iKEMsYK?=
 =?us-ascii?Q?+QsB3AEXG64UBzMrQyztCDkGeGDUPkgHbEdihZQnnexRMWLflIg3U3UHojjt?=
 =?us-ascii?Q?6/mP77c16PbTomYEWHLz6DYxNbojdKXbStUS+NgzTSylsMctTaCrUDD10XDX?=
 =?us-ascii?Q?cRK2OFk0ekZyfJ+n5AyCGd68c64IPKIt8J2I2eyKxp8woiBJ?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e9b9e1c4-9b35-4d86-34b5-08df6445e1be
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Dec 2026 18:19:01.3443
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: T77P+sNWecX7S7OqFP4Ovi/BMDIFrj55b7UfCWIXUuhBg8R3bPRzzylRZ1J+N/1Sco8YPdCGry3MDGCNBiUtwg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7030

On Thu, Dec 17, 2026 at 02:47:26PM +0100, Ralf Lici wrote:
> Commit f74c11a5edc9 ("net: dst: release a bundle's route child after a
> grace period") releases a child without a transformation after a grace
> period, with a comment saying that such a child is the route at the end
> of the bundle. xfrm_bundle_create links each new xfrm_dst as a child
> before setting its transformation, though, so a bundle it fails to
> finish can also end with a private, half-built xfrm_dst. Releasing that
> one after a grace period is harmless and only delays its free.
> 
> Reword the comment so that it no longer says that such a child is
> always the route.
> 
> Signed-off-by: Ralf Lici <ralf@mandelbit.com>

Reviewed-by: Ido Schimmel <idosch@nvidia.com>
