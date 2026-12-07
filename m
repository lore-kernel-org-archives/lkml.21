Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650694;
	b=HbuqAD5yFO1Xv8Tyls+93wJlVxJPGaRmc8AGt9TM9g+kzqFkjv8mTbRQTY1CR9jwXqC4
	 KLWJ5buWD4ORjuIrdvfEU5hR3ZuMGH5fCykBOBoByH2g5xeCg1bvqEm/VN+/a1w4Mk466
	 TdjZ2Nt36gaOh1HdrUM2xz9ibsDXei1wuk8/81h4h3BGf+qmYzwUidm0B11YP46LAFVR0
	 CcxUCCjXQcLEwtHKY9iXVc7aoN3rs5uwR96TZTEXvaRKRcbPp2ujHTkaXQBO2AWcslaUw
	 o9WfsObQgtlGEqi1c+JLBr3S55zv5lKiGlBT+opgD3REYHOfkuKcRcuPsu8TcGlca9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FgTG3PPnzdV+v5muSc0W617erz4c416c107m4sczl3M=;
	b=s7GnNP01UWm7z3hLa6zyyI4pKWzP4yYR3rd2W2aOhcSIdBpr6vBF/oEnuMZgQrIgdB9U
	 MtqTvFJtWpbpo31HQzga0gojLpC8soYKJxoR+HJhVNFI+JSjgcbQv6+IqL12SmgOQubT+
	 xJEZMRpBmar6ezwkAuW9Semk0wlk6reaZ6jHtlO1EknlYL66NauZuyr9gGE9Z7KsRS/22
	 1oEG4WqdyMpf0YUyV6M1TzlCpXbGKUfQIaxKUb7kRd/Fr0A/hfS+plIewDNLg1XkSDj4h
	 46evnv2NS7lL9VJ4TxZBbZ+CqNai5IN9fp0smjWtKQ6Y6PBGkD+3w1WZ7ezr2XqwEXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=readmodwrite.com;
	spf=none smtp.mailfrom=readmodwrite.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="Un/dXFHe";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C97FD606A33C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:38:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C97FD606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Un/dXFHe
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c84abcb549so2764134f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:38:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1796650691; x=1797255491; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FgTG3PPnzdV+v5muSc0W617erz4c416c107m4sczl3M=;
        b=Un/dXFHe2/hMgshZsQuh269tY/tiLVkckLR9ptAwN2GYZRcSLkx4qwP3EnO2+Q1pwk
         slq3mPqSyUR7VtQ17DeFw2NU0ahG+zHjRHOd9JIS5NcE2we3Jor/6v7tJwF8o+axz5ii
         0h34WQ+d1EB6wvHnCTPwv4EyUEkaSSXB+pwIRUERnCIyvh9DX9URhpG4g35h3gW2dJyH
         kbVUtHixlXkd4tJ1e/LtYUqQ8vvmeaGUDWRMtP4+GE8n9FAiA6xGM0mna1lm/BlERnw+
         LDcqfDAyhEmRH+NAOduhkISLdiiypWJPc666i3ZC4I84QZ8R/RG+kPyQCcktyfNyCxyh
         pGng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650691; x=1797255491;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FgTG3PPnzdV+v5muSc0W617erz4c416c107m4sczl3M=;
        b=VDQXQ8z5fi0Ebf1h7WVutxO+Rcn/caDFLGEjSkKOyH1dzYq/YPBgyOcugCS3631MO3
         IJQV7CL+CjeyxXjKAs207e5WkgEeaYJP4+X+0wOA4rKyn+cppfsN3zMHzc31FTjl2mLH
         Tksh9VqXIHw8Lf++zZ/3e5Q6lPS2mI843IXcHVWFOXETxETzwSvnljEYtYKz9aLE3Lxc
         D9a/FQsZO53rh5ZoCMLII/UwXXt9UsDbdcxY0SWvALkuqMf9jM0Wx+JSNcn/5WvlQ1mu
         JjE2wBlgXSKvTtkjt3bZLmcemBz9C8NxQNqbJVv+mYoJmsOwsbK/U3drxr3G3cyXu/Eb
         xzig==
X-Forwarded-Encrypted: i=1; AL+hErGLUoIZceLMgT0pehj5kZk7VjIhAWdB9W4Z/fUedUdCvL1WBb5Q+ixtcZZzSftX0basGWYf66pmzojGGjo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH33/uT1a0u2q8MJ+SMDBIU5xawyMGakIQYBwLyaEReIMpp1cHu
	FsNUXMlUr01ePJPpsfSYc4acvSsB6jciik3rv54uN7ntdmHZWOP/EUrpZo1ygpISdeo=
X-Gm-Gg: AZFdTZdmJabnV74oc/4kkz8T+rOC2S9xZJUySslIF4A1gesdHvOon2mOLWxlqzHp8xe
	HmoVv8iBuOrATq6tD1NDcWmjZTkQV39JZhaqGEbnpfbDe2hTnBRW4M+Jhryc/hCc+2enw3v2bY1
	Igp1QawyL5jKOYogts2OboNnGtY44bf8gJASPrvnvaC4fXOwi6KeglP3GmmkReT0Gdx/3bE8JM1
	Z/T9o4SUHqUvlqN6NABL6+j0doLuhXTLxeS7y+ghAlVzb7bVhmy7wxr1tathIkfsDTmqQie4N0P
	cZO0qVP5Fr6SAcKPld6nNsg1waaFAHEbj6wrJ2nGk7ZAhtbToHPUfuDvsBof6tsbc6jD++q+1JW
	NYNdGZcD4HSVfg9OFrVdQudgxQKNQM+z7x/8AXgqfzFGYI9h5htsD+30ULENdS0Y3w73I+8us+E
	qEbdpPzVobTuKjtBqSI80RfONJ99TU7gj5KEdlQSySmO3g0jDa9IWh7Cep7KPrSSQV5m0CWQ91S
	s8mG9qo2jQ5AitPAA6BcZCf1eqUWmuGQcORrqZ5CZuvrk9WC55GXVWJdsQ0Tz0T3Rgymc5uzjMO
	RGN9cNmJ4gXSCu/KIIF6MVmh8uGQ8opY
X-Received: by 2002:a05:6000:2083:b0:4a5:b0ea:3f5c with SMTP id ffacd0b85a97d-4d1e263ea53mr22053651f8f.2.1796650690812;
        Mon, 07 Dec 2026 05:38:10 -0800 (PST)
Received: from matt-Precision-5490.. ([2a09:bac6:37a8:294b::41d:3e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm23850474f8f.15.2026.12.07.05.38.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:38:10 -0800 (PST)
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
Subject: [PATCH v5 00/10] stackdepot: store compressed frames in stack records
Date: Mon,  7 Dec 2026 13:37:57 +0000
Message-ID: <20261207133807.3175503-1-matt@readmodwrite.com>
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
 include/linux/stackdepot.h         |  48 ++++--
 lib/Kconfig.debug                  |  16 ++
 lib/stackdepot.c                   | 179 +++++++++++++++++----
 lib/tests/Makefile                 |   1 +
 lib/tests/stackdepot_kunit.c       | 242 +++++++++++++++++++++++++++++
 mm/kmemleak.c                      |   4 +-
 mm/kmsan/kmsan_test.c              |   4 +-
 mm/kmsan/report.c                  |  28 ++--
 mm/page_owner.c                    |   8 +-
 mm/slub.c                          |  12 +-
 scripts/gdb/linux/constants.py.in  |   5 +
 scripts/gdb/linux/stackdepot.py    |  19 ++-
 13 files changed, 498 insertions(+), 75 deletions(-)
 create mode 100644 lib/tests/stackdepot_kunit.c

-- 
2.43.0

