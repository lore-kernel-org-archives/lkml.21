Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291129;
	b=Mi2Z8yMCMay9Bxj1+IwOLozw5zKmJWI8ybp7oqUB0lb4Euw8wm8ALzaZTc6+x8vMmM9D
	 SPvQWgzTQ+s6tyd2TF8/9yr8GbOXSyD/nxEeU6CA2Q3GiGotcXh2nw8zcsgJFbncNONts
	 fSJeTfneiFBCjJAZGLndBCgfzIWCL/qPut7nsLIybHKJvydUcQdmS1gUFlqOfmIG37t8K
	 7Otp5GKgEaPc9pKkvHCSIE/MBD9ZMPi5wLZNGwlVuslYhEVQL81mqPJPlHk2qnN6u+G0y
	 e030KDIluuQQi8uUZq29z+LnfsEUA6j/VqMXge0siBD/6yOQryvxY3gX8NpyOyCrmTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=5TyPFWOI9ILZP7baIt5X9Jhua0h4vHAbeZbY5TcGmjA=;
	b=ORwSXmXzeYxyIRU2ELB3d9DaIiuV/l3mpCvxKa7KRLYiUvjLPVEFZBPEbZSXLy5kkSea
	 B1NE/R2bS4s+o1c3cKvA/EpS2hm0pYRpziNWv4sRvtwki7SC/IidMIF3OURtfZV3sG5Yg
	 wVxmfuweznZ5ZTgDCp3cKTyohBYwN5ULymmur0VuJ8elW3qHj5rNZiWOO0MDKUgJtifjB
	 qIGI64L/noLcCWD9zTjIWPOLi/v6WwIWmt514fbNFI9IF6q0FFFCFPvD00fIyB6r9orBW
	 /2ck+oveh//kM7KdOJNIDaHetQDoEHNKPwLwaCfyu0SYNqqFLbLvsivpeLnYh4jCYDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--avagin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MGsA+VDx;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C60C606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C60C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MGsA+VDx
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-6df538053fcso214941eaf.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:32:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291128; x=1797895928; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5TyPFWOI9ILZP7baIt5X9Jhua0h4vHAbeZbY5TcGmjA=;
        b=MGsA+VDxnwTDufAEOgvjng9FW80GBHdveuAmemhw5MjWQu7wPJQ65ANMuA5E2vQODL
         wvP1pBHhyS/akwbx4IDp/wDAX7d6/ThInGQ6RB2ZfY+Zb64upc/pQFnDwfXLmnl5fNjt
         aCMjMgF1CPY7BEGtgrKSY79fyThtJjSWqjwnUPcMPL6XkGSc2rjVSnR89Oor2HkpuS7F
         b+NH2vMaYsXGKkHCvkqJxFEa4SSW5c+tgTAw6vaYDekam1dK1Ah4406gIqBVgX8lpwIn
         iL4EjIPnw9bNHCGl3lzjbwZc3/sN2BFhydSCwre+AVimTPHmJ985O0lTmsQljCnM2Wl8
         2kJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291128; x=1797895928;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5TyPFWOI9ILZP7baIt5X9Jhua0h4vHAbeZbY5TcGmjA=;
        b=0v73rSc7IvFl+pk/3u2MvEwsWYMYQCF+cbPIz8VWEnnnDwL7+8PK7X9f0PQFwz7JRW
         OGSL2dbdgc6fpKSabym8m6wspdLgqrwl5H2eswlCarZ3lDDIPEdGgJ1Y2ZPYEkL5C96r
         wjCEBHhdW+wekeCwx/G+ali1UaUjNRuCKlIcvh8/1CBQbNJrLveZDp3Y2wvK1abKmQr0
         E4BfzBiBxmfQF+9AbX59dV1Y6NJGk2dwurK6X8EIhFO7/CJWaqHkeHVJetf7HyrEX0J+
         ufeGfbLPMt6vxG8hHdIcL5bLScAqvbeRiqk55oFSZyjP01kmx7LRahCQlKPxyDP0pGGn
         cmDQ==
X-Gm-Message-State: APuU4Z+H1liYjGmnP3ysE/anSlVxrhtWeoa6y4lQDPXCMFRH6PC0l1zB
	pmdxqBGw/klSDOpESOA70v+r/xMpBOwt9mHliZgjT17EfTD697fXt7HzQWJKF1QNgyjY6cCGkdJ
	WCU/S2g==
X-Received: from ilmz6.prod.google.com ([2002:a92:da06:0:b0:552:f0ad:7d64])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:a756:10b0:716:caab:5347
 with SMTP id 006d021491bc7-71dfa2037a1mr190037eaf.75.1797291127800; Mon, 14
 Dec 2026 15:32:07 -0800 (PST)
Date: Mon, 14 Dec 2026 23:31:55 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233158.1683994-1-avagin@google.com>
Subject: [PATCH v2 0/3] selftests/mm: a few minor fixes in soft-dirty and
 mremap tests
From: Andrei Vagin <avagin@google.com>
To: Shuah Khan <shuah@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>
Cc: linux-kernel@vger.kernel.org, Andrei Vagin <avagin@google.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Lance Yang <lance.yang@linux.dev>, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

This series fixes three issues in the mm selftests:

- __get_smap_entry() only matches VMAs that start at the given address,
  so softdirty_supported() can fail to find the VmFlags of its test page
  if the page is merged with an adjacent VMA.

- map_fixed_noreplace and mremap_test don't build with older glibc
  (MAP_FIXED_NOREPLACE needs 2.28 and MREMAP_DONTUNMAP needs 2.32).

- madv_populate's test_softdirty() fails when THP is enabled and
  transparent_hugepage/use_zero_page is 0.

Changes in v2:
- Reworked __get_smap_entry() to find the VMA containing the
  given address instead of avoiding VMA merging in
  softdirty_supported() (suggested by David Hildenbrand).

v1: https://lore.kernel.org/all/20261208234322.886919-1-avagin@google.com/

Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Lance Yang <lance.yang@linux.dev>
Cc: linux-mm@kvack.org
Cc: linux-kselftest@vger.kernel.org

Andrei Vagin (3):
  selftests/mm: find the VMA containing an address in __get_smap_entry()
  selftests/mm: include linux/mman.h in map_fixed_noreplace and
    mremap_test
  selftests/mm: disable THP in madv_populate test_softdirty()

 tools/testing/selftests/mm/madv_populate.c    |  7 +++
 .../testing/selftests/mm/map_fixed_noreplace.c        |  1 +
 tools/testing/selftests/mm/mremap_test.c      |  1 +
 tools/testing/selftests/mm/vm_util.c          | 44 +++++++++++--------
 4 files changed, 34 insertions(+), 19 deletions(-)


base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.56.1.987.g2ec0ab4260-goog
