Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100979;
	b=T1pWE0cL7yOBNDwyQssvf813/J3/YWEZT8UEwdKLdhoxsU+SDT69RYYx95bjXR2+KWOp
	 iDhwd5qC+XTdsfpMQjNp1qCEsYjZYooKiai4gxFHGWw6eghe+L2qEd9CEQH0lm3JSoLU7
	 f/HOGjacYdN5wrZmKz1ieXbOG9PoYxrkp1d4VZZF7OoEpdIZ6Pw9Fe3vuDm53j0+ACmRH
	 r0btaROrsdRomZ5nx57vSiwUvzJ/x+Dk2yRe0anjRpmk9xFk9k+w/OVwTA5pfrCrpyArb
	 Cl6pfkYUA864YKMJcuT6D6MHtv2x6rdUookn0QIAVSu8jksQICL9isOorM8rub3KBKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100979;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Y0eMAoh2h+R9Dz74DQGHUnrGmlsKLEsPvDSfQspGsAg=;
	b=YxOYLCEkN2u+4XPS4k3AwGY0hvS0HTnREc6142FuTFocpEJuKtP1DN1EZ9ZWAZyIrztG
	 2fNMU4lkbOsNWoyCElOyTIvpG5P5QHo28YFql8zu5VxZTSWK/V2H82SbdONHELKdp/K5a
	 jftwPMVJCwa9b1fDahE9gxy+EekTcYSCyiVnXIz/y6yK/zR+gyoMoARkC06pm1puu2XlE
	 gmuDaBGM29Xoat5lUbpkb4ScjyJVaIcduD6qhHaCkLctblAfDFMk62FMANnRzEz6LMTro
	 RMhLUGrxLgqzbdmrzgAWWbYKnu55ne+/zyZXti0So1pfCc4jHMvCTckOnuFuo6WDsow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EYGkqzJA;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Nui6ndqe;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 664F9606A32C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 04:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 664F9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EYGkqzJA;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Nui6ndqe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796100979;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Y0eMAoh2h+R9Dz74DQGHUnrGmlsKLEsPvDSfQspGsAg=;
	b=EYGkqzJATQSPDWqTdcQGO8b110qH+Mo3kLl36+g2kzwMNCYo/UZziHqIUJByt67CJ4obtO
	qEdYv2zBZIDdPZjxFTiV00HPrxdmUKDWjKOUBDUt7m7mq6+EnGx1bYESoUhrli7pGjQiEY
	SO0HCENpU7IWtqtdaXWtHPLBdmiGXeY=
Received: from mail-lf1-f72.google.com (mail-lf1-f72.google.com
 [209.85.167.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-213-sCiktHeKP0Cvev6C5sP5zA-1; Tue, 1 Dec 2026 04:56:15 +0000
X-MC-Unique: sCiktHeKP0Cvev6C5sP5zA-1
X-Mimecast-MFC-AGG-ID: sCiktHeKP0Cvev6C5sP5zA_1796100974
Received: by mail-lf1-f72.google.com with SMTP id 2adb3069b0e04-5bfc3d1fadeso4357579e87.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:56:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796100974; x=1796705774; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y0eMAoh2h+R9Dz74DQGHUnrGmlsKLEsPvDSfQspGsAg=;
        b=Nui6ndqeGnkeucDbgqyq16t8xl30d/GNsEzFORiSx1/wS6a6+ijqTGFZ86P8PsHw2f
         QAiTVZhmReFsb2yoRIfgDgz0FGvO7HLGE3TSiXCQf8RNOij3YbqTj8QMioagCzU5Sa4S
         FARdvn8j6aM88S2n76JKmRXDMQpBjudn6uiSD/8xXWxOBJPwtexOt5RoWzPh71FR1bVz
         G9rdZgKen3qgIOgJ5AonqlwStAOyNyfpmXgWyDlROEckYVYgOJr97XxA3hcS/7P2FQrX
         1VFA6XXWpR5FVqkxA77RVsGrrStpxVWx+o+uD07qKd1ceJ9NgI91PytL0gAUJu7tEYzu
         8Lgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100974; x=1796705774;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y0eMAoh2h+R9Dz74DQGHUnrGmlsKLEsPvDSfQspGsAg=;
        b=Je0/tz8fNsKb9ru7cZJcBYCG3YQQ0FV5uP6kK8x/f23GCrAMVYCV8K2Y348WzusPYX
         QZDiBzZawtEZE6rKzdabrUEhyOzmZlzvUJm4Taw91o4wFroLoKe3TvY0q+oaf1okVy1M
         R4m/FpknZU4JWnfSgBto3QSA9RXaPgkyVS2ZdsBntdSKOucow1CEkEMa8GOBrQbgL6JV
         3VTE/7bNfjRr+NolUTBVPuZaGbvO0xRzEslT8/EpVAtj0c73Suae3StKH7XsSbYeJfYw
         Gw1L5U7p3c73/rEKuDbNBu8x1DUxOFXRaAKwjuub33w3EbF/O1HIIx0ZdGNzYO403RSc
         SDTA==
X-Forwarded-Encrypted: i=1; AL+hErGEJ9NYgiDuOgyOQQNRAr7HJUIR/KbCidZ0xscJ9dTynhr+rsin3LMi2Zoo8TcFw2hOuIbP0PG8gB+G7bE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PX17ptoLVe3ocfy1vDDkZ0L4GHVHP8vnoTelmv/3TMN1zBAtK
	l50xoOSC3qxgof0zLoxoa80ots2LgfWohjK0fnpsHhiWZ7evuZPXk/GiyloDiaZ/u0ZZeeo+nwO
	a0se8XZQqtLngCvr+8Axk8ibSIECpRdex1CIOXI+yMhNtlD0YmC+C85Z9HFquWGJB
X-Gm-Gg: AZFdTZdCkc/NsZu/7/2T5jblKddq8L6Txy4k3Yj8WvkxNmny+U+XdghanqS61tovvm2
	wxoaN+H+awWux7hvTdv0tD/P2v9ob4HIYFVtpRNjxfqq/Nx3o85YArg9zjtZGvYSoXq3yRKs9rg
	LChV3WCC4y+qfI11Cj+J0Cff+n1t3oQNrlAW8U+BdjCG4mYfL+aUtgVMerlq680FBXZgfaCHE6B
	IkcO6f2q64pkogvbpfzqPAYnRbncRplGYysui67O08pNF1Rta6DrAOswQtIh0PY/71KDy/Q5Zra
	kYG5mMLYWYXqWlzCE/lB7/g9PYSyEUJZeRnToFHn17L0tKy2FWqyRDgLOFKqdQIL8DYYrHGxFD7
	XPX7dLhjyGZsVUiNsm1/mzE/JVO2xWV3cCEQ/0r87iKwt64yvfGERU06M/C3GfLCMK8e/HQ==
X-Received: by 2002:a05:6512:6c6:b0:5c0:d102:837c with SMTP id 2adb3069b0e04-5c1bc7ca42emr11281622e87.29.1796100974285;
        Mon, 30 Nov 2026 20:56:14 -0800 (PST)
X-Received: by 2002:a05:6512:6c6:b0:5c0:d102:837c with SMTP id 2adb3069b0e04-5c1bc7ca42emr11281615e87.29.1796100973807;
        Mon, 30 Nov 2026 20:56:13 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0563casm8668638e87.67.2026.11.30.20.56.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:56:12 -0800 (PST)
From: mpenttil@redhat.com
To: linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Mika=20Penttil=C3=A4?= <mpenttil@redhat.com>,
	David Hildenbrand <david@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Leon Romanovsky <leonro@nvidia.com>,
	Alistair Popple <apopple@nvidia.com>,
	Balbir Singh <balbirs@nvidia.com>,
	Zi Yan <ziy@nvidia.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <shuah@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH v18 08/14] mm/hmm: add lazy MMU mode support for migration in HMM pagewalk
Date: Tue,  1 Dec 2026 06:55:25 +0200
Message-ID: <20261201045531.3622535-9-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201045531.3622535-1-mpenttil@redhat.com>
References: <20261201045531.3622535-1-mpenttil@redhat.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Mika Penttilä <mpenttil@redhat.com>

Add calls to lazy_mmu_mode_enable() and lazy_mmu_mode_disable()
while doing migration.

Cc: David Hildenbrand <david@kernel.org>
Cc: Jason Gunthorpe <jgg@nvidia.com>
Cc: Leon Romanovsky <leonro@nvidia.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Balbir Singh <balbirs@nvidia.com>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Suggested-by: Alistair Popple <apopple@nvidia.com>
Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 mm/hmm.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/mm/hmm.c b/mm/hmm.c
index 8a2197a4db5a..d2f5909940d3 100644
--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -431,6 +431,7 @@ static int hmm_vma_handle_pte(struct mm_walk *walk, unsigned long addr,
 		/* Report error for everything else */
 
 		if (hmm_vma_walk->ptelocked) {
+			lazy_mmu_mode_disable();
 			pte_unmap_unlock(ptep, hmm_vma_walk->ptl);
 			hmm_vma_walk->ptelocked = false;
 		} else {
@@ -454,6 +455,7 @@ static int hmm_vma_handle_pte(struct mm_walk *walk, unsigned long addr,
 	    !is_zero_pfn(pte_pfn(pte))) {
 		if (hmm_pte_need_fault(hmm_vma_walk, pfn_req_flags, 0)) {
 			if (hmm_vma_walk->ptelocked) {
+				lazy_mmu_mode_disable();
 				pte_unmap_unlock(ptep, hmm_vma_walk->ptl);
 				hmm_vma_walk->ptelocked = false;
 			} else {
@@ -476,6 +478,7 @@ static int hmm_vma_handle_pte(struct mm_walk *walk, unsigned long addr,
 
 fault:
 	if (hmm_vma_walk->ptelocked) {
+		lazy_mmu_mode_disable();
 		pte_unmap_unlock(ptep, hmm_vma_walk->ptl);
 		hmm_vma_walk->ptelocked = false;
 	} else {
@@ -629,6 +632,7 @@ static int hmm_migrate_split_folio(struct folio *folio,
 		locked = folio_trylock(folio);
 	}
 
+	lazy_mmu_mode_disable();
 	pte_unmap_unlock(ptep, hmm_vma_walk->ptl);
 	hmm_vma_walk->ptelocked = false;
 
@@ -1376,8 +1380,10 @@ static int hmm_vma_walk_pmd(pmd_t *pmdp,
 
 	if (minfo) {
 		ptep = pte_offset_map_lock(mm, pmdp, addr, &hmm_vma_walk->ptl);
-		if (ptep)
+		if (ptep) {
+			lazy_mmu_mode_enable();
 			hmm_vma_walk->ptelocked = true;
+		}
 	} else {
 		ptep = pte_offset_map(pmdp, addr);
 	}
@@ -1435,6 +1441,7 @@ static int hmm_vma_walk_pmd(pmd_t *pmdp,
 		flush_tlb_range(walk->vma, start, addr);
 
 	if (hmm_vma_walk->ptelocked) {
+		lazy_mmu_mode_disable();
 		pte_unmap_unlock(ptep - 1, hmm_vma_walk->ptl);
 		hmm_vma_walk->ptelocked = false;
 	} else {
-- 
2.55.0

