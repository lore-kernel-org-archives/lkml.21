Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637314;
	b=Vri3ZXM0w7I6KZwsyGZnFyqFjilP6pjKc6dRhg5yoERNbkowJ2qcoGpk2bS5Zf47rwuF
	 gJyDNxyDiEilKYHK/sszjiTEs79L5P3rtmsMQ25jcaGzS6iSw1ED2Yxx636m9WP86+aeD
	 1tVYi5bm0sEmTPckMQ1ULnD+wmWjrTq0vAcwFr8/YaPI33ZEQdqFWi/tgSwO22DLjg+RI
	 tL+U18czM8/y133U+a7Js8A52Y9UOnzadGHh1ySPxObYUKCjo+yAl7hTb0X4bGKM6rxrc
	 gIh7qOBkSRx/kz0uL2qP/kNYZOSvErea7g8EH20vBK/47By9GjnIUBqP2/ur/LDyF6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JVFvJgq+cmOVrgh7mol3ldFdSDrc9zmT56f0+zDxgnw=;
	b=a8XKEEi7LBNFxY3KaZSL0lps9E2Gg3GjK1D7zEnWnpTSKSQt8DqbXYP+J6lbBAFzgDOo
	 leXIuQmVLBsklsDCPDtl6hGPmIsdyv5U8yjHeMHeV21S4o41H468BXUwgjziinJJoUm1C
	 Ld2w6sZuL9U6RjE4t6Y9+xjeZgOFUJddip4tN0lITCbqgbPUPXjap4PGoi9Y9PV36df9X
	 HTaHLWUPQ4aNp4UiW7Ihuitfim8ZdIeCSLQm/BdwpMBivI9o3bPcjJzO8EAfd53UEE27O
	 bfr9PjDLQZIU3v9MPTfw6cDsg6iPPnE7WraJhjGeo1QiH+6GU64Vk4j8X1NjsSUjTyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gDdgz8Wh;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C27B4606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C27B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gDdgz8Wh
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0464dd6b6so18889555ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 01:55:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796637313; x=1797242113; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JVFvJgq+cmOVrgh7mol3ldFdSDrc9zmT56f0+zDxgnw=;
        b=gDdgz8WhhbsvdnSeBdyrtjkscHR+L4MWJjVDb2VGu1DeFa/KG/I+RG6kLtSfaNIlYW
         F14QJ2LTKD3zO4eTotV87QOVK3v25rYt+CwpNj/lMIDPqBlRqOWiinj43T0Ocm6ZJ/Fj
         i/DVdjylOa/mbCBD7dT3alQPqe5VnPt46QpgvBDb+UN/fxjAQx2jGAHM2wODCOvIiLqD
         6DNJyCsL+880pG58gAACbA6TVCL+6GmupiOI7CJS9C8w92HthzumWThPHp5XUhWujgkD
         LDWFyf61ODjScL097wtC96TdnuJcpsSogRXFds85dcZyI2c1ljGR3M5DWqxptXY259MV
         dRnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796637313; x=1797242113;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JVFvJgq+cmOVrgh7mol3ldFdSDrc9zmT56f0+zDxgnw=;
        b=EQzm8tkHxD2TJPn2ku9Q4uXoJma53VctI7CQ9Td+gP5LKDaeR7it3CEuj/OWWvqlH/
         c39EFqAwrcXCaYJXQOD7p9kUB7Q9xmunax6U5FDzejl3TgMWLkbuQDXVnTi8P/vmkwv0
         cYrgZrcEteIXptlPujk+llSs+lwAne3cS9yd0ttFvyKNxOqLt2izHciAl/YUkfmyt7gk
         pX+hC04dVKa7n6qfYBm5euk7VgBtSVLZZmChubgil+coEsPWH+wMB8OhdBvBYLUiOLY+
         srnvfGOxn/ikWSbaUgrphWw3N5UEH6akux+SDUqk6bq24gnLZapO1wQHi77X430kGc4d
         anrw==
X-Forwarded-Encrypted: i=1; AL+hErG5AyhOvFGAvr1FRGK2ENKEl9adoRQaa+SSIg9V8pdsQjVK250tjGgZjIH77IjcKCsIIotB2V8dCKCWjCE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+yZOzHTmccBWbs3LLW/9yg3PdNIbRx4VfYCgUH8rFlmVvMjpO
	UzHtoH2Q5ctKXWW0vH4gAQIZKUZHi5Z9LPkLKb0rUjkNJg6HMaz0UCRn
X-Gm-Gg: AZFdTZd3tEVOZvRQkQ4ve4t90zyikYpLRlklSvycn3LT2fyEix1AXrBXSHGVt68F1sK
	3PK/tbU2xgcNhjc7rd7OVaV5HomReSSOb/yY5T1itC5jrNnVZZj41QrlE6UeUzzK/WC4OpsCBO1
	1Rx4sBGVy34T/9oOr5KvhEryRenrqCn9d8U0i3Mb6hsQ5DAQcsebZ4sLZMu/++PBYGnr7HVF/VS
	yQvBeySmt8ZQc7phQRzhMMwinj5rZHIuVg0YxasTWi6EGv9xRTYgMC1E8dOO5/ydPbyoIUIrnIH
	bm4i5N9JOoCptgwtKSWRiVR0JnUfhSh0+Y2+WN6acX7jkwm/Q1aIpn5Y3f0wOTjdryIGqTgWiSu
	jc8BMys61K3fbPs+UeHQrQK83VaGwfzuAoVYQEb8BUuZEDYbHGxtpzwpE8z4VJQuGjY6Uju2yzD
	DIa6JeXDhDZIYe7pTv0yIX63rAZWDDStlf+ODjRvoSYK2blMJOWgUwIR9UzHuEl4Hc0reor9pTQ
	8GCjLhIkSR2Yb8niokC02wONDk/tSwHWEZaap7DLn/bNSb/2DoWr8M7I6ZNzvLsFT1Lu3R7udqm
	l9o+RPZ+1o6lTMx+UXzU2OBDQiWcQslAv2KCGUanCjLZa7Q=
X-Received: by 2002:a17:903:2f81:b0:2ef:e285:7085 with SMTP id d9443c01a7336-2f1ba1c0fc8mr103760485ad.44.1796637312935;
        Mon, 07 Dec 2026 01:55:12 -0800 (PST)
Received: from zhangbo56-PC.mioffice.cn ([43.224.245.235])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fa36fsm46410065ad.25.2026.12.07.01.55.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:55:12 -0800 (PST)
From: Bo Zhang <zhangbo0325@gmail.com>
X-Google-Original-From: Bo Zhang <zhangbo56@xiaomi.com>
To: zhaonanzhe@xiaomi.com
Cc: sashiko-reviews@lists.linux.dev,
	akpm@linux-foundation.org,
	axboe@kernel.dk,
	senozhatsky@chromium.org,
	minchan@kernel.org,
	kasong@tencent.com,
	hannes@cmpxchg.org,
	nphamcs@gmail.com,
	usama.arif@linux.dev,
	yosry@kernel.org,
	chengming.zhou@linux.dev,
	chrisl@kernel.org,
	david@kernel.org,
	ying.huang@intel.com,
	surenb@google.com,
	ryan.roberts@arm.com,
	kanchana.p.sridhar@intel.com,
	wajdi.k.feghali@intel.com,
	bala.seshasayee@linux.intel.com,
	terrelln@fb.com,
	baohua@kernel.org,
	zhengtangquan@oppo.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RESEND RFC PATCH v5 1/4] mm: zsmalloc: support objects compressed based on multiple pages
Date: Mon,  7 Dec 2026 17:55:03 +0800
Message-Id: <20261207095503.2811143-1-zhangbo56@xiaomi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-252066@kernel.org>
References: <sashiko-outbox-252066@kernel.org>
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

> Does the opening paragraph right above this hunk need to be updated to match
> CONFIG_ZSMALLOC_MULTI_PAGES?  It still states unconditionally that zsmalloc
> "never attempts higher order page allocation", which now contradicts
> alloc_zspage() allocating order 1..3 compound pages when multi-page support
> is enabled.

Agreed. With CONFIG_ZSMALLOC_MULTI_PAGES the multi-page size classes are
allocated as compound pages of order CONFIG_ZSMALLOC_MULTI_PAGES_ORDER, so
that statement only holds for the base classes. Nanzhe, I suggest:
 1. opening paragraph: "by default" never attempts higher order allocation,
    with CONFIG_ZSMALLOC_MULTI_PAGES as the exception;
 2. second paragraph: limit "0-order pages" to classes up to PAGE_SIZE;
 3. multi-page paragraph: note that these zspages use higher-order pages, so
    allocation may fail under memory pressure, and they are not movable.

> @@ -85,7 +98,9 @@ obj_used
>  pages_used
>   the number of pages allocated for the class
>  pages_per_zspage
> - the number of 0-order pages to make a zspage
> + the number of pages (or higher-order allocation units) to make a zspage
[ ... ]
> Does this description of pages_per_zspage match what zs_stats_size_show()
> prints?  zs_stats_size_show() outputs class_pages_per_zspage(class), which
> computes zpdescs_per_zspage << order, so the column always reports order-0
> physical pages rather than higher-order allocation units.

Agreed. The column is in order-0 pages, so the original wording was already
correct and can be restored.

> @@ -115,7 +121,7 @@
>  
>  #define HUGE_BITS  1
>  #define FULLNESS_BITS  4
> -#define CLASS_BITS 8
> +#define CLASS_BITS 9
>  #define MAGIC_VAL_BITS 8
> Does CLASS_BITS need to increase from 8 to 9?  Both struct zspage.class and
> ZS_OBJ_CLASS_BITS are sized as CLASS_BITS + 1, so CLASS_BITS = 8 already
> provides 9 bits (512 classes), while ZS_SIZE_CLASSES is at most 481 even at
> order 3 with 64 KiB pages.
[ ... ]
> Keeping CLASS_BITS at 8 with ZS_SIZE_CLASS_DELTA = PAGE_SIZE >> CLASS_BITS
> (and a static_assert that ZS_SIZE_CLASSES <= (1U << (CLASS_BITS + 1)))
> would avoid both regressions.

Agreed, 9 bits are enough: the base class step is unchanged (>> 8 before
and after), so only ZS_OBJ_CLASS_BITS grows, which causes the two
regressions quoted above. Nanzhe, I suggest:
 1. keep CLASS_BITS at 8;
 2. use "PAGE_SIZE >> CLASS_BITS" for ZS_SIZE_CLASS_DELTA and
    "ZSMALLOC_MULTI_PAGES_SIZE >> CLASS_BITS" for
    ZS_MULTI_PAGES_SIZE_CLASS_DELTA;
 3. add static_assert(ZS_SIZE_CLASSES <= (1U << (CLASS_BITS + 1))).

> Can zs_obj_read_sg_begin() emit a zero-length sg[0] with offset equal to
> page_size when an object header sits at page_size - ZS_HANDLE_SIZE?
> With CLASS_BITS bumped to 9, riscv64 with default CONFIG_ZSMALLOC_CHAIN_SIZE
> = 8 gets ZS_MIN_ALLOC_SIZE = 40 (an odd multiple of 8).  Class size 56 then
> places obj_idx 73 at offset 4088 (56 * 73), so adding ZS_HANDLE_SIZE sets
> off == 4096 == page_size and sizes[0] = 0.
[ ... ]

The arithmetic is right. It depends on the larger ZS_MIN_ALLOC_SIZE caused
by CLASS_BITS = 9. With CLASS_BITS kept at 8, ZS_MIN_ALLOC_SIZE should stay
32 and the class sizes should remain multiples of 16 (base) or 64/128
(multi-page), so "class->size * obj_idx" cannot be 4088 on 4K pages. I
think no change is needed in zs_obj_read_sg_begin() once CLASS_BITS is
restored. This is from reading the code, I have not tested it.

> Was zs_rebind_handle() missed when updating object offset calculations to
> mask by class_size_to_zs_size(class->size) - 1?
[ ... ]
> offset_in_page() truncates 4160 to 64.  zs_rebind_handle() then overwrites 8
> bytes inside object 0's payload while leaving object 1's actual header
> pointing to the zeroed src handle, [ ... ]

Yes, it was missed. Nanzhe, please compute the offset as in the other
places:

	off = (class->size * obj_idx) &
	      (class_size_to_zs_size(class->size) - 1);

> Does adding the multi-page size classes significantly amplify
> write_lock(&pool->lock) contention and reader stall latency in zs_compact()?
[ ... ]

Both effects exist today. Empty classes leave __zs_compact() immediately,
and the contention check still runs after each migrated zspage. The
difference is mostly a larger zspage copy per round, which I have not
measured. I would leave it as is for this RFC and revisit if measurements
show reader latency impact.
