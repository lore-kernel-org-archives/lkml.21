Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898847;
	b=dPQucSK/xtjw3clBANEgEpsAO1XDHBCnJhw+5w+DCPxnwAGieaCEjOvYCIBC0wBILkFn
	 LELqrT5GVmA3whq1C4oB0FrjsQz1rGyAyry9nm5I1+CZRM2ocfFcXCkuerrAqcBuTu2hw
	 cN/4nbosAGlD8ilAtYF45iVfF6t9zvURiUlo2Jh3nxnYTaFq7pFAE/LIWGQG4lGAKnGyj
	 szRHZhxU1yI+IhC1pSZVXbn0aH/hz5Olpf4RAs0zCf7YymawD6vMNTJtlusdEbHxe3rkB
	 tRcs9sI+fM5oyuIDR10WQERdgvRdmyrVTPgSLfvoHistbN1ZyHDKORaFtyLx8DfJASg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=zG1cwWvgaVLIqypTfOlnc/t4sARfZZI6giaIscYVLOQ=;
	b=cG4TbSJnUCoXFFUiJXWKYo6tkdhj1jnbQWXDpmh9Oc8DJZqK/4fariRQyVwtTXQGUYRH
	 ycnwJv6ApL0ajVghWlebWdzfkZNWs2YRm49fHfv0hJgAw0aI1aLo/IKxrankGH7XkB28k
	 mtwxPUZIydPGC4ChyznBBgz83N7wKQaUh6KJkOdlXwGKMsR+XoioZbG60CMu3+2/G6D7d
	 IDzQyT4I9BgmyKwGkrEyf/cZUtZ4bRFc/VCeFZ/AwQUb99GDtfLhpbdpRzy/YbsWJkDu3
	 cUePy0IVT6zGO3RkNDHRY49nQyjnXivzhTredi9trO5gBnxR1+U6PQhivVrfRuH+ROA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lists.scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=XjSvW5Q0;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48F53606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:34:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48F53606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lists.scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=XjSvW5Q0
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48e09aa5264so251428f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:34:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796898846; x=1797503646; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zG1cwWvgaVLIqypTfOlnc/t4sARfZZI6giaIscYVLOQ=;
        b=XjSvW5Q07IXLnZRd/gFI2O0zNx2q9h4sTy39YcYMhVkME8Fq+OKafhSM3F5P8DWAdH
         /cRFVVcFZhBmRxDhvZapmgr9Q3FcdrUboKhlr4ZiFj+BqwZ0s1gFcva/Y1jz6bc51Hoc
         wbyGSs5Azcmbv+fXwYLXtv8fAnbBPmJLoxWOvrP4VzgvE1Y2cAtHff/6T/lv1wHYi1iW
         ueamF6OUx7N6FU+Y9hXweMRy/nKZsGFdC3g+VMFQXh18cEvvY3tgMYOkxyDNT1Di87D9
         rAM/4Ar3W5z4aKt2ymGm48RuHpGScaX18UhAJ0XALeCin4cyazM/umDBs6QzWvnOXSHB
         8vdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898846; x=1797503646;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zG1cwWvgaVLIqypTfOlnc/t4sARfZZI6giaIscYVLOQ=;
        b=utj0y4uphBB6bazjjUI8TNaB+NAwnpZiyva95n8XbtMKwK7KP49fMn9/nvVv2mas5r
         o6jpHFZkOw1lTH+UKZ77nE8/QLXULG9VL/ijP0YfqUeNHcsmjlLnM3W49PKE//bimNRD
         4hwXzMVt4S+RYHzSpdIzoDzi7N6TYvrhEJG60h3EF9zcCX+o3+PgvY57IDjqCXCAc5kB
         +c3clhzCX8XFNeCabQT/VilEuzuwEomUoaz+hSMQf+KYUeTNQB5p6A0niLbJCf1Imza1
         JK0f0sm+dBPb3P56tzw7081HTWvlc1SpitDVTlUmKsHTWNAXkxzHGyxLD1Oce545lvJ6
         fCig==
X-Forwarded-Encrypted: i=1; AL+hErH1Mj3xF82GpeBTt2ab3GnR+e0mVOIV87WTFGwkX5OhD2Zh+uoMzsovlzsNLEpkuKhuA+FA+dqhOmrwQNg=@vger.kernel.org
X-Gm-Message-State: AB4q+uG03C+HckBcNs1Qw6ICjK1tSQj4DMATAI6odopPQ02dAEr5v0jP
	JrpOTihm9Bd26s7B0FaW6lTgguzTDefKtdGmS+zNICoxLH3C9m7fCQ4TD1pq7RRpl/o=
X-Gm-Gg: AZFdTZevz4+fTSN+GH520y8ebEdNpmoVfA0KbHAsyuYPgF5PsDkEQwjTFCYNPlYwfTU
	cWq//7tglUpDsEE5XLRxtRkJewgTWjRmpyNvZEI/00IT5p5jnQpg0377IfUlI9EpMHPTGMlAmJk
	0ZYX5cU+iEeEXhT0LTSCYvhffRyUrPjbveXbcSGn0AyGz/dPt69xL1g7sUZvCwguZfS6j63W+66
	suhEAaGcgKY2EsIVEBV3O22koSqFnrhrQ0khyA5V0QOuAYJOzgooATXW1ESwqWDJdRvV6KudRYu
	4DJY9Jf8QnkI5WWEj3VUeUSPwHrKIkwrYpRy6yZbNbQYCzy7vlC7qotHgBtdCHrK9EyfPees4kV
	nkpIR7b0L2gRZnkKv2jmD2vKQ4wZfgtxp3r+HN/OdSwC+5ka8E+dTgWmn2AhNAu5J9kY4zP2oZQ
	E2tKzYeZG8vOJ7xW4X5dHMYoEL5H0/b8fIHRid+p8moDR5cPyXHb22sP5r9R1m101b/ohaDmnkJ
	3ddvOnUnVOA+EJFQTzQCmeJy5eYHoy++Hh7bMYHT5aDxHg72SXi9EM8l+VbbM1enb2fD0aE1s8W
	1COJMWh767pYU91hlaLg00Jim7uxkqYH33R/EnVNxKLhZhy+v8tg+4sghf/2ZEMn
X-Received: by 2002:a5d:5888:0:b0:4ac:a772:6485 with SMTP id ffacd0b85a97d-4e047286791mr10278918f8f.31.1796898845503;
        Thu, 10 Dec 2026 02:34:05 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac6:3a92:194b::285:9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa4cfsm12300281f8f.44.2026.12.10.02.34.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:34:04 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
Subject: [PATCH v3 0/2] kho: allow disabling at runtime
Date: Thu, 10 Dec 2026 12:33:56 +0200
Message-Id: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/33NQQ6DIBBA0auQWTsNgoHGVe/RuECY1klVDFhTY
 7h7Uw/Q7V+8f0CmxJShFQck2jhznKEVuhLgBzc/CTlAK0BJZWolLb6GiOk9rzwRBs6uHwlr1Tj
 S2gUjLVQClkQP/pzqvasEDJzXmPZzsqlf/e9tCiUaH6619Lqxxt6y38fRhf7i4wRdKeULoD/i+
 7kAAAA=
X-Change-ID: 20261207-kho-runtime-disable-124ae33ad607
To: linux-mm@kvack.org, kexec@lists.infradead.org, 
 Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, 
 Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Avi Kivity <avi@scylladb.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796898843; l=3046;
 i=avi@scylladb.com; s=20261207; h=from:subject:message-id;
 bh=U66GKINqm3MWomX2U6srA7nQgWnJtFJ+fDSP183JqJw=;
 b=9gf4aRP1pWMzvJJ2G5EATxXXhD59g8k40SPwX8kZfWJ3QZowX/I0zm1JqAHvNlvlbY3aeltWX
 eyD4Ey9yQX9AeW9B6rYjDdQqqARXxrgBJR+WDx1PuUzJwEb/u56lyfO
X-Developer-Key: i=avi@scylladb.com; a=ed25519;
 pk=2K+yhJKeAwIimoqtYsyAFF0oL6AXRvX+aWeqM6IjA8g=

KHO requires a bunch of memory to be migrateable. This conflicts with
applications that preallocate and mlock the majority of system memory;
they may start, but any reserve they leave for the kernel will be
shared with this reserved movable memory, and OOM will not be far away.

Since distributions are moving to default KHO to enabled, add a way
to back off without resorting to a lengthy system restart.

This series was developed with the help of an LLM coding assistant
(Claude Opus 5.5), which drafted code and changelogs, addressed the v2
review comments, and ran the VM tests described below.

Changes in v3:
- rebase on the liveupdate tree (Chris Down)
- release_cma_pageblocks(): return the number of pages converted
- kho_disable(): subtract the released pages from totalcma_pages (Chris Down)
- kho_disable(): allow disabling after a KHO boot; skip the MAX_PAGE_ORDER
  chunks of bootmem that intersect a CMA area (Chris Down)
- kho_disable(): serialize with a mutex held until the bootmem areas are
  released, and take it when reading the enabled attribute, so neither
  reports KHO disabled early; check kho_enable before taking the kexec
  lock (Sashiko)
- retested in a VM (2 NUMA nodes, DEBUG_VM, lockdep, DEBUG_PAGEALLOC):
  disabling on a regular boot and after a KHO kexec with a cma= area
  inside bootmem, concurrent writers and readers, -EBUSY with a loaded
  kexec image and with liveupdate=on; CmaTotal, zone cma and the CMA free
  counts stay consistent
- Link to v2: https://lore.kernel.org/r/20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com

Changes in v2:
- release_cma_pageblocks(): check each pageblock with pfn_to_online_page(),
  switch zone->lock when the zone changes, skip pageblocks that straddle
  zones, read page_group_by_mobility_disabled under mem_hotplug_lock,
  cond_resched() per chunk, WRITE_ONCE()/READ_ONCE() zone->cma_pages
- kho_disable(): refuse with -EOPNOTSUPP after a KHO boot; drop the kexec
  lock before releasing the bootmem areas
- debugfs: read kho_bootmem_cnt once
- add the missing Signed-off-by
- Link to v1: https://lore.kernel.org/linux-mm/20261206140340.169986-1-avi@lists.scylladb.com/

---
Avi Kivity (2):
      mm/page_alloc: add release_cma_pageblocks()
      kho: allow disabling KHO at runtime

 Documentation/ABI/testing/sysfs-kernel-kho      |  12 ++
 Documentation/admin-guide/kernel-parameters.txt |   2 +
 MAINTAINERS                                     |   1 +
 kernel/liveupdate/kho_core.c                    | 187 ++++++++++++++++++++++--
 kernel/liveupdate/kho_debugfs.c                 |   8 +-
 mm/memory_hotplug.c                             |   9 +-
 mm/mm_init.h                                    |   2 +
 mm/page_alloc.c                                 |  92 ++++++++++++
 8 files changed, 298 insertions(+), 15 deletions(-)
---
base-commit: f527cc23a314f16773b2d1f75cd57ef08d1f2f24
change-id: 20261207-kho-runtime-disable-124ae33ad607

Best regards,
-- 
Avi Kivity <avi@scylladb.com>

