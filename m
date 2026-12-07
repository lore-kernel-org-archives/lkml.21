Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657774;
	b=00RPEx7l0ppp/4ZULlPLnmI7dGGIlmrPd5IIIS2grbhYxW68uTcmRcRLnyCR0xnwTfI7
	 zsxmXiMcwRu65PQZmmtRXFJ4Lb/+edv6IQXrhxgX4UpEWuU+bo8cl1NvX2lRbcjE90k0X
	 nlncYYvuoWSg4qan3yMzkF4S6euimZjtVxo2SHCx8+cUnOzdySut4bMw6V8iGD6De1j8A
	 NUPDRqqli639jkuYNOjQjnVS+H7ar/4P/7NVEJHjbuTH8FJ4pbi5wIL/7x4rYTTzfo6Ur
	 t3JkFLeKArBPVcWf1VS4iGM48nrikWgW4BiCCzA7ezVwLFPg1Mh9AEpgVxLkYjpPJBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=fJQ3ja8X7GUkbxhVaAE5IfeM7V3hWmrj0Bg01xuHrt8=;
	b=5UA7FYaVa3Gbycb1R5pGnM2kn+6hyqbZiKLeabFpD2w5bc+7Jw35tc2otjNJaYUsC+4c
	 1Zkzbc1voVTDhHqPZimOOYyEOVdK1BmOlaWrgl7lEe32e6sMHE9x3zZt6uG8K3aKYuTKx
	 eyufzlcvRjfeLh6hw/MwSDb8ZDhBp9jFJgowUqPU57Y2m8Lkxdnkn+wwLwkCNj1M0RkuA
	 98vkHpHo+ZYRwi5QxNKxFAzupbSpi4kaXGAM2vO7nFvD5tWicUdNTpIyQObha4a8bkcm0
	 HC21xbt6g3J74JkpdvHmbTN8vX2/KiMBwPOLlsoDmKGLuxUeIo1VPJrMKukEhsRJrGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lists.scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b="m/Z/aG++";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B16D2606A681
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:36:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B16D2606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lists.scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=m/Z/aG++
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso3602876f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:36:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796657771; x=1797262571; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fJQ3ja8X7GUkbxhVaAE5IfeM7V3hWmrj0Bg01xuHrt8=;
        b=m/Z/aG++pI+ZCRc1P+70SwXlvN+CYiPXJsiCb8EmLory5ld63HnvEuYIfOysqzQYNC
         OMJGyvCfs65166i4TEHxEzpx9//AfdbBcDWqLOcE+oQeL7g1ZY9uxaRwMgXC/ldAuLD4
         +RzFAaLCEYlVtViTSX98n2l4Q2eYaeYn5am9gR9tn4QsTNrSJY4Ymy7xdKMQBzhgDFm7
         RlMSQ+E6K5pZrUkCAk6RZo++nwq4m438EQk76BvywnUPZ7lo3jw8vg2fyLybsc+sgEWI
         VcusmwvEgHNQt7gWsjaNO53xuVLaIwMnHnQ+C8zgZ2i665oopGyoMJWY8LNs5EhNmXhX
         Q4hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657771; x=1797262571;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fJQ3ja8X7GUkbxhVaAE5IfeM7V3hWmrj0Bg01xuHrt8=;
        b=tVxhAOeiyXruJ2nu/K/FrtiG+fYiRQKgV41ZQUf/mEnbgQpLL/lMOiQ12Yr3vJmjGl
         2IrBJ55SHGoqdfC/nL+EJmfQgYmHHR193htURgrA8cuTJOPi0GsKx9yuJzG3ZMI7F7ju
         sKaJj6kHipl4GK3RrPTELDkXY2VMepuBxwQZ0IP/zFEa+ms8uZwF402r6FnFwmQ0Hs65
         1V/xXqEWMSg/rLIgtDswOif4P5CEQi7ed6L+8EnjVF/EmzoxGBblRRbpB6NSmjK9nu3l
         kC7SNZ1GKYhXOgF8ieFp84O/OpXropSymUU2bucIZFAgLnXwKPWSjlSTUpA7NM+WbHRL
         nmyA==
X-Forwarded-Encrypted: i=1; AL+hErE4IkE9rCpSpT0LyALv4k3BvE1ZTrisQl2Zvoc5Ey4dqO9pcuj2TF90BnwJ4WVHPbrsXoBn4UOleaxKyb8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/gzDjFiVYygfWPm9tf+drtmEMQxovqECiClybMJFMJIBl1ryXH
	5Yg2eYxwbxjOtFnLhycMBk2pqanlowPFMlURm+ARy7K6YgzKQQH7tGJLx+Dz0bbM7HU=
X-Gm-Gg: AZFdTZdBH/hpkXkwvnIZRNoC7TQHhLUeLh+TFUgHyof3x+p5CsmXUbPFWn+9CE0gM2z
	z4ZClWn/csZtpHI7drUs9f0nSSmeuHzBFcyHzBRBaZ7RvlUkkt82AUftatl8mReC7KLBnQlLVDY
	02c4r3m/woa3HqiD8zzq61G7oKBG445TmVsYxuEGTGu7rZhSftVfMSRFK475MsEv2bw8mYjNVMU
	tRq/sfJ1pY2KV9MUw3x/S2FBZJhlblk2di/QanlDPZlbcW5z1Us7wVY94T4X7XcgNaE1197ZTZg
	2i53DSz5k94+WHHWMQANHM7mAED1iGySpdHV7dPeKdDcPZQMD1aQ43cJT3H4vzCXG+kR0kBpANQ
	217EvkE9fHABdDjOiXBJEB2HwLZLywDfrb1zF6A9J+WBvfIfxX1/jTg68VppXJ1V6nUyZ6nYDAv
	U9dZLlH4vbAsFYEF/RWVaTizxxU5niHmuexHIhqN+nIiyDTb/24eAlTyrF+8RbVnrohXBMGSrsk
	EUk4iXFOlm38OkKaKWKNL5oLSJHuNJdOROsxZs8BliNMILQglVeNs+6vIK8P8/cZJ3UGuvM5/ge
	RVrkVExy2NcaRAURHdHLGt0mBIWIZgZMkZb1WgpummkKCxEmNH4WvWLzhd/kI8LU
X-Received: by 2002:a05:600c:1d15:b0:4bb:875b:3d91 with SMTP id 5b1f17b1804b1-4bbeb8d0a28mr228434075e9.30.1796657771093;
        Mon, 07 Dec 2026 07:36:11 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac6:3a92:194b::285:8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17ee1fbsm127814355e9.4.2026.12.07.07.36.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:36:10 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
Subject: [PATCH v2 0/2] kho: allow disabling at runtime
Date: Mon, 07 Dec 2026 17:35:50 +0200
Message-Id: <20261207-kho-runtime-disable-v2-0-6cd810c34767@scylladb.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf+1AHEUhVyldpGbUoW0siRVBv
 LvgO8A7UDSbFng6kHWzYkuCJ6kIwxzSpGwRniBOulpcz+954fxPq32Vo5Xw+ijX0gZtmhA716M
 i/LKOtt/r43meF2LQQwVlAAAA
X-Change-ID: 20261207-kho-runtime-disable-124ae33ad607
To: linux-mm@kvack.org, kexec@lists.infradead.org, 
 Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: David Hildenbrand <david@kernel.org>, 
 Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Avi Kivity <avi@scylladb.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796657768; l=1853;
 i=avi@scylladb.com; s=20261207; h=from:subject:message-id;
 bh=Xm4TQ0wNqxpkn0hjXsejxaPEVdJONCZ9yY6DuEdTOBo=;
 b=QyPt1PGZOoDFXa70If/JEbKQ8ONT+W8CxJxMKS4HS5shW6D8ZdEuHy+VKEefrcoPYwhuu/2At
 ZnY9vPQD00MAMAhvXH/5YH2YzgeIaHerT/LkwLFloQ4gv37Xx0f95gp
X-Developer-Key: i=avi@scylladb.com; a=ed25519;
 pk=2K+yhJKeAwIimoqtYsyAFF0oL6AXRvX+aWeqM6IjA8g=

KHO requires a bunch of memory to be migrateable. This conflicts with
applications that preallocate and mlock the majority of system memory;
they may start, but any reserve they leave for the kernel will be
shared with this reserved movable memory, and OOM will not be far away.

Since distributions are moving to default KHO to enabled, add a way
to back off without resorting to a lengthy system restart.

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

 Documentation/ABI/testing/sysfs-kernel-kho      |  13 +++
 Documentation/admin-guide/kernel-parameters.txt |   2 +
 MAINTAINERS                                     |   1 +
 kernel/liveupdate/kexec_handover.c              | 144 +++++++++++++++++++++++-
 kernel/liveupdate/kexec_handover_debugfs.c      |   8 +-
 mm/memory_hotplug.c                             |   9 +-
 mm/mm_init.h                                    |   1 +
 mm/page_alloc.c                                 |  85 ++++++++++++++
 8 files changed, 254 insertions(+), 9 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261207-kho-runtime-disable-124ae33ad607

Best regards,
-- 
Avi Kivity <avi@scylladb.com>

