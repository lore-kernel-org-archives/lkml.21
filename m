Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.128.198.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896969;
	b=B2KKYzJTkOLFat3VJXPzrfu00Qtb1dRT1Oxry/YlD/l9IXYuKQsc/vwC2xZUfscpsvyz
	 6lOHD5UQBrXjLucWJc35dy1TnoyBiFsWQtIdJPMeVFqmsMy0IYOaBcyNj2GOikunOlRHE
	 ml7G3/renoCR/zE3nm+98ZrVaKfA1CX24Q4WeFZqUueHXVkFscJIhddsSXfoyQNLtgbI0
	 4OpXMti8VD1Lr243uxiKIsvHYyrGa+wKL8XMLZtmmDGaeghPLO3X+RGoRtcdyh5hWMjEm
	 yL3i0+0tqghwCYATE4FiqHxnGnoALwcvlIWuSFIvmVfBDzm7lviUd6qZsEPiJ1xBYmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896969;
	h=DMARC-Filter:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-DKIM-Results:X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL;
	bh=F5ghWvV9jrTbhprBvzZH0llySi+3dvUmpfgikZxgbyM=;
	b=cMtpCoIU44elv98O80nXydPYOWivu8JrzWbh3YwnQQPt/m7OIqx9wP28TVfgQZXIVQn7
	 nwhhMHRk+jCF91LIk4zTe5/NxKOQHyqUYIpHOIssK7g/eXWfJ4Q5/wFS29tTTY3/rpkqF
	 EA2cLYZhTtyGFa3nALHWtqHCVX/Z1Sg5H7pLzGdOyN9g4ale7h0hYu634hOcSNIy3NVRU
	 adONGIVBOXIdauf/J51tiFwmSAYSF22tGxFlJRnjB+PobyBkdj7+kmKk3gtO4Yi6eueJH
	 Pg8tBuMpPrIRlAtfvPap4HhQ5VZCTa7Zs3Lwh6OflhcEpyEwzcd0PjB7yep18kzg72g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andestech.com;
	spf=pass smtp.mailfrom=andestech.com;
	arc=none smtp.remote-ip=220.128.198.184
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9875060A2633;
	Thu, 10 Dec 2026 10:02:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9875060A2633
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andestech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andestech.com
Received: from mail.andestech.com (atcpcs53.andestech.com [10.0.1.153])
	by Atcsqr.andestech.com with ESMTPS id 6BAA0fNQ065774
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 18:00:41 +0800 (+08)
	(envelope-from randolph@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs53.andestech.com
 (10.0.1.153) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.56; Thu, 10 Dec
 2026 18:00:41 +0800
Received: from swlinux02.andestech.com (10.0.15.183) by ATCPCS34.andestech.com
 (10.0.1.134) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.39; Thu, 10 Dec
 2026 18:00:41 +0800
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
Subject: [PATCH v3 14/16] riscv: errata: andes: generalize cache errata for Andes cores
Date: Thu, 10 Dec 2026 18:00:06 +0800
Message-ID: <20261210100008.3628967-15-randolph@andestech.com>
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
X-DKIM-Results: atcpcs53.andestech.com; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL:Atcsqr.andestech.com 6BAA0fNQ065774

From: Mina Hui-Min Chou <minachou@andestech.com>

The Andes cache errata probe only runs on AX45MP, where it asks the
Andes SBI extension whether IOCP is missing. Other Andes cores that
need CCTL-based cache maintenance, such as the A27L2, which has
neither IOCP nor Zicbom, are skipped.

Keep the SBI-based check for AX45MP. On other Andes cores without
Zicbom, call riscv_noncoherent_supported() so that the kernel allows
non-coherent DMA. IOCP is configurable on Andes cores: a core either
has no IOCP, or has IOCP that the SoC can enable or disable, as RZ/Five
disables it. As this is up to each SoC, leave it to the devicetree
instead of checking it per core or per SoC.

This does not make any device non-coherent: only SoCs without IOCP, or
with IOCP disabled, mark their devices dma-noncoherent in the
devicetree, and the Andes LLC driver only registers the CCTL cache ops
when the devicetree describes the LLC.

Also rename the ERRATA_ANDES prompt from "Andes AX45MP errata" to
"Andes errata".

Signed-off-by: Mina Hui-Min Chou <minachou@andestech.com>
Signed-off-by: Randolph Lin <randolph@andestech.com>
---
 arch/riscv/Kconfig.errata        | 2 +-
 arch/riscv/errata/andes/errata.c | 9 +++++----
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/arch/riscv/Kconfig.errata b/arch/riscv/Kconfig.errata
index 3c43e065aa01..ca8e52bee497 100644
--- a/arch/riscv/Kconfig.errata
+++ b/arch/riscv/Kconfig.errata
@@ -1,7 +1,7 @@
 menu "CPU errata selection"
 
 config ERRATA_ANDES
-	bool "Andes AX45MP errata"
+	bool "Andes errata"
 	depends on RISCV_SBI
 	help
 	  All Andes errata Kconfig depend on this Kconfig. Disabling
diff --git a/arch/riscv/errata/andes/errata.c b/arch/riscv/errata/andes/errata.c
index 015a07aef413..9840a0de9a33 100644
--- a/arch/riscv/errata/andes/errata.c
+++ b/arch/riscv/errata/andes/errata.c
@@ -52,11 +52,12 @@ static void errata_probe_iocp(unsigned int stage, unsigned long arch_id, unsigne
 
 	done = true;
 
-	if (arch_id != ANDES_AX45MP_MARCHID || impid != ANDES_AX45MP_MIMPID)
-		return;
-
-	if (!ax45mp_iocp_sw_workaround())
+	if (arch_id == ANDES_AX45MP_MARCHID && impid == ANDES_AX45MP_MIMPID) {
+		if (!ax45mp_iocp_sw_workaround())
+			return;
+	} else if (riscv_isa_extension_available(NULL, ZICBOM)) {
 		return;
+	}
 
 	/*
 	 * riscv_noncoherent_supported() needs a non-zero riscv_cbom_block_size,
-- 
2.34.1

