Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797152062;
	b=R8+ItVZl1LfTnIMO5WMLmlPmS9QW7mzeXPfSp4/sjFEXK3Sy0riygwlp8CiFeUSFdPpV
	 wonFmzY1kVuEn8k0l3bmVMx4B2rDnVwbUern2MyapXdr+aw+fKW997tICprzH7TgGt29F
	 SonqpzsgFcdL4UqNrerQRGa2wR2qJDuqdJu5iTeIaXyyCXkNRZwnBWnyTg59heWT1JNfI
	 wRYIynNxuaaay/IcxZn8+C1jDc4xkRJjUeNFrOItZcSv3MUh4h3R9bdWjhBSdTuaLr8HT
	 ge9UqMol3Z7Zwvn4F9tXj3e0yhrgteISBrcqoC6DEXkztCGnkD2r8WlsIjlnfe/P0eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797152062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=woWQt3bUEWLWr7MwOrQiNaJrNbeARUecINUFe5Bd5KA=;
	b=wtQ8iT2Ciq8PAwduPF32LGolH+alE+m0ufFxJynQRSNnlofPd50kLrj4DzVNQlgEapLg
	 bODmiEYh2GSYW/CXHEotfAzyTosFuTOBpVFydIxxHAeSPNrLU66DLUaJZEg4vGYL0Rlyl
	 f+WFx9L/usuAruC0qh8ooGwqsio0VlPKLe+tW3p/9g/Ttf6zWyXwWKHPZKYTy2OYOaMXX
	 jrs0QgmdtSxddeJyAkfeQoY3F8zQZaisFZDqUwKVPJcOLsIhEP7+EfhecMC70IujkbrXr
	 4VXPeqfaSL7YcFLDoMvSjSJdLtJ/6vnQiRvaaFfUK9HjNBje7ppRnV5jRz2WJ3utsjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b="Ee4/k/y9";
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A8DE606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 08:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A8DE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Ee4/k/y9
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso1026052a12.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 00:54:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797152061; x=1797756861; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=woWQt3bUEWLWr7MwOrQiNaJrNbeARUecINUFe5Bd5KA=;
        b=Ee4/k/y9KzzAEGie80d0T6TkKAnrbeB2Wylk9TL5/XshPVL1ZlpkoAyicesnzCEgD1
         JNeWbSGA11oTa6NjG3RY50Hmenagk3TNPPmMwLJPyUzoPAwdjIqZyyiSrSqJI2312MTk
         uxU/zSdvjwfCiGzCGFcp5c52cDb8bpAWwtabzlP3g3xhsYUzuFBrDtSVamXUTKTLlJnJ
         iAf1umYY75nQN1962HC3ZgYgcRqQaDIZ1GOWQ2YDRCe25XlPAUPYqRXOJ6S785PKWKtE
         MS4VZ1BtLBnerDYAhGcwTxjvz+qnVmLongYxLOCK82P5G1zf+x6Iwq1yECHiXujf60SH
         iXpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797152061; x=1797756861;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=woWQt3bUEWLWr7MwOrQiNaJrNbeARUecINUFe5Bd5KA=;
        b=ilfVIUqPiOD6OiblFudyVtn/HVKEruEnZJ51j3SwGhOKTqY2vugtSXRTg08SVO1S8R
         vFvf3+00wCAAyRchs+EOHTRJZNhw9UPp06TRv9JXmPCYUDTi35/AXPUj4LVpSIeaumbO
         tFGZ/xYR3C8JaV7D39cPTtBhYPqTrVuOrgbeVByrTPRVdHxapDqMQTsWyKT6GXZr6I7f
         SQ6vok1Wb8VEms8uzpLMp5IDxmtLF3xyF5202RcJdPXZpwmIx6KN8ajbc+1tDdzoctjE
         q2JvL73H6YE7ZowpLYHTVQcCdhz9KbhUlIVBMYGv+z1i7Am7nKi+gmgt6NDXuGGMXIUk
         o5HA==
X-Forwarded-Encrypted: i=1; AL+hErEJnApaHSJ1BAdp49vtpUJPMnEcn8KqlkUTx2TXD3uXzfIPpgoWUbHNHo7NOIbk22yBkGistxl8WJCD7Z4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+x+iyjWrz9AIcRlwuNI5yHKpiE1qnnBZ4W5n8O23fW1Y5McC/e
	gtL1mn0eSg+kA23IM6ngyHl22nbk43SwPwBXVneevj80Isymj1ti9kE75mpn8q+HykFpbRziX7n
	WkiF9
X-Gm-Gg: AZFdTZcqFicW4wym7Cyen9oi+QU9OcKxug8SK9Cjv1WFcQN4vS7XJYL0qfEKldaJhUO
	u1MpuXfaxwBK1ETLXtsqCEAA1aI1oNfvc+Y6D3HOdlQ3aBWJlGEg5LxGQetjNmzkEiHjnJRqpT3
	s0JHTtYJA28eypAi5lUfcdiNY3W91h2+9haFOJDJYZ5z8/rvIwCxrgXzqQsU2fIOALU+XmBw0Yw
	gxmeUOEuvJNfown7gzJXSAYPaB2bNnzl5HDGzwyGuD1bwwEaFOMMI5PscnPIJTMqNCJs93/P+ID
	7AgE5su4WEc8aEvITLhPda/Yn/SJw93gkGrreVgt4DaiVVDOHoMglZKGemmNKTl7w2lKqGAy7Tf
	oB/VwjNfDDux8ef8WlPuVlwGfsX6NqDr/7B1hppv5gBJWUrqoXyxZ6ymDmLIHwIp8n1I6NEjBvI
	2JUUmGjZfZpMMruH3L/VPhyjoxX0JxAu17LB4bLi1lKwha0uV8vGLNX+QMtVJezXX6MVFgI/pWK
	6dHUkdeIGTHvWQS1aTZnYqx7VxUh6Z7KW9xv7Bsh8+U90n6zT5CczgKdMjJ47kMNn7zxJwMX3ze
	UqfRGdPSDaBB0WedaVB1k2UScbRlY9YzSWNuRkebca/1Ae+zlVakLTIXjMR1zA==
X-Received: by 2002:a05:6a20:4311:b0:41b:5e47:874 with SMTP id adf61e73a8af0-42340c2a047mr2735959637.15.1797152060859;
        Sun, 13 Dec 2026 00:54:20 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:bc00:ad4b:597b:c231:2a99])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbc0064csm704374a12.28.2026.12.13.00.54.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 00:54:20 -0800 (PST)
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
Subject: [PATCH v2 0/3] mm: Vmemmap optimization documentation updates
Date: Sun, 13 Dec 2026 16:53:58 +0800
Message-ID: <20261213085404.18807-1-songmuchun@bytedance.com>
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
uses the generic interface, and replaces vmemmap_dedup.rst with a generic
vmemmap optimization document. The new document covers the HVO design,
the section-based and folio-based interfaces, their locking and TLB-flush
rules, and the architecture and hardware requirements for enabling HVO.
The interfaces and helpers are also documented with kernel-doc comments
included through a reference section.

No functional change.

v2:
- Collect Reviewed-by from Qi Zheng for patch 1
- Drop the stale powerpc/vmemmap_dedup redirect entry from
  Documentation/.renames.txt (suggested by Sashiko)
- Rewrite the locking and deferred TLB flush rules for pteify,
  optimize, and restore separately (suggested by Sashiko)
- Drop the stale vm/vmemmap_dedup redirect entry from
  Documentation/.renames.txt
- Introduce the vmemmap concept in the introduction, reference
  memory-model.rst, and state that the optimization applies only to the
  sparse vmemmap
- Add kernel-doc comments and a reference section for the vmemmap
  optimization interfaces

v1: https://lore.kernel.org/20261213040601.93822-1-songmuchun@bytedance.com/

Muchun Song (3):
  mm/vmemmap-optimization: redefine HVO as Hugepage Vmemmap Optimization
  Documentation/arch/powerpc: drop the vmemmap_dedup.rst document
  Documentation/mm: generalize vmemmap optimization documentation

 Documentation/.renames.txt                    |   2 -
 .../admin-guide/kernel-parameters.txt         |   2 +-
 Documentation/admin-guide/mm/hugetlbpage.rst  |   4 +-
 .../admin-guide/mm/memory-hotplug.rst         |   2 +-
 Documentation/admin-guide/sysctl/vm.rst       |   3 +-
 Documentation/arch/powerpc/index.rst          |   1 -
 Documentation/arch/powerpc/vmemmap_dedup.rst  |  47 ---
 Documentation/mm/index.rst                    |   2 +-
 Documentation/mm/vmemmap-optimization.rst     | 268 ++++++++++++++++++
 Documentation/mm/vmemmap_dedup.rst            | 207 --------------
 MAINTAINERS                                   |   2 +-
 fs/Kconfig                                    |   9 +-
 include/linux/vmemmap-optimization.h          |  33 ++-
 mm/Kconfig                                    |   2 +-
 mm/hugetlb_vmemmap.c                          |   4 +-
 mm/hugetlb_vmemmap.h                          |   2 +-
 mm/vmemmap-optimization.c                     |  22 +-
 17 files changed, 336 insertions(+), 276 deletions(-)
 delete mode 100644 Documentation/arch/powerpc/vmemmap_dedup.rst
 create mode 100644 Documentation/mm/vmemmap-optimization.rst
 delete mode 100644 Documentation/mm/vmemmap_dedup.rst


base-commit: 1bfff9916632e78274678a161cd701e73af2957a
-- 
2.54.0

