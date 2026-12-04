Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376059;
	b=T5M3OPbT7KtFudNq7UKl3UynhIwCdMk+/aXaRcE24IIyEjlj+G7q6sg/pr7XnfZOcpjU
	 5Vdm417T5d/eWHkHP0SaS3xqcyb0qgIgwYplF8DcqCtfrKbTamMsCv6otfHKSmtYdUpE2
	 3Gx7kIxxUkOGid/BZKEggpMpqXXknKlW/0/5wYlvBGgtlEqGpIWFCkaXmieojXskS78Dl
	 sVlDXZUuAlhT7nMV0s9rJXI9vz9IdM+8qhoR+UjmhvtvKjy9viYO9EjhtL0Yj0I7hefea
	 RfZq5zlWj4IC/XNYrBt3FwnG1wVTbxMTemW3kkvyf5UOKBusAulCBls0lBwvFU0KJ3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376059;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=zOZnbMMxpV+2WnQDUddqDVX8c445CBOB3A+Rn/v1kbU=;
	b=1y0/IyCLkgYumGi2/QdU7XTH7DOybAGFURlr0FEWVNW5PPGzErpMyOBjYWZZDXv+y/qu
	 oMfQfDw2UWouxDehaB7u3UYu1LhONldlmFaALJhkby2XaCWcPyD6avp9TY4XhQNe9d60k
	 8kjRGuOrO/5G9GMdfVoY0a+CTOJFq4McTg9Qww88KiQEZtZoMHL+/jK9jD42VjUJbbrtZ
	 TmbDqNz8/w6fMTngjUqFguB+rCLWE6OXVOTi83YN/CfOq/CHoKhG3ndGXlbzHDNO9vv5q
	 2opJFvbvUJ/s9d8aaSSavT9PY16x1MzleWGAACN3baXpCD9SpLmfnjufCV26PZj9vPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=YsiMqNfl;
	arc=none smtp.remote-ip=113.46.200.225
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DD51606A339
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DD51606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=YsiMqNfl
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=zOZnbMMxpV+2WnQDUddqDVX8c445CBOB3A+Rn/v1kbU=;
	b=YsiMqNfldLMuRSkJ5c+BRhDNHRCKFhgh2ecDTILU+hmHANYBErMXwrVTdQk+PC3pzM/MtNwM3
	g7MXwtMjGJCZuCa3v5H8QrYvlHz3DgprlFngXvdHsBbBr0h0/aU9VssUtLIb/scfNDHb7BbuB39
	ELnHL2BorrRKOGcNUfi2XQg=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jgmCZ5j7Cz1K9WT;
	Fri,  4 Dec 2026 17:19:22 +0800 (CST)
Received: from whupemo200006.china.huawei.com (unknown [7.152.185.252])
	by mail.maildlp.com (Postfix) with ESMTPS id 9880F4056C;
	Fri,  4 Dec 2026 17:20:47 +0800 (CST)
Received: from DESKTOP-8RFUVS3.china.huawei.com (10.174.178.219) by
 whupemo200006.china.huawei.com (7.152.185.252) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 4 Dec 2026 17:20:46 +0800
From: Zenghui Yu <yuzenghui@huawei.com>
To: <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
CC: <maz@kernel.org>, <lpieralisi@kernel.org>, <tglx@kernel.org>,
	<radu@rendec.net>, <wangzhigang17@huawei.com>, Zenghui Yu
	<yuzenghui@huawei.com>
Subject: [PATCH] irqchip/gic-v5: Replace the dead linear IST ID cap with a build-time check
Date: Fri, 4 Dec 2026 17:20:42 +0800
Message-ID: <20261204092042.1457-1-yuzenghui@huawei.com>
X-Mailer: git-send-email 2.23.0.windows.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 whupemo200006.china.huawei.com (7.152.185.252)

gicv5_irs_init_ist_linear() has a cap intended to keep the linear IST
within the kmalloc() limit. It is broken in two ways:

(a) It adds @istsz instead of subtracting it when computing the ID bits;

(b) and it only updates its local lpi_id_bits, so the caller keeps using
    the original, uncapped value when publishing the LPI ID space
    (gicv5_init_lpis()).

The branch is dead code, though. With the current LPI_ID_BITS_LINEAR (12),
a linear IST is used with at most 14 LPI ID bits. On 1-level-only HW,
lpi_id_bits is at most max(LPI_ID_BITS_LINEAR, MIN_LPI_ID_BITS), and
MIN_LPI_ID_BITS is at most 14 as per the specification. On 2-level-capable
HW, a linear table is used only when lpi_id_bits fits in
((10-ISTSZ) + (2*L2SZ)), which is at most 14 as well. A table with 14 LPI
ID bits and 16-byte ISTEs is 256KB, while KMALLOC_MAX_SIZE is 4MB on arm64
with 4K pages and larger with 16K/64K pages.

Rather than fixing the dead code, remove the cap and add a build-time
assertion: the maximum possible linear table, derived from
GICV5_IRS_LINEAR_MAX_ID_BITS and the largest ISTE, must fit in
KMALLOC_MAX_SIZE. This catches a future increase of LPI_ID_BITS_LINEAR or a
page/MAX_ORDER configuration that would make the table too large.

Signed-off-by: Zenghui Yu <yuzenghui@huawei.com>
---
 drivers/irqchip/irq-gic-v5-irs.c   | 46 +++++++++++++++++-------------
 include/linux/irqchip/arm-gic-v5.h |  2 ++
 2 files changed, 28 insertions(+), 20 deletions(-)

diff --git a/drivers/irqchip/irq-gic-v5-irs.c b/drivers/irqchip/irq-gic-v5-irs.c
index 9d60f474aa4f..79176a9a7c2f 100644
--- a/drivers/irqchip/irq-gic-v5-irs.c
+++ b/drivers/irqchip/irq-gic-v5-irs.c
@@ -7,7 +7,6 @@
 
 #include <linux/acpi.h>
 #include <linux/kmemleak.h>
-#include <linux/log2.h>
 #include <linux/of.h>
 #include <linux/of_address.h>
 
@@ -16,11 +15,32 @@
 
 /*
  * Hardcoded ID_BITS limit for systems supporting only a 1-level IST
- * table. Systems supporting only a 1-level IST table aren't expected
- * to require more than 2^12 LPIs. Tweak as required.
+ * table. Such systems aren't expected to require more than 2^12 LPIs.
+ * Tweak as required; raising it above 14 also raises the size bound
+ * checked below.
  */
 #define LPI_ID_BITS_LINEAR		12
 
+/*
+ * Upper bound of LPI ID bits used by a linear IST.
+ *
+ * On hardware that only supports a 1-level IST, gicv5_irs_init_ist()
+ * asks for at most max(LPI_ID_BITS_LINEAR, MIN_LPI_ID_BITS) LPI ID
+ * bits; MIN_LPI_ID_BITS is at most 14 as per the architecture. On
+ * hardware with 2-level IST support, it uses a linear table only when
+ * ((10-ISTSZ) + (2*L2SZ)) covers the ID space, which is at most 14 as
+ * well.
+ *
+ * LPI_ID_BITS_LINEAR may ask for more than 14; the assertion makes sure
+ * the maximum possible table fits in one kmalloc() chunk.
+ */
+#define GICV5_IRS_LINEAR_MAX_ID_BITS	\
+	((LPI_ID_BITS_LINEAR) > 14 ? (LPI_ID_BITS_LINEAR) : 14)
+
+static_assert(BIT(GICV5_IRS_LINEAR_MAX_ID_BITS + 2 +
+		  GICV5_IRS_IST_CFGR_ISTSZ_MAX) <= KMALLOC_MAX_SIZE,
+	      "GICv5 linear IST does not fit in KMALLOC_MAX_SIZE");
+
 static DEFINE_PER_CPU_READ_MOSTLY(struct gicv5_irs_chip_data *, per_cpu_irs_data);
 static LIST_HEAD(irs_nodes);
 
@@ -78,20 +98,6 @@ static int __init gicv5_irs_init_ist_linear(struct gicv5_irs_chip_data *irs_data
 	n = max(5, lpi_id_bits + 1 + istsz);
 
 	l2istsz = BIT(n + 1);
-	/*
-	 * Check memory requirements. For a linear IST we cap the
-	 * number of ID bits to a value that should never exceed
-	 * kmalloc interface memory allocation limits, so this
-	 * check is really belt and braces.
-	 */
-	if (l2istsz > KMALLOC_MAX_SIZE) {
-		u8 lpi_id_cap = ilog2(KMALLOC_MAX_SIZE) - 2 + istsz;
-
-		pr_warn("Limiting LPI ID bits from %u to %u\n",
-			lpi_id_bits, lpi_id_cap);
-		lpi_id_bits = lpi_id_cap;
-		l2istsz = KMALLOC_MAX_SIZE;
-	}
 
 	ist = kzalloc(l2istsz, GFP_KERNEL);
 	if (!ist)
@@ -317,9 +323,9 @@ static int __init gicv5_irs_init_ist(struct gicv5_irs_chip_data *irs_data)
 	 * number of IDs.
 	 *
 	 * For 1-level tables, we should support a number of bits that
-	 * is >= min_lpi_id_bits but cap it to LPI_ID_BITS_LINEAR lest
-	 * the level 1-table gets too large and its memory allocation
-	 * may fail.
+	 * is >= min_lpi_id_bits but cap it to LPI_ID_BITS_LINEAR to keep
+	 * the table small; the worst case is checked at build time, see
+	 * GICV5_IRS_LINEAR_MAX_ID_BITS.
 	 */
 	if (two_levels) {
 		lpi_id_bits = idr2_id_bits;
diff --git a/include/linux/irqchip/arm-gic-v5.h b/include/linux/irqchip/arm-gic-v5.h
index 299e75bc9525..1210c6de8452 100644
--- a/include/linux/irqchip/arm-gic-v5.h
+++ b/include/linux/irqchip/arm-gic-v5.h
@@ -252,6 +252,8 @@
 #define GICV5_IRS_IST_CFGR_ISTSZ_8	0b01
 #define GICV5_IRS_IST_CFGR_ISTSZ_16	0b10
 
+#define GICV5_IRS_IST_CFGR_ISTSZ_MAX	GICV5_IRS_IST_CFGR_ISTSZ_16
+
 #define GICV5_IRS_IST_CFGR_L2SZ_4K	0b00
 #define GICV5_IRS_IST_CFGR_L2SZ_16K	0b01
 #define GICV5_IRS_IST_CFGR_L2SZ_64K	0b10
-- 
2.33.0

