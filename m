Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798019048;
	b=PjoS9By5iwuTzwW3MMVpO/dXDMVgF1cPrKyflog1JoTcBjiJmJS8v2fYnFhCtQaLwwDH
	 c2gnJG19/Mb8+0G1/kTPI7SX1JdyrivQ/GFXlPZi1SrvTnPn9nIIyElkGcvAc/s9qv4YK
	 3iBrLrVyDsa7MMLXDYORL7dq53IRceixWDn19f+KeuPAIHETWZzW3KoOiCeDwqos+tpXQ
	 GI9ortxeAqNJC6rAX+4T5oVknLndHlYBcKm3wd/9JKizGtgcyrUXKSpQ+jUHuViqGnmct
	 0CAXj8+IPx34nQ6cC9sHtXC2+3nhXwkOQIZ8dFdYgpvGE/JYP2QOyN6vvPeXGru1VTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019048;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=x2Z/8snw51iqYJsoUnG6Lf//e6OUt0XF3C6p4DeAQ7o=;
	b=x0rboEmbKTBjL/pN01n31vmilFCSdb2z0v2Lsa+fm6UrEjZcsLp5Uf7aRHG5Iwf4TKe0
	 a+RR4B6tDVTjysz5Q9WKMOwpYuF0MTsSo7Hg60N9mdKiicztxdvfnddsSeFSu4BaBw2rT
	 tTDL99qr3UqPdSpQsAfqH3c7fpQ4H3yK6c8dzThz+oYViPLXesZwsVpMIbkHkTO6nfTeF
	 B0GB7mpX65G3s0L4/Ya6XMOyKcdWM268l+KER0tLi3O5/rEmpY4FH2zAXuDBU2DnMiP+x
	 9ZbY4zq8CoVj/KpYvDM/Gsikg5wog5N85vNgwUwAObKWcEMqlUrYjVlSYOGfFibS3kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NMiuYImh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B593606A334
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:44:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NMiuYImh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B6CC1F000E7
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:44:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798019048;
	bh=x2Z/8snw51iqYJsoUnG6Lf//e6OUt0XF3C6p4DeAQ7o=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=NMiuYImhBeTs54HQ+6RaF9qIMDnjK8d+QFM2XBGunIJ9XRfp4O/Cw3gVGsgI2foo2
	 DoCsrRmXM0tGDHiqVV9L92A9RunrOo4yaaOC2yBIC6smz+r6IQKNBVTLpxbTsw8vHg
	 fe2ohb2nbc/o+KHZvHhpzCGKLiYg9E+RNivO6I23KDv37gGLtacrtc+T/XJ6QQVcyu
	 l3BGNQI80qeLSIy+9T7hl5kO8bI8qJx9vS5oFcPZotqa++Z0oZ3AHiz+HenKY2HdWh
	 LTfT3Xs1EUqtv2U39QcgrndSrSZ7P4UZBzHoyYmsF+VC7+GYph/9Z7fhuunglqrWc7
	 v6Evhrp7nK+Lg==
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94c9138f7edso188085585a.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 01:44:08 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHy64bl8AjJMNoecpWl0Isk9G3weJSqmlulPMw8rnhcVVdis5F64GxNSxbpEH0qQsxEWeYYU5tozcS28Qs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvBwbGgbscDV4hUpN89QPGzZCwTTeElNU6mUBWEIbY2VwZTddQ
	zR6daUzQxYG5Igrnx9BygothaaVzI9P6k4jiSyffJXKZcoZBA1lPce6CP8KGjPAl+ACLuRQmXck
	8fX25pc5A7qbsgMVG7S8pQOqcuNFeXQk=
X-Received: by 2002:a05:620a:410f:b0:94a:cd97:52d4 with SMTP id
 af79cd13be357-9562b2686afmr838708285a.20.1798019047380; Wed, 23 Dec 2026
 01:44:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223085442.2106710-1-ruanjinjie@huawei.com> <20261223085442.2106710-3-ruanjinjie@huawei.com>
In-Reply-To: <20261223085442.2106710-3-ruanjinjie@huawei.com>
From: Barry Song <baohua@kernel.org>
Date: Wed, 23 Dec 2026 17:43:56 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yHTNC0RYsHid1sUq7DL=RE=+CsducApHj7qq5Ms00OHw@mail.gmail.com>
X-Gm-Features: Aa3M54ow7nSyr4Wu1krUc5M_W4pvO-ZG27Ep9mWIVewdbP55JT1g4bw5ZerKGXk
Message-ID: <CAGsJ_4yHTNC0RYsHid1sUq7DL=RE=+CsducApHj7qq5Ms00OHw@mail.gmail.com>
Subject: Re: [PATCH -next 2/2] mm: move multi-gen LRU implementation to mm/lru_gen.c
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: akpm@linux-foundation.org, hannes@cmpxchg.org, mhocko@kernel.org, 
	qi.zheng@linux.dev, shakeel.butt@linux.dev, kasong@tencent.com, 
	axelrasmussen@google.com, baoquan.he@linux.dev, baolin.wang@linux.alibaba.com, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 4:54=E2=80=AFPM Jinjie Ruan <ruanjinjie@huawei.com>=
 wrote:

[...]
> --- /dev/null
> +++ b/mm/lru_gen.c
> @@ -0,0 +1,3818 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Multi-gen LRU (MGLRU) implementation.
> + */
> +
> +#include <linux/mm.h>
> +#include <linux/sched/mm.h>
> +#include <linux/module.h>
> +#include <linux/gfp.h>
> +#include <linux/kernel_stat.h>
> +#include <linux/swap.h>
> +#include <linux/pagemap.h>
> +#include <linux/init.h>
> +#include <linux/highmem.h>
> +#include <linux/vmpressure.h>
> +#include <linux/vmstat.h>
> +#include <linux/file.h>
> +#include <linux/writeback.h>
> +#include <linux/blk_plug.h>
> +#include <linux/buffer_head.h>
> +#include <linux/mm_inline.h>
> +#include <linux/backing-dev.h>
> +#include <linux/rmap.h>
> +#include <linux/topology.h>
> +#include <linux/cpu.h>
> +#include <linux/cpuset.h>
> +#include <linux/compaction.h>
> +#include <linux/notifier.h>
> +#include <linux/delay.h>
> +#include <linux/kthread.h>
> +#include <linux/freezer.h>
> +#include <linux/memcontrol.h>
> +#include <linux/migrate.h>
> +#include <linux/delayacct.h>
> +#include <linux/sysctl.h>
> +#include <linux/memory-tiers.h>
> +#include <linux/oom.h>
> +#include <linux/folio_batch.h>
> +#include <linux/prefetch.h>
> +#include <linux/printk.h>
> +#include <linux/dax.h>
> +#include <linux/psi.h>
> +#include <linux/pagewalk.h>
> +#include <linux/shmem_fs.h>
> +#include <linux/ctype.h>
> +#include <linux/debugfs.h>
> +#include <linux/khugepaged.h>
> +#include <linux/rculist_nulls.h>
> +#include <linux/random.h>
> +#include <linux/mmu_notifier.h>
> +#include <linux/parser.h>
> +#include <linux/swap_ops.h>
> +
> +#include <asm/tlbflush.h>
> +#include <asm/div64.h>
> +
> +#include <linux/swapops.h>
> +#include <linux/sched/sysctl.h>
> +
> +#include "internal.h"
> +#include "memory-failure.h"
> +#include "page_alloc.h"
> +#include "swap.h"
> +#include "vmscan.h"
> +#include "trace_vmscan.h"

It looks like the entire list of includes has simply been copied from
vmscan.c. Do we really need all of them in lru_gen.c?

Could you please clean up the unnecessary includes in both
lru_gen.c and vmscan.c as part of the split?

Thanks,
Barry
