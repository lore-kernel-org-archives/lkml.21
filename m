Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764251;
	b=GN7S5A9YHuJL9lZ+7cID6yr//4xF8Tf0hXWGHb3OHKZbnMhQ5iNqqaXioT9R+mBG6Ujy
	 qb/8yGzLoQmNsbgoJT/8/XxLXBAp5LLD+bBeUzifxDhQQl0mJbpnPtq4pcoI2yLOvgNp1
	 m7cIGuYjh2noY8CLAGyqVUfnsoyWUdRfcym2jnHuxVO4A4tbp4zi0Ac3RHwYayS3W6Gwr
	 YTHJAviXb2BUA2X5EYYFc2CHSGW0EEvu4f61t/HXw/Fw626apqBZs4Z5cd3XipqC8U4/2
	 FX4H4c+HEaLeDqtm3Jd5quxdu9y4ncyFy6FpTGGdozKhOLJLvKkWU6BZoKK2q60ixiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=G8kuqveEtrxz6AI1mPx3UcwwFLCvMgM+cq6yYA9ZGjY=;
	b=SzlOlvdnggHZ1/Dghnu4woxYWpUYNciKppMHCdkncVhJDYVmG1aRy9+aJCtMHZStFZ/F
	 VdEyPfHlaB0osoOk0EVhhw1n5fa2h56dvFkDRjgJSxQJcZUJv8x7/A4CS1udC4Jqc+Nys
	 HNB6psi0BTvSkcNT50XWV+NDpoKG2gX/+7ZaSB+UEBMlhE0VT5XuhpvxU5+plvVYgm9YA
	 pZmGOZXNp081FEwUIpfy/ednuarEYjLrAoUc2Cmmk+UhnB1zutQAqif2Ia7ty+UahmNQJ
	 DTeiNCYMJ9ZoFcusLVCTTAObmaxk7wv7o2FfMp3ipqYh1m9tMJUvoR4XY45olR08T1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UsMnT6o4;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0997606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:10:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0997606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UsMnT6o4
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b4d07494b0so14362467b3.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:10:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796764250; x=1797369050; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=G8kuqveEtrxz6AI1mPx3UcwwFLCvMgM+cq6yYA9ZGjY=;
        b=UsMnT6o44d8FDYRiPJEDXiJpWGVQZzSWleci7V/LYU4coRpmS4WoGnESBYDsusLG0P
         Jdf8/6iu9ErcWz8c5JLfxHhMgkwDQ5+qwjZ1aMccAPSGCpOiVJlLDxx3p/wkDdXHUlvR
         hhkx44MorgqoLUH4F5z2F0ICGAt5M4pE2EEj8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796764250; x=1797369050;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=G8kuqveEtrxz6AI1mPx3UcwwFLCvMgM+cq6yYA9ZGjY=;
        b=ftcawyNqMKKzhCJQeFYygyG6Y0fx4yheIRJX7z69QyoHBQinqlDQy1D09poWo6aRGg
         VMB4RmrjMCufdw/Z4IYbeR6mLnv0NWwapxGRB0+qQ9P2HoZGdiqjwS+XSWqVa7Q9KlaH
         D9l4PuZ+L+BXPwytpij5qE+uWLlHr1Ca+X5nZ2dJ15UB7GaAfvKeKu3OaEnHE3Z5w5MV
         ln8oKxjMv4bDJpS87bbMBg1xTYHK9lvbvfWHrGRl8XwSqN1PyUOGiohLwGrr6xO6s8jw
         C/O6uFi/jmVYowpBSxHXO7BBUg0n9FVfKDREdC/QwfLuDlLskfzH6vhp083oKbvRmxeH
         uVjQ==
X-Forwarded-Encrypted: i=1; AL+hErHOagqB1HO0MJp7oLBr3h9TaKR4WD2wBXAT0YYPcjiKAaqctdoQbWH0cXst+1HWBV4wKVeQaiwh55XijGo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyh9uGzhTfUKeXxQrprUbLRsHcaCOBYGbGBqNA7CDffCNyj206
	9IuylOZuX2C2/qYi43x3CgXpXIuWU1yXkCVdNW1A70L4BE3/CFP+ajcewurp2LhqizM=
X-Gm-Gg: AZFdTZctNcJcUm68XZ7j0T0Fzi2wV39RnU98MzLwkJSyW4xCFJKZv5uAHubc21vMKt6
	uXJIT3tmdwkTZ0J1Pt2eXQCUxdDmXsZeKgS6S2Uze/A/FyIZRAveItRNYM/OiMxpkS+c6MmKnlz
	aLZszCotuZwZoJykqjwDgTN0lMhVmJkY74MA0BD4biWVtxcsEQvI7FFeG6/7M56qPWGoHow0Vkp
	FcnFpUKUahePWB5tW6uAPAbtftseQspzE7cKMyH/VXLTV/f7VM3wS/O8z53qjt1yEu/l0Bwii4v
	joCJCDE7j4eXulIH5jZWb63lZ1BXVmebH646ueAohNA2nsML7blDOtIKf0Jj20dJr4uy3V30Oac
	dmGdRrVCAOhwmRDd/kJYtG3llimXaNHhfjJnNtB+orRLqlQ6/PWguUbIUSXUerKJBS+DFbJs4wL
	6867FSojUWB253FKGeCml3JbkYwpG6H+UPnwparQBFqvaq50vgRaVLntLYgI/FzBw8txOTHt6WG
	hlG4KijH3YvNdicg1t2sJfn5JvVPe2DbzS3vt0QYlgMKElnVcNMXwFEFNrehMBkLO6TJiA/5Csq
	hgjk6W/+EYh3iYyiD96ScWk3Tf1wSJPFFK1x9SALj0cRSHZIKCPTAlarOvpiOUDF2D2U7mGm8TD
	hMHGA1LtBxFmE+21OrIxlbDJoQTGhdUu9uWheJ3AmW9Bm4EGwoxvgAP7Q9D7ZsG+7iHwLOE5YXy
	9J5ALV5wB4XUwwT2O1/naGYYeLliSLBORGoLqV3vNhZz5CQMXKFwbWVjxOAeM934f7m/HwiRcy0
	7rvnmEl1MGqDpQpP7U=
X-Received: by 2002:a05:690c:7:b0:8b5:635b:51e8 with SMTP id 00721157ae682-8b7359da07bmr2765947b3.9.1796764249647;
        Tue, 08 Dec 2026 13:10:49 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736827f58sm1192617b3.44.2026.12.08.13.10.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:10:48 -0800 (PST)
Date: Tue, 08 Dec 2026 16:10:47 -0500
Message-ID: <cover.1796764025.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [RFC PATCH v2 0/3] kho: exclude hugetlb_cma areas from bootmem size
 calculation
To: Mike Rapoport <rppt@kernel.org>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Michal Hocko <mhocko@suse.com>,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>,
    Alexander Graf <graf@amazon.com>,
    kexec@lists.infradead.org,
    Muchun Song <muchun.song@linux.dev>,
    Oscar Salvador <osalvador@suse.de>,
    Frank van der Linden <fvdl@google.com>,
    Tarun Sahu <tarunsahu@google.com>,
    Samiullah Khawaja <skhawaja@google.com>,
    Suseendran Bhaskaran <suseendranb@google.com>,
    Changyuan Lyu <changyuanl@google.com>,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

KHO sizes bootmem from what the kernel has allocated from memblock.
Importantly right now hugetlb_cma areas count towards that. With "kho: fix
bootmem sizing" from linux-next, every GiB of hugetlb_cma adds 2 GiB of
bootmem, which can only be used for movable allocations. In Meta production
the hosts we want KHO on all boot with hugetlb_cma=6G or more, and on such
hosts that is about 12 GiB of bootmem.

Boot time HugeTLB pages has had similar issues until fdd843f2be1a ("kho:
exclude hugetlb memory from scratch size calculation"), and this does
materially the same for hugetlb_cma. Patch 2 adds
memblock_phys_alloc_hugetlb(), which takes an alignment and a range and
returns a physical address, with memblock_alloc_hugetlb() as a wrapper
around it. Patch 3 makes CMA allocate the hugetlb_cma area with it. KHO
already subtracts such memory, so the end result is that the next kernel's
area stays out of bootmem.

Patch 1 is a partial extraction of Suseendran's patch [0] which is needed
by the rest of the series. It is needed because, after a KHO kexec, the
multi-range fallback can build the area over preserved memory, and with
patch 3 more next kernels get to that fallback. The 4G part of his patch
was fixed separately in mm-new [1].

This is based on mm-new for "mm/cma: simplify
cma_declare_contiguous_multi()". The numbers in patch 3 are with the
liveupdate tree's next branch merged in, since they need "kho: fix bootmem
sizing".

v2:

- Fix what patch 3 says about sizing the multi-range fallback's ranges
  (Sashiko)
- Fix the number of retries given in patch 2 (Sashiko)

v1: https://lore.kernel.org/r/cover.1796592593.git.chris@chrisdown.name

[0]: https://lore.kernel.org/r/20261202001946.1226273-2-suseendranb@google.com
[1]: https://lore.kernel.org/r/20261202113910.1412130-1-rppt@kernel.org

Chris Down (2):
  memblock: add memblock_phys_alloc_hugetlb()
  mm/cma: keep hugetlb_cma areas out of KHO bootmem

Suseendran Bhaskaran (1):
  mm/cma: honour memblock flags in multi-range search

 include/linux/memblock.h |  4 +++
 mm/cma.c                 | 59 ++++++++++++++++++++++++--------
 mm/memblock.c            | 72 +++++++++++++++++++++++++++++-----------
 mm/mm_init.h             |  2 ++
 4 files changed, 105 insertions(+), 32 deletions(-)


base-commit: fb7215802075673f30f2aefe28ccf4e0dfcf94d4
-- 
2.56.1

