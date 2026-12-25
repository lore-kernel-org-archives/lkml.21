Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798189084;
	b=DRN8rPaK97UqKZan26y7yKUzmlMSa5EB0KVhII73TZ0mm17vOVOG5rw2rwtsWS227L/I
	 H4j05Y8/foYnYx8nyCsguVWtxcCdiJu88v4DqkOplSRQnuyUsMMnIJxACkkX2BTST1CvY
	 HL9hzk2QKyJYSLNiaQ5oUC1Q9Z2vY5Xp2puxk6HlTKoW+bes8EErqYsw3VdDeJDbSwPe8
	 SXtbc1lZBuM8ey9ZBWKemOejUOCs30p7+3ePlncCGCYXR237dBXW7sNHLF+zOhYBBLBBx
	 NFKnTWO+yphQDP539UIItM3gcTZX5yhVX1V+dpKgaf2UH41JaJCyODZbzjwE/GF2Mew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798189084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cRNOLR1ptZmjCyM+uk25i6DhNv5FfE7XiOEmmzZ+BJ4=;
	b=S5q0TR/4+7g/gtS2eU0rU5SrtCIMqbxkEbmjY66pCBNUtdstAW7MYILmDeAPJhaAnZVI
	 mGFL9ggplrQPJRWZUku1HWBgO691dX6w6+SKb6uHrGCNfnNB/XqCfSly5ZCQ/J03m+LYI
	 2zN9ZdR2E10KI2Uxr/t2AyqXy8dKGUkDcm3TLdtK8kSKw+v/4kMSm7SY1+Xl38N45RyVB
	 bcuNI/KmmdyD6klT5cUCo46xlF2RJxXcrsbDtxmXmVjFl/cSO8BIYFcgmzfQOI7GDQ8f8
	 9wcAskRbhEFCyo7OXRcFF3FBurhaPvtapgHElTIVJKfo9eN0cF2ktufRHcEzSaxJAog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M3V6fbxV;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD5E7606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 08:58:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD5E7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M3V6fbxV
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce3f051738eso2086734a12.2
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 00:58:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798189083; x=1798793883; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cRNOLR1ptZmjCyM+uk25i6DhNv5FfE7XiOEmmzZ+BJ4=;
        b=M3V6fbxVvpj6TVRwnGNAjZDrJKDRBTnOeBnw8A3Icmx3jVJSYOcgW5gY/HPpz6602Q
         FYnoTJSEzXaGFuPX24MKhi0DE9qWMtNSJz96H+tErG5OUHZu2dbP7DDOrZ5/bE6zdfoN
         7yRa1hSgrhmbJi+bDvgfht0YB/igOvW4xObLwit0l1qXAXPbKFnTfzhnSaAoomNESKRr
         7IHe7mvzT7ESDJbFsk+2VSYlbkl4RhmbqOjDSwEq5qeRk5YR/ZznChuQwjCFqgC2Hi/F
         WzfS0p1yUO2GWdxxebDZqDmUZcxri+9zznsUBkeGHLXwUILvKzjwg+B66NewAXIuB8oG
         MdUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798189083; x=1798793883;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cRNOLR1ptZmjCyM+uk25i6DhNv5FfE7XiOEmmzZ+BJ4=;
        b=ANMygl53/Mja/ymyIofq+E4unT2w25flpHEjnyjDaReOEDK77NPjYepGQ6PEVsowV7
         SJDkoIYtMq1JO1o3dfpDfyGOUd7s+/vxdjSOvdwbYX7BwQ4md8tDQDg3ao1St6vhkt7j
         OzN/TJuN2eDt8u3I+iiBamKzl3YjgY1mDEIIzbOrRhYLjjto5jiKjyaBWMY74b0tI7JH
         YeK+t6TJ9ks3WiioTJvhuqtbXj0kcL1KMGMcqU3VR8vLNamDBL9pp/2pijcg+3dj1xfg
         ttkuSTSwAkWM4weO1CD2lTo0fMSyWff4pfs8w35q6Zpxr4Y/arZAAT6LEST6ps2ccYKm
         A8tw==
X-Forwarded-Encrypted: i=1; AL+hErGfXxKmgolPFioEVkhFKG+cfWn8I1GgoTx4H7OLGUvP/QxKbPlGbY8qWyx2V6e/BRt4Gy9K8maiOxqY+Uo=@vger.kernel.org
X-Gm-Message-State: AB4q+uENZpnYlSPKELPKeU59zYcyzP9+5c6hyLarLxntNh03A40cza9i
	6ntj3YW8gaxmOKnTSYFwIdZYeyCaQyz/k33VQSA29/Gkudd8yzWB6DOR
X-Gm-Gg: AZFdTZdgeMXGjhCeFl3f1pHd+tAAhv30csemETvJWjUYWPMQGWHpPbeF124YElmiULL
	4izij/QG32QBS5x7gcvO32+LxdtpOuIt9lb2g1XDMhbTJA+ZMRo0hamIElbOeVXBRWh/hfySLZU
	1FcuN9b8Rwm52R3deTT4pyF5ExCtVdVAloYKzEOZHxuSRpy2sPusEBY0LGTHUbY9QU8nfzc9cuO
	EUWidgQ93ELsfoJLFCAEflMfJ/2/4bpuxQMIEqEdyJLs7wvm7PRSSlJY1Icpj69MMa4bBQKu4A0
	eje/T0I/Ko4RcB/7STan3bv8OlvBDTcia5SKLLHGAvFRgXrruX71Y53NpAyrfZ5yOQ9j4BFtCiz
	LazXh+gczMBlDaYg24S9CTQVsS96MjhUkIVRTgj8JwqQL9dSaEw4W+XFkLVTQZfj1NM7569jU6S
	YOZo+J85F2on4Zz3fzD1TcAfRCikq7KZrPYOQ3bXx2ePabbCBa9ihafjFtwHPwdvsHUtjsCE3f+
	eMuSl9mlX4xWAR86DbFdlq8pgPU4bstUx1IEujoOAEDGM2rxzzNT6EZ+1l2usxNko8Bu2/D7kCo
	J/agUPBsfcamR9xHknCPk6BWMtjOMXfluHM3W/04rxO2RrYwoNw=
X-Received: by 2002:a05:6a20:2586:b0:42d:2212:c957 with SMTP id adf61e73a8af0-430dd031ff7mr10499809637.35.1798189082832;
        Fri, 25 Dec 2026 00:58:02 -0800 (PST)
Received: from xa-004773.. ([187.54.48.131])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce43c12aed8sm9553215a12.27.2026.12.25.00.57.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 00:58:02 -0800 (PST)
From: Xingbang Liu <liu.airalert@gmail.com>
To: catalin.marinas@arm.com,
	will@kernel.org
Cc: mark.rutland@arm.com,
	david@kernel.org,
	rppt@kernel.org,
	weilin.chang@arm.com,
	ljs@kernel.org,
	anshuman.khandual@arm.com,
	kas@kernel.org,
	akpm@linux-foundation.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Xingbang Liu <liu.airalert@gmail.com>
Subject: [PATCH] arm64: ptdump: make page table callbacks static
Date: Fri, 25 Dec 2026 16:57:52 +0800
Message-Id: <20261225085752.4125819-1-liu.airalert@gmail.com>
X-Mailer: git-send-email 2.34.1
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

The note_page_{pte,pmd,pud,p4d,pgd} helpers are only used within
arch/arm64/mm/ptdump.c. Make them static and remove their unused
declarations and CONFIG_PTDUMP stubs from the arm64 ptdump header.

note_page() and note_page_flush() remain externally visible for the
KVM stage-2 ptdump path.

Signed-off-by: Xingbang Liu <liu.airalert@gmail.com>
---
 arch/arm64/include/asm/ptdump.h | 10 ----------
 arch/arm64/mm/ptdump.c          | 15 ++++++++++-----
 2 files changed, 10 insertions(+), 15 deletions(-)

diff --git a/arch/arm64/include/asm/ptdump.h b/arch/arm64/include/asm/ptdump.h
index 3aa8fa2fcec7..be37c848a223 100644
--- a/arch/arm64/include/asm/ptdump.h
+++ b/arch/arm64/include/asm/ptdump.h
@@ -62,11 +62,6 @@ struct ptdump_pg_state {
 void ptdump_walk(struct seq_file *s, struct ptdump_info *info);
 void note_page(struct ptdump_state *pt_st, unsigned long addr, int level,
 	       pteval_t val);
-void note_page_pte(struct ptdump_state *st, unsigned long addr, pte_t pte);
-void note_page_pmd(struct ptdump_state *st, unsigned long addr, pmd_t pmd);
-void note_page_pud(struct ptdump_state *st, unsigned long addr, pud_t pud);
-void note_page_p4d(struct ptdump_state *st, unsigned long addr, p4d_t p4d);
-void note_page_pgd(struct ptdump_state *st, unsigned long addr, pgd_t pgd);
 void note_page_flush(struct ptdump_state *st);
 #ifdef CONFIG_PTDUMP_DEBUGFS
 #define EFI_RUNTIME_MAP_END	DEFAULT_MAP_WINDOW_64
@@ -78,11 +73,6 @@ static inline void ptdump_debugfs_register(struct ptdump_info *info,
 #else
 static inline void note_page(struct ptdump_state *pt_st, unsigned long addr,
 			     int level, pteval_t val) { }
-static inline void note_page_pte(struct ptdump_state *st, unsigned long addr, pte_t pte) { }
-static inline void note_page_pmd(struct ptdump_state *st, unsigned long addr, pmd_t pmd) { }
-static inline void note_page_pud(struct ptdump_state *st, unsigned long addr, pud_t pud) { }
-static inline void note_page_p4d(struct ptdump_state *st, unsigned long addr, p4d_t p4d) { }
-static inline void note_page_pgd(struct ptdump_state *st, unsigned long addr, pgd_t pgd) { }
 static inline void note_page_flush(struct ptdump_state *st) { }
 #endif /* CONFIG_PTDUMP */
 
diff --git a/arch/arm64/mm/ptdump.c b/arch/arm64/mm/ptdump.c
index 9d9bcb6738f4..a27acdaf96de 100644
--- a/arch/arm64/mm/ptdump.c
+++ b/arch/arm64/mm/ptdump.c
@@ -251,27 +251,32 @@ void note_page(struct ptdump_state *pt_st, unsigned long addr, int level,
 
 }
 
-void note_page_pte(struct ptdump_state *pt_st, unsigned long addr, pte_t pte)
+static void note_page_pte(struct ptdump_state *pt_st, unsigned long addr,
+			  pte_t pte)
 {
 	note_page(pt_st, addr, 4, pte_val(pte));
 }
 
-void note_page_pmd(struct ptdump_state *pt_st, unsigned long addr, pmd_t pmd)
+static void note_page_pmd(struct ptdump_state *pt_st, unsigned long addr,
+			  pmd_t pmd)
 {
 	note_page(pt_st, addr, 3, pmd_val(pmd));
 }
 
-void note_page_pud(struct ptdump_state *pt_st, unsigned long addr, pud_t pud)
+static void note_page_pud(struct ptdump_state *pt_st, unsigned long addr,
+			  pud_t pud)
 {
 	note_page(pt_st, addr, 2, pud_val(pud));
 }
 
-void note_page_p4d(struct ptdump_state *pt_st, unsigned long addr, p4d_t p4d)
+static void note_page_p4d(struct ptdump_state *pt_st, unsigned long addr,
+			  p4d_t p4d)
 {
 	note_page(pt_st, addr, 1, p4d_val(p4d));
 }
 
-void note_page_pgd(struct ptdump_state *pt_st, unsigned long addr, pgd_t pgd)
+static void note_page_pgd(struct ptdump_state *pt_st, unsigned long addr,
+			  pgd_t pgd)
 {
 	note_page(pt_st, addr, 0, pgd_val(pgd));
 }
-- 
2.34.1

