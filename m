Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.128.198.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896912;
	b=EEX8kRLjXKTMiLBeB39uyRcaAPsdxBwc0RIshcDmp5X2D9933YefgEHH0U+3bgzmedwd
	 9graw1Iw6x5GFMJCTT7SjbZahvNDzTunHBXSO6bXueYxOkeJPcDVhUSlj9INNHvbLrKIg
	 9hUSsyr34AE1wdoZd8hStRbXQIhaXWv+X57CHGeGdOxhM7QcwFJRaMs1BDdNIxWUTTpYK
	 274kK4IJF3a/cYE1Y3Eblra2XJvA35yngygrpjemL4lyqlmsaebq6FeNpmJP4C3eb+tXt
	 XzYejsZHSRyn965CPsyKUWSqc+62k1rYoX0mF3OpMcontNy/O+MjTDkavshT1Mk9O5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896912;
	h=DMARC-Filter:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-DKIM-Results:X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL;
	bh=OJueAydUD3Han7CV8AvW30fHzKx5crhTJREkJQmwZzY=;
	b=s6tU1tLpriG5Z8byUBDqVGw0GP/hfKi3s4Y6odAjot+FsFQyVrirVzJ584npIfhScSO6
	 GZcrbD8IJoBKO0+F5R7ST5Seq5UDY4Tj6xIe50sAJ+0X64iqgccVKwlhXn79m/Rc0zPfB
	 uiNl8R5GibZbYg7Fa0PehVyexw8rSmGTlOlJtV+otxkH+TaZ7+XTzawqCMUO4M/pIglyB
	 A+NuLV/su/3pOjNqTIItLmdSd2pvLA4WjEwtp2nXLV5h58uT252GeQvUjW0nzMHLhW/fk
	 nLJt4Jia/oowvwqF7+lUiIMHOrlDISOA/apj2u4Mg2EqYae1Dpv/0pJ/Pwfs8vUM9Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andestech.com;
	spf=pass smtp.mailfrom=andestech.com;
	arc=none smtp.remote-ip=220.128.198.184
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 590ED606A33E;
	Thu, 10 Dec 2026 10:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 590ED606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andestech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andestech.com
Received: from mail.andestech.com (atcpcs55.andestech.com [10.0.1.155])
	by Atcsqr.andestech.com with ESMTPS id 6BAA0eN0065769
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 18:00:40 +0800 (+08)
	(envelope-from randolph@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs55.andestech.com
 (10.0.1.155) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Thu, 10 Dec
 2026 18:00:41 +0800
Received: from swlinux02.andestech.com (10.0.15.183) by ATCPCS34.andestech.com
 (10.0.1.134) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.39; Thu, 10 Dec
 2026 18:00:40 +0800
From: Randolph Lin <randolph@andestech.com>
To: Conor Dooley <conor@kernel.org>
CC: Jonathan Cameron <jic23@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
        Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
        Geert Uytterhoeven
	<geert+renesas@glider.be>,
        Magnus Damm <magnus.damm@gmail.com>,
        Lad Prabhakar
	<prabhakar.mahadev-lad.rj@bp.renesas.com>,
        Randolph Lin
	<randolph.sklin@gmail.com>,
        <linux-riscv@lists.infradead.org>, <devicetree@vger.kernel.org>,
        <linux-renesas-soc@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        Mina Hui-Min Chou <minachou@andestech.com>,
        Randolph Lin <randolph@andestech.com>
Subject: [PATCH v3 11/16] cache: andes_llcache: use the hart ID to index the CCTL registers
Date: Thu, 10 Dec 2026 18:00:03 +0800
Message-ID: <20261210100008.3628967-12-randolph@andestech.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210100008.3628967-1-randolph@andestech.com>
References: <20261210100008.3628967-1-randolph@andestech.com>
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
X-ClientProxiedBy: ATCPCS33.andestech.com (10.0.1.100) To
 ATCPCS34.andestech.com (10.0.1.134)
X-DKIM-Results: atcpcs55.andestech.com; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL:Atcsqr.andestech.com 6BAA0eN0065769

From: Mina Hui-Min Chou <minachou@andestech.com>

The LLC has one set of CCTL registers for each core, and software
indexes the sets by hart ID: U-Boot, for example, issues its LLC
operations through the set of the boot hart. The driver selects the
set with smp_processor_id(), which returns the logical CPU number, not
the hart ID.

The two numbers differ when some harts are not used by Linux, or when
Linux boots on a hart other than 0, as the boot hart is always CPU 0.
A CPU then issues its LLC operations through the registers of another
hart, which may be in use by that hart at the same time.

RZ/Five has a single core with hart ID 0, so the two numbers always
match there and the problem never showed up.

Convert the logical CPU number to the hart ID with
cpuid_to_hartid_map(). The LLC has CCTL registers for four cores only,
and the command register of a fifth core would be the CCTL status
register, so do not register the cache ops when a hart ID is 4 or
above.

Signed-off-by: Mina Hui-Min Chou <minachou@andestech.com>
[randolph@andestech.com: add a hart ID upper bound check]
Co-developed-by: Randolph Lin <randolph@andestech.com>
Signed-off-by: Randolph Lin <randolph@andestech.com>
---
 drivers/cache/andes_llcache.c | 29 ++++++++++++++++++++++++-----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/drivers/cache/andes_llcache.c b/drivers/cache/andes_llcache.c
index 0b22a4e833c1..fa3f5b6998df 100644
--- a/drivers/cache/andes_llcache.c
+++ b/drivers/cache/andes_llcache.c
@@ -38,6 +38,7 @@
 
 #define ANDES_LLC_REG_CCTL_CORE_OFFSET		0x10
 #define ANDES_LLC_CCTL_STATUS_MASK_CORE_OFFSET	0x4
+#define ANDES_LLC_CCTL_MAX_CORES		4
 
 #define ANDES_LLC_REG_CCTL_CMD_OFFSET_BY_CORE(n)	\
 	(ANDES_LLC_REG_CCTL_CMD_OFFSET_C0 + ((n) * ANDES_LLC_REG_CCTL_CORE_OFFSET))
@@ -66,7 +67,7 @@ static void andes_cpu_cache_operation(unsigned long start, unsigned long end,
 {
 	unsigned long line_size = andes_priv.andes_cache_line_size;
 	void __iomem *base = andes_priv.llc_base;
-	int mhartid = smp_processor_id();
+	unsigned long hartid = cpuid_to_hartid_map(smp_processor_id());
 	phys_addr_t pa;
 
 	while (end > start) {
@@ -75,10 +76,10 @@ static void andes_cpu_cache_operation(unsigned long start, unsigned long end,
 
 		pa = virt_to_phys((void *)start);
 		/* The access line register is 64 bits; written lo-hi on RV32 */
-		writeq(pa, base + ANDES_LLC_REG_CCTL_ACC_OFFSET_BY_CORE(mhartid));
-		writel(llc_op, base + ANDES_LLC_REG_CCTL_CMD_OFFSET_BY_CORE(mhartid));
+		writeq(pa, base + ANDES_LLC_REG_CCTL_ACC_OFFSET_BY_CORE(hartid));
+		writel(llc_op, base + ANDES_LLC_REG_CCTL_CMD_OFFSET_BY_CORE(hartid));
 		while ((andes_cpu_llc_get_cctl_status() &
-			ANDES_LLC_CCTL_STATUS_MASK_BY_CORE(mhartid)) !=
+			ANDES_LLC_CCTL_STATUS_MASK_BY_CORE(hartid)) !=
 			ANDES_LLC_CCTL_STATUS_IDLE)
 			;
 
@@ -161,6 +162,22 @@ static int andes_get_llc_line_size(struct device_node *np)
 	return 0;
 }
 
+static int __init andes_check_llc_hartids(unsigned long num_cores)
+{
+	unsigned long hartid;
+	unsigned int cpu;
+
+	for_each_possible_cpu(cpu) {
+		hartid = cpuid_to_hartid_map(cpu);
+		if (hartid >= num_cores) {
+			pr_err("No LLC CCTL registers for hart %lu\n", hartid);
+			return -EINVAL;
+		}
+	}
+
+	return 0;
+}
+
 static const struct riscv_nonstd_cache_ops andes_cmo_ops __initconst = {
 	.wback = &andes_dma_cache_wback,
 	.inv = &andes_dma_cache_inv,
@@ -195,7 +212,9 @@ static int __init andes_cache_init(void)
 	if (!andes_priv.llc_base)
 		return -ENOMEM;
 
-	ret = andes_get_llc_line_size(np);
+	ret = andes_check_llc_hartids(ANDES_LLC_CCTL_MAX_CORES);
+	if (!ret)
+		ret = andes_get_llc_line_size(np);
 	if (ret) {
 		iounmap(andes_priv.llc_base);
 		return ret;
-- 
2.34.1

