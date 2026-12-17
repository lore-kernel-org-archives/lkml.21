Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470601;
	b=aaC5G2NndoG4icocvsdxjZDkv/QGWUwb0zQ+X+mxb6in/c2oeVtw915CHhIww0FlKkFd
	 RovsTw64lySkflk0y2yVAMHECL8oUlP5TIWidq0V54x3GJ/WuTJ22oFgWCS9+IcOj6JNh
	 NySMYL+KRm4rCVgVOOOT8npYzHW+6MuA6oF5JNfkjF4kts5/PxKlP9myVp9Vp9PNyVs5t
	 YYTGZYvmBshULlMl5eIAjEyz9RFA/wi/VUFwvItZht1t4VVqahad0AXCmKlKTOK5DN6sF
	 YWacsujGe/pddQCd9cHu3A9qHJdsiLSK1NOvmYkPZCp/DjLdviZ0gpHptX65NwTnJ8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=H42VQCdiNXWzywd0xB78hLHSvRDXwXfwdUeeSXJwsRM=;
	b=DImD329Us0XXLB4e0DG4qRqHL9dQpFtW3L927mbQT0s3jL0yK/B+X1CwRDt0DchJ8VZx
	 v0BTIkEohCesRthlH2VP/YBwiNyl1r+K4EHS29teRfUZCrhti5ZOYILPoEzFYYH13TjXj
	 mNmzbGN/77mSdFJ436HkXwu5hkxFCfAHGOQzdCgc7qejiA75iyD5oC1MzUoa4HrM2M9Rh
	 7OTvwO25DSa07XMao1sNYYZGstBqrpbDlm6UAyhoNsLIJmgRxeoBbkBOYuOtPodb/TKn3
	 Ronc0+mgbZVTWBZRc4FDgwrXr45piSHf8xRcbqIh+ZnUMvrAD6qT92DwRfTgOAVwsIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--avagin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vz+rv4n4;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEA7F606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:23:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEA7F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vz+rv4n4
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4ab4f652f9bso196183b6e.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:23:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797470600; x=1798075400; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H42VQCdiNXWzywd0xB78hLHSvRDXwXfwdUeeSXJwsRM=;
        b=Vz+rv4n4NoIm0frigc7jSSwhsJzFRHQgqQVVP1RgkZQu1PCP9Bm/jxUQLY3JYYjzLq
         +GvjHiBcOZKf9UmTLfawtFnrkC2I7afscXqhAustHL1YU0llTAX7XimrjfPqr9W8aYEV
         vC6fYTiJoC0wDrGp1yc2CKEGnfBUvTl2Mo+aZ3Bhef+iNb7Uq6VXeoUXLJQNbd9QC8OD
         TcY7ZID7ejtsltFprOf0Pt0GPh71foWDVk8DpT48qESuvP6UuT+h1agU/ZE+PqF8xu+g
         6GOYXANZ7Enl+FWtk+CZNHuIwWSWvSeydwm0MnxNlIsJOKMmXSQ9wPyiAtd8HRtbRF+g
         6Zkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470600; x=1798075400;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H42VQCdiNXWzywd0xB78hLHSvRDXwXfwdUeeSXJwsRM=;
        b=COmsbhYT2pz+wJmzwZaNC2BsUo+D+MdCZUQHxUwOkgzrcAsO24TZMcgL/aXClUDuwP
         MET0qhFrGY1tUs68km2exbDY5AU+n1qB40y01/VQTRzgNebQS/Zzum7XKlm0e4xmAG4e
         ivVYFIcl/FMYVob76gOVPdA3DmM/20Ye8jyIPNytxKAJHcTZAq6uwzYjo9ReiGEoYeiL
         lLZluiMJvQm7WdkCNjN35LX4uu672nW1ZiptQ16kXGXOjHXjf9KM4t2VCoSjkQEsxPJP
         nXndgwg51CRFaHi6gPoeTRCagCmtOXdeJ7k2Kgjs0nFC75yaLnTa+Myx1Z3smBaQ3H6/
         7UEQ==
X-Gm-Message-State: AB4q+uHGUsxAtbU4e2BOlBBeCbOgE5WHe5zrMLKPGKVKMbnsMQHSqGB7
	sEIwMJOfOCs32Dirfgfkw9XtWGCXUB01kbtsXZnATSE3lg5sA43wjnR6WyCt5+1Wl+NsritV8Oe
	1PWkH0w==
X-Received: from iobl3.prod.google.com ([2002:a05:6602:28c3:b0:9ea:223a:6eb3])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:318b:b0:57d:108f:2461
 with SMTP id 5614622812f47-58272db3fffmr158058b6e.30.1797470599515; Wed, 16
 Dec 2026 17:23:19 -0800 (PST)
Date: Thu, 17 Dec 2026 01:23:03 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217012307.1618576-1-avagin@google.com>
Subject: [PATCH v3 0/3] selftests/mm: a few minor fixes in soft-dirty and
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

Changes in v3:
- In __get_smap_entry(), skip continuation chunks of lines longer than
  the buffer and also match the permissions field in VMA headers so
  split long file paths cannot be misparsed as a new VMA header
  (reported by Sashiko).

Changes in v2:
- Reworked __get_smap_entry() to find the VMA containing the
  given address instead of avoiding VMA merging in
  softdirty_supported() (suggested by David Hildenbrand).

v2: https://lore.kernel.org/all/20261214233158.1683994-1-avagin@google.com/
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
 tools/testing/selftests/mm/vm_util.c          | 53 ++++++++++++-------
 4 files changed, 43 insertions(+), 19 deletions(-)


base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog
