Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.96
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796036883;
	b=m45SwqkoEchmAo3Ba0crze8BXEw9wEUeF4cYrq3yKwslctnEWBKnMFLwby75edViorVA
	 Yw3QaLsKYWiT4KjNtrNXh/hg1U9lYxGhzTYXBVVdbFZkbZo49IHLpQ8IRMbIOY6cIvHN9
	 TcvfP7Cd4IqwSHYmPSw6Fe4W1J+1EMSIK7qnK+NW0MppDPzn9hvh/reFlXoPKh+r5jjJM
	 bp0JeXRFaI9m7RMwyObCSOgAn6gJNiwiYpVj2fxtrkKRqy6qnR6c7SrpZhRp1exB62fbX
	 bbzsVRKe2fk3dKobevUNez+mS3UQJem+GxuwkmQADkfaRaUjaX+9Wgr8ug7eLP3ucew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036883;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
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
	bh=RnlnsmEe53I6fbqt+wiaXjSw5pnQdiSvpO3aI2hNqyU=;
	b=UlUtg8iV79+Cr5rkdv6ld3NZP+1n3vRzU60RglGUAQZf671uI0PVsOrAtPKojyey/HC4
	 wGFUhD8JltWmK2nfufzFhuqNCYj5lzSz/QM7AL3zc8PniFFrcEkJ5XBhk/dwu4zs/hqKn
	 UpnNnuAbb0dB2/YVHb/HGMXrxrpKYowSJEeRnptlFL4hz1O+aLrNn9mYGJ4CWp6l7JMlZ
	 ta8/wMPGZdQoz7CNsKe3D47KKTvDHId3gd3khX8FZIjSy3/IhMBKsQuQ4CVIrocm1gihk
	 QiEZVB3XA0HYn+wG8LfGimvcgBc7C4KvMk9HyCiEmvpV14WHd7ELEkPvXYPplTYAA3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.96
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2096.outbound.protection.partner.outlook.cn [139.219.17.96])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39B6A606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:08:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39B6A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=IHBO8WZa2f4n4vEPCNHVFeRAUIueih3u3oyzV2CIWg8ydMJNfCTTdyA9JGaFWNA7tGs7kiL0bTwwShV1a4cjTY8I48TVMCvS0iDTK0tjnH9e6H7bag9YurRTOnKyzRNsFgJL0VEDfGK/gKNcGYWMyjgC8zV5p0Y82ZFxl3VFALC7vbm4Tx/CMpYsw7jly76xBtsEJgREMSDIT1F9HTW/aRcQ99nb+0IA/za2oTHu0byAxxBSSklmmagk5yoyAMDuSj44i13++X8t4+bnKdN4ZfX8R+yEFzj0peF2Ftt5S4bBoDlSMJ1c+XdXBf/Od8mwzpy1Vo21gfNCQsM3wycEfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RnlnsmEe53I6fbqt+wiaXjSw5pnQdiSvpO3aI2hNqyU=;
 b=iWxixPiQ+r37l08zKhNGADMR0LE6h/eKQ+2UEJ0/b+qJYdsTD7FCYkVxwARXwt9ZnfsPOJaHNJ5kahkF2AOqTndebYueGPE9gNN1wW668dY4q794oih3MRDZ1OBarv232vZ2Vu8SZxmb4CI+26mbJ276knUfJL0Creo1PT2yszBLcy3cuQHrgpCvJgulJQ5LBfK/AFebLcExTqfZdclMUxW5xgDeRMNUlBLtbeHDTIpx/W1fYuXnCy7Au2crjJRcwO3irmXw0joVonTaayAPaN3+6eI4NEfcKi3umPsuWiV1w7y0FrwQicHsuzrJTAJhVtBQhtusrRzO9yES4AZLcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0680.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1b::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.17; Mon, 30 Nov
 2026 11:07:50 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%7])
 with mapi id 15.21.0615.017; Mon, 30 Nov 2026 11:07:50 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu
Cc: alex@ghiti.fr,
	rkrcmar@ventanamicro.com,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH] riscv: sbi: Pass system failure reset reason on panic
Date: Mon, 30 Nov 2026 19:06:43 +0800
Message-ID: <20261130110643.2414998-1-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ZQ0PR01CA0034.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:2::12) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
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
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0680:EE_
X-MS-Office365-Filtering-Correlation-Id: fe5b54fb-d508-433f-7a55-08df4ed22c0d
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|376014|366016|1800799024|23010399003|38350700014|10067099003|56012099006|261021135927099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003|261021123027099003|261009223027099003|261028144727099003|261102123227099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	hkf/+vQcv2A97QOFvt8gy+gBv1vnBqdzLODK2cIWxSWp0OOEWToWFdMVN4TAN3j2C5ihjb8PfMScA/leb2bffbK2uVpDpAgvfCbpWM5CQZoPpacoujGPgKQj1Q1KbMPU6LrVSjAEiuE243JMyAtUZ2bsbDOtZFJzzgTkd3XKCnTIUtXMbVPKzkhHoaUlRSwjowz4sb1U6eZN3LiqvYqmvn5vkB4eaCc1/bgDF7As84NuVFqAwoNAVc4lOkg4tPFb2RrkbqyfvT2c7h0xHY1UWxTH2oM798y5+1jWT2tySV5S/+lkuQ5REkHDEavEXQTrrIxvmThOP5oAlsyGT7uCg2Jmf4T0FiCZsmplppxFdtSjtDD6DlOmQftyQExjrb/4dXqGoDHV7AqOFEpKS52hx7ZHEbcU9ZMXMqGUjJo+uvKWlL68DtOUircSVZ3dLondo+G7gLUOF2xtupU+thsHoLShy0WpfbeZ9Z+u1br+2S4mj3PGpdNds2PdTySeQ9YwCi1WQArLPmInLmiocowhX/fQiyzVdfSGihUTbY8RqCDs8jXGf7uihk6Pw4yLac+l
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(366016)(1800799024)(23010399003)(38350700014)(10067099003)(56012099006)(261021135927099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021123027099003)(261009223027099003)(261028144727099003)(261102123227099003)(18002099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?PTRXRbbsEti8y8318UaxgbYoiL3aDZz2ENg630fYoy/ktWJorvy2fxIoDXs6?=
 =?us-ascii?Q?d5KgiIELhw0rU3GZZfIWzk12fK13ZizpmwnD098htnvbD8rA6hffecsgjIz+?=
 =?us-ascii?Q?HBT3KSvBNgid7h6z6Yqlkf55vDnExNaDlqKW0sowjp/eosd9xRBn0F0k/9sN?=
 =?us-ascii?Q?u6p8e1Zw6L9H8rR+r8G4xEB7kKN2EW6ryhp81Q8Y8HNGYruQyIIavyTxBiXf?=
 =?us-ascii?Q?MD2BOUzU7IGxH3a86Rj+V9xudzzpLXzv5fkW2NKcEr9LAziP2Yf4C/tdQH3o?=
 =?us-ascii?Q?zUwmnOdsAGBdW5zv0PpE1a2erj3j97FVtfqrZu0CoLGU1pr0etX5vRTJ8VIN?=
 =?us-ascii?Q?J9gjLz+FL9sOxGu5r97DwQvxrh9kavN0CXfkNMnVHogES1YKu3EyaCmc49Rw?=
 =?us-ascii?Q?e0IESv7BOCD7++d3/PWmDJ3CkUxeA5ccV/pBOuZHBVy4tEvwzTUqmPOEbZGh?=
 =?us-ascii?Q?LxL1mlmJGAS4R377yP+UVmF/fxeWahCj+uMeKp+Sf3p/SmZRisrrw2+DJkci?=
 =?us-ascii?Q?V//0OgVrLO6qUga3nX/Q6fydiuoWNaBYT5Q8p6QSViOxSNEvrN10oGYS1iIy?=
 =?us-ascii?Q?bHQ9Bp5Z+PB4mMnxgTxE7j0s43Knpg1y6l2yTssNt9yWLD44kL2nYdQb0CHH?=
 =?us-ascii?Q?OZad/Vgph+pmHKSOugMSSByFxEfnC/6CvDVciOQTDY3m+caFTvOUfmgOKfc9?=
 =?us-ascii?Q?ZAmYIuGwe3skY3GSSjtAOqTTp/caDOsEN4HEnoN/B4lML9k/j+22cqHDT6Vg?=
 =?us-ascii?Q?SJFSFTRMq3NnYNMQkduP+OlWh0af2M3IkBQjCD2st/GE9OHutF3aiQY3gKOf?=
 =?us-ascii?Q?L8oC7eWfiHiXu8mt/FSi7mTVZxk2kboMtnRxy0WofhTTDWRypfX7TR+lonZD?=
 =?us-ascii?Q?Lf42V7WZwVPEWmIxkRZ04tneffPyxp5lEOocEGvRz1dnk1sGMl+KRGKQ2EGy?=
 =?us-ascii?Q?cCeQooSiOUaN74AkQMSTcJ62sE+sUhb/qtnWQyt93YwDjVJT+RB3Dn9rQWLn?=
 =?us-ascii?Q?s4bGJ7GeMZhvIy+bJbRTIBTjEMQzw3WcUL2Moql3aGhuM4opdKQqpZ23dm4L?=
 =?us-ascii?Q?NGX82yXohZaQoLCNG9JGXTpLypirzDtvl1z6cJ5wqYipC8qGqZjXH67c/9JY?=
 =?us-ascii?Q?3CEVlvWhgReAeS5PC61Dh1uLyEPbT+uOEuEh5wFW4xoDVlg/cMdVA4rT7RkO?=
 =?us-ascii?Q?BRHAtXfSdsuHATFB5pt8lju1ZGWcYfZ98vcDZnyM77lt0D5PkgStt+DYMWeL?=
 =?us-ascii?Q?rDU75FD+CCOghJAdAklIKnsjn0Ked1LVYgHj6u70wMW8YFQsdYk2abSaAM1B?=
 =?us-ascii?Q?a779V42v8RDxk4KbXYEskxALb7sEUcKyXLC4rGciXWztPuUagos3PyeSX3G8?=
 =?us-ascii?Q?lNhGe+JN08ExZNk/m4xpKVTd3WvIWBxwj88eua0xqdlK5QB2nv8aKOZ6paYK?=
 =?us-ascii?Q?0fwChJ/WEL/TbSQkDSTPS2j96DFvxuFIOycPNLZDOFEfRkYp95ClfWt9oKnx?=
 =?us-ascii?Q?CK8qPEC8O0tDisixrC2ybir+JDQsaoT4XAAzGOqUWmEap0oTrRaGc0oQDOMw?=
 =?us-ascii?Q?4lMoaVMx3T4O6YfcR0ivwFKZjFbFi1em6DiIxzBqVpqHlhbBx33GGZ8RQmKp?=
 =?us-ascii?Q?QfNpaVSFTBGzu8S8v+bYg48i90Y95KaMdD+1ia2rSJ0oK6Yb8A0SQTa83HXL?=
 =?us-ascii?Q?xY350BEjKfEtyQZ9Az9Q8b1no3zNgStmMYVJn+7fdoiGJrtShRHllLgm6CCn?=
 =?us-ascii?Q?3Sjy09DiTzhMZsg74mGHjYdjvTPiPs4=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fe5b54fb-d508-433f-7a55-08df4ed22c0d
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 11:07:50.1586
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nO+0c96aww+Y27MdcdLEHqdVON2VIHMxGzQBv/uPSvl85Gn8YWVMDia53SBwEQJLQCTQ+fa2DCMBQuWMlJQPmAPu7goW3PhLBDLHueqYjqU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0680

A restart from panic() is sent to the SBI SRST extension with reset
reason NONE, the same as a normal reboot, so firmware cannot tell a
panic reboot apart from a requested one.

Pass SBI_SRST_RESET_REASON_SYS_FAILURE when the restart is requested
while a panic is in progress.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 arch/riscv/kernel/sbi.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/arch/riscv/kernel/sbi.c b/arch/riscv/kernel/sbi.c
index af1ccea222f1d..e44f23c5ded8d 100644
--- a/arch/riscv/kernel/sbi.c
+++ b/arch/riscv/kernel/sbi.c
@@ -8,6 +8,7 @@
 #include <linux/bits.h>
 #include <linux/init.h>
 #include <linux/mm.h>
+#include <linux/panic.h>
 #include <linux/pm.h>
 #include <linux/reboot.h>
 #include <asm/sbi.h>
@@ -515,10 +516,16 @@ static void sbi_srst_reset(unsigned long type, unsigned long reason)
 static int sbi_srst_reboot(struct notifier_block *this,
 			   unsigned long mode, void *cmd)
 {
+	unsigned long reason = SBI_SRST_RESET_REASON_NONE;
+
+	/* Restart requested from panic() */
+	if (panic_in_progress())
+		reason = SBI_SRST_RESET_REASON_SYS_FAILURE;
+
 	sbi_srst_reset((mode == REBOOT_WARM || mode == REBOOT_SOFT) ?
 		       SBI_SRST_RESET_TYPE_WARM_REBOOT :
 		       SBI_SRST_RESET_TYPE_COLD_REBOOT,
-		       SBI_SRST_RESET_REASON_NONE);
+		       reason);
 	return NOTIFY_DONE;
 }
 
-- 
2.43.0

