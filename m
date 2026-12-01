Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140812;
	b=UnUSZ/Ut60Ior6yW/Ey/eWxXrxW+I9VNyQQvo0gdZt01rQH+Iqu2jZv2BlwK4S1ptGTY
	 Zs4Kz6YJlrkTQhh/dbUry94gkacCuuR7NXO6bM1abxz+7by68B0FhbfFl8WSSdF8/Nqt/
	 btV4Odec9BUioHCffu+9tYpY89n7LTircO1RtWrSz1403S8ilNcD8z1vZFeOaROSKpsrw
	 zYvlyQBVVQHTkmxJWp64YJLdh41Cd4pwbEyMrsANF18bAXPFgfUCFQX71scgW+pOkufZx
	 EgAqLx8njsismXUfBKe26lAq4OY5g/GZRGDTubCvEn83mZOnCjwYGGw8yRngYiD08+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=98i5ZSvV1IS/W4X+et9jOgNZdLmvy708F8UROIXqpgE=;
	b=noNw+CsEI0x/xsQZ+RigoXu5bfVKNln2tL2DhVpFgqGUC7CSqyYSZA4s0+gS9DMjoBfv
	 fteQflJZ0/KagkCfPD6QUtc27T9YtJtbNyJA/t95j0byn4tmBgIEoL5wIpk0XPzIoIOnG
	 g0eB1a82gIiHLcCnG+Skx7yK1xh6lPGBLa65AthBL9B4BMCfMdvPFK87l3zlHHjFfKQjq
	 3gnkpJ2gXGzh+YGEUgk+FtUIX0iq2RYd9d+Baxflj0AbhLebdjYNESObeY74Q7MWomxuD
	 GlhK4Sig2HsbjHTOTiXvaj8d3vwQlvpJDksfuHPoMSKhCbSyMOmgTsNRMTFN13bmtOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nqiHBEPS;
	arc=none smtp.remote-ip=209.85.218.70
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5F6D606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5F6D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nqiHBEPS
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c50e035a2d5so1104518966b.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796140810; x=1796745610; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=98i5ZSvV1IS/W4X+et9jOgNZdLmvy708F8UROIXqpgE=;
        b=nqiHBEPSB0X11+0GhvA4g5rfuc1K+BeAeMSb536pazTWUbtA35NxgpuJiYrhRpIegw
         cO04YX6PXWtnbKf1aDDWVxdIffPHs5d91SALcEJEf93AdgRDwCSByl9l6lRCrXUx/uOI
         CcinsR2GZxaovM5YyQ5uYsQjokoyxP0OnoCGK9TcyClvxw0bL6UjNlsfn1KPRAYybDDL
         8aKcG5JQnws1SWxux87XjZhfMiIR5hWPdGAHGivgklzSGT5Sd67z6XrdWPz++44C6yZw
         4mfuiGe3yfEM+jIz+uRl3ygq0acx3fH5D91MclVVQkP4A3tATCjScSAaUZeEkOaRtk+1
         xULw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140810; x=1796745610;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=98i5ZSvV1IS/W4X+et9jOgNZdLmvy708F8UROIXqpgE=;
        b=x0/UGW8rfEsKlDR7suqCpgK2Lw0QnW83wIGZZ1tYNQ98ILmM2DFKq0sW9IQWmIzVuJ
         d6HivvXstfqDjlqDRIM5iz3vW5mVjc3Yxi2L7q34BoBYfdwm1uxFWapoM6aQKTsg553O
         Lkvq3irZSfwemcROLYLbZ6GMJRvzvf7IzM7LAh1o0RmzVyhS+zuoI55PelBla4NNka/m
         b8Yz4FFZyeesjLR9UqEt3ZaWni5diqefHVP7OVQSrM0erhkDib25fWnOHCtO11XW8R0l
         8g9J8clnNg2Jvvb1v3omR+Qb/X+E/92l8Ec4GGc2bnppbcxYMqJXz1hxtbPAqpk2ccK1
         D8zg==
X-Forwarded-Encrypted: i=1; AL+hErFLBfZxSsKw3L9FeIeiBvDDkK5n3cPLrPIrBxJCi9yTMG06EMHeTcAD4M2UXNmngR/NXclFNoy+Qf5J2sM=@vger.kernel.org
X-Gm-Message-State: APuU4Z92bvWSN6AdgabacFk0w1VTVWcRwFI+uSxI8goQBWDVZ15iIF3F
	IRTjvjWzE0XIjuA6nTqa9LfW+dabI1f1xBavCmxzde0Xe7f78eoG4cDxX7HuNUVkhIJDCG6A13r
	CFw==
X-Received: from ejcv12.prod.google.com ([2002:a17:906:380c:b0:c2e:47e0:7d67])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:1b0b:b0:c51:e06a:4744
 with SMTP id a640c23a62f3a-c51e06a478emr1120137866b.7.1796140809847; Tue, 01
 Dec 2026 08:00:09 -0800 (PST)
Date: Tue, 01 Dec 2026 16:59:34 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAObuDmsC/0WM0Q6CIBhGX8VxHRugIPkqzYsf/DFWiIG5Nue7R
 7nV1bfzbedsJGPymElXbSTh6rOPUwF+qoi9wjQi9UNhIphQnIuW3iDDROfocywDI2ZqXWO0tKZ
 ljSJFnBM6//pGL/3BCR/P0l6O85/uql+4KDRgmGO804QZwnxHiiAVN4BKoetW/qkbyEhtDMEvX TUIlG5o6po1grGzaIezsJI5B9oY1OVsZe20Jv2+vwEn/hEZ7AAAAA==
X-Change-Id: 20261127-kasan-poison-pages-cf4b85cb7046
X-Mailer: b4 0.14.3
Message-ID: <20261201-kasan-poison-pages-v1-0-6b262a1e4c2f@google.com>
Subject: [PATCH 0/4] kasan: introduce page-granularity poisoning API
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>, Alexander Potapenko <glider@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Jeff Xu <jeffxu@chromium.org>, kasan-dev@googlegroups.com, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

(Based on mm-unstable at commit d2e5fd433042, with [1] cherry-picked)

This series aims to improve the performance of KASAN_HW_TAGS by taking
advantage of page-granularity tagging routines which arm64 must support
to service userspace MTE. It introduces the kasan_[un]poison_pages() API
analogous to the existing kasan_[un]poison() but which operates on page
aligned ranges, a common use-case in KASAN.

As *_pages() calls are backed by the pre-existing poisoning API when not
supported by the architecture (or outside of HW_TAGS), no functional
changes are expected outside of HW_TAGS+arm64 i.e. MTE.

For now, this series adds all of the necessary piping to enable KASAN to
use the MTE page tagging routines, but does not yet connect the two, as
the routines are being simultaneously introduce [2] and optimized [3] on
the arm64 side. A later commit will bridge this gap.

To motivate this change, here are the speedups I measure (see [3] for
methodology) when comparing tagging (and clearing) one warm page with
the optimized page tagging routines, compared to hw_set_mem_tag_range():

 (cache=3Dwarm)    kasan_poison*(init=3Dfalse)    kasan_poison*(init=3Dtrue=
)
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
[SoC:CPU]Model      DZP=3D0         DZP=3D1         DZP=3D0         DZP=3D1
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
[G3:3]A510       1.17-1.22x      1.33x         1.14x          1.33x
[G4:3]A520         1.16x         1.58x         1.15x          1.40x
[G5:1]A520       1.12-1.15x    1.21-1.22x    1.08-1.13x     1.36-1.37x
[G3:7]A715       1.25-1.28x      4.17x       1.22-1.37x       4.17x
[G4:6]A720       1.29-1.37x      4.32x       1.36-1.57x       4.32x
[G5:4]A725       1.33-1.52x    4.27-4.31x    1.42-1.56x     4.26-4.30x
[G5:6]A725       1.42-1.57x    4.21-4.27x    1.43-1.49x     4.22-4.26x
[G6:1]C1-Pro     1.14-1.22x    3.63-3.93x    1.14-1.21x     3.79-3.95x
[G6:5]C1-Pro     1.21-1.24x    3.89-3.91x    1.13-1.20x     3.90-3.91x
[G3:8]X3         1.23-1.24x    4.20-4.25x    1.24-1.25x     4.20-4.22x
[G4:7]X4         1.26-1.30x      4.25x       1.36-1.37x       7.74x
[G5:7]X4         1.27-1.32x    4.23-4.25x    1.36-1.37x     7.73-7.74x
[G6:6]C1-Ultra   1.49-1.50x     26.66x       1.49-1.59x    26.65-26.66x
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

As the page function are out-of-line (a branch being likely negligible
when poisoning a page or more), this also has the added side-effect of
shrinking the callers. Using bloat-o-meter on defconfig + KASAN_HW_TAGS:

  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
         Function                        Clang 21          GCC 15
  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
  __kasan_poison_pages                 204->104 -49%    252->128  -49%
  __kasan_poison_slab                  304->208 -32%    348->196  -44%
  __kasan_mempool_poison_pages         368->264 -28%    432->336  -22%
  __kasan_mempool_poison_object        368->380  +3%    616->512  -17%
  unpoison_page_alloc                  332->280 -16%    416->280  -33%
  __kasan_unpoison_vmalloc             772->920 +19%    916->1016 +11%
  __kasan_unpoison_new_object                    +0%    156->172  +10%
  __kasan_mempool_unpoison_object              =3D +0%    680->688   +1%
  kasan_poison                           (inlined)              -
  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

and unpoison_page_alloc gets inlined into __kasan_mempool_unpoison_pages
by Clang. The increase in *_vmalloc() is the result of the last commit
of this series, which adds a "fast path" for page-aligned allocations.

[1]: https://lore.kernel.org/linux-mm/20261201-fix-mempool-resample-v1-1-79=
bdf0278f68@google.com
[2]: https://lore.kernel.org/linux-arm-kernel/20261201-mte-page-api-v1-0-5e=
38d19462ea@google.com
[3]: https://lore.kernel.org/linux-arm-kernel/20261201-mte-page-optim-v1-0-=
322b9e4096c7@google.com

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
Pierre-Cl=C3=A9ment Tosi (4):
      kasan: rename kasan_[un]poison_pages() as hooks
      kasan: add page-granularity (un)poison helpers
      kasan: factor out __kasan_unpoison_vmalloc redzone
      kasan: unpoison vmalloc with page-granularity

 include/linux/kasan.h | 24 +++++++++++-----------
 mm/kasan/common.c     | 27 +++++++++++++------------
 mm/kasan/hw_tags.c    | 38 +++++++++++++++++++++++++---------
 mm/kasan/kasan.h      | 56 +++++++++++++++++++++++++++++++++++++++++++++++=
++++
 mm/page_alloc.c       |  6 +++---
 5 files changed, 113 insertions(+), 38 deletions(-)
---
base-commit: d2e5fd43304200927d92c50ffa8bbe8420753f88
change-id: 20261127-kasan-poison-pages-cf4b85cb7046
prerequisite-change-id: 20261127-fix-mempool-resample-ea561bae66ef:v1
prerequisite-patch-id: 8a69d42122d2f974d453d4c71dca7859b4a41c7c

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>

