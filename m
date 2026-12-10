Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.128.198.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896975;
	b=FwgTGxJojyvFbj1CBUQ8Qf245aDaLDBLn+ADLX2O/Oqa+zUW/KW3j69dyazX4K/3PNFS
	 quqnA/PJmvjUxED8D9sttG5sJ8ZlCMqVFs3BBUB3VFsJTvWFq+6KOcA1w0C0HeoxPqPn4
	 KRJLgDRhS881mzV38ZayemBig3eaTAiyh4eiBx3lC9Djm5iyK1iT3H9ye/e2dB2AD/rpr
	 /zvJe+W1CsJDV4qFhr1m3lyQxF3Tr2xEmzazEz6OCtNgwIfKqgNKXoSz+rH8tXy80fbWP
	 s2SbsctSN/buW+h/nx1/AGreWJFR7HLsIExTH3qxtbZRV+kxLM5tIHkEaa9SKshTXmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896975;
	h=DMARC-Filter:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-DKIM-Results:X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL;
	bh=K237APiw3c4vecOs962QwKIGs/pwi9svDT3dkXKBsdg=;
	b=rxzORPqjxF+hdaRnXdEywFDMQHD8aEG8gZzva6UiKj7yRmZLhUWSyaPOWvmLYD8dPp5v
	 EOhCmJQv77u+T4CJ7bTAR+kwCZ/HN6hEzmiW7T67uKuZnH07k7BOmi5UVkYVBSrwBaSGD
	 TF3l5OvsgEdLuEay6iwhkfk3yRPawl1MVnS871BCfpFi75sv705dV0RAwAcDBZ4SUMelQ
	 YLLsa6knSK/tB0yJEXDnbN7QRnZGBivdZ/GqacKT09yqZ5d3TsjUhFIpHush7kO0ypuPB
	 Be8F9qBWbUM4cmglNYUqUc6GqEhp3qg8DtWTP55i/+yvz+NTwm7ZFGd2nAdFiwwzWUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andestech.com;
	spf=pass smtp.mailfrom=andestech.com;
	arc=none smtp.remote-ip=220.128.198.184
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3C5E606C249;
	Thu, 10 Dec 2026 10:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3C5E606C249
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andestech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andestech.com
Received: from mail.andestech.com (atcpcs55.andestech.com [10.0.1.155])
	by Atcsqr.andestech.com with ESMTPS id 6BAA0fg8065785
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 18:00:41 +0800 (+08)
	(envelope-from randolph@andestech.com)
Received: from ATCPCS34.andestech.com (10.0.1.134) by atcpcs55.andestech.com
 (10.0.1.155) with Microsoft SMTP Server (version=TLS1_2,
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
Subject: [PATCH v3 15/16] riscv: errata: andes: probe errata through an errata list
Date: Thu, 10 Dec 2026 18:00:07 +0800
Message-ID: <20261210100008.3628967-16-randolph@andestech.com>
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
X-MAIL:Atcsqr.andestech.com 6BAA0fg8065785

From: Mina Hui-Min Chou <minachou@andestech.com>

Probe the Andes errata through an errata list, as other vendors do, so
that more errata can be added easily.

As the erratum is no longer only about IOCP, rename ERRATA_ANDES_NO_IOCP
to ERRATA_ANDES_CACHE and name its check function after it.

No functional change intended.

Signed-off-by: Mina Hui-Min Chou <minachou@andestech.com>
Signed-off-by: Randolph Lin <randolph@andestech.com>
---
 arch/riscv/errata/andes/errata.c             | 65 +++++++++++++++++---
 arch/riscv/include/asm/errata_list_vendors.h |  2 +-
 2 files changed, 57 insertions(+), 10 deletions(-)

diff --git a/arch/riscv/errata/andes/errata.c b/arch/riscv/errata/andes/errata.c
index 9840a0de9a33..777e8c111c6e 100644
--- a/arch/riscv/errata/andes/errata.c
+++ b/arch/riscv/errata/andes/errata.c
@@ -40,23 +40,28 @@ static long ax45mp_iocp_sw_workaround(void)
 	return ret.error ? 0 : ret.value;
 }
 
-static void errata_probe_iocp(unsigned int stage, unsigned long arch_id, unsigned long impid)
+struct errata_info_t {
+	char name[32];
+	bool (*check_func)(unsigned long arch_id, unsigned long impid);
+};
+
+static bool errata_cache_check_func(unsigned long arch_id, unsigned long impid)
 {
-	static bool done;
+	static bool done, needed;
 
 	if (!IS_ENABLED(CONFIG_ERRATA_ANDES_CMO))
-		return;
+		return false;
 
 	if (done)
-		return;
+		return needed;
 
 	done = true;
 
 	if (arch_id == ANDES_AX45MP_MARCHID && impid == ANDES_AX45MP_MIMPID) {
 		if (!ax45mp_iocp_sw_workaround())
-			return;
+			return false;
 	} else if (riscv_isa_extension_available(NULL, ZICBOM)) {
-		return;
+		return false;
 	}
 
 	/*
@@ -65,16 +70,58 @@ static void errata_probe_iocp(unsigned int stage, unsigned long arch_id, unsigne
 	 */
 	andes_set_cctl_cmo_needed();
 	riscv_noncoherent_supported();
+	needed = true;
+
+	return true;
+}
+
+static struct errata_info_t errata_list[ERRATA_ANDES_NUMBER] = {
+	{
+		.name = "cache",
+		.check_func = errata_cache_check_func
+	},
+};
+
+static u32 __init_or_module andes_errata_probe(unsigned long archid,
+					       unsigned long impid)
+{
+	u32 cpu_req_errata = 0;
+	int idx;
+
+	for (idx = 0; idx < ERRATA_ANDES_NUMBER; idx++)
+		if (errata_list[idx].check_func(archid, impid))
+			cpu_req_errata |= (1U << idx);
+
+	return cpu_req_errata;
 }
 
 void __init_or_module andes_errata_patch_func(struct alt_entry *begin, struct alt_entry *end,
 					      unsigned long archid, unsigned long impid,
 					      unsigned int stage)
 {
+	struct alt_entry *alt;
+	u32 cpu_req_errata;
+	u32 tmp;
+
 	BUILD_BUG_ON(ERRATA_ANDES_NUMBER >= RISCV_VENDOR_EXT_ALTERNATIVES_BASE);
 
-	if (stage == RISCV_ALTERNATIVES_BOOT)
-		errata_probe_iocp(stage, archid, impid);
+	if (stage == RISCV_ALTERNATIVES_EARLY_BOOT)
+		return;
 
-	/* we have nothing to patch here ATM so just return back */
+	cpu_req_errata = andes_errata_probe(archid, impid);
+
+	for (alt = begin; alt < end; alt++) {
+		if (alt->vendor_id != ANDES_VENDOR_ID)
+			continue;
+		if (alt->patch_id >= ERRATA_ANDES_NUMBER)
+			continue;
+
+		tmp = (1U << alt->patch_id);
+		if (cpu_req_errata & tmp) {
+			mutex_lock(&text_mutex);
+			patch_text_nosync(ALT_OLD_PTR(alt), ALT_ALT_PTR(alt),
+					  alt->alt_len);
+			mutex_unlock(&text_mutex);
+		}
+	}
 }
diff --git a/arch/riscv/include/asm/errata_list_vendors.h b/arch/riscv/include/asm/errata_list_vendors.h
index 02b5ab0d23a8..d2fbef69f421 100644
--- a/arch/riscv/include/asm/errata_list_vendors.h
+++ b/arch/riscv/include/asm/errata_list_vendors.h
@@ -4,7 +4,7 @@
 #define ASM_ERRATA_LIST_VENDORS_H
 
 #ifdef CONFIG_ERRATA_ANDES
-#define	ERRATA_ANDES_NO_IOCP 0
+#define	ERRATA_ANDES_CACHE 0
 #define	ERRATA_ANDES_NUMBER 1
 #endif
 
-- 
2.34.1

