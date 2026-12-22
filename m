Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956696;
	b=XJerNQTgQPDxfvwf/ST2ZkrFSXe58BCNGkRcS8MCXY2UTPFbWsx7B59LqBB7jGMZe7lg
	 nUFmN3Od58y+LeG2y5gPhVMX2H2ROPw1kdvCszqvwVKEyXpJ/TYfNPJt0mqc9hmHfuE/E
	 gBx0jamPK8NR4vfAk6GVj4RYvxjCo/N1Fz3Q+64+9XfkD7S8uCkUJLx2oYEiOAkW/P4xe
	 MejSprCUPSuoWDyzGuyJQEnxw14oBLoLx/DD1hVAWzxHKTi5cxPIZU0gnE+QOHdOHf0fc
	 OvkBk7S1MnonP5oK1tE/8l3aeTwQc1wtsOQd4ZuOkOnxhmjPAaqtpuqXnhZDo0o3nuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p6w9knx2GsfbsDVel7SVxNRE9mqkJgfTUeVz1rUfEQw=;
	b=IeRMJSCC1QTQ+Y9PseomDMp+7mn0RuYAYDd808FeQcvB+Ebl0ohb9opEHwisldRS9rqL
	 dNVEFJ0znOG0O9RKh0SDSE1kyqZiPGZaPWpK6XrtJYEWMWjGNSBEpAiNkt6G7BenNRRsv
	 sVTQJv0sny35QcKkIeC4/L1dXKj4483Z8tduhld0ClSEpd49JNtwT5l8ceBU9IMfXPFsi
	 c3IxStlFWkdP+mYhnlJ9P1p+N6rOjwDU4M2WLqE5eIyUE5N5KeSrOCxnW0roU35J+juwq
	 Kw1QqJlQ31LQTfB/OMzeQC2Z7AqF+7RfMLgPMFreM8h1/qZwQQDotXXn7dGT0sFrWLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=readmodwrite.com;
	spf=none smtp.mailfrom=readmodwrite.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=By5hASyG;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1394606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1394606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=By5hASyG
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso905711f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:24:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797956694; x=1798561494; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p6w9knx2GsfbsDVel7SVxNRE9mqkJgfTUeVz1rUfEQw=;
        b=By5hASyGEVGgeXkdfOoP+Iu7HXKo1de5JvqXfo5WT7E1gwtfbub+Q6zZ8AU64l8fku
         /Kw/NqyILLDly2ykvQQM942T7J+r3/PLZoAKt5yLMbYrQwywaf8XW77WFiZLl3d8UuYc
         1PYH4ER1wn8H+nMu12gg9dY0vaqpaSOP9kPTFirP1CGawo7bvIl/Wi97LgjdNoAw/UxX
         qR8mwRE+DqMV4z9City/Jchu/vjVk+ZaoQQP19k+07XfqvXEXh2xSjq5hhsZMWt+veeA
         IR7PMtuJ8DILrJrbKTGLiIZ1cJLgSWMRoagWpEOYr+Op6Y+JIz7dicAmmYSsb2ymbS8h
         Hmqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956694; x=1798561494;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p6w9knx2GsfbsDVel7SVxNRE9mqkJgfTUeVz1rUfEQw=;
        b=2VM9e7VqBHEB4OUBXLFX5ePNJueRvhx50gwxIvpNtk6Q8xrUE3A30U6TUPxYeX+GEA
         VYT8LxlfPG5Y84vFXVCyP4QJ20Fhe1OAh2xzr7KWrd5KYoCE4j0mpUDrwsd+nm5IH5Jn
         +EiSdOqlY7bWLwY4jph1jzwaDwsTzOpV4dnhnRdj23GYEdYS9kN1w7Xoiao07wH5NJgv
         t0I/rZCyWjt4TIisFa9lF1oiX6mu+tmzbCqDVWfTR8faUXjpWB4yEIvNI16faOEneRMf
         PNAvZXiwdxrYD/NV3BNxkOFTnLvqpO1QETURjPuAI9MHvvlvRUc/PjtDRJUXHAgcqUW7
         7XFA==
X-Forwarded-Encrypted: i=1; AL+hErFLtlJ4/v1BuJlu8y+i4gWfX6XxSUdgKnlgUOZ7GRLoS+x8n9JDeEMur22j4IGE2jdA4s7kGAW6FyPWI7w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHn/M4Pin3vHS1dGey8iO3wJfURpFjslXaDXVjisQCfiUMge2wq
	39IXVrU0CeZgKn9izcy5bBizCfbYnogFA2hqFgLvt/uOr1vOo1uG9A3upboaKIfUCAE=
X-Gm-Gg: AZFdTZe6EqFlpcG9kGC32ryM7mfpOX9mXFi/BjCfO6yOnNntjv3lfroWk9TgBZMU2j6
	t0h2Lcyhvad1bvb5l+HRgpd/DVTgwAhEunb+9Ar5QS6rUQxEfmU/PpdunE+XkW9mVxmZNq2n2jf
	0JnOG/PEjNKz4AuCJgb9OuPqx2+34aF12wu3LUagIWcRqF9M5iW1sGXmF447ggS7kBmhIvgnSKE
	7ZTn3PIp656L2PAjssrkj3+KyfFY8JZ2OnzWSf5zfs5zda94V7hrLSQQyaoQUZknvmHmcmY62M/
	+Z0ikrq11FdLIPC390HdePIG9sJBnTVx7x7BMdMaDE8VDlu+X6OMJjPvGHHeD7qxVnmG7Yr9HSN
	R42IbHJWhc/AN/py6j3vNLSJY1oJVDJYfytEL9VFKpiZ2vzQp57It2JsyiStOtfPwyL1z7ZvHeh
	n1TNI2pAEIg4cNfpA6QZru/MFHHFxpHi1AcxYj3/ZiqlShphe0m4bFCTrqV0P/mjmTynv7TnFQm
	ycpX1amNdVAnEAKzofnzzS++j8OVBdFIgAO1A8D/okSoAHRvQCoHYwGjGCmNcaBBkTeJPMupPnt
	vEVqFU3aqe+fi5uUmdhv/GdpkArUIVkVBH3qSmrx4oYrjct10wTfEtB4W1tLcK9l9MtkcgdX0Gp
	Z0g==
X-Received: by 2002:a5d:584f:0:b0:4ef:f799:ceac with SMTP id ffacd0b85a97d-4f00dc011c8mr5162509f8f.32.1797956693814;
        Tue, 22 Dec 2026 08:24:53 -0800 (PST)
Received: from mfleming-Dell-Pro-Max-14-Premium-MA14250.. ([2a09:bac6:37aa:278::3f:cf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm14470322f8f.42.2026.12.22.08.24.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:24:53 -0800 (PST)
From: Matt Fleming <matt@readmodwrite.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Marco Elver <elver@google.com>
Cc: Alexander Potapenko <glider@google.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Oscar Salvador <osalvador@suse.de>,
	Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Jani Nikula <jani.nikula@intel.com>,
	Jan Kiszka <jan.kiszka@siemens.com>,
	Kieran Bingham <kbingham@kernel.org>,
	Omar Sandoval <osandov@osandov.com>,
	Caleb Kan <calebkan1106@gmail.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kasan-dev@googlegroups.com,
	dri-devel@lists.freedesktop.org,
	kernel-team@cloudflare.com
Subject: [PATCH v6 00/10] stackdepot: store compressed frames in stack records
Date: Tue, 22 Dec 2026 16:24:41 +0000
Message-ID: <20261222162451.986282-1-matt@readmodwrite.com>
X-Mailer: git-send-email 2.43.0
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

From: Matt Fleming <mfleming@cloudflare.com>

Hi,

Cloudflare runs KASAN on pre-production servers, and on some of them
stack depot keeps running out of pools even with stack_depot_max_pools
raised to 65,536. Once the depot is full, new persistent traces get no
handle and later KASAN reports lose the allocation and free history.

v2 of this series tackled that with a trie that shares common frame
prefixes. Marco asked how much of the saving came from compressed frames
alone [1]. It turns out we can get a decent saving with just frame
compression and none of the trie complexity.

When every frame of a persistent record is within +/-2 GiB of _stext,
the record stores 32-bit offsets from _stext instead of unsigned longs.
Evictable records are always allocated at maximum size, so they stay
uncompressed.

On our production KASAN hosts this reduced stack depot pools per 1000
stacks by 41.5% on x86-64 and 27.1% on arm64. arm64 saves less because
we run a lot of BPF programs, and their code lives outside the +/-2 GiB
range around _stext that can be compressed.

Compressed records aren't contiguous unsigned long arrays, so callers
can no longer borrow stack depot's storage. Patch 1 fixes an existing
bug in DRM code the series touches. Patches 2-8 move every
stack_depot_fetch() user to stack_depot_fetch_into() or the print
helpers and then remove stack_depot_fetch(). Patch 9 stores compressed
frames, and patch 10 teaches the GDB helper to decode them. Debuggers
outside the tree that read stack_record->entries directly, such as
drgn's stack_depot_fetch() helper, will need to check
STACK_RECORD_COMPRESSED.

Changes in v6:
- KUnit: skip the tests when stack depot is disabled, for example with
  stack_depot_disable=on (sashiko, Alexander).
  stack_depot_disabled is no longer static so the tests can check it.
- KUnit: truncate the stack_depot_snprint() output at half its length
  and check that it was truncated, so truncation is tested on every
  configuration (sashiko).
- KUnit: use fake frames below _stext so filter_irq_stacks() cannot
  mistake one for IRQ entry text and shorten the trace (sashiko).
- kmsan: pass the buffer size to kmsan_print_origin_with_buf()
  (Alexander).
- Call kmsan_unpoison_memory() once before the loop in
  stack_depot_print() and stack_depot_snprint() (Alexander).
- Add Alexander's Reviewed-by to patches 1, 2, 4, 8 and 9, and
  Catalin's Acked-by to patch 3.
- Rebase onto v7.4-rc7.

Changes in v5:
- Drop the per-architecture hooks and store frames as signed 32-bit
  offsets from _stext on all 64-bit kernels (Andrew). This compresses
  the same frames on x86-64 and arm64, and extends compression to other
  64-bit architectures, including UML.
- The GDB helper decodes frames with a single _stext-relative decoder.
- stack_depot_fetch_into() now WARNs if the caller's buffer is smaller
  than the stored trace, instead of silently returning 0.
- New patch 1 zeroes the DRM contended lock backtrace buffer, which
  printed uninitialized memory when the stack depot save failed.
- Rebase onto v7.4-rc4.

Changes in v4:
- Write *frame in the generic arch_stack_depot_frame_decompress() stub
  so callers never use an uninitialized value (sashiko).
- Use the address of _text in the GDB helper rather than relying on its
  debug info type (sashiko).
- Rebase onto v7.4-rc3.

Changes in v3:
- Drop the trie backend, the stackdepot.trie_enabled boot parameter and
  the trie KUnit tests.
- Drop STACK_DEPOT_FLAG_COUNTABLE. page_owner reads traces with
  stack_depot_fetch_into() instead.
- Remove stack_depot_fetch() now that it has no users.
- stack_depot_print() and stack_depot_snprint() decompress one frame at
  a time instead of copying 16-frame chunks.
- Store compressed frames directly in hash records, using the u16 size
  and u16 flags header layout from v2's COUNTABLE patch.
- The GDB helper decodes compressed frames instead of rejecting trie
  handles.
- v2's patch 1 landed as 8f56ea8e0706 ("stackdepot: stop preallocating
  after the final pool").

Thanks to Caleb, who wrote v1 and v2.

[1] https://lore.kernel.org/all/CANpmjNMP=NdD8ZE9rPwikUBcLwc8V=J648X05YGPn41yAZ5hmw@mail.gmail.com/

v1: https://lore.kernel.org/all/20260817-stackdepot-trie-v1-0-53870ca1651b@cloudflare.com/
v2: https://lore.kernel.org/all/20260908-stackdepot-trie-v2-0-1996d5cef732@cloudflare.com/
v3: https://lore.kernel.org/all/20261113185702.1332171-1-matt@readmodwrite.com/
v4: https://lore.kernel.org/all/20261119153143.4099483-1-matt@readmodwrite.com/
v5: https://lore.kernel.org/all/20261207133807.3175503-1-matt@readmodwrite.com/


Caleb Kan (5):
  stackdepot: add caller-owned stack trace fetching
  mm/kmemleak: use stack_depot_fetch_into() for leak reports
  kmsan: use stack_depot_fetch_into() for origin reports
  mm/slub: use stack_depot_fetch_into() for owner tracking
  drm/locking: print deadlock backtraces with stack_depot_snprint()

Matt Fleming (5):
  drm/locking: Zero the contended lock backtrace buffer
  mm/page_owner: Read stack traces with stack_depot_fetch_into()
  stackdepot: Remove stack_depot_fetch()
  stackdepot: Store compressed frames in stack records
  scripts/gdb: Decode compressed stack depot frames

 drivers/gpu/drm/drm_modeset_lock.c |   7 +-
 include/linux/stackdepot.h         |  51 ++++--
 lib/Kconfig.debug                  |  16 ++
 lib/stackdepot.c                   | 181 +++++++++++++++++----
 lib/tests/Makefile                 |   1 +
 lib/tests/stackdepot_kunit.c       | 249 +++++++++++++++++++++++++++++
 mm/kmemleak.c                      |   4 +-
 mm/kmsan/kmsan_test.c              |   4 +-
 mm/kmsan/report.c                  |  29 ++--
 mm/page_owner.c                    |   8 +-
 mm/slub.c                          |  12 +-
 scripts/gdb/linux/constants.py.in  |   5 +
 scripts/gdb/linux/stackdepot.py    |  19 ++-
 13 files changed, 510 insertions(+), 76 deletions(-)
 create mode 100644 lib/tests/stackdepot_kunit.c

-- 
2.43.0

