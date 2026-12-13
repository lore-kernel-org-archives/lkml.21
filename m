Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797134798;
	b=hKPx9T9semjxm0qFczn6NbRupuZGsAFuJD7ZUK7YFs1/FOszTIlDrLvaoPzDxIpu5bRs
	 ubFtEH8LB8kQ9S6E5KenosjQlM7q+ov0mk1+e8v64jSXiFuwRZDnzOTR1CufB0Py4PF6W
	 S3o59fyLBFovJL2gWGfNVYUrnFOIg0TcnjWJP5y5g7w5RU8CnY2+o+bIybd+BfHBjbsBn
	 xDmmM5v5SvKeKKtbXGkYIvxGdxEPokQ/rAXyhbsq1bbNixsJEMUkxoNPjbX9HkXq3pg2p
	 pw0eALrIUraoFQwkHdpFF6Z88OfZnOXRGlykhsfKFy6U7epgqzqF/z46XJZ6NRRhJ3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797134798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zjWvk8E4MRQ6maJBtOjs5R14jcGbFDgPCYWVt4xiBp8=;
	b=BzHb40MnrcAi87VmutkfKIATUe+uaLUHojAYnFLRv8iq+Zzjx2yPCSpiDLlaT3E4Ucbj
	 PmiDOpuaNe/ELJmosHTyZmb/envEHVOkBY90sIJ2l6P8J2GchEpF//y2Hp1JrIPOVaUbL
	 l/0nT1DaRR8ldPVUzptl+tDFA4ZsDbNI7u/zCV0Wb99IOY9h0yhXS2GXHG5cJW1g1yCnV
	 j0t/k6pX15WoDhQ5hY5XJZgsHy5gc+k8MWqhflekjxLzSXswwTLJNuTpUsvOMcAboQvFn
	 4/3fe4MbjP5PX5VnCmzcmHnAJ19PNmSk7y1oAXT5QNCNGrgkf63m2u/pN0S1Us1Zoig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=CJMRGy9W;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE475606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 04:06:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE475606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=CJMRGy9W
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0621eec70so21350885ad.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 20:06:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797134797; x=1797739597; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zjWvk8E4MRQ6maJBtOjs5R14jcGbFDgPCYWVt4xiBp8=;
        b=CJMRGy9Wa/8BsYeJG0cgZT41OWDXlWIndvStZazuTHO1N/BE0pidwybQPVaIL64hw2
         3f9EtCr57uQC3GYrgXQn4u74GMLqfEU8/rayNUVsKshTL/U2VOJrZFKfICB1e9Vqzg5y
         y4CVGeY7ypToDmaA7r3T3xmOxXGJDtQq2F4EAPHWtNNexRQ3x4PBrKqVwQFExHmg96tR
         0AJvSy3AIwv3YrekK86t6vCqeoysRicw42Mj9qsGookpyZnr/UqjRYIqvHUbFDHAgFSg
         0LA2/PrLM+OU+7hwBpF85B5fc6VTcFmsViiGDRW1EBwL0ITVaSCCvZYGdOMl61OznpAC
         yW8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797134797; x=1797739597;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zjWvk8E4MRQ6maJBtOjs5R14jcGbFDgPCYWVt4xiBp8=;
        b=rL7M7JfP22zI8U1QLGMtztJEQcT5mOEpWP5I4xBRTw3OZnDenh+o+DvM+h7PgDRieG
         81K7OlTbHjCRYQgKtLMGiu0p3EhcuHpBByLANKIZ4cz1DMiZgoU76gGaWUj9B4ipFNod
         nFae2BarYXx51O+Ha3wcGgtVhO+Tv9xzAhrBORNtH90jN3PZYdr0ydqwpcrGdRgmIRoG
         lcZb6z/99Kv4gHbesmjnMppD6tAuB/wAszmDlLMtW9FvFhV3AaEUGpw1quEz9y+FUvpT
         MYYs0yQy8pIyA06ZHq3dTyqRLv/+W2wllWYppenaW9fo7LYRLACZAJfUzlUMWnlju5sK
         kovA==
X-Forwarded-Encrypted: i=1; AL+hErGQwkkoy4RkENKO6mlUiRid2qyxV1pac1dVHUn4mPbw4/56c+t3K81qw1MSXI3TTMn2/23z7+j9Xlx9aUA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFonWYndNIAiQjRsxDJ36w+xMFZ3dHqzDu0jW9JEhhZvuC6WDBH
	I3eOw4zsgNm9v8JvTz91YlC7J135rfhuaR5iz7Ke1VBUN3Tvq6S8j0lMuYkg1en9MZk=
X-Gm-Gg: AZFdTZdWz1FpKxdcXpz4TvO2BSgJmQ2ZBWYp6c489Xei8uOiVth04dRwP1+tVN8o1uS
	SIt29DordKGaZ+oKk6adbEK2IDIxGZQATcyqGVOjtqINDeSCh8kzbX2gtu9nODbh/oX3qif987W
	UftiCz+MSeP1has2d0uEPS2AqZwrAUgPThSd5WNSNZ+j5xNh68LDEbb5LwPCjSCNh/IBnuvF7NR
	5tG00BFdR90nZWmbclHlKUrhWcqGyv4BhkCs48qEUyKeJtL1eJKb/ISWuMtPbatM5pzfKN8lzdp
	oHeLL0fWn83aClEiP/zsYkrgYeKJs/T/tL8NmaFQ4YyMe9nbIJXbk40d06gvIyfLWcQ1ELTo2Ia
	CnSc8ZYqnEukvWBkW/BYztdEqWRtlUh8IcJUDoG4NsG7bvFR1P/BAY6hGs5WhSt6AHtyKIWS8Zf
	0lCIvQAIRo47sZ9BzKORbnMuBmhpgNlGbPVGHr+AJauO43703mPXfHJCAJP2/UVirfM1jdbDTaZ
	Mj1QLUJpa9Yzhq/W5+7nJBr88CdcHdijTTs8ald51aNIXfUlXuuLvGgCZRYkq/OTMql1j6C0dgl
	XNC6ea5B+QiC44SqCTg4vL0fotEdbXlHS1LXVIHfcC21uRAt3/TaIVSnQ+Ih
X-Received: by 2002:a17:903:1a8e:b0:2f0:6b8c:deac with SMTP id d9443c01a7336-2f49f38af5cmr26367145ad.4.1797134796850;
        Sat, 12 Dec 2026 20:06:36 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:bc00:ad4b:597b:c231:2a99])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71e28sm11525615ad.53.2026.12.12.20.06.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 20:06:36 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org,
	linux-doc@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	David Hildenbrand <david@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH 0/3] mm: Vmemmap optimization documentation updates
Date: Sun, 13 Dec 2026 12:05:55 +0800
Message-ID: <20261213040601.93822-1-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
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

This series updates the vmemmap optimization documentation to match the
current design. HVO no longer refers only to HugeTLB vmemmap optimization:
the same optimization is now used for large compound pages in general,
including device DAX, so the existing HugeTLB-focused terminology and
description are too narrow.

The series first redefines HVO as Hugepage Vmemmap Optimization and
updates the generic documentation, Kconfig text, and comments. It then
drops the powerpc-specific vmemmap_dedup.rst document, since PowerPC now
uses the generic interface, and replaces
Documentation/mm/vmemmap_dedup.rst with a generic vmemmap optimization
document. The new document covers the HVO design, the section-based and
folio-based interfaces, and the architecture and hardware requirements
for enabling HVO.

No functional change.

Muchun Song (3):
  mm/vmemmap-optimization: redefine HVO as Hugepage Vmemmap Optimization
  Documentation/arch/powerpc: drop the vmemmap_dedup.rst document
  Documentation/mm: generalize vmemmap optimization documentation

 .../admin-guide/kernel-parameters.txt         |   2 +-
 Documentation/admin-guide/mm/hugetlbpage.rst  |   4 +-
 .../admin-guide/mm/memory-hotplug.rst         |   2 +-
 Documentation/admin-guide/sysctl/vm.rst       |   3 +-
 Documentation/arch/powerpc/index.rst          |   1 -
 Documentation/arch/powerpc/vmemmap_dedup.rst  |  47 ----
 Documentation/mm/index.rst                    |   2 +-
 Documentation/mm/vmemmap-optimization.rst     | 249 ++++++++++++++++++
 Documentation/mm/vmemmap_dedup.rst            | 207 ---------------
 MAINTAINERS                                   |   2 +-
 fs/Kconfig                                    |   9 +-
 mm/Kconfig                                    |   2 +-
 mm/hugetlb_vmemmap.c                          |   4 +-
 mm/hugetlb_vmemmap.h                          |   2 +-
 mm/vmemmap-optimization.c                     |   2 +-
 15 files changed, 267 insertions(+), 271 deletions(-)
 delete mode 100644 Documentation/arch/powerpc/vmemmap_dedup.rst
 create mode 100644 Documentation/mm/vmemmap-optimization.rst
 delete mode 100644 Documentation/mm/vmemmap_dedup.rst


base-commit: 1bfff9916632e78274678a161cd701e73af2957a
-- 
2.54.0

