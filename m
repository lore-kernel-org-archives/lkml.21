Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797482585;
	b=cwvgZEQHpf1GXBuJdP5hqvpAYgxXFZ63bPFYe7f9CtdG+69zuoUeb+Ju7UEYNB2att05
	 ItdyJPTR+70KMqW2/HqAY8ryna+1CkWDlA2zNKcSyQdfgtF0jKregAExdCnAbFlDgMtlE
	 q1ZvbzleFDooCRAHEy2A2eU4RKCfCBxrkS0WQCvGSxrAbPdMiWuBaIhfOM+rJmGrwrX5L
	 B5u3EDO8+4lMBFqGCkDbXvKla+AEEAhqnJS/UrM0/MpqvWfJ5NcPWaLT7KEP9s5qPe8NP
	 RlNVk+OMCUPHsCnFLrhD5G6cpcwctKF61mAGmnEHVxhPhObV0Ddrki2xBbWQb1ensww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482585;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XBequdr+7LEkZLcgIwYwTTzWg3ZfaxKQDkYdQ/YypfE=;
	b=Bp5ic+OWubIk7yn2xWowc2jLYi7fANQX28GFA3lTS6VosPGq5DZ6Ji30p6L7aZdd3lf3
	 z/nDlK9Mz5Aqg8mQLfCsIoxEG+sonK7yGxXJppJabFz2Oa7VH0KIB0pfU+Dv0f5PRApeD
	 79abvVNAtqUtRxPiQrMhQhoATwtLI+W31S/C0MWaBkqXLIuk++uQ0iH7bTeRR7tyrSmP2
	 QzUhaeH3Ls4naqr0qfkhTV2B2HfTd1N31nFYpU0dUKXtC+3MXQlsMChgx+CGBuK/8Btkd
	 PuabBrOOtGi1ALcTKnCmS2isud9+xFJaQpGp09QjD+MrwynnV7keGDNBpCG3h+auJlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GTmXTE2O;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qAiuFZIL;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2AE8606A321
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:43:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2AE8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GTmXTE2O;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qAiuFZIL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797482584;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XBequdr+7LEkZLcgIwYwTTzWg3ZfaxKQDkYdQ/YypfE=;
	b=GTmXTE2O1ULVNAgXpzF3k0OXgoxAyd6kwU3lEF87P3A7WM+L0Nat8zFjCLRTCy6kSzLXXp
	+Rdxr797yo8W2N7vo4CSr3ZgN61myeYnpAtoJAbX6YmazueqNibQWAInlBCNxyRwFxfmat
	FVO2Hu2GEJkbmr7K8QkV1aegnppG3/w=
Received: from mail-lf1-f72.google.com (mail-lf1-f72.google.com
 [209.85.167.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-249--yKt8VuwNtWV3popAzHZWA-1; Thu, 17 Dec 2026 04:43:02 +0000
X-MC-Unique: -yKt8VuwNtWV3popAzHZWA-1
X-Mimecast-MFC-AGG-ID: -yKt8VuwNtWV3popAzHZWA_1797482581
Received: by mail-lf1-f72.google.com with SMTP id 2adb3069b0e04-5c39d76f778so102258e87.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:43:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797482580; x=1798087380; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XBequdr+7LEkZLcgIwYwTTzWg3ZfaxKQDkYdQ/YypfE=;
        b=qAiuFZILAkbjTLIQitCPb6pW7DsyjiGRyMbu8MXpE9SleJvd90Ith0fA/4a7MTLHqd
         StyyPVie03oQ0JwOo0piFT+iEk8A3KSRP6A8Vbvwe4QrBQ6nge5IOVhrzxZi3pBjQ3Xp
         8gpl+pCrDW4VYlv9wk6asXeXg4NkRQUsNq6inmtyLWzAy/C0vdjr0bJm80DUsNF6DUyQ
         fEhXrP3JnK14wgDg/PGZlX3xxelrPCGTX2W/JzA9vi2+iBeAdAcYKV+Lp/+tUndFG9lk
         7q5cuoY97ADKnHD0dJjh40NVYjCLeOyOBltjb62Pz7AId8hRHjs4WP9Wgs0/HTWdWVl5
         nXWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482580; x=1798087380;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XBequdr+7LEkZLcgIwYwTTzWg3ZfaxKQDkYdQ/YypfE=;
        b=eFf98AFAP6Zqk25ITLpBmXvwJdFjeG+RlEZQhvhUMgxdyiPdqGMBnWq4D1pchpMMTx
         NRsz/qblenlLHqKId0AWSPswN8M9xaVJ4tB0OQ/nXMvexKifDvge5fJlLFi3tsLwuQwP
         M6opb+AGv8g25doQ95K3dfXD5P+29wV4Bq1ZEcqPbLhkPiq2Cr6f+nhZqHBPhW2Y8cGW
         32MxXRzPsO+tylACNx85em50Lpf/oP4LNE7GzBhV1u9KQGl2yO9ukaQXXP87dLVJfuIp
         x0XcCrT1I0VJPyECD7WooIHe53BPzU151msoVGR3xIzwdtWP5Jphy8bb91Wa8F0GO4si
         kTkQ==
X-Forwarded-Encrypted: i=1; AL+hErFrCIFkxTxPHp6rVIFiTbTRAdFywPvsGGy6oQNdaBfRAqJadnDKLLQY2EzCs7zcy1XHT6RXrq6d2d7ywIA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4O+qRN1p6Uaj4q8ZcIlzON26e6KCDDWyXUW35Ds8qwCZjO7NX
	US7bKY1RoR7nbXLb8oth+u3iAe9xnTSpcbb7oCyfJtDC9zfgze7XHydoIVYWex5HOREjVqRhCrA
	rDRKRKJ0NRyhHAuk2urAGTL0kfPtKlrCjvpVARFaHvBTwIVoVrpWMEq9gR8DPQuF+
X-Gm-Gg: AZFdTZflHKuSIKhOtXHzqa4CMGI3mR9/cH8WoCXbDTnu4hsQPdC8yI5ooEjejoxeMeh
	UC3Dh3ZB4DMl5MlQ0upGlVzU7BhMnodWS9fQGnd2zjhFjzqqxXM1SO+LZrqbKQ/fR+Ut23j/nBg
	nwAi8rthF7WfVOSaWZjYQrUw6ExFkCu0PZfCSfJzuMx6MFd4e0PQYSRvUJZEAmvruO861clBrH6
	eKsooqhDHqosHNCf3jP2dRk5HsFUXW8Wt2aK3fO3upRgE6q8H6pGMYLC8vnlrQIiDI5IhkiPSDb
	CxO4Yy+9pc9SdwGTWyiJSIlYZL9TcqM2uXJtK9iDrpWEJK26DMUeNqYeGd9E93gdn6V545zXuT8
	Tu+EnK7vV44GPaBL1OLZFnFhNNojyXL9iDA6dX858Plv5ja+J0K+ggjpM8JkJadQGB5qd10Uf3P
	90rgxn
X-Received: by 2002:a05:6512:3e04:b0:5c3:bbf6:48ad with SMTP id 2adb3069b0e04-5c55af1a5e0mr188238e87.59.1797482580638;
        Wed, 16 Dec 2026 20:43:00 -0800 (PST)
X-Received: by 2002:a05:6512:3e04:b0:5c3:bbf6:48ad with SMTP id 2adb3069b0e04-5c55af1a5e0mr188216e87.59.1797482580153;
        Wed, 16 Dec 2026 20:43:00 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.42.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:42:59 -0800 (PST)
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
Subject: [PATCH v19 08/19] mm/hmm: add lazy MMU mode support for migration in HMM pagewalk
Date: Thu, 17 Dec 2026 06:41:57 +0200
Message-ID: <20261217044208.3464597-9-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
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
 mm/hmm.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/hmm.c b/mm/hmm.c
index 1a2265d0a081..6600aac21ecd 100644
--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -161,6 +161,7 @@ static inline void hmm_vma_walk_pte_unmap(struct hmm_vma_walk *hmm_vma_walk,
 					  pte_t *ptep)
 {
 	if (hmm_vma_walk->ptelocked) {
+		lazy_mmu_mode_disable();
 		pte_unmap_unlock(ptep, hmm_vma_walk->ptl);
 		hmm_vma_walk->ptelocked = false;
 	} else {
@@ -1840,6 +1841,7 @@ static int __hmm_vma_walk_pmd(pmd_t *pmdp,
 	if (minfo) {
 		ptep = pte_offset_map_lock(mm, pmdp, addr, &hmm_vma_walk->ptl);
 		if (ptep) {
+			lazy_mmu_mode_enable();
 			hmm_vma_walk->ptelocked = true;
 			r = hmm_migrate_fault_ahead(walk, addr, end, ptep,
 						    hmm_pfns);
@@ -1882,6 +1884,7 @@ static int __hmm_vma_walk_pmd(pmd_t *pmdp,
 						   &hmm_vma_walk->ptl);
 			if (!ptep)
 				goto again;
+			lazy_mmu_mode_enable();
 			hmm_vma_walk->ptelocked = true;
 			if (r == HMM_MIGRATE_REWALK)
 				goto retry;
-- 
2.55.0

