Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798527465;
	b=qWsy88RXY8DeHSiX0lyRPNAUJ6ja9bHwfuvgLRkNKZXZerDyizZQ4n/DQduJHytdsVak
	 bJxfmrGdXQkyrRlCu9RFNfzr4Jw+9MMqXiISyKRLPLPmSQCZ5c1C/M25FBvmMqrF5JtSX
	 ZJiXnZ0fkOS2WqS7fraKeM4UuL47Jc3ZIPDxN6L2Ss34+1GsV8L/0sjZSi0IsXv1aXCbC
	 YRAXVvUOuadAI1Y8MEQJUv4zCZwzfOVTCMJHEgeTPhgu/1vw6rtyTIJgwzJWqcpYitsl/
	 DfzWOugyQfGXOfzxYlNUvNYtRT/Y3NYEYhFrV8EWcLlS4pxo0LXglis6vH51MWH0oMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527465;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=vKBtjpXtR6K5d9kRqOY2+EExsVfmuP/XEBP2iH94uG0=;
	b=s4J2QPui/mXmAzanU752rEJi0JOdjn7uPerTACl5kZCLk/zhdiBL7o1xoIIVq3ldCCKk
	 YNFwVZz3TklHY78Il/LrFyLGLhr4/+90U7ayFzl++5xqbHNZqxcc4SLooEgEfNdFgvszn
	 Qxr+bMQCbt4036pVDte4qvLIi5zTsDpm9xv7gTkBcCfC5kBiiVseiWzPUIgRg8SDBSmik
	 /KH0nPW++ISL/d3QPpcZ4KcM4UmH/bAaS7REw3GGJ1JHxsb3pmxXl8Sd0jg0vrVYjnl7P
	 8sSMrYEsVD7zGuilxjVZ6RJOPSZJ/waUFAG0DNM197z3fhZMtZO44IbT2gIH4HqvI7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=TXMn+vWn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.56
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010056.outbound.protection.outlook.com [52.101.85.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E7E3606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:57:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E7E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=TXMn+vWn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=COBjRHe7HLD4LmADa/sHvdUic6+HSXww10E9f7XNRgkIsSjxMWwon5oRSG4aBQk/+L781dnTkkmUTPo/g7iODOrfjgPUScLNCA02bDIEapK3XA+XFcKEqYlSrVyKrRhYVYudt6SQlsiSkigrZSeLiTYWVIOVz9JlgcfNCcMP3pxgou+zLTJxmg781EJaFvpn+IW2Ae6ELTWbXsUGMQnGtX8rTKwKorBlh8aGh0ZfRj8YHFFZms8hpyWYO34L74saqV9L7RpnQ2UCg993LjUAu9T0+sIOOLBV0qLf1UzJob7YD9RSItBmT/i8OIiylet0SiaXPDSEau0MfBYclnfkuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vKBtjpXtR6K5d9kRqOY2+EExsVfmuP/XEBP2iH94uG0=;
 b=Dc4LoFzHGGaIvOMkwj7feZhrLG8d4lRbryw/NRy1Rbe8AnyI5G68BF4RaleePSKHvrh5lE287r9Ju+t1K/jyekufO65QIcJAFOO6MJFLUjRUV25qZbYh02Ikni80ohpS9rpb6re00GBVoTVUiHGKxfT/xCoBOBYtHheLkP/dC5hLE+a5duMUpvZOjtueyH3L24Mr42BPXe5cljCmbuwBmxOMdeWm676cx/qyZYvNtBIE3cxHv2k0gSfpD8SqOqy3NblzMDWytZ5+C3SVObpix2/EH73eFkBciD7QkycyHrVVURCwKzx/8SIARVwhDnmcri2YLZ5wTq+FqaW1h8kVXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vKBtjpXtR6K5d9kRqOY2+EExsVfmuP/XEBP2iH94uG0=;
 b=TXMn+vWnXkIicWQ021cdjybDhf3+YYIsVT7yLOm/C8L3J345TFqOr/+ncJkdgEdqBRuhdldeiZhyekWJ2F310gHHKu8UbNm/Ij0lMc3XKAezocvFMaZt6gd5QERcn0xDQDa9BA+XaEIAvg64c9Hii+e6vvgatBxBoBfRT6GzkeNnKGvhRPsduyLElAT9VQpNaM5psdn9CIIHERgeSNOhTDXGxW9Pp3pjc759O168daR0J1eo18X7FIYbyzXuRmXoVLgBRZdbGVmrgTpYEF89Hn83w48bDYHNnP/3mh/bHcEZog2/Je5MS3/r4AgYhMpI04D6yr4xbyzDDlbLAJaumA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999224.namprd12.prod.outlook.com
 (2603:10b6:610:302::6) by PH7PR12MB7186.namprd12.prod.outlook.com
 (2603:10b6:510:202::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 06:57:39 +0000
Received: from CHAPR12MB999224.namprd12.prod.outlook.com
 ([fe80::e6c2:bda3:91c7:9d17]) by CHAPR12MB999224.namprd12.prod.outlook.com
 ([fe80::e6c2:bda3:91c7:9d17%6]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 06:57:39 +0000
From: Kai-Heng Feng <kaihengf@nvidia.com>
To: Tony Luck <tony.luck@intel.com>
Cc: Kai-Heng Feng <kaihengf@nvidia.com>,
	Shuai Xue <xueshuai@linux.alibaba.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH ras-tools 3/3] einj_nvidia_ghes: add CMET injection for NVIDIA Grace and Vera
Date: Tue, 29 Dec 2026 14:57:22 +0800
Message-ID: <20261229065722.21073-4-kaihengf@nvidia.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261229065722.21073-1-kaihengf@nvidia.com>
References: <20261229065722.21073-1-kaihengf@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TPYP295CA0054.TWNP295.PROD.OUTLOOK.COM (2603:1096:7d0:8::6)
 To CHAPR12MB999224.namprd12.prod.outlook.com (2603:10b6:610:302::6)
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
X-MS-TrafficTypeDiagnostic: CHAPR12MB999224:EE_|PH7PR12MB7186:EE_
X-MS-Office365-Filtering-Correlation-Id: d3870079-137c-4329-fe99-08df65790744
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|261223233116899003|18002099003|22082099003|10067099003|260925022911599003|260925021911599003|260925021311599003|261022113327099003|261022115727099003|261022075727099003|261022105027099003|261021135927099003|261021130227099003|261021123027099003|261021121427099003|261021133027099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261028144727099003|261102124527099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	2bm/U2dSCxAXuuaeIltLsFSm3VL7eTFTMbHmL2GkNT/SZb3GPuzZ3LU+H+x5VDNPRU3DiohrPtsEiXuygZPFjJEAAsDK4AD72MXNx9kVpfH7c9DnGBh296ia4QGYdHTdk6+P2KxXVv8JSJma9/CjSL+7FwvYICZy2bHuBZzYJRhtSVgkx6rcdKAEN9/ELc6h1hYRBtlvlrYVEp0A2DQtbTHPxyiSUmpPURUGke8l7SU6P1B8EpMRteUnIeVydWuR28OpDwJLPlupCqKgX3UFLvLur/zB9tLJb9pW8cCOUOicsHZWSr4lDu6IppK0Hulk85YpHz1mtNimM/mnWNvRxuKoRxyHQWPKC7PqaNHMuZ/sUMMfaXQYb9gMJyPt+rgbA2aqqQ/mbGApfk9ei3SJoVbYL0/SLwwlYW72+XhfO+rtmNtusd3SNsuOXfeVXOfM2MGmpj0zfZx2Ylpx3xrQmAKEjrsPdlf5ipS9XhpJm0n1XTu8qWn5Fg+VFrLc5fl4KRUtTx/f7fD58YtZkrWlHechuS8odeIIP46yIetxt/w4ykyGyvzfn8t68m8UDJy95HQKz1q8Ca70BoJGpFPs+RfxysLLY94DM1JeeLtU6wllf0/Qni+XKdz7kHFY0zIGx+k5oA/Ra50IiEPSfCVCKZivqziHAgx23TDZZUNRV9I=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999224.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261022113327099003)(261022115727099003)(261022075727099003)(261022105027099003)(261021135927099003)(261021130227099003)(261021123027099003)(261021121427099003)(261021133027099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261028144727099003)(261102124527099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?X+dRKRZk77RoGOMa7pXPtO+SVIHhFtQqxw/iC2VL8FNDFOrmQDyef75dpQ1K?=
 =?us-ascii?Q?z1WH4dffgW/E7b9dEhRYD+ZlDrfgqF0vwaf16E41NvWn7vro0rRJkQmlhT55?=
 =?us-ascii?Q?VdBH25jMnided1tx8s7ieMWOoqCWDgp7gfxyY8BcUIBNF3odD0mE2OtdUT29?=
 =?us-ascii?Q?Vvhrfi4zx7bcIbXwpBMlXJ6kXogloPL5iI8fy4jfcokHalY2O7x2bo0mcHuM?=
 =?us-ascii?Q?sYB3WTKsxQQN1vsQ+0fzPjGF3Mk+fo+Ceq3SDwa9mjB2MxXsVLL4UCDa9bN5?=
 =?us-ascii?Q?aPF2A8Hqs9Lc2ID06aHEutwJq8DZm6vMl3ro91r4mqQ6NK8j/GQTkt2Y7stv?=
 =?us-ascii?Q?jwMj1hf1Lb/GK3aIpSthw94c9nCTh4PsDUA6lY5YBJQ0TEWiZDIi946Q8ezc?=
 =?us-ascii?Q?qL53APNqNz1s3/UIlwN6Tv3VOhJmbXvFC4fsxAYy0MFEx2X7AjfeApShtWDI?=
 =?us-ascii?Q?/SW6xY4f2Lr8UCvrinJ49wpE9KIbTfQiu2iEDnUTuxu5QjxSbJAEQCk8nwiy?=
 =?us-ascii?Q?eRwzusP5kaZeMZF4mLm+cpZ/qu+Ybn+vh/vGNsSPBzk/PG/5oWDlsDkBvNpO?=
 =?us-ascii?Q?HVPSJa1jhiFm6k22B7iJ+P1nMV/nlAcX6MoGgNajw6d3SNSC/mPQ+0Du6xE+?=
 =?us-ascii?Q?jKAcnUFL8SzpkXokmzYAnSxeVZMxahbEe3KUA/CMiVxJsBpXQyok914XcQPY?=
 =?us-ascii?Q?X5tQyIJf1pU0e0lFI4Yrd9/2hQhqW3luJB00QYAKBU9h3v9UsqBrjG0p3Lwf?=
 =?us-ascii?Q?vM3equ5H/pNzWaY8OCVI46NgT2AhUh7ZKp72kRuhF2ngBl7smYzz2Bj7KPZL?=
 =?us-ascii?Q?GNH1VynH67ShJbRXINt3ZlZsPrG68jUSv6zHmrLQTf25MU8DlPNMwpOhvTBD?=
 =?us-ascii?Q?m2fiFHxRRDui5/1J9ByCftfEiPhfS3eG67USapGn1fku64vBfRP2qHk+mrMl?=
 =?us-ascii?Q?mmwziJV19wHV+dgHGCETFPFB6lVFY0cFkObRy4zZeI8t099Ah/XyLmFw5hNa?=
 =?us-ascii?Q?+Y5TViuaaeOwxsP8VXNp29Q3PCSVsc7GXGgcTZisih6J/TBAsUCVHaRjL4rK?=
 =?us-ascii?Q?+DM4dm9R1aHRiWWPiOUmyjsw9ul5hkHBC/d1T/vRqlAgfxzB9UPDBgKWlByu?=
 =?us-ascii?Q?5kBHf50g+R/zj5euFd9hCN/1+2U8OXbz+noQNw2uODnN362XaXWseNYo2phC?=
 =?us-ascii?Q?bFeS4/e1Xnm3VLVTuK+63dxTYjGvHRC/rZLmej6T3GHtdojIZFbgvYiUqyv9?=
 =?us-ascii?Q?hGpsNgsydU2lus5f2Gszgj67ChDkC3J4bbmMZvTN4Yv/GAxBo8ZXmKjs1TXE?=
 =?us-ascii?Q?NR6Z/sdzngAKAxRHzA9mvlEIT+3b+3blM+v0O3+HCiamx7SC8oRzDX8vbN05?=
 =?us-ascii?Q?ipLNggroto92eBTmOu82wujlikGvPtzt8FxoMhdTxP7SGQH5yqPuLyY9S1ur?=
 =?us-ascii?Q?ed3+WfUNvqYv3lSQS0ejXhV0wH9sB0rqOppOpWYeas5HCcP6gTUcQyW8Ws6q?=
 =?us-ascii?Q?DYS3eCGcjtx5QPAUfOJw2qHg3BudbPqhQWmYTWQvmdAQqcNc2PYQd0majVAr?=
 =?us-ascii?Q?QrL7HNjd6u5LapjGtkB9Iz/jXqAjRMcyo39PVpyrsbkunktmpvKZYFj6didm?=
 =?us-ascii?Q?JC6fOF16wOW9xNOJV3RsNsMKX2g66TyQ0JywP2KsppMbN8rcbyh6ttKQ4RHh?=
 =?us-ascii?Q?skWiSns9N1RctkfVnZlLOZiPt3vhvaNPSfTUtbOm+HNJwxPeNFR90fKrneDM?=
 =?us-ascii?Q?2Gajly+1fA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d3870079-137c-4329-fe99-08df65790744
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999224.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 06:57:39.8313
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FHisSt0GL3tIjPemloNAOoLp4ZHrwWmf37jV+Lho+wRviA7Ai9XNqzzg52yEMGDNwhzuwoeTvitsFLeiha1xgQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7186

Grace and Vera use different vendor-defined EINJ commands and CPER
formats for CMET reports. Add einj_nvidia_ghes to select the DRAM_API
command by SoC ID and check the report from the bound nvidia-ghes
device.

Seek to the end of /dev/kmsg just before injection to exclude stale
reports. On Grace, check for CMET-INFO and 32 registers in order.
On Vera, check for CMET-NULL and one empty event context. Vera
requires a kernel with NVIDIA Vera CPER decoding support.

Run as root with exclusive access to EINJ and read access to /dev/kmsg.
Set error_type with a successful write first. An empty selector cannot
be restored, and the kernel can echo a rejected write.

Save the five EINJ controls the tool changes and restore them in
reverse order, even if a write fails or the tool is interrupted.

Signed-off-by: Kai-Heng Feng <kaihengf@nvidia.com>
---
 .gitignore         |   1 +
 Makefile           |   8 +-
 README             |   3 +
 einj.h             |   1 +
 einj_nvidia_ghes.c | 664 +++++++++++++++++++++++++++++++++++++++++++++
 5 files changed, 675 insertions(+), 2 deletions(-)
 create mode 100644 einj_nvidia_ghes.c

diff --git a/.gitignore b/.gitignore
index f640af6..02bc28e 100644
--- a/.gitignore
+++ b/.gitignore
@@ -1,6 +1,7 @@
 *.o
 cmcistorm
 einj_mem_uc
+einj_nvidia_ghes
 einj_pcie_err
 hornet
 lmce
diff --git a/Makefile b/Makefile
index 59c281c..73510fd 100644
--- a/Makefile
+++ b/Makefile
@@ -14,10 +14,11 @@ OBJDUMP = $(CROSS_COMPILE)objdump
 
 CFLAGS	+= $(EXTRA_CFLAGS)
 all: mca-recover vtop cmcistorm hornet einj_mem_uc lmce rep_ce_page memattr victim einj_pcie_err \
-	tlp_hdr_decoder
+	tlp_hdr_decoder einj_nvidia_ghes
 
 clean:
-	rm -f *.o mca-recover vtop cmcistorm hornet einj_mem_uc lmce rep_ce_page memattr victim einj_pcie_err tlp_hdr_decoder
+	rm -f *.o mca-recover vtop cmcistorm hornet einj_mem_uc lmce rep_ce_page \
+		memattr victim einj_pcie_err tlp_hdr_decoder einj_nvidia_ghes
 
 mca-recover: mca-recover.o proc_pagemap.o
 	$(CC) -o mca-recover $(CFLAGS) mca-recover.o proc_pagemap.o
@@ -49,5 +50,8 @@ victim: victim.c
 einj_pcie_err: einj_pcie_err.o einj.o
 	$(CC) -o einj_pcie_err $(CFLAGS) einj_pcie_err.o einj.o
 
+einj_nvidia_ghes: einj_nvidia_ghes.o einj.o
+	$(CC) -o einj_nvidia_ghes $(CFLAGS) einj_nvidia_ghes.o einj.o
+
 tlp_hdr_decoder: tlp_hdr_decoder.o
 	$(CC) -o tlp_hdr_decoder $(CFLAGS) tlp_hdr_decoder.o
diff --git a/README b/README
index a896ab9..7be9d15 100644
--- a/README
+++ b/README
@@ -19,6 +19,9 @@ Arm platform specific drivers:
 
 - memattr: a test suit to poison specific memory attribute.
 - ras-tolerance: a driver to overwrite error severity to a lower level at runtime.
+- einj_nvidia_ghes: inject and verify a CMET report on NVIDIA Grace or Vera.
+  With exclusive access to EINJ and a valid error_type already set, run
+  `sudo ./einj_nvidia_ghes -t 5` to wait up to 5 seconds for the report.
 
 Virtualization:
 
diff --git a/einj.h b/einj.h
index 2ecd951..15629da 100644
--- a/einj.h
+++ b/einj.h
@@ -37,6 +37,7 @@
 #define EINJ_NOTRIGGER EINJ_DIR "/notrigger"
 #define EINJ_DOIT EINJ_DIR "/error_inject"
 #define EINJ_VENDOR EINJ_DIR "/vendor"
+#define EINJ_VENDOR_FLAGS EINJ_DIR "/vendor_flags"
 
 #define PRINT_INJECTING printf("injecting ...\n")
 #define PRINT_TRIGGERING printf("triggering ...\n")
diff --git a/einj_nvidia_ghes.c b/einj_nvidia_ghes.c
new file mode 100644
index 0000000..8b583ec
--- /dev/null
+++ b/einj_nvidia_ghes.c
@@ -0,0 +1,664 @@
+// SPDX-License-Identifier: GPL-2.0
+
+/*
+ * Copyright (C) 2026 NVIDIA CORPORATION & AFFILIATES.
+ * Author: Kai-Heng Feng <kaihengf@nvidia.com>
+ *
+ * Inject one NVIDIA GHES sample for this SoC and check the driver's
+ * report in the kernel log.
+ */
+
+#include <ctype.h>
+#include <fcntl.h>
+#include <glob.h>
+#include <limits.h>
+#include <poll.h>
+#include <signal.h>
+#include <sys/stat.h>
+#include <time.h>
+
+#include "einj.h"
+
+char *progname;
+int Sflag;
+long pagesize;
+
+#define NVIDIA_GHES_DRIVER_DIR SYSFS_ROOT "/bus/platform/drivers/nvidia-ghes"
+#define SOC_ID_GLOB SYSFS_ROOT "/devices/soc*/soc_id"
+#define KMSG_PATH "/dev/kmsg"
+
+#define DRAM_API_SELECTOR "0x80000010\n"
+#define ARRAY_SIZE(array) (sizeof(array) / sizeof((array)[0]))
+
+struct nvidia_einj_profile {
+	const char *name;
+	const char *soc_id;
+	const char *param1;
+	const char *banner;
+};
+
+/* Match exact SoC IDs to avoid issuing an incompatible DRAM_API command. */
+static const struct nvidia_einj_profile grace = {
+	.name = "grace",
+	.soc_id = "jep106:036b:0241",
+	.param1 = "0x3\n",
+	.banner = "NVIDIA CPER section, error_data_length: 544",
+};
+
+static const struct nvidia_einj_profile vera = {
+	.name = "vera",
+	.soc_id = "jep106:036b:0410",
+	/* command=8, count=0, socket=0, channel=0, erase=0 */
+	.param1 = "0x8\n",
+	.banner = "NVIDIA Vera CPER section, error_data_length: 80",
+};
+
+static const int stop_signals[] = { SIGHUP, SIGINT, SIGQUIT, SIGTERM };
+static volatile sig_atomic_t interrupted;
+
+static void usage(FILE *stream)
+{
+	fprintf(stream, "Usage: %s [-t timeout_sec]\n", progname);
+	fprintf(stream,
+		"Inject the verified NVIDIA GHES sample for this SoC and look for it in the kernel log.\n");
+}
+
+static int parse_timeout(const char *arg, int *timeout)
+{
+	char *end;
+	long value;
+
+	errno = 0;
+	value = strtol(arg, &end, 10);
+	if (errno || end == arg || *end || value <= 0 || value > INT_MAX)
+		return -1;
+	*timeout = value;
+	return 0;
+}
+
+static void on_signal(int sig)
+{
+	interrupted = sig;
+}
+
+static const struct nvidia_einj_profile *profile_for_soc(const char *soc_id)
+{
+	if (!strcmp(soc_id, grace.soc_id))
+		return &grace;
+	if (!strcmp(soc_id, vera.soc_id))
+		return &vera;
+	return NULL;
+}
+
+static int read_text(const char *file, char *buf, size_t buflen)
+{
+	FILE *fp;
+	size_t len;
+	int error = 0;
+
+	fp = fopen(file, "r");
+	if (!fp)
+		return -1;
+	len = fread(buf, 1, buflen, fp);
+	if (ferror(fp))
+		error = errno;
+	else if (len == buflen || memchr(buf, '\0', len))
+		error = EINVAL;
+	if (fclose(fp) && !error)
+		error = errno;
+	if (error) {
+		errno = error;
+		return -1;
+	}
+	buf[len] = '\0';
+	return 0;
+}
+
+static const struct nvidia_einj_profile *detect_profile(void)
+{
+	glob_t paths = { 0 };
+	char soc_id[128];
+	const struct nvidia_einj_profile *detected = NULL;
+	const struct nvidia_einj_profile *profile;
+	size_t i;
+	int ret;
+
+	ret = glob(SOC_ID_GLOB, GLOB_ERR, NULL, &paths);
+	if (ret) {
+		if (ret != GLOB_NOMATCH)
+			fprintf(stderr, "%s: cannot scan SoC IDs\n", progname);
+		else
+			fprintf(stderr, "%s: no SoC ID found; no injection attempted\n",
+				progname);
+		goto out;
+	}
+	for (i = 0; i < paths.gl_pathc; i++) {
+		size_t len;
+
+		if (read_text(paths.gl_pathv[i], soc_id, sizeof(soc_id))) {
+			fprintf(stderr, "%s: cannot read '%s': %s\n",
+				progname, paths.gl_pathv[i], strerror(errno));
+			detected = NULL;
+			goto out;
+		}
+		len = strlen(soc_id);
+		if (len && soc_id[len - 1] == '\n')
+			soc_id[len - 1] = '\0';
+		profile = profile_for_soc(soc_id);
+		if (!profile)
+			continue;
+		if (detected && detected != profile) {
+			fprintf(stderr,
+				"%s: conflicting known NVIDIA SoC IDs; no injection attempted\n",
+				progname);
+			detected = NULL;
+			goto out;
+		}
+		detected = profile;
+	}
+	if (!detected)
+		fprintf(stderr,
+			"%s: no verified NVIDIA SoC ID found; no injection attempted\n",
+			progname);
+out:
+	globfree(&paths);
+	return detected;
+}
+
+static bool starts_with(const char *text, const char *prefix)
+{
+	return !strncmp(text, prefix, strlen(prefix));
+}
+
+static int require_bound_nvidia_device(char *device, size_t device_len)
+{
+	glob_t devices = { 0 };
+	struct stat target;
+	const char *path, *name;
+	int ret = -1;
+
+	if (glob(NVIDIA_GHES_DRIVER_DIR "/NVDA2012:*", GLOB_ERR, NULL, &devices) ||
+	    devices.gl_pathc != 1)
+		goto out;
+	path = devices.gl_pathv[0];
+	name = strrchr(path, '/') + 1;
+	if (strlen(name) < device_len && !stat(path, &target) && S_ISDIR(target.st_mode)) {
+		strcpy(device, name);
+		ret = 0;
+	}
+out:
+	globfree(&devices);
+	if (ret)
+		fprintf(stderr, "%s: need exactly one NVDA2012 device bound to nvidia-ghes\n",
+			progname);
+	return ret;
+}
+
+static int check_configuration(char *device, size_t device_len)
+{
+	if (!is_privileged() || !is_einj_support())
+		return -1;
+	if (access(EINJ_VENDOR, R_OK)) {
+		fprintf(stderr, "%s: NVIDIA vendor EINJ metadata is unavailable\n",
+			progname);
+		return -1;
+	}
+	if (access(EINJ_DOIT, W_OK)) {
+		perror(EINJ_DOIT);
+		return -1;
+	}
+	return require_bound_nvidia_device(device, device_len);
+}
+
+struct sample {
+	enum { SAMPLE_WAITING, SAMPLE_READING, SAMPLE_COMPLETE } state;
+	unsigned int seen;
+	unsigned int regs;
+	size_t len;
+	char output[8192];
+};
+
+static bool has_text(const char *text)
+{
+	return text[strspn(text, " \t")] != '\0';
+}
+
+static bool sample_metadata(const char *payload, bool grace_sample)
+{
+	if (starts_with(payload, "socket:") || starts_with(payload, "instance_base:"))
+		return true;
+	if (grace_sample)
+		return starts_with(payload, "error_type:") ||
+		       starts_with(payload, "error_instance:") ||
+		       starts_with(payload, "severity:");
+	return starts_with(payload, "ghes_severity:") ||
+	       starts_with(payload, "event_link_id:") ||
+	       starts_with(payload, "architecture:") ||
+	       starts_with(payload, "chip_serial_number:");
+}
+
+static int check_sample_line(const struct nvidia_einj_profile *profile,
+			     const char *payload, struct sample *sample)
+{
+	static const struct {
+		const char *label;
+		const char *grace;
+		const char *vera;
+	} fields[] = {
+		{ "signature:", " CMET-INFO", " CMET-NULL" },
+		{ "number_regs:", " 32", NULL },
+		{ "event_type:", NULL, " 0" },
+		{ "event_sub_type:", NULL, " 0" },
+		{ "event_context_count:", NULL, " 1" },
+		{ "context[0]:", NULL, "" },
+	};
+	bool with_registers = profile == &grace;
+	unsigned int required = 0;
+	size_t i;
+
+	for (i = 0; i < ARRAY_SIZE(fields); i++) {
+		const char *expected = with_registers ? fields[i].grace : fields[i].vera;
+		unsigned int bit = 1U << i;
+		const char *value;
+
+		if (expected)
+			required |= bit;
+		if (!starts_with(payload, fields[i].label))
+			continue;
+		if (!expected || (sample->seen & bit))
+			return -1;
+		value = payload + strlen(fields[i].label);
+		/* An empty expectation requires a line with opaque content. */
+		if (*expected ? strcmp(value, expected) : !has_text(value))
+			return -1;
+		sample->seen |= bit;
+		return 0;
+	}
+
+	/* The final register or empty context marks the end of the sample. */
+	if (starts_with(payload, "register[")) {
+		char label[32];
+		int len;
+
+		if (!with_registers)
+			return -1;
+		len = snprintf(label, sizeof(label), "register[%u]:", sample->regs);
+		if (len < 0 || (size_t)len >= sizeof(label) ||
+		    !starts_with(payload, label) || !has_text(payload + len))
+			return -1;
+		if (++sample->regs < 32)
+			return 0;
+	} else if (with_registers || strcmp(payload, "context[0]_entries: 0")) {
+		/* Only known headers can accompany the required sample fields. */
+		return sample_metadata(payload, with_registers) ? 0 : -1;
+	}
+	if (sample->seen != required)
+		return -1;
+	sample->state = SAMPLE_COMPLETE;
+	return 0;
+}
+
+static int parse_kmsg(char *record, size_t len, char **message, bool *fragment)
+{
+	static const char digits[] = "0123456789";
+	char *header_end, *position;
+	unsigned long priority;
+	size_t field_len;
+	int i;
+
+	if (record[len - 1] != '\n' || memchr(record, '\0', len))
+		return -1;
+	record[len] = '\0';
+	/* Ignore metadata below the message line. */
+	*strchr(record, '\n') = '\0';
+	header_end = strchr(record, ';');
+	if (!header_end || !isdigit((unsigned char)*record))
+		return -1;
+	*header_end = '\0';
+	errno = 0;
+	priority = strtoul(record, &position, 10);
+	if (errno || *position++ != ',')
+		return -1;
+
+	/* Skip the sequence and timestamp. Ignore extensions after the flags. */
+	for (i = 0; i < 2; i++) {
+		field_len = strspn(position, digits);
+		if (!field_len || position[field_len] != ',')
+			return -1;
+		position += field_len + 1;
+	}
+	field_len = strcspn(position, ",");
+	if (!field_len)
+		return -1;
+	*fragment = memchr(position, 'c', field_len) != NULL;
+
+	*message = header_end + 1;
+	return priority < 8 ? 1 : 0;
+}
+
+static int consume_kmsg(const struct nvidia_einj_profile *profile,
+			const char *device, struct sample *sample,
+			char *record, size_t len)
+{
+	static const char driver[] = "nvidia-ghes ";
+	char *message, *source, *payload;
+	size_t device_len = strlen(device);
+	bool fragment;
+	int parsed;
+
+	parsed = parse_kmsg(record, len, &message, &fragment);
+	if (parsed <= 0)
+		return parsed; /* Userspace messages cannot be kernel evidence. */
+	if (!starts_with(message, driver))
+		return 0;
+
+	len = strlen(message);
+	if (len + 1 > sizeof(sample->output) - sample->len)
+		return -1;
+	memcpy(sample->output + sample->len, message, len);
+	sample->len += len;
+	sample->output[sample->len++] = '\n';
+
+	source = message + sizeof(driver) - 1;
+	if (fragment || sample->state == SAMPLE_COMPLETE ||
+	    strncmp(source, device, device_len) ||
+	    !starts_with(source + device_len, ": "))
+		return -1;
+	payload = source + device_len + 2;
+	if (sample->state == SAMPLE_WAITING) {
+		if (strcmp(payload, profile->banner))
+			return -1;
+		sample->state = SAMPLE_READING;
+		return 0;
+	}
+	return check_sample_line(profile, payload, sample);
+}
+
+static int poll_interval_ms(const struct timespec *start, int timeout)
+{
+	struct timespec now;
+	time_t seconds;
+	long nanoseconds;
+
+	if (clock_gettime(CLOCK_MONOTONIC, &now))
+		return -1;
+	seconds = timeout - (now.tv_sec - start->tv_sec);
+	nanoseconds = start->tv_nsec - now.tv_nsec;
+	if (nanoseconds < 0) {
+		seconds--;
+		nanoseconds += 1000000000;
+	}
+	if (seconds < 0)
+		return 0;
+
+	/* Bound the delay if a signal arrives just before entering poll(). */
+	if (seconds || nanoseconds > 100000000)
+		return 100;
+	return (nanoseconds + 999999) / 1000000;
+}
+
+static int wait_for_sample(int fd, const struct nvidia_einj_profile *profile,
+			   const char *device, int timeout)
+{
+	struct sample sample = { 0 };
+	struct pollfd log = { .fd = fd, .events = POLLIN };
+	struct timespec start;
+	char record[4096];
+
+	if (clock_gettime(CLOCK_MONOTONIC, &start)) {
+		perror("clock_gettime");
+		return -1;
+	}
+	while (!interrupted) {
+		ssize_t len;
+		int interval = poll_interval_ms(&start, timeout);
+
+		if (interval < 0) {
+			perror("clock_gettime");
+			return -1;
+		}
+		if (!interval)
+			break;
+		len = read(fd, record, sizeof(record) - 1);
+		if (len > 0) {
+			if (consume_kmsg(profile, device, &sample, record, len)) {
+				fwrite(sample.output, 1, sample.len, stderr);
+				fprintf(stderr, "%s: invalid or ambiguous NVIDIA kernel log\n",
+					progname);
+				return -1;
+			}
+			continue;
+		}
+		if (!len) {
+			fprintf(stderr, "%s: unexpected end of %s\n", progname, KMSG_PATH);
+			return -1;
+		}
+		if (errno == EINTR)
+			continue;
+		if (errno != EAGAIN) {
+			fprintf(stderr, "%s: cannot read %s: %s\n", progname, KMSG_PATH,
+				errno == EPIPE ? "kernel messages were lost" : strerror(errno));
+			return -1;
+		}
+		/* Drain queued messages before accepting the sample. */
+		if (sample.state == SAMPLE_COMPLETE) {
+			size_t written = fwrite(sample.output, 1, sample.len, stdout);
+
+			return written != sample.len || fflush(stdout) == EOF ? -1 : 0;
+		}
+		if (poll(&log, 1, interval) < 0) {
+			if (errno == EINTR)
+				continue;
+			perror("poll");
+			return -1;
+		}
+		if (log.revents & (POLLERR | POLLHUP | POLLNVAL)) {
+			fprintf(stderr, "%s: %s is unavailable or kernel messages were lost\n",
+				progname, KMSG_PATH);
+			return -1;
+		}
+	}
+	if (!interrupted)
+		fprintf(stderr, "%s: no complete %s CMET sample within %d seconds\n",
+			progname, profile->name, timeout);
+	return -1;
+}
+
+struct einj_control {
+	const char *path;
+	const char *value;
+	char saved[32]; /* error_type accepts at most 31 bytes. */
+};
+
+static bool selector_is_restorable(const char *saved)
+{
+	bool v2 = starts_with(saved, "V2_");
+	unsigned long long type;
+	char *end;
+
+	/* The readback can contain the last rejected write. */
+	if (v2)
+		saved += 3;
+	if (!isxdigit((unsigned char)*saved))
+		return false;
+	errno = 0;
+	type = strtoull(saved, &end, 16);
+	if (errno || !type || type > UINT32_MAX || (*end && strcmp(end, "\n")))
+		return false;
+	if (type & 0x80000000)
+		return !v2 && type == strtoull(DRAM_API_SELECTOR, NULL, 16);
+	return !(type & (type - 1)) && einj_type_available(type, v2);
+}
+
+static int restore_controls(const struct einj_control *controls, size_t attempted)
+{
+	const char *failed = NULL;
+	int error = 0, mask_error = 0;
+	sigset_t cleanup_signals, old_mask;
+	size_t i;
+
+	sigemptyset(&cleanup_signals);
+	for (i = 0; i < ARRAY_SIZE(stop_signals); i++)
+		sigaddset(&cleanup_signals, stop_signals[i]);
+	if (sigprocmask(SIG_BLOCK, &cleanup_signals, &old_mask))
+		mask_error = errno;
+
+	/* Restore operands before making the prior selector active again. */
+	while (attempted) {
+		const struct einj_control *control = &controls[--attempted];
+
+		if (einj_write_text(control->path, control->saved, 0) && !failed) {
+			failed = control->path;
+			error = errno;
+		}
+	}
+	if (!mask_error && sigprocmask(SIG_SETMASK, &old_mask, NULL))
+		mask_error = errno;
+	if (failed)
+		fprintf(stderr, "%s: cannot restore '%s': %s\n",
+			progname, failed, strerror(error));
+	if (mask_error)
+		fprintf(stderr, "%s: cannot manage cleanup signal mask: %s\n",
+			progname, strerror(mask_error));
+	return failed || mask_error ? -1 : 0;
+}
+
+static int inject_profile(const struct nvidia_einj_profile *profile, int log_fd)
+{
+	struct einj_control controls[] = {
+		{ .path = EINJ_ETYPE, .value = DRAM_API_SELECTOR },
+		{ .path = EINJ_FLAGS, .value = "0x0\n" },
+		{ .path = EINJ_VENDOR_FLAGS, .value = "0x1\n" },
+		{ .path = EINJ_ADDR, .value = profile->param1 },
+		{ .path = EINJ_NOTRIGGER, .value = "0x0\n" },
+	};
+	const char *failed = NULL, *operation = "write";
+	int error = 0, restored;
+	size_t i, attempted = 0;
+
+	for (i = 0; i < ARRAY_SIZE(controls); i++) {
+		struct einj_control *control = &controls[i];
+
+		if (access(control->path, W_OK) ||
+		    read_text(control->path, control->saved, sizeof(control->saved))) {
+			fprintf(stderr, "%s: cannot save '%s': %s\n",
+				progname, control->path, strerror(errno));
+			return -1;
+		}
+		if (i && !control->saved[0]) {
+			fprintf(stderr, "%s: empty EINJ control '%s'\n", progname,
+				control->path);
+			return -1;
+		}
+	}
+	if (!selector_is_restorable(controls[0].saved)) {
+		fprintf(stderr,
+			"%s: prior error_type cannot be restored; no injection attempted\n",
+			progname);
+		return -1;
+	}
+
+	while (attempted < ARRAY_SIZE(controls)) {
+		const struct einj_control *control;
+
+		if (interrupted)
+			goto restore;
+		/* A failed write may still have changed the control. */
+		control = &controls[attempted++];
+		if (einj_write_text(control->path, control->value, 0)) {
+			failed = control->path;
+			goto restore;
+		}
+	}
+
+	/* Discard stale messages at the live tail immediately before triggering. */
+	if (!interrupted && lseek(log_fd, 0, SEEK_END) < 0) {
+		failed = KMSG_PATH;
+		operation = "seek";
+		goto restore;
+	}
+	if (!interrupted && einj_write_text(EINJ_DOIT, "0x1\n", 0))
+		failed = EINJ_DOIT;
+
+restore:
+	if (failed)
+		error = errno;
+	restored = restore_controls(controls, attempted);
+	if (failed && !interrupted)
+		fprintf(stderr, "%s: cannot %s '%s': %s\n",
+			progname, operation, failed, strerror(error));
+	return interrupted || failed || restored ? -1 : 0;
+}
+
+static int run_profile(const struct nvidia_einj_profile *profile, const char *device,
+		       int timeout)
+{
+	int fd, ret;
+
+	fd = open(KMSG_PATH, O_RDONLY | O_NONBLOCK | O_CLOEXEC);
+	if (fd < 0) {
+		fprintf(stderr, "%s: cannot open %s: %s\n", progname, KMSG_PATH,
+			strerror(errno));
+		return -1;
+	}
+	ret = inject_profile(profile, fd);
+	if (!ret)
+		ret = wait_for_sample(fd, profile, device, timeout);
+	close(fd);
+	return ret;
+}
+
+int main(int argc, char **argv)
+{
+	const struct nvidia_einj_profile *profile;
+	struct sigaction action = { .sa_handler = on_signal };
+	char device[NAME_MAX + 1];
+	size_t i;
+	int timeout = 10;
+	int option;
+	int ret;
+
+	progname = argv[0];
+	opterr = 0;
+	while ((option = getopt(argc, argv, "ht:")) != -1) {
+		switch (option) {
+		case 'h':
+			usage(stdout);
+			return 0;
+		case 't':
+			if (parse_timeout(optarg, &timeout)) {
+				fprintf(stderr, "%s: invalid timeout '%s'\n",
+					progname, optarg);
+				return 1;
+			}
+			break;
+		default:
+			usage(stderr);
+			return 1;
+		}
+	}
+	if (optind != argc) {
+		usage(stderr);
+		return 1;
+	}
+
+	/* Detection is the first system check so an unknown SoC cannot write. */
+	profile = detect_profile();
+	if (!profile || check_configuration(device, sizeof(device)))
+		return 1;
+	sigemptyset(&action.sa_mask);
+	for (i = 0; i < ARRAY_SIZE(stop_signals); i++)
+		if (sigaction(stop_signals[i], &action, NULL))
+			return 1;
+	action.sa_handler = SIG_IGN;
+	if (sigaction(SIGPIPE, &action, NULL))
+		return 1;
+
+	ret = run_profile(profile, device, timeout);
+	if (interrupted) {
+		signal(interrupted, SIG_DFL);
+		raise(interrupted);
+		return 128 + interrupted;
+	}
+	return ret ? 1 : 0;
+}
-- 
2.54.0 (Apple Git-157)

