Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.128.198.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896996;
	b=AZx847//DOLxEku3RwJw3WDfzedAy8ggJ3eNsMAZ055VMu+3DqV4zAH6M3++pRNi0m6Q
	 PRv25oDtWhBivpHHZOnVabvNjg7GmLHkuGqsVRnkoGngrH54rLUoc4YzrOIyJy6gqBpq2
	 lIUExiSgg/xMYuur440uxd43tQFmPnJXuqV8+pkmynOmt126f/S5zin5a8YdJsfYmAxcF
	 TU7IDfQnBVzLyUP2DgfF08enUW4gA1iLKqYfkROeYPIEBTJ/CJGCsuxt//1BfJkZJWljr
	 MoQp6vOn/i0Vsw8J5I9CIvpLMi18cbBaj0kwV9GSVEUk7LS4x4tRsoXSERypPFtShSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896996;
	h=DMARC-Filter:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-DKIM-Results:X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL;
	bh=4fMZt7Mxn+VSNzKI0yMUjGifdzwMQNqZd3KLI/3y5MI=;
	b=PJtUOpHibpiE7mdUMu9+FAMoUTxoyUbPA9ri96bYu63XwU7OArddRJI6aIYJew6tqaMY
	 aATJwNGcK4n078v1uh2AqUbRlfhwI4CObiZjIa5hf0rODTNK6trqEidgKrfkG509nWJKR
	 cinNDcsvxC52NzoGYyV4aYcv/YsqW4d1YwlUorjrTuIl+SUbEzPLJHq4bUVAPTrGLkx/o
	 e3FaB8UlsAffb4WanN9S2k+2+oAOT63AlU5piAT+Gxod8NoTZ8tq9nbzsbxahEFMyf7NV
	 hMxd/pKXojvuMw/3U3cN9WsMMC+XtGgiym1xPYc4kBJNGHdUu4Dbo3XjF69iVGWalxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andestech.com;
	spf=pass smtp.mailfrom=andestech.com;
	arc=none smtp.remote-ip=220.128.198.184
Received: from Atcsqr.andestech.com (atcsqr.andestech.com [220.128.198.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A32BA606A6B3;
	Thu, 10 Dec 2026 10:02:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A32BA606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andestech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andestech.com
Received: from mail.andestech.com (atcpcs55.andestech.com [10.0.1.155])
	by Atcsqr.andestech.com with ESMTPS id 6BAA0fFM065797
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
Subject: [PATCH v3 16/16] riscv: errata: andes: limit the IOCP workaround to RZ/Five
Date: Thu, 10 Dec 2026 18:00:08 +0800
Message-ID: <20261210100008.3628967-17-randolph@andestech.com>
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
X-MAIL:Atcsqr.andestech.com 6BAA0fFM065797

From: Mina Hui-Min Chou <minachou@andestech.com>

The SBI-based IOCP check was added for RZ/Five, whose AX45MP has IOCP
disabled, but it matches the AX45MP marchid and mimpid, so it also runs
on other SoCs with the same core.

Check for RZ/Five instead, with the renesas,r9a07g043 root compatible,
which on RISC-V is only used by RZ/Five. Other SoCs then take the
generic Andes cache errata path.

Drop the now unused marchid and mimpid definitions, and rename
ax45mp_iocp_sw_workaround() to r9a07g043f_iocp_sw_workaround().

Signed-off-by: Mina Hui-Min Chou <minachou@andestech.com>
[randolph@andestech.com: drop the ARCH_R9A07G043 check]
Co-developed-by: Randolph Lin <randolph@andestech.com>
Signed-off-by: Randolph Lin <randolph@andestech.com>
---
 arch/riscv/errata/andes/errata.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/arch/riscv/errata/andes/errata.c b/arch/riscv/errata/andes/errata.c
index 777e8c111c6e..588d3ff1df84 100644
--- a/arch/riscv/errata/andes/errata.c
+++ b/arch/riscv/errata/andes/errata.c
@@ -9,6 +9,7 @@
 
 #include <linux/memory.h>
 #include <linux/module.h>
+#include <linux/of.h>
 #include <linux/soc/andes/cache.h>
 
 #include <asm/alternative.h>
@@ -20,13 +21,11 @@
 #include <asm/vendorid_list.h>
 #include <asm/vendor_extensions.h>
 
-#define ANDES_AX45MP_MARCHID		0x8000000000008a45UL
-#define ANDES_AX45MP_MIMPID		0x500UL
 #define ANDES_SBI_EXT_ANDES		0x0900031E
 
 #define ANDES_SBI_EXT_IOCP_SW_WORKAROUND	1
 
-static long ax45mp_iocp_sw_workaround(void)
+static long r9a07g043f_iocp_sw_workaround(void)
 {
 	struct sbiret ret;
 
@@ -40,6 +39,11 @@ static long ax45mp_iocp_sw_workaround(void)
 	return ret.error ? 0 : ret.value;
 }
 
+static bool soc_is_r9a07g043f(void)
+{
+	return of_machine_is_compatible("renesas,r9a07g043");
+}
+
 struct errata_info_t {
 	char name[32];
 	bool (*check_func)(unsigned long arch_id, unsigned long impid);
@@ -57,8 +61,8 @@ static bool errata_cache_check_func(unsigned long arch_id, unsigned long impid)
 
 	done = true;
 
-	if (arch_id == ANDES_AX45MP_MARCHID && impid == ANDES_AX45MP_MIMPID) {
-		if (!ax45mp_iocp_sw_workaround())
+	if (soc_is_r9a07g043f()) {
+		if (!r9a07g043f_iocp_sw_workaround())
 			return false;
 	} else if (riscv_isa_extension_available(NULL, ZICBOM)) {
 		return false;
-- 
2.34.1

