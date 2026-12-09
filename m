Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804502;
	b=rJtKi6ldAgEf+GbbgsU1KO7b/FG2DJRAz4BhHmeZNWyWVcSD9V2N5YEiMvi4KPFCI/x9
	 M6SD3d4lpyrCikVIZ/TjNJDgGkayxYIR60rjPS+erFCZ91DpcR+KXVPm98DE3Z6cxVT44
	 sp1Osy0MCnLH8uCgbeRyV5iBz0ailkUI8ko10WVCcMaZSk64K8Ys93qkJIq6tZcK9u3cE
	 D8E4TjH+tQdLeBpkH9es6bw6rXdIylwMT9ZMsxvkjJ2/GG6GbmHSmIpCnQc7rGLBUYipi
	 F1DlWlp2dPSRyxfg6OQiv/D7WX+OPOQRTSE8dWFU/rmcfiy2hgg2XvQ5j1X17K/Ys5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804502;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=aIIc4GeF3ptMfCEcXAS0GHV997go6tpfnha/neDARos=;
	b=gHwXfRK8F08+8svuSPHwOUF7Hur4ranJ75iWnyfhhmP+denl8R+zYhH7tWzGsoCeqRsw
	 T31Q2ycyQ9xj5JU8n+QjXAJ/1lLOAR63HclahLN1mAIVKAfPKMiE1WW9oFTKkaFV9S0Zs
	 XsTR+/Y04TVSs0jCkthNSWjTGM/vQ05SfMfal1sUVBhi2I8a8yP6dyxzOISu9UZO2Bset
	 pe9YSHAfwOeHXpAL5S44hT/7neVU3iEeuijSMMzEjiDhjjv//draFu/ZIfflzXZ9sLPSb
	 VOiQH8lFLtj2HtArWzDC1/w/iqnFaHDluPa1b60gF26M3V8b7hAO7XhAwbmSdcTj/mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=eGGPciSp;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 57F2B606A338
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:21:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57F2B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=eGGPciSp
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5E2E72F;
	Wed,  9 Dec 2026 00:21:37 -0800 (PST)
Received: from localhost (a085714.arm.com [10.164.19.28])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 2863D3F7B4;
	Wed,  9 Dec 2026 00:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796804499; bh=9db8yQSmxq2vqbooNT1Mk3QQNXgeHAoesum6yHdWMxk=;
	h=From:To:Cc:Subject:Date:From;
	b=eGGPciSpaR/F2KtHX5MbVvKXSQ5td7qlFZtMxd7EO54KygIRVljQ0hyFLcBWgZeKG
	 G1wDoRPqR62tNHmeO9lpI0Mj//EC7Yax89HgZcsu63ErggkgXQQ6TLiTufWIr6oUHQ
	 3NLUYD6pRm9pvpd1DSrxvQ6KctOATifQZ5p/jzi8=
From: Anshuman Khandual <anshuman.khandual@arm.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Anshuman Khandual <anshuman.khandual@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64/mm: Change prot_ns_shared's type as ptval_t
Date: Wed,  9 Dec 2026 13:51:35 +0530
Message-ID: <20261209082135.3527557-1-anshuman.khandual@arm.com>
X-Mailer: git-send-email 2.43.0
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

Page table protection attributes should use ptval_t ensuring all operations
involving these attributes are performed with the correct descriptor width.
prot_ns_shared is currently defined as unsigned long, which could result in
incorrect EFI runtime mappings when pgtable descriptor width changes to 128
in D128 translation mode.

__pgprot_modify(prot, mask, bits)
	__pgprot((pgprot_val(prot) & ~(mask)) | (bits))

create_mapping_protection()
	pgprot_encrypted()
		__pgprot_modify(prot, PROT_NS_SHARED, 0)
	pgprot_decrypted()
		__pgprot_modify(prot, PROT_NS_SHARED, PROT_NS_SHARED)

PROT_NS_SHARED evaluates to unsigned long inside __pgprot_modify() because
prot_ns_shared is defined as unsigned long earlier. Subsequently ~mask will
clear the upper 64 bits from pgprot_val(prot) for 128-bit descriptors.

Change prot_ns_shared type as ptval_t to ensure that PROT_NS_SHARED always
has the appropriate data type irrespective of page table descriptor width.

Cc: Catalin Marinas <catalin.marinas@arm.com>
Cc: Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>
Cc: Ryan Roberts <ryan.roberts@arm.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org
Signed-off-by: Anshuman Khandual <anshuman.khandual@arm.com>
---
This patch applies on v7.4-rc6.

This problem was detected while debugging some also random permission faults
in ata_tf_to_fis() when D128 is booted with SMMU V3 in UEFI environment. The
patch fixes those permission faults and D128 now boots all the way.

 arch/arm64/include/asm/pgtable-prot.h | 2 +-
 drivers/firmware/arm_rmm/rsi.c        | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/include/asm/pgtable-prot.h b/arch/arm64/include/asm/pgtable-prot.h
index e71f2e344448..5d76fb007906 100644
--- a/arch/arm64/include/asm/pgtable-prot.h
+++ b/arch/arm64/include/asm/pgtable-prot.h
@@ -80,7 +80,7 @@
 #include <asm/pgtable-types.h>
 
 extern bool arm64_use_ng_mappings;
-extern unsigned long prot_ns_shared;
+extern ptval_t prot_ns_shared;
 
 #define PROT_NS_SHARED		(is_realm_world() ? prot_ns_shared : 0)
 
diff --git a/drivers/firmware/arm_rmm/rsi.c b/drivers/firmware/arm_rmm/rsi.c
index 0fcc4e33bd92..9c9589669c3e 100644
--- a/drivers/firmware/arm_rmm/rsi.c
+++ b/drivers/firmware/arm_rmm/rsi.c
@@ -17,7 +17,7 @@
 
 static struct realm_config config;
 
-unsigned long prot_ns_shared;
+ptval_t prot_ns_shared;
 EXPORT_SYMBOL(prot_ns_shared);
 
 DEFINE_STATIC_KEY_FALSE_RO(rsi_present);
-- 
2.43.0

