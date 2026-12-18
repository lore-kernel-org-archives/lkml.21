Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797559701;
	b=piFdffxuLY3MDAuuYvyVbdB4+ZIbcD3CGGOc82Og/uYwbpfMvY/u20O7M9W4iOk9pmvW
	 JTX0g7+NRoDFPOL4ucxFZ4yZaTWo9vXEBbGmCu7Uj5uRZ1VKrcaP8TGQrYjzoOn111fom
	 szLflmlSzVXMiUOTu0pOCZiwt7B0CmVBhRmVCtJsoM/TlQGfUstEi9R6iLD6ONOf6if/A
	 qNQgUXqtsZvwnochGfFxPVkuscf2BFPvNCFV+4Xk3YWRroteYTy4puNUm9HUzTeT7WOu0
	 RszbmXwHTQlGk9HBUh4oRHx99WAPh/mGWJtqTKC+ndLpJlb6ytCQ1i6f+KJEBAsK87Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559701;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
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
	bh=0pesVe4YP4sqEDZKDOPNFMsVEyNiT6G3Cvt1bQSuCzE=;
	b=m0XSB1LI0RUsz00Y+yBNuA33tSJC7nCjbMDsRK6oBH5ptAu24oLCj1hKfXWz07gmBmHG
	 pwDEkiaHdPJS2h12koBCXSJeeYMa/etQ9QGBhZW39ONaNGaNHZncMEkrkE+8I725qYsYN
	 SEv/3da55xYEJby5s0OcheKFpqc0AbKOuK4xpqU7vnxo5fLg+/2xVnzhZYJ8ugs0BqI3F
	 BKJRTmRf0IRgKLjH/2tIHAqV0x3TqUiiJWwt0gqU9YwNbLKR8tRh9eN8tVuJ1PjFug6cn
	 SwGrD2fSTbmcUiraFygvpcg5uHaX6q6ffA94CA/NV9x+eF4YKFKMfY6D91sAfStdZvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=m1kREVo3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.65
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012065.outbound.protection.outlook.com [52.101.48.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A370A606A33F;
	Fri, 18 Dec 2026 02:08:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A370A606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=m1kREVo3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SRQ3jBDVgAlBY7e8NKfGuckVQzNhqx3lKCddYsQYgTLbt/6i4PLZEetejqWxQo2xF5a7wgPu6Cq9kp8D+IdTeZutC7T8/OKP2ZHH26oDMyh/NZ6bVde1rf0uO7IBynwsuGdowyrE1Lf5jID4va7BAqDAm070CqNBS6fwK3RHrRSe9OAhXu3gi+Ptq3/KOlhpYcUjpML1zb4AOGqeEPPLk5ZOgsQAbXlA2haC+cAZNP3Muxam3WKb+0COTtVRJrYT/1v0hIyA5nVBUllMDw1lsmpOi2PtpZT3B1lclvcxyzOYT1PRHJQ1PMRoKAdqXYIgbmSS7QQ6DAV/s4TtS11qIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0pesVe4YP4sqEDZKDOPNFMsVEyNiT6G3Cvt1bQSuCzE=;
 b=BSbU61ZCv32LNy4PCN2iLOvOi/RHiaFDD7Iix+sPZGD+AB8pv8cjOzck6uq+zzD03ebpDRULgJ1Trt7hXMoDg0/tsFFOnh2l0TQV150JDhfqsZ+yaTOaebXmecbmZ+mDVPMrVYgM4sNf3wtsplCnepg/Tw5vYsPyIgt4OiNDYpIY6FYdLrghmSV6z0ajIROtggZBKBoPGzY1qU5l67XXmhU6KdEl/smAsluVn89Bo+as6KwDcVQryLxaoE2/ksrv4GcnQSaO9iWHd9o7f4QLUeFroAVz4lkJQ0lyX8pT4UUleimiErUbsQi408PrH/8gT07w46FgRHVa+y0fD0MZ/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0pesVe4YP4sqEDZKDOPNFMsVEyNiT6G3Cvt1bQSuCzE=;
 b=m1kREVo3ckiAiEmmaHAb5najtty5cA2j23T8Ua0trUrYvaAS1wu162ug1gRDjjxVvwrUx8aqUn/qqdYYOspbih4IIDzttpF5T0zHEZsY1m6vTpj3szKjzfXVIauBHUnBEI9ATiBl23zUyJ5LLhCw2GQNK6VUuIGa8RIY4YQ8U5GT+dajK3Vi78gUQ/D8CJpUNXJs4IB6iXueBmao1lD1djC9zaOdE19Az1BBLeEWKmkuarEWR5pjINT5rw2+REUS9vybTDYm1TSTcCsYv/vkgu5IcgLsIZ4I99WwQQwhlZkshdt5hG8rCI3pg7r3b+/FWdUdy4l+fmSNgBXh28SgQQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com (2603:10b6:a03:2d3::20)
 by CC6PR03MB895996.namprd03.prod.outlook.com (2603:10b6:170:20b::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 02:08:12 +0000
Received: from SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01]) by SJ0PR03MB5950.namprd03.prod.outlook.com
 ([fe80::53a0:bf93:6b6b:de01%3]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 02:08:12 +0000
From: tze.yee.ng@altera.com
To: Dinh Nguyen <dinguyen@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/5] arm64: dts: socfpga: agilex5: enable eMMC 1.8V DDR on SoCDK eMMC
Date: Fri, 18 Dec 2026 10:07:59 +0800
Message-Id: <056305c1537af7b333221f82c2aebfb59d4f8d90.1797490274.git.tze.yee.ng@altera.com>
X-Mailer: git-send-email 2.19.0
In-Reply-To: <cover.1797490274.git.tze.yee.ng@altera.com>
References: <cover.1797490274.git.tze.yee.ng@altera.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MW4PR03CA0353.namprd03.prod.outlook.com
 (2603:10b6:303:dc::28) To SJ0PR03MB5950.namprd03.prod.outlook.com
 (2603:10b6:a03:2d3::20)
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5950:EE_|CC6PR03MB895996:EE_
X-MS-Office365-Filtering-Correlation-Id: 8a3cc504-ba6a-43a1-81cb-08df5cabc4ae
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|55112099003|10067099003|260925022911599003|260925021911599003|260925021311599003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	83Rrs62gCU/QKu/wflPJQ+xKXyMHkt3L7dnC/5jFAoQz4mvCxIEkQmf8krPwNPrrLzfzjavS5mBZE2KIMUe7BMfkXdW6pD4PxM+IhFBiTAkAOTs5xbi99evceuMteEdb4SEh8z/+6X8HGefxB6cdUiGGogra04jKQKeB9nxmkwzUCzJ0VloJjnClXCxxN8WQGmdKYGJ2aFk9lKnt911d8Ghvk7AMyzzCx2Ib2+NhEG8dJuZ9hJzmaMxHxk6WYdLhuLjB9XRU/4c03XCOmcUVv4LSW2jyp0QGhtnQtEiHapY6xhcNfcvDYlHtJJjnD56kKn+FH6RiAIPeaPKra0p9FSCeTDQwjoO2IYRY2jphbifV8yiuadFdEjkUtEvnjY7enG1hQAF6i7IsnyiEGrPs49FOvXsRd0+28u0I9zt7AfRptkctSPc1YfoH3exlJD6glVaO6ohSFC7C7D94S0ABfWdszWkLrCUqMMIP1b8p9dHh3zdZQARHjAGrO5vdicPUFUU+R1wRJgRJyO8CnrmQCNveOHUn+rQpSsEhF8F+PY43N8Vhb1kR3pFjzG9BxWCd40qcG6nd7lBvu9nhMgdYNl7FM44svxdKYQZjMQH+Cue6PligBnPLsSCj2/m9nweN6w/PnttC49Vn2S00uEaZSHHttTW8i2+/nRwLKsRAuKw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5950.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(55112099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?8LC/0Y0YCfUqYRn0mFgGDWva+KVTgbhMYu7Yqh/+QslbNAuIgP3FnD9dpNwd?=
 =?us-ascii?Q?WEiqqvg0usB+5R+bSndHI0BjdN6OJZbFrRUKyZ6nM+pBF7HeyE7VhZh3F+TR?=
 =?us-ascii?Q?TGKnCpQU1zUxeCyfhCJtTzehcQ4dN7gLJWAUclsPZMEPu8RcFPMSZa1EInwc?=
 =?us-ascii?Q?y1+ujT2pEOCcU6amX9kHVjYPL2YBeFmO/O3McwOOEauksvUqKvGlcqpp//z/?=
 =?us-ascii?Q?JKuU33KOzkj6CvOqciw5Q/UcZUWfAOK0iexIKh8RThR8ryBWgTc6BgjobUEA?=
 =?us-ascii?Q?HwCYC2npO5PglH+2nJEgWVRLWMJlAZjSOoQ+oSmuYQkgEF8W/nwAItpuxh04?=
 =?us-ascii?Q?6bvVNYarAG/QO287gOkhJP7JFHLz+dOKZ3kMSz6P3kJWQb4A/j8JC07XyhPt?=
 =?us-ascii?Q?WSsiCQxm9m1M2WtJzVUkDY3U5HYOfv5xeGNMmB7rQdq9bN5v0PUiliiYZTQS?=
 =?us-ascii?Q?x0vb9pNdu0wDtKUg7lFaVtKkfP73E6T7qQmJsCC6wGBfn9aOA++Eq8hMjWvl?=
 =?us-ascii?Q?aiJhXN6wrDqG6TYJX7xaeR0XooTb3y+w3RCCKt5c5f0ItjIF/Wg6w7gkqs8V?=
 =?us-ascii?Q?kal3lDm9Yd5OzyZye9oObpnU68AA+gp98wqahrgDK6Z/gl4uMvxIFBdJglSM?=
 =?us-ascii?Q?77W0yBsST33vSnARvYxp07qsFffFsYEPHGcMKQ5I/s15Cfy+rmZixEpRhvzr?=
 =?us-ascii?Q?xfr1MknY/awksFl2+Z7V93IWCqY8299MlNGIkcDsCXWYxmmNTO9y/XbA+dp8?=
 =?us-ascii?Q?3fbm1B/VpxDX0556ObpxohhvGHCzoGGuY8n9tiPMNZ3oHbm8NmLQuILdNIqM?=
 =?us-ascii?Q?0s9CU4FrMT5kpKTvulRnB6J5rriTTncW6N8IMqB+VX2Mz5RtRYX+m0ko3e/N?=
 =?us-ascii?Q?aB5nqgZSezqasSdXuErcZSAxBYaE+I3xE09yxA5mZ5i8hqOOZpCQt2d/92Mv?=
 =?us-ascii?Q?VvevZd5hdvwIO3lnN8FKtcRYjAZAAagBIq7AD+o+QGueiTpZEIKEP7zYPL11?=
 =?us-ascii?Q?QhwpgHtbju0Sgg1f3fjnqMqhJ+hyECoGECgAr7jBv90ElQNTrIN2ke6DnHBb?=
 =?us-ascii?Q?QhwaxFtpWkA5ZoyN3w1a4HcF0DcZVp17Zc9UA+wqLNDLMefKAQ5fGJDntXDw?=
 =?us-ascii?Q?6Y6TAyf3YKvWJBtdBKq3zcoAYyikYoSRDVArNNmKMXxs4euqR+A8HyTEFG87?=
 =?us-ascii?Q?opAEhmPmUBaQbRrAHU/61Ey4PofD3XtGr7e3sT8WWPurxomsNLFJnGdeDTr3?=
 =?us-ascii?Q?jLtkV8XZZptTZDONQxxMMkpVz69Gr9PtYmw+x44+EnlvuSlklYbszlu2cchX?=
 =?us-ascii?Q?e7PcrUJlCJD54wLrWOwmJTkza7rUM4JXPwF+qLU8cJc09FTXuo84gG/FqrFF?=
 =?us-ascii?Q?LnX5XxtSmgoLBC05Kdq1bRbcMNdhCd0zMDeGohkFOLq2RlejWG+pJVtDghXI?=
 =?us-ascii?Q?vQsJH9pDOyrxBAf7On9Fxs5nbHEubYA2wG0oIJABFjniI0iEz1zvsdKyS0Sv?=
 =?us-ascii?Q?KqnK1ez0Anqo9VjPEQjQewPBwB3T0pFiTdhGtnbKq2J7gg7Zn/KQdmyCOPse?=
 =?us-ascii?Q?nha6GE5i04GUxqzp11q9fDhiQ/DN5z/zOYxbNxHB8NBS5+EA3/38VX4+yZqi?=
 =?us-ascii?Q?5TSm6egcBmnngZhsoscZxhsxgzpwpwIDBVzvlILXqkARLSXtur1J+NB+nuTP?=
 =?us-ascii?Q?M+gvxKlxFeNXMCS8+mXKPfosDwcGrjbmS4d5rfrqOj3gkIjppAQut2oWijKO?=
 =?us-ascii?Q?RMkV5tgMDQ=3D=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a3cc504-ba6a-43a1-81cb-08df5cabc4ae
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5950.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 02:08:12.2126
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KxHMTXcOdFo93enYuovYhw90uQAYb7zXXGAHWGxqOm35Qpc2NIYQMBQ57jG0bOTGh/IV0BfzdavPW5I6s+Ouow==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CC6PR03MB895996

From: Tze Yee Ng <tze.yee.ng@altera.com>

Add the high-speed DDR (52 MHz) 1.8V eMMC mode (mmc-ddr-1_8v) to the
eMMC variant alongside the existing HS200/HS400 modes. The eMMC device
drives a real data strobe, so keep the recommended loopback DQS read
path and set the read-DQS delay with cdns,ddr-read-dqs-delay = <96>.

Signed-off-by: Tze Yee Ng <tze.yee.ng@altera.com>
---
Changes in v2:
- Set cdns,ddr-read-dqs-delay = <96> on the node instead of relying on
  the dropped shared Agilex5 sdmmc defaults; the eMMC keeps the
  recommended loopback DQS, so cdns,ddr-no-lpbk-dqs is not set.
---
 arch/arm64/boot/dts/intel/socfpga_agilex5_socdk_emmc.dts | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/intel/socfpga_agilex5_socdk_emmc.dts b/arch/arm64/boot/dts/intel/socfpga_agilex5_socdk_emmc.dts
index beb4f444c471..5652400601c0 100644
--- a/arch/arm64/boot/dts/intel/socfpga_agilex5_socdk_emmc.dts
+++ b/arch/arm64/boot/dts/intel/socfpga_agilex5_socdk_emmc.dts
@@ -63,6 +63,8 @@
 	max-frequency = <200000000>;
 	mmc-hs200-1_8v;
 	mmc-hs400-1_8v;
+	mmc-ddr-1_8v;
+	cdns,ddr-read-dqs-delay = <96>;
 	no-sd;
 	no-sdio;
 	non-removable;
-- 
2.19.0

