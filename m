Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523377;
	b=ZK6yrM1NwC0HxoiTnY1bo4ziVLaLPHD7lsuBtPV74pxiMl0/BpRrMuh1VPo7WlRaGLIp
	 /QjSl5Wgl6y6uTNGkZgPZ0NXIqRYWzUMMyS3hf9ahTxP7bVC4F6WPOLL15cba6PNDurJ8
	 bm6EIR9uaUZWAV5JozaRTo7wkB/fiZxjyBxRo+u04YwnXp1dvHDtS89qgUyQ7pmzUZEBo
	 G2oKJHGCtwUBvGEwIYBLL9yp0iYJgOXMFPds3gyB69PBJVx9e68T+5u4OgAh2+yrh1PP4
	 WV81OXH2jp2ypnPmZFWAgkNQu8z0nUSNnYZmgAMxUetTg8nClAUDeYxcYqfbTuUp4hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523377;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=bJnFJi4Y46yFbDDuTh9eqwTHdSB9JHuq80VQmm1b2qQ=;
	b=AQEiFNlFoYtDtXaQe0o1glQqtmP+Ouq/Fb1DEzyov7MOhSdx0uLWCiJNd5stL9z97vff
	 fEKe/fb+mZFolpJ1tzd2k/b/LEUj6ZpuCxtmYVm8G4Eiy1/iYPqb5z4KsIEpB1bKV3Pcq
	 2+ZwZOtmQMtzjlVgsv07ZHePEj2MpM5ZAFICTpfJGlWfGAu2HeXrD3ZWaFgw/DY82y02v
	 z7lAxaKL5iSBxohKWpyJ/mBLvamuMIUpMCaHd2D+s9NS1JbbFHE/CU/rAWTiDSXia/WNq
	 SAtT6muBUgUEZA+45Y8pXCMN1UvVBWT4+DpIfHYT605HHU3E1IBYWv66X0WjOspS1OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="CEuIg/uA";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9C3B1606A6B7
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:02:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C3B1606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=CEuIg/uA
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4A5B31476;
	Thu, 17 Dec 2026 08:02:53 -0800 (PST)
Received: from e132581.arm.com (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 063FB3F632;
	Thu, 17 Dec 2026 08:02:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797523376; bh=+a9tReJPNKnfw+Lm98lR37hj6xgsJ+RUvOyNgnyPwAc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=CEuIg/uAjLyk7msGv0lbwlB4SERMu36vgFcILJU2x96WKVk3bCKIsptkZzYWe6I3F
	 lExJj82HASlVErJJBifIBZLEtaBwYJwvU9S2Ht3DbNGHIJPyjZZ5Yv4quLbaMepCC2
	 GJK7/edTnvgzR9bYlrRg44wa3EYTRZCL6k2OrFD4=
From: Leo Yan <leo.yan@arm.com>
Date: Thu, 17 Dec 2026 16:02:40 +0000
Subject: [PATCH v3 01/20] arm64/sysreg: Define TRBSR_EL1.EC event classes
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-trbe_enable_disable_irq_handle_refactor-v3-1-5dd125dcbc15@arm.com>
References: <20261217-trbe_enable_disable_irq_handle_refactor-v3-0-5dd125dcbc15@arm.com>
In-Reply-To: <20261217-trbe_enable_disable_irq_handle_refactor-v3-0-5dd125dcbc15@arm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, 
 Tamas Petz <tamas.petz@arm.com>, Tamas Zsoldos <tamas.zsoldos@arm.com>, 
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 coresight@lists.linaro.org, Leo Yan <leo.yan@arm.com>, 
 Will Deacon <will@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797523371; l=2153;
 i=leo.yan@arm.com; s=20250604; h=from:subject:message-id;
 bh=+a9tReJPNKnfw+Lm98lR37hj6xgsJ+RUvOyNgnyPwAc=;
 b=0qo08FmluRktN5VXe9zaQE5bEQNKc1OCpPTM99c/szTqo43UpkocGpJBEuTn6USyKPFnV4RSy
 qiHe/KzmAM2DoLyquS2idIEs8ggwtUjU0nkOZYeuJkI/LQ5gTo+7oBL
X-Developer-Key: i=leo.yan@arm.com; a=ed25519;
 pk=k4BaDbvkCXzBFA7Nw184KHGP5thju8lKqJYIrOWxDhI=

TRBSR_EL1.EC identifies the cause of a trace buffer management event,
but the sysreg description does not name its architected values. Define
the five encodings as an unsigned enum so TRBE status handling can
refer to each cause by name.

The values cover other events, Granule Protection Check faults,
implementation-defined events, and stage 1 and stage 2 Data Aborts on
writes to the trace buffer, as specified by Arm ARM (ARM DDI 0487 M.c).

Signed-off-by: Leo Yan <leo.yan@arm.com>
Reviewed-by: James Clark <james.clark@linaro.org>
Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
[will: Added BSC codes for other buffer mgmt events as well]
Signed-off-by: Will Deacon <will@kernel.org>
---
 arch/arm64/include/asm/sysreg.h | 7 +++++++
 arch/arm64/tools/sysreg         | 8 +++++++-
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/include/asm/sysreg.h b/arch/arm64/include/asm/sysreg.h
index e3b60ee030230196b5f5856462fcbca42b4936db..42d7415c782b6ee080aa52f9f99c8bf678b47b76 100644
--- a/arch/arm64/include/asm/sysreg.h
+++ b/arch/arm64/include/asm/sysreg.h
@@ -353,6 +353,13 @@
 #define TRBSR_EL1_BSC_MASK		GENMASK(5, 0)
 #define TRBSR_EL1_BSC_SHIFT		0
 
+/* Buffer status codes for "Other" trace buffer management events */
+#define TRBSR_EL1_BSC_NOT_STOPPED	UL(0)
+#define TRBSR_EL1_BSC_FILLED		UL(1)
+#define TRBSR_EL1_BSC_TRIGGER_EVENT	UL(2)
+#define TRBSR_EL1_BSC_MANUAL_STOP	UL(3)
+#define TRBSR_EL1_BSC_BUF_SIZE		UL(4)
+
 #define SYS_PMINTENSET_EL1		sys_reg(3, 0, 9, 14, 1)
 #define SYS_PMINTENCLR_EL1		sys_reg(3, 0, 9, 14, 2)
 
diff --git a/arch/arm64/tools/sysreg b/arch/arm64/tools/sysreg
index 997c62ab72e6862b7cae1e3bdd6360797313f57f..7ea8c6709254e59455e821993abca220288f462c 100644
--- a/arch/arm64/tools/sysreg
+++ b/arch/arm64/tools/sysreg
@@ -5879,7 +5879,13 @@ EndSysreg
 Sysreg	TRBSR_EL1	3	0	9	11	3
 Res0	63:56
 Field	55:32	MSS2
-Field	31:26	EC
+UnsignedEnum	31:26	EC
+	0b000000	OTHER
+	0b011110	FAULT_GPC
+	0b011111	IMP_DEF
+	0b100100	FAULT_WRITE_S1
+	0b100101	FAULT_WRITE_S2
+EndEnum
 Res0	25:24
 Field	23	DAT
 Field	22	IRQ

-- 
2.34.1

