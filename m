Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798141980;
	b=nhkBHKbhrKWVSKZc5pFZhcDMs+P5hbUA9sYrQg1gFosujwx8gkUBd8UAaGEBgdHd4qr8
	 M3qaSchHPJZ7z807maVqgNhCJKHpyYTtgtAuShdfLQrgqGWliLm9caIRGA9jupjlzrdTk
	 X/pRjOlEYJ1i1V19Uieqwx677At3EcvIaY+3e7HDJZeQX+aU4Iw8bTbK3SFEA/n0WjtWg
	 NkAgDQvRMDgMDLq9X3m4o5vLRfRrNApXbw+IaWXsMWDijMshcsNAr4IwhykktQF8/DsN9
	 5GM7KA0X03j9eN+3VmdF4yMPWsdvZw5prDy7urQ/2MFcoDSRw5ZmvNR8QCIace7VAHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798141980;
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
	bh=z4PjeKBw06IirQ6pcxA8EPJv74RZbOB2DaKFpGGyDbE=;
	b=t65QgHp0yBk/98IHQkkn1TECslPY7uf0fE87toypJNQLduXg9Vl0vpOI7JRXOyEejEvP
	 2WPsju5tBwgBPI68q6GBxsFlEaejpwaFCme25wAguJWy1mbQK4XOvY8CIGBmN01+WhW4b
	 2Mq3HHLLlTZITPzobxePB7K8m7sFhWoE+tR8pH/qZOzYTNXl/6JBVhTJ0cNnPj67JJARv
	 vD0/mXLzVqSTcZmXi8HgKgRq7Qepz5VLHVWmHM8b+/AdkcB5vGzPgmvw4YuDsBG1tbTRd
	 eKVABhI6TdrToxzT/rCDmwEqtUStOypyCX5w1jhAXqpL18SJwT9zCP6mF9WMzbA+ZVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=d9kA8l66;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.43
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012043.outbound.protection.outlook.com [40.107.200.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB323606A31A;
	Thu, 24 Dec 2026 19:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB323606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=d9kA8l66
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e6SxDavBIZqR9oYTzwUhve9P3rZZmiuIorlYJSr/URqNzFSThaYg4mVOz5W8mzS3JWZk2FaNKtYLIDU8A9Pjp4I2Bt3SukoBq6BPRbS9RV/FzZ8JwD7B1/eyDgw6Sw2i/o/Y1sDdrE4t7RVXngRC6/ty5gujgDPB29hoJO34nSsdhn05WKs5YZ5ReQb9m1PXtIzqY/F14km69p0ReW6feyo0AkGrhOsfk2d4oYu2RdFPHQIiB4Al0IWLa3f/BiwjvHcT4Wm0hfn6AsaUnpfDkM25kO5Hj4uv6x4Pyu6s3qq7xjeycIOEc7H2OpHWf16oWydlM+U350vOoQJMEjH2gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z4PjeKBw06IirQ6pcxA8EPJv74RZbOB2DaKFpGGyDbE=;
 b=egVqapFUrG7y/4sP8PtOdBQO5/2Wuvs2JKCCahboiC4BzHa6HoUbI6HS0hcNMs1uKCeMFJwvd9EJb9Ng1WbvkhytKMNb3id2/pNIYWQwGWIwMrZuiO8UsuprO2uy13bqug6v0h85sIO21LeVS0OsazNrD7hEcX1AhFJBGL9pHnFzarvuHLDhl/qJMmxePUIT6fAYc3OLYzTKoMDUfnmHWTjl1iQG6hnxHIHfgYaUjtBD7kc0ETiY/wLB2uKiUrkjOYeKjdmOpmY8m9yaoO/CIx5oD8mk8Abc49AVOUful+Vgfrt/wfz5HpqA2j1u4e0ZFRjt70NcYvDl8go9ORfA5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=z4PjeKBw06IirQ6pcxA8EPJv74RZbOB2DaKFpGGyDbE=;
 b=d9kA8l66kRixL1worjN4YamStIRPJchC5+ECV30ddY87CTVRwPZWisKA/E4GXpuuYB7VuzOCn3XIPdqoq70eLx6haoUwRGiudRGoUOfDmopUR/UQICdEZrHjayM4o9BoKpp5zOA5smDm/fBNYhg2c0gtc4VtMdfiq1wamr/6KOUf5tqg3QAEO3niUVhaJj/y5Dt9YktyZrIdSRm+85ShXxlt+h7NRrEEmzuHU4GjDxgYRajpt3+lFgJ0pNOUmtLfRcgNzGQLAsuCTfKMNu4D1sF8AdvtuoMVx481f+xWohGmpNoAIQ9sMChQAe5MwwFGEElR1pa+/jBW7A0AMpU8ZQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by DS3PR12MB999240.namprd12.prod.outlook.com (2603:10b6:8:38f::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 19:52:54 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 19:52:53 +0000
Date: Thu, 24 Dec 2026 21:52:44 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Jingyi Sun <1045704958@qq.com>
Cc: David Ahern <dsahern@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2 0/3] net: avoid 32-bit overflow in IFA_CACHEINFO
 timestamps
Message-ID: <20261224195244.GA2829757@shredder>
References: <tencent_5D6B154D4262F04B68202D55A772EEE8BA08@qq.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <tencent_5D6B154D4262F04B68202D55A772EEE8BA08@qq.com>
X-ClientProxiedBy: TLZP290CA0004.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::15) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|DS3PR12MB999240:EE_
X-MS-Office365-Filtering-Correlation-Id: 26fe6639-6f57-4d86-2f06-08df61f77f76
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|261223233116899003|1800799024|366016|376014|22082099003|18002099003|10067099003|261021121427099003|261026140227099003|261022075727099003|261022105027099003|261009223027099003|261028144727099003|261021123027099003|261102123227099003|6133799003|56012099006|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
	E0DGNka5MCD6cQlw9BMIIdIWkab2BTUBGCqtCpjqnmXNGxu5wzZCyAyFzdgptMXO3Dr2xsZNcaq07rCEk8vFbwr+UPnu97vGUnzA33usHNDHgJ7LnB7RHAyfuTEc1UXDQN6TswzEfsreZoEoEBlz4BEhH11IS1QjAI+O9xjmTZEr+PQA49L+ugmxkEokhgRLRDvbnRDoygiQ0t1rUlWWr1JS6cBUWWoOn8EBoxsW/ifXrfGAR3Ez3VOrqyEHarght2WryiZ2ZwbU9NGTrrgz6Cg+YACsGzdY1dn0K4Gu1YDX71lz2FhCiKUrzZHAZcOY+lmDqtBfvZRMXtLZc4ON1l7xjfeNm2V61EKBgkenLsWYhY2DTZht0/gaultGoRaJe2hY9tF+0mkZQrffz2xk1/hXWhtDszxL5vaQszVufW6EW0r0F4HVfYFu2BZuOBucK69f8eEthqO9eEfa0VrnxucBs4pjocCawl041jGSVs4oWHaiUm/pWZ1KmnLoCoKjSiQKWDQ9/5ryP2BLbcl0VGtQ56yZjF7Zz5QvXY7uHQmWVRgf6f1fvGvw5kfhe2YqjZ91u1lbVS8sSldRb25NXY0F1DMZ9FeE0iwvCIn/TrXdZ+ZlKVRUb6WDbg5ov6CMGIQ1vsY+6h690ZdHT/FSsHbrUIfS0u2OFBv2On4s+x0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(261223233116899003)(1800799024)(366016)(376014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261026140227099003)(261022075727099003)(261022105027099003)(261009223027099003)(261028144727099003)(261021123027099003)(261102123227099003)(6133799003)(56012099006)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/Ewab9oS8KEe+H1R4K5HcTn6eYr+0g78vPOEJn7Yrp+cW53uxISyizK3OOAb?=
 =?us-ascii?Q?T4BKgVLgqzw2rT9ygXkLN21UOwDc8YKaGsSRhWxe2wPr6+zDqG6Sqo7+YbR9?=
 =?us-ascii?Q?5eyTyCFC5V/YUPNn4PYzjlZIjCdECpFj2HaJ0ouKI1G3PTqnmkQAScKhtsEm?=
 =?us-ascii?Q?B/aMzmc89IzHmUnm0+bYsZYI7p8ai0rxO7VfHsXnmEccI436fuBiAYBS64f6?=
 =?us-ascii?Q?wqJeeUPKQVNlvk1hhrFsAySSYHE77rc1o+fWhpNsqK6tovNADe3/1AvR9exR?=
 =?us-ascii?Q?D9K+JnXaz8a/c23H8ZupuiGbFt8FuZpaQBW4Zb/UYPp1x9pcAfTSryeHKPFm?=
 =?us-ascii?Q?0mDdWVW+sURJuOFhvZ2tK/KvDCsfhn2tmi8X+hn2Lf7I5mBfu956TwBBnoNC?=
 =?us-ascii?Q?jBhcB9plWsFOwAfLbbRjpzglvFCF3mcDd3Hcwm1FjLpUC9ql1gloEz5BZ0MS?=
 =?us-ascii?Q?EXyRDUdFinDLpCizGei6LMWANHP8RBS8ZCatsPKezjExZ+RUTYuAnGRGIVBT?=
 =?us-ascii?Q?YOyIOTDhpuHNwpeihVp41e05tuMFokqZPhmTvajzc7XSxaBKEODv9t9pADqg?=
 =?us-ascii?Q?zYLyUpzzbT0yL7RCqMiM9pBBs+S+UfchewH8DsZKeNKM1ArmvyFjo1NKnTxd?=
 =?us-ascii?Q?b/h2iMAv/5FIvc3R4eCo245nrThBV1CH5bW8oy7ULxzI4CnqB4ii722m7iUG?=
 =?us-ascii?Q?UVPEdcioCrJqop3d1HBSwk+q4ORcPs1IMDOjDJ++W15cRAmJdFgby4F6uppe?=
 =?us-ascii?Q?xdBUHK6aWAEw9cLDFWkRLOJjOxcBDIOaqm6cTkd8xAVVyEFX3zIHGeYiAXgo?=
 =?us-ascii?Q?2RB4S/CZ35pxEX0Yk6D6teaNlh5u3M1TYhX9qjPRpYDYQRhucc4uwCYpreA2?=
 =?us-ascii?Q?xKZTjnjCc/QoI+NxjA1oOK92ue5lm05EGZlBzPA0c6JcXXeXvQ0KtMTrVifD?=
 =?us-ascii?Q?bcg8ZsYZkMBZIR2zDtE+2FnLo7CX8RaFOxWdFGAEcMb+4DRGjCbqVxlU9PXE?=
 =?us-ascii?Q?IxnqLrXZr44t8UIzODmIYUFsrYRAXE0TcozUMGpSrrrlS8TTHyYVRWdKPqYU?=
 =?us-ascii?Q?dzZGwApfotRVnO8VVjjCGh4u3CVX7lutFtvzjhJulw+KKKrOJyhQbIZvSYvG?=
 =?us-ascii?Q?sox5rDmGI7tIVpIzaOpSAd34i+ql6anQdAVeJgdDDRwjPApbjwu7wwL8RYgO?=
 =?us-ascii?Q?/hlPub1WSNe1MvY70BjNQSeD0V8y9ZDZGUtkM/A8lz9xs83EE2svM8i1AhKT?=
 =?us-ascii?Q?MmHDVG6JMQSne8R5grZBDzWF9YOdwTTJM9Lt0T2ghWVkIYqEJt/TrmYT0Uve?=
 =?us-ascii?Q?OfX3yQCYtKmpfVt6669NIeTpXGj5f8roxvXJBbpNnim1TCFOm+Gl4Jz4O/DE?=
 =?us-ascii?Q?zBn2PIScvyLXLH8pZE1K6cbdjESQhElSaru+lpXn8y8cUeSK86xmDYkUmmlj?=
 =?us-ascii?Q?e0RljsKNsBMvrSyoZyYD7SlbPPRtfN3/0Zf4CCDeHw5uZBHRTWwMcMKvgL3s?=
 =?us-ascii?Q?lSITjZPzlCneM/Gc8O3hguj3zyHA54h8CH7cthB62SqkfshTrFAVSIrX19Ay?=
 =?us-ascii?Q?sjhPI/e3/vXq7ywkSZY7CekFSLrN/4EFKJzRNJJp+DArKoBt91I94C3DVNbE?=
 =?us-ascii?Q?3gz+vMlZDO1U2pFUZbLpoCBkpypJqF2C2M7riGbFoqxTFPk2hSuKpPj8vqC1?=
 =?us-ascii?Q?mLZyFja8D689R60MIbMAuxSPgnoDHB3DmckhcMLIWXDpSSK01ViwFbbpclB0?=
 =?us-ascii?Q?m1zQwlftkg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 26fe6639-6f57-4d86-2f06-08df61f77f76
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 19:52:53.5573
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: waPz7sw7wy/LDYCqQWNg/sT+YIFO3HzIBua+z6BFf6zu0OjJ2Dc+lLl/rchBXdijUWYkWo3+0b+i7Cu4y0Jdwg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR12MB999240

On Wed, Dec 23, 2026 at 10:21:04AM +0800, Jingyi Sun wrote:
> Three call sites in IPv4/IPv6 (net/ipv4/devinet.c, net/ipv4/igmp.c, and
> net/ipv6/addrconf.c) convert jiffies deltas to IFA_CACHEINFO hundredths
> of seconds (100 Hz) using:
> 
> 	(cstamp - INITIAL_JIFFIES) * 100UL / HZ
> 
> On 32-bit architectures, multiplying by 100UL before dividing by HZ
> overflows 100x earlier than the 32-bit jiffies wrap (~11.9 hours at
> HZ=1000, ~1.99 days at HZ=250, ~4.97 days at HZ=100).
> 
> This series widens the unsigned long delta to u64 before multiplying by
> 100 and divides via div_u64(..., HZ), preventing intermediate 32-bit
> overflow while preserving the fixed hundredths-of-seconds uAPI unit on
> all architectures (including Alpha where USER_HZ is 1024).

Looks OK, but the series needs to be reposted:

1. Please target net-next and drop the Fixes tags. The IPv4 conversions
never worked correctly on 32-bit and the IPv6 one has been like that
since 2010 without anyone reporting it. net-next is currently closed, so
please post v3 when it reopens:

https://netdev.bots.linux.dev/net-next.html

2. The patches are not threaded to the cover letter. Please make sure
the entire series is in one thread and not split:

https://lore.kernel.org/all/tencent_5D6B154D4262F04B68202D55A772EEE8BA08@qq.com/
https://lore.kernel.org/netdev/tencent_A3FC249A460BF62988BB922E53C5B9900106@qq.com/

3. In patch #3, please mention that the timestamp in
IFLA_INET6_CACHEINFO is affected as well, and that the overflow was
introduced by commit 18a31e1e282f ("ipv6: Expose reachable and retrans
timer values as msecs").

pw-bot: cr
