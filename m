Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055574;
	b=I/KpFG4lwV2qY6QRliZUvgjmdj/u/mHIWlkkrF2z1xefuyVteXa0CcZpbRgRNTkLC8Ps
	 +3grebwLfhlgcn6knwme3rvB+CBvBS97VH9oq50dBeJZW8coTQ6bPCGsijnza0u4BiEif
	 mbYiu2LfPnBnQI67tjiKSAy3JBWPxT6bgJ/HB4grSb9kph1iUp+5mgD2og+b40ifUiBiV
	 8COV/gnbDf46gAmYQroL1Ji+K3niWlfvBpJP3cMfD7quzeVA0+VjwIgZivKnNZSAUbhuh
	 ylRUw3aOcZAtC2pQ7sd/edUjd2VfMtCkLApLEAzhMMd21cowUJRNpOVY30PDfA7ruIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055574;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=FZ/qn2dBkzhPas851LtX83IhR3R2AU/69zKGE4hNo0k=;
	b=IX+3viwI2eOP0stchskOxesD4Ah+Jfo7sVzWmmWh0ZA0hmCl00MSXcpNy4iZ/M7f91W1
	 yoUCPe+tnwCRXqFRjcOpwcT3rkr0KiJYB3LJxgTlnpuC2lNhrrcR1j8IBNvJ4/YG/OsJi
	 lOWmFQw43L2rZjyNVK8pz0Jx1+VvjE7JJcs6fY+NPMOl6NWTUKDwpljxpjeFpKJxcEed2
	 WtBIRvHZ2EpcUXpnOFRThRRMPJa70KBLxz6IK4bXqOfOnDkRMhhy9WUJrsRkhfrrIcjiy
	 q13MjG6ApFVPC98oDoINmYS6cBnWsaJYGo4hxExqPRI8bNsYK9SB4iMHaU6TuANzfnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GdDbh5d9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.7
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012007.outbound.protection.outlook.com [40.93.195.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3846606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:19:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3846606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GdDbh5d9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WYE4+EZj3U66V/oibH2Z0mIcsEWU9ajhKhk3PhR5J5AK+zYIvLey/Vr+oPPV33r8n0NUJ9Xq1vEg47CgXFEDYuocytt1KbYaanWHFNy1xyfzA/ghCtuEbCJS3OWDbUWj1ZPtHIlhGly8HdljEwI0gQJyvoeU9ItzIEntCa0H7jZCnVTELckEQvcvEKcdWOJLZxj6pxAkdKbUzRn3bPPF/viw5Jvf/86+pagDTs0BbvmQ3p6wVg0fgojMDxe9EV2YpSCAtO+LAf6NZpawho3IVeKnxdnTx230nvaVtJ6nBG3tHxMzA3U+3CwdGuQzClAXX9/HwWpnwMDmvby/y9z9Sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FZ/qn2dBkzhPas851LtX83IhR3R2AU/69zKGE4hNo0k=;
 b=VraumZ5vKf1R42rhMjwS9wsYf+lqKVkP2N4QWf1y0QJ6M9i0ct+HdJj2MdJBWec/E5wIyppVDRZ+HvLMbGB2Ml/+z+dK8txmEBf4vZzA3AYQQyi7UC89iaUFcl7LaVt+fkET9Ka/Ui3V8hat1EieUHCReNhUcH0+WUCozIGUZxSVxdo4vsglR5DqD/2SLkmQKPvuRgcDs4AnYHwNjZIUOLZPdvZPzBOHjnIptFs06Y58IYQf2RFKPLVcOBt3TfiEirzC1cYIkWFu3JbBWn+tYRJbE4J8ORQJJ6QlfPgQoxCUNyhehH3wfQ99ptcoAYktEpHcaZIE/XH0zIqcniSJag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FZ/qn2dBkzhPas851LtX83IhR3R2AU/69zKGE4hNo0k=;
 b=GdDbh5d952kb4ke9sxrMyYPFsE5vlzABPHLqPccf+aoDaN+6/7l3NImRVOuUGYF5SisEC46VnM0Im/RJotNmSWVh0u05shwNsOuF6QnKz+KZELVFa5zFI1AvMgUDjzQpS/xQ9ynB7MXPLsESAAZNg41wSrXfaFRTGszbEWovAS+gpxdu9fcoR9YYFa2mtg/XcoxMkBKjNhTnE2PFs0GixWIFVreN64dfElz/jl0JAFaPdasKsi8IPbAU7KG4nDXHF1zxclxhrKLUXti1QVjrQwxJIZtWQRzTFS8Y1gJxgavpcI2dCjAXU8vLGICnWhe7nLeKtHlffpiEcl/95yjkpA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by PH8PR12MB6793.namprd12.prod.outlook.com (2603:10b6:510:1c4::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 16:19:28 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 16:19:27 +0000
From: Andrea Righi <arighi@nvidia.com>
To: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>
Cc: Masoud Aghasi <maghasi@disroot.org>,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCHSET v2 sched_ext/for-7.4-fixes] sched_ext: Fix unbounded format string reads in the bstr kfuncs
Date: Mon, 30 Nov 2026 17:18:26 +0100
Message-ID: <20261130161913.1379563-1-arighi@nvidia.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MI3PEPF00008C06.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::468) To BN9PR12MB5179.namprd12.prod.outlook.com
 (2603:10b6:408:11c::18)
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|PH8PR12MB6793:EE_
X-MS-Office365-Filtering-Correlation-Id: 0276e822-5600-4aec-b698-08df4efdb457
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|23010399003|1800799024|6133799003|18002099003|11063799006|10067099003|56012099006|261021123027099003|261021121427099003|261022075727099003|261009223027099003|261022115727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	3wFF9W+cqyw4JX66r2FQsQcdbzxzdQPwGUexjtJxS44UgD2xHP9Mk5OOohAcjknIiQBUwsfsUELZM9opLQJ8hQm3+onUDDQBWowl0PKLfv77zGyvrt4LSg/CBZ/f6S+qciKCkvbcLvbjd8zReaNI64/f09mlZvIykYdkaKhdlCwKE/xP7zlwg4CmzHS90cx6LmNUkO2Ik3ZQOzdzQPQv0ra4JSLcOj16vELjh3jUd+QNfyeQigub26tfUxzroyr8cmsjMhAjI+fp+h+6mII5cYAoM2Y/Pn38mamR/68GitF2mXw2inzgAMYnIrp0jt6o6gRQ1APSM58PojwrWzyonBdZAqcMCqcewvarLfmaL1gbLGK+v2cvFyvLaGGWvmEk7vyk+DYpoPKTvgYhfqyJXWaV36LXp1R2E7Sv5AmZldcmedO60LXGw5uGVBhRzFa/Rt7lxOPnnaUfvRZ8KgUqckAPVxZrPVN4uWFDXubL4yzrwGpU8v7+OZoxhPmWJ+v5yqFwC/7sFynqxlRcpr73YnGR9ioYZooJ41PRctzchIZ0qjzitAsPinP+JTUWQqYsYgdYg8KuQyLloK4sJsLSNDgappBNI4nxtWvBxHhZFBSXzwWzceJEsJ2I9yFnbPO+oesoSkCAgZkXenHubYWjIP9ROoL/xcT5tQY86N5a68w=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(6133799003)(18002099003)(11063799006)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261022075727099003)(261009223027099003)(261022115727099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?pAhWn9+zEOP2YqR034rkbf1WWLh9nG35rqgZhyQKWVqbJGQAdIJGMLk9B50G?=
 =?us-ascii?Q?3BuYeJZb8jp3xz3tp+vueCdnV5/TiyZmDcZ1xImg8cf6748F+Q0edRAl3wUv?=
 =?us-ascii?Q?mdhLq9T/zMWu+sO2LKgaonVOwMh2mxhm4vtMw3uSsX376xv+2ihAk9f45+Jp?=
 =?us-ascii?Q?SIAl801S+8S0UV8nfrkaqoVcy5rsiR09zBPTkZknzwVH0isMLQ6ze8wIcfrh?=
 =?us-ascii?Q?wDgZSXOmPlFoUtN47XrvnuZ5vZVi4QGZIX40GA81D71LzN2frZJ1Zyh9lr2W?=
 =?us-ascii?Q?MaNYZckZL0ZSKTcwStALPWu5TYs/lIRbFPYFWQNU6ubNfASMNDxhfKS6plQk?=
 =?us-ascii?Q?zzTyCtnRf2W7ICCeI2EI6Zh7Jn88y3UcSS5IuM31SAP0hr1AunQgbrFQXsr1?=
 =?us-ascii?Q?oYs/r4uqNISu0EaafVHPENjDUwZTFOMdJ5HBiwv6IVLaG+r2v+OyFJzkJaqm?=
 =?us-ascii?Q?oXMui7enTD/j3EseIItpUj2KkmOsN1UCJqQ2FeC+Is7fNzxk3TQPp+m4klMx?=
 =?us-ascii?Q?XEFBpucYg5nGmFs9LAxo2Sa7jY/U+1ShUOaHZ/BNMya8pumo01FYjSFuutb4?=
 =?us-ascii?Q?6SGAcygC1p/sfC7wegkKgkXKtPqblWLyjUKx0WDNVsBLfIAPFpVht9D+GZD9?=
 =?us-ascii?Q?oyzuuJ2jBSUX76qh0ISyAAGAKh61WhLaQNeTKk8uKpVCeiYkNWPBRMJiIv72?=
 =?us-ascii?Q?Gd5vsZ7jl9u4AuVd3POGMf/3SfV/HTo5oesX1mRk0o2isPmpJ33BR6KzHdMp?=
 =?us-ascii?Q?9MvyqtZOeFLGoweV9z1ugnKjdIVLJa+pgk25CkwekLajvJJASYrHw8Od18T6?=
 =?us-ascii?Q?BGm04foV/rUl75QuvQyGYqufXKOaQar/Adv3Ae5wlpcbfFIXqeO6rDgP41kU?=
 =?us-ascii?Q?fOClsS8WBqCy0n/tykQmki7fT84np4bnI/mDKwFaUlrmqY/D1fRr0sIcMem9?=
 =?us-ascii?Q?te8I55JiqoUtjeXmwH/m2Oa8duzzEl9fmlUc2GQFhyR0OFx0Yyg8nMocx/bN?=
 =?us-ascii?Q?OnpbXd7xaQ1UgMCEg4yh3+V02kZQm9sCYjc5xS/FzlECohB/tlm78bcZdZb8?=
 =?us-ascii?Q?LNlOJy28i/KLSrJ9RRoM1Tks33dyTq5dOte4MERIBxSZgAG8haUqbDGmP9UH?=
 =?us-ascii?Q?PKIkrgVQwCN0F50NO5jSyTTQigJERVVw74ROBvfMtkQdYSb9mYp/rGtbP/nY?=
 =?us-ascii?Q?30j0OgHJy9cmGZOgCEztNoTbFPxf8mfKNnHXwnjI9I7vsYU/WneJTRt5KPj4?=
 =?us-ascii?Q?11zDcO+hhB7nithSi0myz23N1tak+Kafu0DTSti6HaGGYSAwneo+Ou3Q/ILi?=
 =?us-ascii?Q?ypj47Lxd5l4UuzQlgqLvwaYvsd7P8/ePlFyXwfsjzI2ApfWIwt1w8FQDwrdT?=
 =?us-ascii?Q?+CqrsTEcvZmv9UwaUAyKYojLZyMUFjN3Ttn/g1Zr1qVRhKJcst+HhbYtElfY?=
 =?us-ascii?Q?PuZgCyWwpR/AccNld8ZZypBr6fMkbQwU84ExX4nATzlFkyy4VfUl+7IHczWe?=
 =?us-ascii?Q?BhbP5uLyRbYNk9kKmhAsgb7J+3b+yIChKcGfOdnNUdyESp3uHYAZSPeFR/fW?=
 =?us-ascii?Q?3HCHXVhmDkFQNpIPde/BRTzTViDQoK3b+wgHN6Uh9K6s/Dzvud9pNqw458tt?=
 =?us-ascii?Q?zbM6Bsg+wecOeOEN1pyK9VCm5/ZZpSmHVhhOTccnoOOV9bR+8C7vTCZ2pNRn?=
 =?us-ascii?Q?UV3gOwdPSTSgGONgusI3SPg5IN/HGEfUz0zokRXETXz4xsoa?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0276e822-5600-4aec-b698-08df4efdb457
X-MS-Exchange-CrossTenant-AuthSource: BN9PR12MB5179.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 16:19:27.2873
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tuae/kA0+U7H6u+2JsXBfHru9sqtykADhMkN7+OWaWj3mtpwYZrW5iGdbpf9vdheO/2DruV9AHuEex6TTi9gfg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6793

The format strings passed to the sched_ext bstr kfuncs are only checked
by the verifier to be readable for a single byte, so an unterminated
format makes bpf_bprintf_prepare() scan past the end of the BPF object
[1].

Annotating them with __str would break compatibility in both directions,
since common.bpf.h places the formats in writable .data. Instead, copy
the format into a private kernel buffer with a bounded, fault-safe read
and use only the copy for both preparation and formatting, leaving the
kfunc prototypes and the BPF-side wrappers unchanged.

[1] https://lore.kernel.org/all/20261130054957.570822-1-maghasi@disroot.org

Changes in v2:
 - Add a patch to disallow scx_bpf_dump_bstr() from tracing programs,
   preventing a nested call on the dumping CPU from overwriting the
   format snapshot of the outer call (Sashiko)
 - Link to v1: https://lore.kernel.org/r/20261130075303.1261456-1-arighi@nvidia.com

Andrea Righi (2):
      sched_ext: Disallow scx_bpf_dump_bstr() from tracing programs
      sched_ext: Fix unbounded format string reads in the bstr kfuncs

 kernel/sched/ext/ext.c      | 55 +++++++++++++++++++++++++++----------
 kernel/sched/ext/internal.h |  4 +++
 kernel/sched/ext/types.h    |  1 +
 3 files changed, 46 insertions(+), 14 deletions(-)
