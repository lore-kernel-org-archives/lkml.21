Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797991612;
	b=IK6Sz/ncqQQ7eoo1QpyGN2SsX5KK4g09f1VeURxyXR6y8n1J6uNPQhe3y9wcwCege2VX
	 amHHY+5BpXdRDcGSX/JDfyTh/TiA3EjDoyd1t/rmHTBTsdCOTDELHVROOUCAkFLRZJW69
	 0k+Cy1mj13HSFaaFZL5NYsD1DbhMokdxVkxkSEWgHv548efUptg87Og05KCIhqFDApCXS
	 OAiNSaMg+uxcDaH8iDbZAbJ/f14scrAbiIjVtuRh8jD4zhbbaBXjw74lmUStGrtZsD3YM
	 n3RDHDSLyxfnoYQRicEx4HM2MR/nC33doqQoAAxqnE0mldKz/CohbBQDLF+WzB+g0VQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991612;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:Content-Transfer-Encoding:Content-Type:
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
	bh=tHUQWYY2D2mo0N8CWyUxjLN43OZT0EjJc7xJXRRqSjA=;
	b=LcZ9Ks+6pACZuCjtDxVN4Nnc6GOXH4A5HqKptxPc168jypZsK5Pt14bm96CBahFDB9ix
	 CQHa0Dy62snVwPxAwiwkszLJoWYuFK9CBC8r4MYOk/Xvepj0zNghpzIpiLvwlvRYEJMKd
	 KSkto600pKgCTYc83ANMxi8sZxcTrOgu22y6J+Nvtnz8VBu4IwIGy0/16YCmrYpi5vJcz
	 yzxH6JyrQv+bY6dbgA/Ik8ulDrEltRgCjFrbkRFp21UqeLtxSUDoYNQKSx4L1cL23SRKL
	 4Hmdy4aByjaQfuTMxY9v1Rz4zPaNIITYwiaRBpdBuv+cZITWZ2F24BwA45cvUyuOmsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=citrix.com;
	spf=pass smtp.mailfrom=citrix.com;
	dkim=pass header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=D8eaIR13;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.14
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012014.outbound.protection.outlook.com [52.101.53.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99BED606A339;
	Wed, 23 Dec 2026 02:06:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99BED606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=citrix.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=citrix.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=D8eaIR13
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aZJlZwiui+HkDZ3nXYW2aoQAR77WEO5JTi8ZZS+GJPf4LY4JyaeBtmUrQRbDTzOCfbIZtNTZNhaBI6gH0sHf7k3QrH9Fua73ZNpTZhp206R7X2KQbs1mdDSFw0TmLakpTjShEe4Pr2Ms2Xe+s3X60VGfO6VAgTk9itEoEmvt9ZIoAk4vDwpPAdJnx1leLNSm3oU7eWL0Dxl2WxFyUIhVoeYrSlYNyEWPLaLulWUQFpAVxj9y0vxPz3tADpse9u16Q8h2Vq3tWDIqFTtr3M3CnklO+FclOql+eNOgW9GKmXqNRrc/WzEXcaeWXI0W7F9FPiM84wYyzYHhwpykE+Xwog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tHUQWYY2D2mo0N8CWyUxjLN43OZT0EjJc7xJXRRqSjA=;
 b=On00zK+5WV1WpCGg7hOjIfD95dbHPvoa7KiRzle8tVUhc32m/vU5ldPXeKC/grCYlvhkMwEVI8GFF7TFm/xhzFF4svUs0kAC9FGD4rGJL9HW5O8K/4YY5jzDEZIawwJ1xb88V63B3SV/mddaMATU0eY26qYxUQUKE8Lkyhpdwp0HS4XtwD7r7HXRY57wzY74UtJYMcAzGlW8wyfpMFn8Re1J39jtcwS7/dPTGobkGROr/iwE/DuBvEJjWlQpiDG+m92b34M1DEOCZLOvX8+YjcoyZemyZ5nASHtrMs4V+P8SHltdGekabzpWZGpRoQeCbN8WSarRWt3xK3Far4TEYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tHUQWYY2D2mo0N8CWyUxjLN43OZT0EjJc7xJXRRqSjA=;
 b=D8eaIR13xLugfqfGkDv+n+8D2ykHrbn9wo05eEHz/PYw99WgkKj5EWintq1zfklTk956ofWWFQukDZ/yxh8A7fv6KYzYFrll5i/MQKYzXet6RCglI3rsZoM1iiio+IPXNOUeP/NFjts9GwR3mnANN+x7gihyF0KhfxGENBp9Kzo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6) by LV4PR03MB8282.namprd03.prod.outlook.com
 (2603:10b6:408:2d8::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Wed, 23 Dec
 2026 02:06:49 +0000
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902]) by LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902%6]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 02:06:49 +0000
From: chunjie.zhu@citrix.com
To: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Chunjie Zhu <chunjie.zhu@citrix.com>,
	xen-devel@lists.xenproject.org,
	Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Wei Liu <wei.liu@kernel.org>,
	Paul Durrant <paul@xen.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] MAINTAINERS: xen-netback: move Wei Liu and Paul Durrant to CREDITS
Date: Wed, 23 Dec 2026 10:06:40 +0800
Message-Id: <20261223020640.119272-1-chunjie.zhu@citrix.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TP0P295CA0054.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:3::18) To LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6)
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
X-MS-TrafficTypeDiagnostic: LVXPR03MB989161:EE_|LV4PR03MB8282:EE_
X-MS-Office365-Filtering-Correlation-Id: 50bd20b7-7b90-4f62-cf2a-08df60996738
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|18002099003|10067099003|261026140227099003|261009223027099003|261102123227099003|261022105027099003|261021121427099003|261028144727099003|261021123027099003|261022075727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	l5STdjapyZ6oUt5HW/I/RJ6HyZ2d89URnBxjW/F+v+opXQp7Hb6DhKAb3IGstsOejfkm/c/JM3cO/3YKxmvhlJjN+TaAuodp1Hs9uu9+q8hL36HPN76klQ6iIiN2fXeIg6mZT6nO3qdXKPkZL2l8sQ4aeHkWEuI0RLzXD7UL0YEgMTr58S+IYCAiA3MRT1Ryn0deL+R0sFxYyUdoKpvxqaaOjQvZoawBsIA0+5mo/XvOC99RlsKfvR6dNdPCX6h5PjZx7A8weggPZU1YhHwkj1w0gSKg8vvsKIwGRsCKg/NSx43SPkJVRJImDhen1rltL0UVUrUDTQprM5U+L7GCLddQFWrIb1CAijsv0gU+0+TGwcIt7DaFqsY/meMWA3Si7xG0ddPDHeHFfjkCRTqKLfzy9qLav7C3B58W9B1FlSDhUvPrsvGopG35T3GwFLi+3VEriJIwK4nhdFGHRxibCvikD9dLvSWfxbkZhkld7h3LMwdLC3kg6ojihQp7ynD+ZRpv5FPD2NadwTThHywNiJYtXelcJJkfWurPJjmX1H5W+4um3WjploNuF/BDDt4Y0eqfh6Z8aJjOGfTAd47b5Uiv/YHCccz3OG0h6Bi+hXwDQrHHS1VStjbXbEV1kTuL
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVXPR03MB989161.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(18002099003)(10067099003)(261026140227099003)(261009223027099003)(261102123227099003)(261022105027099003)(261021121427099003)(261028144727099003)(261021123027099003)(261022075727099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?mmhI+BWDfaK3N/3sFYmPgyabOlG/zqgh1CoxcXO9ucD3elI2SLBjmlMAWwyL?=
 =?us-ascii?Q?VVaXZ/Qq1kSVv7q9qvkpTAv1NjcpM7pfxIHaoyFkm/hTD/0T0Hwp/iZDo/0s?=
 =?us-ascii?Q?Eh9jzBUzeyjnWYLXYd7LbMBjiDKjXuq8Dl3/mEAhw6Ymndm1Vi6ag7d64eT6?=
 =?us-ascii?Q?2Fdev1NcljI0kZQHsvhvznXp8iOfq9ZBubJvnbjwOw59/QTyLRY6O/XqTYvz?=
 =?us-ascii?Q?7ILaQ+bOOmH1WtrqFX0IDn3LgfM3tSCWXknQk91Lo3vs4RH1svuJsydfGZZ2?=
 =?us-ascii?Q?O682j1ZC2iErNREQQ2KshQ1xIxpZFVaipn8W6/OpPhJdJdm+YZiGET6Zp6bg?=
 =?us-ascii?Q?FL+NbWnWMbMOstD3hRhn7K17aheOJ/E5hTan46imQw8s5noEj4I4P2PnHA9K?=
 =?us-ascii?Q?naIc7AvJcs+m/BmwmWNcKtDHWFO5lYI/gOpoefGUxhCIM2ZHct2Of6wfuFZo?=
 =?us-ascii?Q?KWHsuNEMciLgwVh96hq/ad0eoX7Mk8b6Dikbd/X152YqS5gZXQJgGxzH0smd?=
 =?us-ascii?Q?fgYYNJ7H+1r3dWJYRnLj1hnS+RtOVTRTDGiAoARiOTxvkAv/OuuD0nDPjJD3?=
 =?us-ascii?Q?Lf91IAwnKo+WFp8W0OxptEoUFQE4X5XnNWp9cv8BRxSBJDXaDUXKUAexU5Qu?=
 =?us-ascii?Q?s1j+s59yzUjMujYeGjlP/SqJJFkp3TvqQdCuFegBkxAtphZtD4uv733t9w9j?=
 =?us-ascii?Q?2BtekISYm+3nlGrGh32XIy5NeTArWAHCDeo44I1moJAok6kAiPbx1keQgb8O?=
 =?us-ascii?Q?YedJacKQzC3kows+vdnqMwiEoT3CZ/THb3k8s1lqny+PLanAfWibe7CBPxH8?=
 =?us-ascii?Q?fRhjzTdPyhf5qeCnApB6ecyd7aGk61Pou7RAbH2uWPR3s/BW01xOOP3ly0u7?=
 =?us-ascii?Q?ppXnv5LlM0CWjsCvjj3lNGLJhqY9ps77/WNz5Twp+RKbw6dORQ3SwM7UWp93?=
 =?us-ascii?Q?9786faY3ZZq2wqx28PCdmicV28nYOWI4EZCJDJnwL6xnTRbvXEyIDM1s7AXR?=
 =?us-ascii?Q?vtxaLvU35WwpBho/NtgWhwSZh/2t73ZvMPRSoMGRDfgl8dMo/E2hi67ItcDQ?=
 =?us-ascii?Q?l6VuB+SfAiAkDQ4f157ZMR2AhfoFelnnnkebsx44OFsz4VcFVdnRCprvnfy4?=
 =?us-ascii?Q?pZIrvQnltedWtktpk5mvBsUuPV2/bFl2HPraCjSAoY+tVxq9MsaFaSw3YbN/?=
 =?us-ascii?Q?f2tibHkNlgM0mLUjD/rSEf51/CFSc+R36KvAPvhC2LMmWhs+Dgo2lnys/jls?=
 =?us-ascii?Q?Px1PKsmx16OsLJGZV4xy8uzsApqv9G7YI/DD13BP84+2yPM8emnirk1NxISB?=
 =?us-ascii?Q?7yeW1BFdKCfCmR4gDvopGu7pmogrvAEh3iW5Q1zXqdq2NjWQuV7fQPmswsPR?=
 =?us-ascii?Q?Fu2oRU3KE+Aamyyydh8mtcGwuFuYqvyFZUd+CCHPQRaxUz6r231DaSHt0KBw?=
 =?us-ascii?Q?3OpxF6aJHS3Ba6X16TXObFzr/k0oTyDPliBHnlyqxaxDdn2pwXsWy5s0Izyh?=
 =?us-ascii?Q?QHlLVEq/SvcCAn11YtFN02iDj793bKfuMzknyjyImkHEqT0nyCBMkVcU1HrB?=
 =?us-ascii?Q?kuGqXXGuNkfRTaUeKCHwFwtX/3Bs6A4/HqzKu2yCdGc/LRSkfZkTyp2rwYfq?=
 =?us-ascii?Q?KEsJbW8SozmbpK7b2hvqLHAyd6Ikjbl8zA4WYJRkC7Olr3+RYsPStuF0YfSn?=
 =?us-ascii?Q?WValwN83au29/tU+yKhzuKEre8s0r64V6ZOeieGKf4XxRfhmD4v2ySNKrpY0?=
 =?us-ascii?Q?wPp7HDL9eg=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 50bd20b7-7b90-4f62-cf2a-08df60996738
X-MS-Exchange-CrossTenant-AuthSource: LVXPR03MB989161.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 02:06:49.0921
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: z1mjMTaHhr6C6f7TE0J9Y3yfAm1RN2NKwqIPbj6K5lhjfO0ZgaBoY4sEOaFPNaJ97ykfpR1oX/h4QZMpNgSfew==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV4PR03MB8282

From: Chunjie Zhu <chunjie.zhu@citrix.com>

Wei Liu and Paul Durrant are listed as maintainers of the Xen network
backend driver, but neither of them is active on it any more:

- Wei Liu confirmed by private email that he no longer works on
  xen-netback and agreed to be removed.

- Paul Durrant stated in his QEMU MAINTAINERS patch that he is no
  longer actively involved in the Xen Project:
  https://patchew.org/QEMU/20260224112215.83355-1-paul@xen.org/

Remove both from the XEN NETWORK BACKEND DRIVER entry and add them to
CREDITS for their work on the driver. With no maintainer left, mark the
entry as Orphan. Patches will still reach xen-devel and netdev through
the L: lines.

Thank you both for maintaining xen-netback for so many years.

Link: https://lore.kernel.org/qemu-devel/20260224112215.83355-1-paul@xen.org/
Signed-off-by: Chunjie Zhu <chunjie.zhu@citrix.com>
---
 CREDITS     | 8 ++++++++
 MAINTAINERS | 4 +---
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/CREDITS b/CREDITS
index 226a71e45edc..e7b4a740c0f2 100644
--- a/CREDITS
+++ b/CREDITS
@@ -1116,6 +1116,10 @@ E: cider@speakeasy.org
 W: http://www.speakeasy.org/~cider/
 D: implemented kmod
 
+N: Paul Durrant
+E: paul@xen.org
+D: Xen network backend driver (xen-netback) maintainer
+
 N: Torsten Duwe
 E: Torsten.Duwe@informatik.uni-erlangen.de
 D: Part-time kernel hacker
@@ -2496,6 +2500,10 @@ D: PCILynx patch to work with 1394a PHY and without local RAM
 S: (ask for current address)
 S: Germany
 
+N: Wei Liu
+E: wei.liu@kernel.org
+D: Xen network backend driver (xen-netback) maintainer
+
 N: Christophe Lizzi
 E: lizzi@cnam.fr
 W: http://cedric.cnam.fr/personne/lizzi
diff --git a/MAINTAINERS b/MAINTAINERS
index 479a7247f94b..4ccac617e2e5 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -30636,11 +30636,9 @@ F:	arch/x86/platform/pvh/
 F:	arch/x86/xen/
 
 XEN NETWORK BACKEND DRIVER
-M:	Wei Liu <wei.liu@kernel.org>
-M:	Paul Durrant <paul@xen.org>
 L:	xen-devel@lists.xenproject.org (moderated for non-subscribers)
 L:	netdev@vger.kernel.org
-S:	Supported
+S:	Orphan
 F:	drivers/net/xen-netback/*
 
 XEN PCI SUBSYSTEM
-- 
2.34.1

