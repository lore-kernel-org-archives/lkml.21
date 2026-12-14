Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219279;
	b=aZxlAoMasz/5sFBmbztXASqOuNkeSFmmgMXEklqrRZXsSZp1L6TvJEtgBERWdXdAcYxc
	 8O5HvshVTuKsIDkh9gpTG2EQIpydXP3YDgeN3oL7Fry3wXW54iw4pBmE8BPEAyu83rk4s
	 wDtUc5nrhnyJ+bHruIGV7Wyw0HYqnmL80EB+i7v6uBniKgFAzXuPZNwAyGSQ+gy33NCCq
	 nIYhyNpflK+22SJo3J+5M6dOLcbBLzj4A5T79bVVHibYIm5qwQoHsR2HaZvgE+zUIZTJF
	 YT4g03UZ9E/yiAiIFdAYk7y4gLcUWqD5VZPDNO3PoR+8+7pMdOLm59t/QroEu9W/cTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oSDOacuCzMhZKD/4XJsQSP7HFZ5ojSHuXeHwol2V0Jw=;
	b=GjeQjzcGc5s/oUTcQ5DYU+17b9PrxmE1KmTQmpuY/EpaVHRsnSNwesgpdfC7J0ptvE7v
	 DRgOnVR4RNJvi5IrYVgKGwPQUd4TCozyImS/7yQ7DaOJ7FBGKVOjKIMFAkpTda7b8Er8L
	 vayK1pwhk/B+3Tn1WtiWzCg9hDvZqZKyQVHwNSXSMt0JCaJgZLNnUHgrj1ZJ+1geS+A1E
	 WjsI+L0HU3g50giXZeFPwi38h+RweHcBTZ9aqe4fP+yQYh/dF8lLfGQmKJvBniRGI7M19
	 MvmVf81OoiePcfteEPwiKxd36cW/IwWBiodKNtY9gCD2F+xM6StfBJEeXItUpItYIeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vgjmYL05;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 878C1606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:34:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 878C1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vgjmYL05
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f045b921caso16533295ad.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 19:34:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797219278; x=1797824078; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oSDOacuCzMhZKD/4XJsQSP7HFZ5ojSHuXeHwol2V0Jw=;
        b=vgjmYL05c4Np7q6rEAHqFW+3VV2Vx6bEbnUc2CI1S8aF8mIe0Ku3GOJsOoh8FQR/iN
         gEkwQllKtcNC3jCKm6pzlO4KE0mR4RDQD4aOTshD+PLbY9yjv4WV6naQzMyNwPT4r6Uq
         pYPsw5QGYGBJ67UUq3MutNiKuNKHGmcQCg7vCnem4Dsgii/RH6XjW0IGNei6XdNu5tnQ
         46Vbr9MNKDbSYJQxknK2F4MzTe0xgPyImIDiXUtVPg0SaPEJ26a0DlQUxL5HjshLIBbF
         L1wCzRu431V9M0qmw+hwlWrJkWnxl2+17710KHN/AF7C1KHa0WUluJPdTSVZs0DeMD5R
         cx8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797219278; x=1797824078;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oSDOacuCzMhZKD/4XJsQSP7HFZ5ojSHuXeHwol2V0Jw=;
        b=cibNni6dT9jpFwr6B7eiVzTrOEA11Q2S3Ad/diaJtlW8az0J20XmeYiGhfLSxt2oTN
         thUhPapKV4gc3SDit3X6Mwi9AQ4Pir8gR9Zi3dZaCUEyNzfXWP3mBBYicUu6tH84Ym0q
         cl16ogaouqtyLZM94fjKO4KupEubM29kLFFzrRthsOdIXNQpTLAKfCpXF7qdtV4rtR4r
         m0dvIicFnon7p3d6nlE08+dhxmbYZ9evPa+UoHQ384G672z10V5YIU4s65yTjbOVHHd7
         qY93QFvhP91jUc6AHDRvr+PFU3X6thrLFPJ59hM2wif80sIgWCE6oiz6Rb/hcLcayo1D
         rt/g==
X-Forwarded-Encrypted: i=1; AL+hErG0DNxk7jxHium72KCZs7z/QpbgJOMczo7PbRts1iJMIIl+BPkadpCnZcGwZUDl4P3vLf/ZNAD35mp3aF4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSL9NMGQYW06Ow6OL9Z4u3DBUQCfE9VIT42egx0LiAQlOPVtWm
	fKWIpsLYaxz7a6bPSWD82vNFpSbPGwzKga7uYw0lgTZew8fAVUlnHazH
X-Gm-Gg: AZFdTZeSfmTNZp+gG8Y082nuKEP9DJe03mvz2CaYZHTupZk4/T5/Y4DOd7vXkRaZXq1
	QSvCvmvx1mYyVVig8YJuqhzY8yuwO0rVaPQfeFkczHEIz+FBAS6bCpc5ysTh7UESdYol5e78K0f
	/4kGMp7DxkWtTjtTyQhC61Jr752ScGJgvVYXDn+P4PMObgBWho5ygntorHdYVMTfLO5h/U9k8rr
	2gRFC0F0fJrpBO3JmiHDaoC7cSdKdrq6XzMV9vyN5tqWPE1Xd+MlDUmmWDKMxtkXph57B/5RKSI
	sT4UNC/33CJEK1QDvP9QWW4eEgMWPGv7jzvQQ/4yl4WMaiQUFsEjbfcuukVI8Ll8nKfKev/KOGT
	iblv1BwVU82TUitJKOvAGPJQRnQsliHnpyEVBTziN2CsoNMA4NTlT9Ig3gfRkzgVvFDDlSCOufL
	Kww1cNcNw2B8OONl1mPTwYB0NI3TNODizr3gXa1ujYqyzm7KdSvRIMINaxNmb8NdaE862l7XRY8
	1wGZz+qrYliRqtC1fKjYkxhKMwURT8G2EJvcG9oE0k7i3njA1RzNZDSUeelPE7THYSyvWA23upo
	i7/NQMC8H//QBcEIKndsS9osxv1r8+PdenCfKS6wIEE7
X-Received: by 2002:a17:90b:5186:b0:3ac:bc3d:6fe8 with SMTP id 98e67ed59e1d1-3b8e9fef551mr3817752a91.34.1797219277841;
        Sun, 13 Dec 2026 19:34:37 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b907039a38sm3051698a91.4.2026.12.13.19.34.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 19:34:37 -0800 (PST)
From: Vernon Yang <vernon2gm@gmail.com>
To: linux@armlinux.org.uk,
	akpm@linux-foundation.org,
	david@kernel.org
Cc: linux-arm-kernel@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	ljs@kernel.org,
	rppt@kernel.org,
	deller@gmx.de,
	linmag7@gmail.com,
	klarasmodin@gmail.com,
	anshuman.khandual@arm.com,
	will@kernel.org,
	steve.capper@linaro.org,
	Vernon Yang <yanglincheng@kylinos.cn>,
	kernel test robot <lkp@intel.com>
Subject: [PATCH] ARM: mm: use upper_32_bits() in {pte,pmd}_isset()
Date: Mon, 14 Dec 2026 11:33:59 +0800
Message-ID: <20261214033359.1231222-1-vernon2gm@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Vernon Yang <yanglincheng@kylinos.cn>

With CONFIG_ARM_LPAE=y, pteval_t and pmdval_t are 64-bit types and
software flags such as L_PTE_DIRTY (bit 55), L_PTE_SPECIAL (bit 56), and
L_PMD_SECT_DIRTY (bit 55) reside in the upper 32 bits.

pte_isset() and pmd_isset() test whether the flag fits in 32 bits via
`(u32)(val) == (val)` to decide whether `!!` is needed before downcasting
to int. Casting a 64-bit constant with bits set above bit 31 to u32
triggers sparse warnings at every pte_dirty(), pte_special(), and
pmd_dirty() call site, for example:

  mm/khugepaged.c:735:52: sparse: sparse: cast truncates bits from constant value (80000000000000 becomes 0)

Use `!upper_32_bits(val)` instead of `(u32)(val) == (val)`.
upper_32_bits() safely handles both 32-bit (non-LPAE) and 64-bit (LPAE)
values without shift-width or sparse constant-truncation warnings,
evaluates `val` once in the condition, and produces identical generated
code.

Fixes: f2950706871c ("ARM: 8108/1: mm: Introduce {pte,pmd}_isset and {pte,pmd}_isclear")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261213110650.vnxiuV7u-lkp@intel.com/
Signed-off-by: Vernon Yang <yanglincheng@kylinos.cn>
---
 arch/arm/include/asm/pgtable-3level.h | 4 +++-
 arch/arm/include/asm/pgtable.h        | 4 +++-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/arch/arm/include/asm/pgtable-3level.h b/arch/arm/include/asm/pgtable-3level.h
index 7b71a3d414b7..66ac5c06cedb 100644
--- a/arch/arm/include/asm/pgtable-3level.h
+++ b/arch/arm/include/asm/pgtable-3level.h
@@ -111,6 +111,8 @@
 
 #ifndef __ASSEMBLY__
 
+#include <linux/wordpart.h>
+
 #define pud_none(pud)		(!pud_val(pud))
 #define pud_bad(pud)		(!(pud_val(pud) & PUD_TABLE_BIT))
 #define pud_present(pud)	(pud_val(pud))
@@ -173,7 +175,7 @@ static inline pmd_t *pud_pgtable(pud_t pud)
 #define pte_huge(pte)		(pte_val(pte) && !(pte_val(pte) & PTE_TABLE_BIT))
 #define pte_mkhuge(pte)		(__pte(pte_val(pte) & ~PTE_TABLE_BIT))
 
-#define pmd_isset(pmd, val)	((u32)(val) == (val) ? pmd_val(pmd) & (val) \
+#define pmd_isset(pmd, val)	(!upper_32_bits(val) ? pmd_val(pmd) & (val) \
 						: !!(pmd_val(pmd) & (val)))
 #define pmd_isclear(pmd, val)	(!(pmd_val(pmd) & (val)))
 
diff --git a/arch/arm/include/asm/pgtable.h b/arch/arm/include/asm/pgtable.h
index 8dd17d20faa3..0147c1653dfc 100644
--- a/arch/arm/include/asm/pgtable.h
+++ b/arch/arm/include/asm/pgtable.h
@@ -45,6 +45,8 @@
 
 #ifndef __ASSEMBLY__
 
+#include <linux/wordpart.h>
+
 /*
  * This is the lowest virtual address we can permit any user space
  * mapping to be mapped at.  This is particularly important for
@@ -155,7 +157,7 @@ static inline pte_t *pmd_page_vaddr(pmd_t pmd)
 
 #define pte_clear(mm,addr,ptep)	set_pte_ext(ptep, __pte(0), 0)
 
-#define pte_isset(pte, val)	((u32)(val) == (val) ? pte_val(pte) & (val) \
+#define pte_isset(pte, val)	(!upper_32_bits(val) ? pte_val(pte) & (val) \
 						: !!(pte_val(pte) & (val)))
 #define pte_isclear(pte, val)	(!(pte_val(pte) & (val)))
 
-- 
2.56.0

