Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798399454;
	b=fGuNqQi0eiy+zfgkDoVHn1TemWUXfVBSAT5wZ8ovP1xjsCTKHdE7OxY4q0bJ58tLK+pi
	 XdlQSqxCOQC3fEe+OM+4WWDnEw8eg5N5AJSN8ritXQ0OaneCqyOvurV3TDNzo7SCggSHd
	 M1R62NeKNFDpkeLkqwPCYnGpH1iphp02zGt6AJ+tBp80ORP6YfrQo7djFSL0t0lz5TkHn
	 eCNgE8DDPRixULyQ2a2Znwu770Eecv3QuAGh21KI2SWxO3050PW9Vj5T4Dh2fCE7GRVOM
	 00YXRLcM7lHXTDtE/qdQpPue4DHTrt5FhAk6TB97xkHZsYeSHOkhQZzWPH9TFA6XLoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798399454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=O80jkdrd2bQ61IQz31cETSVUsjF7MSrZiCk5XvBN8LY=;
	b=2jtDFjTXizKcJkKJl7QroVeXUWjrQ5fZN4BBaOHvLN6ek3I9o8lPjf3aU0ZPi/X+OwVR
	 oqPxtR/YtWcLN4fQBbbiBe2ULt6jtOCzUL9GEkMLvn/jfMw0GeO/ZS+bmXb0Hc3jYs/0D
	 KQecaNjko54Drk9MDs1IgIovU0O2rTcjKx9y8yu2H/WT31f9kbh+qTxAoQSL08Rhrx62K
	 PM8NWECsFnYgKAxxgsbCuSLqJEGRsuVjCSaVuiJj+rBs1zJmLYXQ6hr9IfqVOAX5nPvna
	 cI59D0VM8q1kudwIE50/bfYlaEBxr8mcr+MCQzTppOCNb03KOI43vu/NZACDdtzsqww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="mjyUket/";
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 542C2606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 19:24:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 542C2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mjyUket/
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38ab6e9c69bso3601399eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 11:24:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798399453; x=1799004253; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O80jkdrd2bQ61IQz31cETSVUsjF7MSrZiCk5XvBN8LY=;
        b=mjyUket/nCJZuU0T+syI6Z3SxWAB3gkGa/uIqlpMuANExA+K596b7NPYYXMD1Wy6bh
         00V/2XIN9pPdLDflHsDWvyX05x5+HS2VWkGvE15c19ZZCiwB4GWacIhq1bILAKVH05Jq
         VdG6aEEx9UVBOOqMTAWx8zYb914JaZZqMzqwCTadV9JFpjn76ysXjgxGWwhZwJDVrfn6
         9xUUDnGgnup2y2AZK4yw8gZJgRi/WizVxq4Nmc+x8jNNyHh9IIuSAJirHDKS2AXZ3sRl
         mCYSRL2Kiw3C8lYd8EzGaEGEVw9xn+SHzog4F3zO0dDCdee4RLG7xZpdkKs/ksd26dRj
         5tJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798399453; x=1799004253;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O80jkdrd2bQ61IQz31cETSVUsjF7MSrZiCk5XvBN8LY=;
        b=FsBHv26UmZ58+IUj20FA0ZkxC8TqObGO49P2lfLRdy8WBk3zhGVGflhJmleBz3KI8b
         3gGiOrG03/NNcxH9NnC6KfNDBBu6ltj6C/Ut8cKo8FFvJqVsIH64iCmxI5NI1zWCHyLM
         sXDJ5UyY1Yn4Og9MgJLQF+Gejywd+A1K5Ew4hjWhzV3HwgFGNYi1YejPMkyBBG7sdBzq
         FyMi+8n4rymh55JgRTITg89r31IbEyuz4s8StMAvuZH/J67dMu8YPGiFnZx2tknlkkhM
         eIRZPwIDpYAY/EqdxmtTkvE025ByW9kpGcWtT3P7VdVeTq44+BkwAY/hBGxIk2QVjV4W
         XHkw==
X-Forwarded-Encrypted: i=1; AL+hErFdmPmTm1P0eamwa0mK9CzoDTuc/LODN4+zpd7AQQDB37kbSN1CzYhUIHfjQRbG/ygZZmll9W9ZLip3cQ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5nmYXZ81ATy3z5qQe6+nTAZLpGTkoe9rrlFVB2ppi37nDN9mj
	ix/7OaQjRv459vR+Mi+WpZ9jke8NqOlZr1TeUpiiLf7iOIvodY617bwHQjdm79YM+J3l+hH72gr
	sJQN/bQ==
X-Received: from dlgy6-n2.prod.google.com ([2002:a05:7023:c9c6:20b0:197:f679:f62d])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cc92:20b0:1c2:f8ad:68b7
 with SMTP id a92af1059eb24-1c9adca534fmr16174314c88.0.1798399452845; Sun, 27
 Dec 2026 11:24:12 -0800 (PST)
Date: Sun, 27 Dec 2026 11:24:06 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261227192409.3379080-1-surenb@google.com>
Subject: [PATCH v2 0/3] mm/percpu: avoid unnecessary obj_exts allocations
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, hao.ge@linux.dev, vbabka@kernel.org, dennis@kernel.org, 
	abhishekbapat@google.com, souravpanda@google.com, tatashin@google.com, 
	surenb@google.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When CONFIG_MEM_ALLOC_PROFILING is enabled but memory allocation profiling
can't be used (it was disabled via sysctl.vm.mem_profiling=never, not
enabled by default and not requested on the kernel command line, or shut
down due to an initialization failure), every percpu chunk still allocates
an obj_exts vector. If kmem accounting is disabled as well, this vector is
never used and its memory is wasted.

Even when profiling is disabled while kmem accounting remains enabled or
when cgroup.memory=nokmem is set while profiling is supported, every
dynamic chunk still allocates the full struct pcpuobj_ext including the
unused field, wasting half of its obj_exts vector.

First, move need_pcpuobj_ext() to mm/percpu.c where it is used and refactor
NEED_PCPUOBJ_EXT-dependent percpu code into helper functions to remove
scattered #ifdef NEED_PCPUOBJ_EXT blocks. This cleanup does not introduce
any functional changes.

Next, skip obj_exts allocation completely when neither memory allocation
profiling nor kmem accounting can be used by checking whether profiling is
permanently disabled instead of relying on CONFIG_MEM_ALLOC_PROFILING.

Finally, shrink obj_exts when both CONFIG_MEMCG and
CONFIG_MEM_ALLOC_PROFILING are enabled but only one of the two is active at
runtime, by turning struct pcpuobj_ext into a union of the cgroup pointer
and codetag_ref (mirroring struct slabobj_ext) and tracking the present
entries per chunk in a u8 obj_exts_flags bitmask stored in an existing
2-byte padding hole in struct pcpu_chunk.

Changes since v1 [1]:
- Added Reviewed-by tags, per SJ Park, Hao Ge and Abhishek Bapat.
- Used READ_ONCE()/WRITE_ONCE() for mem_profiling_support accesses in
  mm/alloc_tag.c, per Sashiko and Abhishek Bapat.
- Added patch 3 to convert struct pcpuobj_ext into a union and allocate
  only the active field when either memory allocation profiling is
  permanently disabled or cgroup.memory=nokmem is set, per Hao Ge.
- Rebased onto mm-unstable.

[1] https://lore.kernel.org/all/20261217164853.3671152-1-surenb@google.com/

Suren Baghdasaryan (3):
  mm/percpu: move need_pcpuobj_ext() and clean up obj_exts ifdefs
  mm/percpu: allocate obj_exts only if memory profiling is supported
  mm/percpu: shrink obj_exts when profiling or kmemcg is disabled

 mm/alloc_tag.c       |   6 +-
 mm/percpu-internal.h |  36 ++++++----
 mm/percpu.c          | 161 +++++++++++++++++++++++++++++++++++--------
 3 files changed, 158 insertions(+), 45 deletions(-)


base-commit: dc513b992f7a7370eb61ff27f0a2986313dc3b80
-- 
2.98.0.rc2.307.g244b56dba8-goog

