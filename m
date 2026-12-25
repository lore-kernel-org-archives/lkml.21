Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798198562;
	b=oVVwMnEDATwXVkBAeboayWyqBrJ/kd9DXMMUS0Z8KXmhkevFQU/lijGFdQPWPYSt/9vH
	 GYO+8G71Hmxbdlxf2TQ8sm9BuLD6pSjluwWp7od2A2BEP0x21452NI4jXyAVobhMmTNoT
	 9KecN9WPXDSCPu6pwsgfPx04YA0HAdKtF5bkGIkyar0x1ImHU0ZT5GusTrRl0aYJm4VtV
	 qnbaPg79IhiC36hofK98I/NdoYD2HWauSJdYnonEN7+q6hxxB/NINJL4Ysule0qd4h5dO
	 EDnbNcpXfB8OcGA5bl0WJr/wiopu3Q7i7dfShePiRVucdO7KuJ0Dzw5JR1sGmeViBAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798198562;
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
	bh=qX8MG6Avvx5h43iadfWMnuOvLUgBxeIzjSC17AgyzUA=;
	b=IEDA+I3b48I7OcK8WvbuzSdAPOhNSIrTWijJ8Nl3wZgacK7znDlRC0zWz+/WDSKnpSUV
	 WvDxfXjomHy1UCEQmnFeQSSNyAjOuvF1fjI7anTToHdziZGpkRjwno/DRMfJ7F14/mvTL
	 tUA7hnL03KrASSlFNyUQfsCp93+md6HYs0BN3N5BUdZD9IlkFa+917TQOqnS9DWxFHYEY
	 JE8eobK4x7RhGkani9syBRMqRsgxYPjzF3lxNkM4KXJ9oDDv78qEL1SQ7RHgkTAYmNss+
	 Yssa4NU7C+V3JMdyAJ8e1k2djLwcCnC2hqVbSa+fFIWY/x+oytnIhLk/Zqh+4PH+q5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="O+PK/yij";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.17
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011017.outbound.protection.outlook.com [40.107.208.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A48606A31A;
	Fri, 25 Dec 2026 11:36:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92A48606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=O+PK/yij
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mH7kReHPfJY2pCkeL8SS3MPSkCwiymPYdTyB1gm/ZiglpTK77VaNgHGkgYD0mh0ZoRDMxJ6rTKw58rcgxgx2I4p76DT2O0o2xUEvXYivny4qJIjfHnDgfU6Z+489f2y8OyhIDQ7b5WcAqc/BpHo2vdhn3q5bS9yFbMyp2RLfI+OVhIt8jR0PNVEZfboIBa9uYpAr5Ldt9xA5r7L/veLZG4JR1bdEQurL1ZJ6dIaH9/xTI0RVrxIXvLD3oGt5jfSW1nRwSultYdYQdZiyhWG8DAiEzbxL+tNyhXyZpxHwipVtkAWswPNE6qgg1kLex75o8348tMI5qJNf7NG6WcXu/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qX8MG6Avvx5h43iadfWMnuOvLUgBxeIzjSC17AgyzUA=;
 b=G2ge/GqUJij2PghDvFa+ooKe263LMzrlNryOnL5r5Rh2nOWmJ7vhYJnRy0O9y6miHOVc9jbOOje3WLloe0/ye58DYnP8VK/qTUre3xQbTCdaC74Q+cA0pA6h8co/rsR/HXMUF4J3IsgUnqM6NPKSh6HElnjE3QQhQmfw5sAzfBEG6dHp8ufAKqpwIgs2XFs4E7SjbV3Wls3pAeJ1nrQ+bxZ4uxh2pNs5zKaolIRPn4+AVhtSzV4ArpJUORjfUIwojEn8ZAhm92HV/4R1xkKF3w+m0xVNl1l35n7J2+cxUB9uPOiyPAIqhG6H6RV0o3h6cwpSozyq0YGvcIKeEytDxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qX8MG6Avvx5h43iadfWMnuOvLUgBxeIzjSC17AgyzUA=;
 b=O+PK/yijpKxhYad98wu7sqIVxLPDJPbWGIzN7EDfccQVj8UgpA8ohHm4k38p0UjDn3hiYbonQH9VYCrD2bOakXyhwyWr4uGWHNwFbc5oLxS5VPolUB8rDISO5v5HlkCDGyrHmBL+po5vRnwOpBngaIAznPmYuRkM++U+n1gzLAZYTtmEtTVfojLLvAYa0WaZ7lkmDG8Y3l0Ord80+LNQZjuAZy31OZQvqUMPqTiji641bD3RE4+tpQRj8eoT2m8OcXBeVARUaTkQX9aWA3oaofF9dAcKZM5I4BZJww1+8wSgtxrf2M8W/xdYf1V2skB7WvdfBpxJdXHa2eHgy7QjQA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by IA0PR12MB7700.namprd12.prod.outlook.com (2603:10b6:208:430::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Fri, 25 Dec
 2026 11:35:57 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0755.011; Fri, 25 Dec 2026
 11:35:57 +0000
Date: Fri, 25 Dec 2026 13:35:48 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Keqin Zhang <2024302183046@whu.edu.cn>
Cc: Petr Machata <petrm@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mlxsw: core_linecards: avoid deadlock cancelling status
 timeout work
Message-ID: <20261225113548.GA2952904@shredder>
References: <179789223514.243262.1642745619989457677@whu.edu.cn>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179789223514.243262.1642745619989457677@whu.edu.cn>
X-ClientProxiedBy: TL2P290CA0027.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::11) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|IA0PR12MB7700:EE_
X-MS-Office365-Filtering-Correlation-Id: 171a3f56-781b-407b-43d3-08df627b3e29
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|261223233116899003|366016|23010399003|1800799024|11063799006|56012099006|261009221227099003|18002099003|22082099003|261009220027099003|261102123227099003|261009221727099003|261028144727099003|261022105027099003|261009223327099003|261009223027099003|261022075727099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	gIvVe1Ow76NOcaDWx3zokJ2o8V0QbG2B1wsJ3b1hYheyMmJOAS84oi8hKDo2MHqcGhrt6T5FI6W21MhKSFrHZafbIYNysnxcjOIDKHSb0QkzTApBJUSzxjHoMkyiNjPgomdTb1jEYCYDtUJ52PnWx+qR45fD7qJUyiGRKCrTEozQ2ZPWTAxIm/tmo8seCjE6tyCX0Bqq1Iihl+GMLT0wZCSq/kDdTUarHxCg6UgiUeZ6iHfzTn/KZRkoDws/XqZy49NjDj19cdqRuXsoGD4jEZH90+nOxj2FkPQ2AzY/iQubCTBGPuQas6zZOuasawORrR/HLPkG+4S2hO1wAMi7PKFVbT/PR9mwJiqUZCtggJ0F+p9Gx4CaN+cM6yifAzKnUq8XiFkX7WCTEUKRYudTGo7gBh3EbigUupSsnSD/45BmYAeKVfXVxLhwKjPT0eILypqE1dmPk6BEfCVPf0e5tmaPSZ1W3pSe9CeV37hGmu0pNpg8ViNUcPrEy24S5GA6MVmZLpzZ/2FUdJWjCqEHex8leymYNTmtZo35jD/3FtLfWxyjOGUBjB2XmS2NsMcfskN7u2DghJ6GEDVjx8eTv8Qp5PpZg+ur3lIfeznx6Bnj+r4w84UiwZ6jvbKtJR19VmRFoCf54SzhE6HTDvDkMUI2huNW9JApNe8LU9XDzhA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(261009221227099003)(18002099003)(22082099003)(261009220027099003)(261102123227099003)(261009221727099003)(261028144727099003)(261022105027099003)(261009223327099003)(261009223027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?TzioQ7/8B8CUZU06W92YPd9p40pnKxmZBnauePj8d2EmP2D2pWR0hB+M9Zk7?=
 =?us-ascii?Q?DcS3lQJ7KZn803BGRwBR0CD3lAcbtCQiEfxFvkLAzCEsC8MDr3t1IoBv0w1l?=
 =?us-ascii?Q?aUboCAQESrjJq3zdYAYY17GfZhVi0BsmNAVKgVevZEsqnK+n2xx8T7YH6vMt?=
 =?us-ascii?Q?wp1/cAbrBTKXegCj+BDHdLvrgzPhPHE0SEvbnwIlrksH3lvFb/clPR5rOenE?=
 =?us-ascii?Q?aVB+Ql6aEi9GwWgNAzjcur0JiOQOF7SmfRt1FEi/RfUWeCoTvJvwniBMEoMl?=
 =?us-ascii?Q?KBm1qU5RZe2m0i3q6qgn3qUFG7dMrM9O6/wYvkBItolTuz30mNPYKgUW8nbA?=
 =?us-ascii?Q?C+vZ8ah3346SKZxhdowUerDuCeUatjoHyohf6gQH3H5VxMUpkKRJ9NNeyi8a?=
 =?us-ascii?Q?oPx0/g/EdIir29d+n6eQWFrIZ4MsTVgyXxFzmXuZRhjgPmX8f2DIzT02ZXPr?=
 =?us-ascii?Q?/TCGp6rHvc3TfbTDF1lZcH4NcdRlm6GSLAXh4Ndklwn3pbxxfS4MtVY+ulyP?=
 =?us-ascii?Q?BbqHCZMgzwotMUdGeyy+bookFemhx998oF7o+MLGDtDrW7onXHedOejtRMxz?=
 =?us-ascii?Q?sTWLulG86vxd0VspLltKXfSYxVriNdHplqgtaNH4aiCCymoh7972YsFc+YRS?=
 =?us-ascii?Q?ufWXi6sNanfIYWfwruEd60qSN/SCrlfTOoQiA4fNhGl9vfOIYKmQdBvSPKeT?=
 =?us-ascii?Q?mjFVOO9NAvXsDgnZDyrOZV2kPh+d394bc78iVhZ/8rDGNER+b+ILZgFLeDfM?=
 =?us-ascii?Q?c3m/6k0sGskwVVRasNRuR01EV6INzPfLQOI1F+eTYA6b1qWxRl3zy0HlXTNd?=
 =?us-ascii?Q?muw4AiC29pU/Aym7nwU3frOFSjisMZGopiHhGyQxdG7c1gs8jmg8MLzBKPtC?=
 =?us-ascii?Q?ohRodr42LNbDmTdRwYUc1YdbLljyp/9yDBG/DBBZRpYVtouIt3p4mQ4d7NvL?=
 =?us-ascii?Q?sthNS6wyto7rad1TbhEsBOdNBT8jYTud/Z+su6z8GoUkLEY5sFUCJO/D5Mdi?=
 =?us-ascii?Q?d2txzHi300tRlr9kaat0+1Ocay5VolibjVMyYcERlFb6y7WUnPAvv4Y6upfT?=
 =?us-ascii?Q?DBt7e2vD4aQz8qAsG9Ll1+P8wSjAvWqc2s2ROcnmSbW787u8eqaDX9xHUlK3?=
 =?us-ascii?Q?ms5ZIvaBoh0S/luKw7jcxq3s9aopGEYJiOm7/PDgptCsl6VOXGdcbFildven?=
 =?us-ascii?Q?tSF57Py9Tbj7Q2woqDy2CzUfCsLbbVUM6plSVAkletusBmP9kYWTEYkjlO/S?=
 =?us-ascii?Q?uwyGZlx27FPjXpPYhV3KOleWXurciiMSDmMugYw1DkOhh6bGHlg8IBE0ee4I?=
 =?us-ascii?Q?MqZQN7unO89SmKE2igR8N5pGtQXHRRPwNLDGpkJvCCubuwc7yoRLmeaBom0r?=
 =?us-ascii?Q?s8Lo8k+D+51eQ7c0DiGPYnaG3sedigyE8UkU4XtazI7gugFCOLBt+G34a8RH?=
 =?us-ascii?Q?2v7VuB+es/A6LKUkWUtBPHGtl27DdL97ssMEPrjSmPlmc1U2xYHWyVkuCuS1?=
 =?us-ascii?Q?o1zDLcNHdGFxceaSGwYXVYPOilISDwO4jEm7UL8ijcpQiUHFTuJHYf+6a8UN?=
 =?us-ascii?Q?937O9HvXnnk2wzC8yKd20vfIstJZQxSMlDj7hiWs//7n2fCnhJtFDwMOSd7/?=
 =?us-ascii?Q?mN966vAp8vYbOS5BSA61ZMcYYZjv5C5VICdMIPe3q1q691ADn/iGNayCNm5D?=
 =?us-ascii?Q?G+F0RMuk8tUMElCd7T1Su4mz84ZfUSiDUMxaEC1WWXdlzDaWfMR51HWyMHkE?=
 =?us-ascii?Q?OXwT2cAweg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 171a3f56-781b-407b-43d3-08df627b3e29
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 11:35:57.4757
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Bous04X/SuslYjsJMpK9QtbQoBUmyxbwfB1e85ori/m18TCsbqsQX8IUYRUE51vA2F1ChB4CNxdfiIu+ouMCxg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7700

Subject prefix should be "PATCH net" ("PATCH net v2" for the next
version). See:

https://docs.kernel.org/next/process/maintainer-netdev.html

On Tue, Dec 22, 2026 at 06:30:35AM +0800, Keqin Zhang wrote:
> mlxsw_linecard_status_event_to_schedule() and
> mlxsw_linecard_status_event_done() call cancel_delayed_work_sync() on
> linecard->status_event_to_dw while holding linecard->lock (called from
> mlxsw_linecard_provision(), mlxsw_linecard_unprovision(), and
> mlxsw_linecard_status_process()). Meanwhile,
> mlxsw_linecard_status_event_to_work() acquires linecard->lock, causing a
> deadlock if the timeout worker runs concurrently.
> 
> Track timeout arming with linecard->status_event_to_pending under
> linecard->lock and use asynchronous cancel_delayed_work() in
> mlxsw_linecard_status_event_to_schedule(),
> mlxsw_linecard_status_event_done(), and mlxsw_linecard_provision_fail().
> In mlxsw_linecard_status_event_to_work(), exit early under
> linecard->lock if the timeout was cancelled or superseded by a newer
> pending schedule. mlxsw_linecard_fini() continues to call
> cancel_delayed_work_sync() without linecard->lock held before teardown.
> 
> Fixes: b217127e5e4e ("mlxsw: core_linecards: Add line card objects and implement provisioning")
> Cc: stable@vger.kernel.org
> Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
> ---
> Hi maintainers,
> 
> I noticed this potential deadlock while reviewing the code paths on
> v7.4-rc4 and would appreciate your review on this minimal fix.  Please
> let me know if you prefer a different locking order or any adjustments
> to the commit message or Fixes tag.
> 
> Thank you very much for your time and review.
> 
> Best regards,
> Keqin Zhang
> 
>  drivers/net/ethernet/mellanox/mlxsw/core.h        |  3 ++-
>  .../net/ethernet/mellanox/mlxsw/core_linecards.c  | 15 ++++++++++++---
>  2 files changed, 14 insertions(+), 4 deletions(-)

A simpler fix is to use mutex_trylock() in the worker and re-queue it if
the lock is already held. This is safe given the cancel_work_sync()
kdoc: "This function can be used even if the work re-queues itself".

diff --git a/drivers/net/ethernet/mellanox/mlxsw/core_linecards.c b/drivers/net/ethernet/mellanox/mlxsw/core_linecards.c
index f801f04cafb7..a6ef0aca6ee3 100644
--- a/drivers/net/ethernet/mellanox/mlxsw/core_linecards.c
+++ b/drivers/net/ethernet/mellanox/mlxsw/core_linecards.c
@@ -813,7 +813,10 @@ static void mlxsw_linecard_status_event_to_work(struct work_struct *work)
 		container_of(work, struct mlxsw_linecard,
 			     status_event_to_dw.work);
 
-	mutex_lock(&linecard->lock);
+	if (!mutex_trylock(&linecard->lock)) {
+		mlxsw_core_schedule_dw(&linecard->status_event_to_dw, 1);
+		return;
+	}
 	dev_err(linecard->linecards->bus_info->dev, "linecard %u: Timeout reached waiting on %s status event",
 		linecard->slot_index,
 		mlxsw_linecard_status_event_type_name[linecard->status_event_type_to]);

pw-bot: cr
