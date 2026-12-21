Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797890724;
	b=rbFUThU+2rh7tgEWWMGjdmFXDUorh3sko3CZlEL9a36SttRPd86FfW9kzeTE1CewRym/
	 6b98DhLkWJUjXkdUuKGs8ysUpGzcn5rNiUx465woMsOscq0oYXdUHyq8UzCep+kIiJXHK
	 nghPtcqeNeJNTWv9WBdAQPS1jaLo45q5HAj402I9bwKOR3qnvcXbwu1rKb7hakSs1o3NX
	 8Li1ZH34EMXWRAtfObxgjYw0iL4xuIXgIfkkgInQ4saTih3wD8yHtIpss2GY3XKQIh5Gc
	 T4OeChYbFLgzeyLiJu5fRR5PMjwxOOLeXT6A6oadEHbq173cWkzUIlsBk1EyWV9ZM1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890724;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:Content-Type:Content-Disposition:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=CI4D/+MuihOifeotxuOPlbcVUV3mqPTzTLIfLmS+oNU=;
	b=h2QPtyAFR8bMooG37P8ChifKjm+o9cwtKQVR/Bdx77zzgAXyyhtYYq76bCk0OhMKj9KD
	 hecQJ4PH5NwrQ46vgSFCEJ4EcSJoKBbm0wDbcc+pueKgDUyFF/d8WulMoEHILkCZKIsS9
	 EgOEh6Xk4ZHOW0l+3Ujc735viimWBp9rMcbj/75d064wxKsnunPPTFlKm4+mRLzlIZ2oy
	 tFBfQmP3ZNRBXWwcmu2pLLk1kjEVM+BPRsbWYsIMb8Oh4t0asgVFbeiRiTBIHtmgxhMor
	 /6LQYkGNm1iKmEpqIFGumb7GYEU+osNE7vmXh8qkkegCHkSOGbbSP4vgH7qlgLpDCWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fL1D36zr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.16
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013016.outbound.protection.outlook.com [40.93.201.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30275606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:05:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30275606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fL1D36zr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q7xqTEbFRVpC1uKjVlNM09LABN0N81iOqsf332re3EndShuo2mue+jL0pFofx9hwtlTRtFlluLJ8G8vR8IegfxNR07iDIoHwWqUcmVqCwSg7U3FR4FWDAu5eCLSFHD4DHuiGJ7tBnQOEy2RAbN7g74421USe1GlHVFSZ0b4J88oYpPY76xjwtE066ei1MClWgymAzPh42hgHdnu2EFMnw9mZ2pOdA7ZjuZTzc5cpwY7lRKNd9DlciJOn6VF50F0ApGlGWTh/vSASIBe0GO8Wn1iZmNRJOiL4usiMHU5Rp0zGBv+Fn+Vd2O4I6TCx+fplU+15Lcm5inZttKYLzi0SLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CI4D/+MuihOifeotxuOPlbcVUV3mqPTzTLIfLmS+oNU=;
 b=qncFhBJVRbYsUp+Hq5gzwHzyY0LMB5hdzwnusTImZ7qYvrY4vDShomGeNIfDeNiSDRU0DmgondtFZiHDLqOjs4CDUWYVbjwUNiew956uqpW10vgEKCLAyo/DH+OKAOweyUoIycjjzkpBkwiBqmkRWQmWdUVdTr5m6RFXg1RSU6CcYZQNmt/XTJsnL1iviNM3rDod9ie07oTZbgXE5344zD7Bbnhta4Ff7/yTRYKXhzQkXFxG3oLh+F0Yh7XcZmiZKze56jcogdx6xAKqBV587vIKjKgG8A2GIyUVSXqkDN+1HJ2ttXXs6ngXjS10GgAnvqazRG3xoYmwD/mff4LMVQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CI4D/+MuihOifeotxuOPlbcVUV3mqPTzTLIfLmS+oNU=;
 b=fL1D36zrqbI7tK/mvh54t854HnNs/TrRVR2P8teklCq8/quCckquka8b+4s2WmpWJHwu+4pkMrERjvInCjbbFAhMjtQ79ne50XrupOP4qjTCoL8+tx3KQveXNLDBv5nE8H8oUwrX/H4ORnmOd3XILFMlqkciQGOC/uovdeTZe2Yby11hgUeakEX3nwrp5y9sMgw4BXiVflkFIParDq9R35fyZxsKuSFR7Tz7TsOMy9u4QOHdvzQXkbKhFLN6DhEKsXP9rgTxzaEder7M0v3aqaFWOcs37SWL7pp4DAJKyDYVjhUjp3MavuVyzQlFvJB9lwjStOylWHKq4nXMJS9+eg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5705.namprd12.prod.outlook.com (2603:10b6:208:384::5)
 by IA1PR12MB6212.namprd12.prod.outlook.com (2603:10b6:208:3e4::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Mon, 21 Dec
 2026 22:05:20 +0000
Received: from BL1PR12MB5705.namprd12.prod.outlook.com
 ([fe80::9f7b:f445:12f2:f2b4]) by BL1PR12MB5705.namprd12.prod.outlook.com
 ([fe80::9f7b:f445:12f2:f2b4%7]) with mapi id 15.21.0731.005; Mon, 21 Dec 2026
 22:05:20 +0000
Date: Mon, 21 Dec 2026 17:05:19 -0500
From: Yury Norov <ynorov@nvidia.com>
To: Linus Torvalds <torvalds@linux-foundation.org>,
	linux-kernel@vger.kernel.org
Cc: Yury Norov <yury.norov@gmail.com>, Masaharu Noguchi <nogunix@gmail.com>,
	Arnav Kapoor <kapoorarnav43@gmail.com>,
	Tzu-Ching Yang <shingekinocore@gmail.com>,
	Hungyu Lin <dennylin0707@gmail.com>, ynorov@nvidia.com
Subject: [GIT PULL] bitmap fixes for v7.5-rc1
Message-ID: <aymfuHr9B1lOK0if@yury>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-ClientProxiedBy: IA1P220CA0020.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:208:464::13) To BL1PR12MB5705.namprd12.prod.outlook.com
 (2603:10b6:208:384::5)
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5705:EE_|IA1PR12MB6212:EE_
X-MS-Office365-Filtering-Correlation-Id: e51cc144-a9ad-426c-10da-08df5fae8111
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|23010399003|376014|366016|1800799024|56012099006|11063799006|6133799003|261009223027099003|18002099003|260925021311599003|260925022911599003|260925021911599003|261022113327099003|261022075727099003|261021121427099003|261028144727099003|261021123027099003|261022115727099003|261102123227099003|261022105027099003|261026130827099003|261021135927099003|261026140227099003|261026121527099003|261021130227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	tS8mBEwj89EpeIxOI3fT8Kl7JzL5DntAfHwY7BrBpPoTDEQuLudskNZhlA/il2K0ywsXVwhnjgEXO0kMmtL/q3pzot/KcMpgNdDfghboNYwCCEDoAp+K/OdCWlKSDdE0gRssJI8zNefihJ0Zr4TGItZyLyswPiFFykqzYw8++9IH7mhYGocvT01M/jc+cNtZNPQHeyxR+s2461i2TC+5FLki7AtY5ZAGOS85yzW0a9tlrIaZPfEQukQiZ+iIuegSEEZoxUzU5Kjc7czfBotAEX3t/tL9JIvMS8uyl3orWtT9feTSc6S83gEMBA5YDefjF6hoW/VI58+ht3W0O9aAOxMn7w8RDUk1K84lOAF6N0HqUpWbwXDXXQnYojrrOtKxIC+1kZhpktytM3IHr7O2sDOrQSWjqSs9aLZBBwEjH0t+07lJJbZpVv9UmMWvYzFJ2J1Cwa4Z2XfZXz085fnUodtfVh1eHutxdsE1dst+1PTSkCyw0AICd/MuQkHYcnxL6YetEu513gQ0VAht6IxC11x4oZ5Ln2zSnFkBKHdiaz+3zf6Mj6rHS2wEJ/0nVSJyJCoGAHQ3b1qkH3TK5Uw/f4RBHYFONTWCn+L1Xy561kLdSOKgo3hTdaOTHZ5RRfwougxojZRLFWtbtTN0KRAj5AUhDP1x2TU+K46GmnB/7AQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5705.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(376014)(366016)(1800799024)(56012099006)(11063799006)(6133799003)(261009223027099003)(18002099003)(260925021311599003)(260925022911599003)(260925021911599003)(261022113327099003)(261022075727099003)(261021121427099003)(261028144727099003)(261021123027099003)(261022115727099003)(261102123227099003)(261022105027099003)(261026130827099003)(261021135927099003)(261026140227099003)(261026121527099003)(261021130227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/kbPADamsiNVtMfG7pu6QIrd9IVah9o2GVD192n+Hg6w1FAhw95xn3mI4UjX?=
 =?us-ascii?Q?esRnW1gXM4JPW+sDLdxflXma7RjzaDRJT3p5I1uk0A3bgKRnO+OtxTMESAGU?=
 =?us-ascii?Q?Gh2rYOs7qZz2IHhINxdPJJaq1rqEGQ1MhYdxX/HX9kjaE/ttGpxV42+Z9uZ9?=
 =?us-ascii?Q?F5R95wSMH5AwcKFNjYMFTHPHxWClCeTJEFRBKjozIbskjmupibdey2upeio9?=
 =?us-ascii?Q?JrzB58QWZEaSa+mUCorEyKFARcrrOAOoO6k36965wZ2ytowGZorBROE44HAA?=
 =?us-ascii?Q?PXGoH2GHLdbE1Og8wFK1XzCrbeRVKn1P0qfAo73IOxKYkHrcqvmbMvpFVr+M?=
 =?us-ascii?Q?G9h+hhX8iz/qAxlgo8ZN+bz6IbWHQavswPZ61AC55u2cTOFzNNWirajjj9Og?=
 =?us-ascii?Q?XB1cueORR/uwD9SBvZqWd5DoQ8ZZ+uNAWDHjnDS0dG5SCnGJ2AfI3b3fvxm4?=
 =?us-ascii?Q?syzI5siekhNMmFoC4r/fDjVc/euZVipbpAkc9VosGr4wrSvUJanc1k6HTVtv?=
 =?us-ascii?Q?zROe7N6CFgOR3teqctPEuwPVcmSsVzb5NFbSNSaVu3G7tE70FK6PH9Wz5tBy?=
 =?us-ascii?Q?tIXwFO+A/t3U6heZz7XPLLUfXzHMVRejHG0VtB/UrhTSUnkJ1rXCirZrgqny?=
 =?us-ascii?Q?lKiC/KtuMy2nr8TA0ECAwNV5icrIupAK5NqF5BPALEwVRW2wFWwi9LzHwR0r?=
 =?us-ascii?Q?47MINQF/PUBZulIP80sRXPVQrMaO5mZ9Nln0U+It2XkYoRcdtqsCLvJvQR6Q?=
 =?us-ascii?Q?t6fwwXvSQx8q2GHyZV3tCw8Bs7PojFam+zD8YV080aWJyzGahDSqBMuWa4lf?=
 =?us-ascii?Q?Z3e1+Zh4AcP6Vjl4ULm5c/oGAg3HVa1/gGKercE07ZpSTq2IRleJrVqfYD6T?=
 =?us-ascii?Q?cx63LnBC4XSYnhHrmEO2RJBAkR2Gm5Auee5TzSaWOj7wj0A35llhTwZlbEah?=
 =?us-ascii?Q?x6VHXb171Hr/DtMOIPbdLGYG9kn1XJA6MSGLOEr5SOaytDzS9lWyVq5rR7ms?=
 =?us-ascii?Q?PR0zvPQutzhu5cvHSG+mKl1i1lRDdwZuCJH985ox2vsF6MtXEvKadFd4NNhd?=
 =?us-ascii?Q?WD2qlLe0mtGNfdcOc5/w7tdIrCR2IOnXnKx+jOPITjb90xRiwZmpngDEAWPB?=
 =?us-ascii?Q?n12fUfT8B3jUrXpE/Th4ie1J60XDAvMGT5hNbch1G+m/R2ZOTXMNK+O3xiFY?=
 =?us-ascii?Q?xBBl2igWU32FQYqU6D+WbfLPjvasrVil9Dep5vow4z61+fWt70VK4Di+ceGF?=
 =?us-ascii?Q?6W+aREeWLjIMyLBbNXl6V669PHdjZo7SHI09fW/fPTa9lL9mr4bKi1jmRAk0?=
 =?us-ascii?Q?fgJPPOnnSXPhJGr4GyeMfKG+amTQvMv1dzAKXgTYKZm7u6K+XeO0yCnHGYGw?=
 =?us-ascii?Q?84tdJNcRz8VUUVjOKkvKiZ4iyTo+ZtKc2xcw9w+f0BfSjvE9ChJPPmLsfRxL?=
 =?us-ascii?Q?r54nc9p3hscBvZNSa3hJByJ2MubmXmPe4CvPYBh0wdB9VDZ2B8GqehTQUidB?=
 =?us-ascii?Q?VMUlVHfEd1pq7PKJV/S7dzOsbIlxmXJOs0MIEZVxHZzpehUbRrhAEZPij6rF?=
 =?us-ascii?Q?kBAlU3PvWApXK4/VlfGqgHdIWKfmNnbmTVJPsnMIykfwkZZfRzUAV/Kc58fs?=
 =?us-ascii?Q?yIhQ4ozfjInsD2EKBTl7esicS8d1aL+jRk325IDnrEdTj3CK6XzvfqFZDq2B?=
 =?us-ascii?Q?j/pJnA7MDSfbqxpZHeLPOK6xg5BB0PhVXrNs7F1ErYz/11bM3IZGOIXwDcdi?=
 =?us-ascii?Q?KxFM9AZ8/XOFujhdAVwic78NZuUnmO/baXVX8sibrloyIGpDuNz8?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e51cc144-a9ad-426c-10da-08df5fae8111
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5705.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 22:05:20.5730
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zQZ284QysXcRc3h4M0lhdWU/jbHJpoRiU19gFsgur9wunUh2ll3DkKyCSm3oqhREBREmTbwYJxz2mnotkzTbsw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6212

Hi Linus,

Please pull a usual set of fixes and optimizations for 7.5. The pathces
spent in -next for at least 2 weeks with no issues and apply cleanly
on top of master.

Thanks,
Yury


The following changes since commit 4405c18c95d2d0f99f6c581ef0ee8591a1aa6ccd:

  Merge tag 'mm-nonmm-hotfixes-stable-2026-11-18-00-06' of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm (2026-11-18 09:51:04 -0800)

are available in the Git repository at:

  https://github.com/norov/linux.git tags/bitmap-for-v7.5-rc1

for you to fetch changes up to 4b343d44a4770125255ba99812343bc7e0f39175:

  lib/tests: extend KUnit test for bitops with bitrev APIs (2026-12-08 14:00:28 -0500)

----------------------------------------------------------------
bitmap updates for v7.5

 - switch some architectures to builtin ops (Tzu-Ching);
 - cpumap_print_{list,bitmaps}_to_buf() fixes (Hungyu);
 - bitmap_{read,write}() optimization (Yury);
 - FIELD_FIT() fix (Arnav);
 - tests for bitreverse() and hweight() (Masaharu);

----------------------------------------------------------------
Arnav Kapoor (2):
      bitfield: make FIELD_FIT() check the value, not the shifted value
      bitfield: kunit: test FIELD_FIT() with values that overflow the shift

Hungyu Lin (1):
      cpumask: Preserve short reads in cpumap printing helpers

Masaharu Noguchi (2):
      lib/tests: extend KUnit test for bitops with hweight APIs
      lib/tests: extend KUnit test for bitops with bitrev APIs

Tzu-Ching Yang (3):
      csky: bitops: Use the compiler builtin for __fls()
      hexagon: bitops: use the compiler builtins for ffs(), fls() and ffz()
      xtensa: bitops: use the builtins for __ffs(), ffs(), ffz() and __fls()

Yury Norov (1):
      bitmap: optimize read and write bounds checks

 arch/csky/include/asm/bitops.h    |   9 +-
 arch/hexagon/include/asm/bitops.h | 100 +--------
 arch/xtensa/include/asm/bitops.h  |  45 +----
 include/linux/bitfield.h          |   2 +-
 include/linux/bitmap.h            |   4 +-
 include/linux/cpumask.h           |  20 +-
 lib/tests/bitfield_kunit.c        |  25 +++
 lib/tests/bitops_kunit.c          | 412 ++++++++++++++++++++++++++++++++++++++
 8 files changed, 466 insertions(+), 151 deletions(-)
