Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395789;
	b=Z5uergRSeUiSgI+aN3InAw+70unrdq9OFbY+modFXmmy5bghDLcDghLRCUFg90h9qcUi
	 1IRSKklprj2ll69ZaYgrf7jra2LeCw4rYmSAXfJu3aaFRPpSgIHEm0lAVRnd8A3g7FqUa
	 U5kcr0cuZ/83W4WZkXXIoRki0ZXNPYLQm0tnOZsJ0muUXkmc3TFsTFLK11551xOXT6Nco
	 W5GpHrjglepZeXhCC/4n5CTufPev+mGRUQUReaDxazRqIQfETHp0X7Hk8RBXeWLH7q2FO
	 SeBjGlFedqapLAkAlREcMRYZi9wDKHyrb8vHXwHuWTn3yc+OnNUwqSQJBV6IXepZGMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uZgjOL1krglAuTGFG7XJAP3UD1MBh+xcZzK9SBd+DWs=;
	b=IPLzO2c7ZSzD/Mi0BAg0bWGnwL3gKea5Lz5or4AcxrXhjA4+7Jbqx60iSbfgl2QcAQsk
	 pMg588+bbYd18huysSd3l6aahNFJP0Qwf9CGELBrMphC9NPJJpf7MCaL0kJl7s7h8Byth
	 j4JGgHQzqEVjep73K6ny7axEBIs0JHujCls8bRgtOK2nDXFJqPe6mPfmteg6yZVdlX9Zr
	 64OU/Ifd//Akg2EnZAcVB8Zo7O3NkLGcASQXOgd0x8tPeC9/tBcU7PmRbCSMlkCm5KVvJ
	 kaXQsWfPeQV8SRr7/YCuaSfR3eJI6I1R8ZcmmZeWI2P6PPVOH3hZfX3TvthKes+grew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xo3PNJ6O;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD18606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDD18606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xo3PNJ6O
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e07f81c279so1181104b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:36:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797395788; x=1798000588; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uZgjOL1krglAuTGFG7XJAP3UD1MBh+xcZzK9SBd+DWs=;
        b=Xo3PNJ6ONEMu92A+S9JYSuvnNmmaI6mAHNYVhygdI6soXGEzCq6vjARHmKllocc5sx
         hF8jzcb1T9Y9ErTP7whz2u++5vjCWpOAAUpFn8H+hhiwCdVZA/X44y/AzWfYTLP9gK/n
         EL8v/4a3r0fFY4e+kFRP/DOOnBYnNdyrdcs6mgRqWSRo7guPtAhkNCvNX1/Q15y7P+Vf
         gYPgFg3IeyQwfPNMTyno3hgTNgYrNDX07jWig8ysWXP6IXDP4jsb32nGKc50o1d0D2ZD
         aXa423C0/5Elw9/YPazaDy6UG5HUvuVm4x3smn9EFX8QrgGJGVKjIG4MkUWMNyyWZ0vc
         UINA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797395788; x=1798000588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uZgjOL1krglAuTGFG7XJAP3UD1MBh+xcZzK9SBd+DWs=;
        b=1QIPOfzgXZCsZQHLiEDS2e8ccktq116HwyHpYOkFNqACDuYHGCp8D7A/XJPssUI/U9
         wWryNpiNcQFawPOZrtniXNkUBKaTXX1rb0yyh7X+kGcyZFlTXvcFi0f4ptteDcf8Dexc
         8hRFgdHaTb82mOzBqRA+JI3ZUaR1qGCcPfvbNDvmAhvLmx1odLFGI/eIDcgCwkuuPgTv
         nk6W65dwg91OYhWMpjBf+QjONmM0J8u0xAfvL7PxL/HkeEbcfgomH1DmKxoZjZuitg5/
         soDVjvhL6lPpFvg75fsK7ZMM8wDQN4CayZofkJktpoqbzk0vBhpHjCpB5PTIq9iuc8Gc
         kD4Q==
X-Forwarded-Encrypted: i=1; AL+hErGdsJWEUkiEBvk0xYEBDoq77gHULTISUpz4+NTaus9nPhuESaSJG2S+wLWxRS2a3fphbnlhXGa8G7M/R9s=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5FDw0kC/JxWQgTxltVdY8RAKiib/99Jqh6Mqo+h7l+kiw+0cL
	ktUyw/iXJEWjHoxvGJSqWw2v2nSczqGnTA7e47HD+ySkbVe8GBYlTZoA
X-Gm-Gg: AZFdTZdIFGxqevHClxTfmb9MEY0hGU81D6iSIrlqrj91Qv+eUR0+mRcKbpRb7esIqFW
	XQXShd78Sa7HnqRqUtlZo8g+Zxbmm8D2oGsnTyCl+3Q9dhw1LXBvwx6n60i6V3qdO4h8mI1X3YE
	dRW9mAyOnXfSakAA9v2ccyTKXFeB3LBqWI3rvVB6OocwZl2u9kN/PXiwRKvQbJ0frR4Qc2MP0wd
	ovqwQmmx/CZydO1sETKao2VAxQelKiT/LKPorW+NvswwZqgJssE/4uKaH9kv4aj0hqT/uUXT6Ii
	IL/FrvZpTte23fBkVAOqMlzOADpbp61qOgAyjsNIfZwjvPGahfNImCAULcRsjpPpEHpDX3lvkyD
	RqdRgLZMFu3pwioEim5yawLcIXnvKu4lSWzGrkIIqClLxV013oeXc2OpQPhgROu3FJHsmpxmhAb
	LEA3i8Fvak+qWLIuC8UJQ/YGnRqImOQH9AEZ/1YhKlFpHt/kftZVVTGbbO4+z/FiGI6LmcG2gP6
	xb+GIucv5q8C011dqIx9J6CZPgJMVUdPsYecbItX4jBkbBAwdWmVzr91LCm0Mcp7JuTpabYtO/i
	J1Z3gZPpXrB4vMg2z2+WMgnjb+Xr9w5T4ex+1clHxuokhXTa5qapm49b0oQSkfiD6Rugvb4=
X-Received: by 2002:a05:6a00:1896:b0:882:d8c4:17c9 with SMTP id d2e1a72fcca58-8f0a287d32dmr918104b3a.23.1797395788109;
        Tue, 15 Dec 2026 20:36:28 -0800 (PST)
Received: from hongfeng.mioffice.cn ([43.224.245.240])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a598d4fsm3715343b3a.47.2026.12.15.20.36.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 20:36:27 -0800 (PST)
From: Hongfeng Chen <chenhongfeng0212@gmail.com>
To: Barry Song <baohua@kernel.org>
Cc: Hongfeng Chen <chenhongfeng0212@gmail.com>,
	Yosry Ahmed <yosry@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Jens Axboe <axboe@kernel.dk>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Minchan Kim <minchan@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Wenchao Hao <haowenchao@xiaomi.com>,
	Wenchao Hao <haowenchao22@gmail.com>,
	Hongfeng Chen <hongfengchen@xiaomi.com>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Youngjun Park <youngjun.park@lge.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [RFC PATCH 0/4] mm/zsmalloc, zram: free swapped-out slots in batches
Date: Wed, 16 Dec 2026 12:36:15 +0800
Message-ID: <20261216043617.1294972-1-chenhongfeng0212@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CAGsJ_4zf0euoerPeJf4Y=hiUEN+25EZUaqOoBRpZq5ADRF2Weg@mail.gmail.com>
References: <20261211072047.1868714-1-chenhongfeng0212@gmail.com> <CAO9r8zPKUAJWBE5QuaEx6RgxfPVLjSxOgF=uWigNBXFETp6M3g@mail.gmail.com> <CAGsJ_4zf0euoerPeJf4Y=hiUEN+25EZUaqOoBRpZq5ADRF2Weg@mail.gmail.com>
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

On Wed, Dec 16, 2026 at 4:51 AM Barry Song <baohua@kernel.org> wrote:
>
> Having reviewed both patchsets, I think the following three patches
> should go in first:
>
>   [RFC PATCH 01/10] mm: zswap: support basic batched entry freeing
>   [RFC PATCH 02/10] mm: zswap: batch entry freeing on invalidation
>   [RFC PATCH 03/10] mm: zswap: batch LRU deletion when freeing entries
>
> Then, the remaining patches in Yosry's series:
>
>   [RFC PATCH 04/10] mm: zsmalloc: avoid nesting class->lock under pool->lock
>   [RFC PATCH 05/10] mm: zsmalloc: unify size class lookup helpers
>   [RFC PATCH 06/10] mm: zsmalloc: factor out locked object resolution helper
>   [RFC PATCH 07/10] mm: zsmalloc: factor out locked object freeing helper
>   [RFC PATCH 08/10] mm: zsmalloc: support batched object freeing
>   [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when freeing
>   [RFC PATCH 10/10] mm: zswap: batch zsmalloc frees when freeing entries
>
> and Hongfeng's series:
>
>   [RFC PATCH 1/4] mm/zsmalloc: add zs_free_batch()
>   [RFC PATCH 2/4] mm/swap, zram: pass the freed slot range to
> swap_slot_free_notify()
>   [RFC PATCH 3/4] zram: batch statistics updates when freeing slots
>   [RFC PATCH 4/4] mm/swap, arm64/mte: add arch_swap_invalidate_range()
>
> could be combined into a single series.

Hi Barry, Yosry,

I appreciate that. This plan works for me.

I will combine the rest of Yosry's series with mine into one series, on
top of the three zswap patches once Yosry resends them. Yosry's patches
keep his authorship.

> I noticed quite a bit of overlap between Yosry's patch 8/10
> ("mm: zsmalloc: support batched object freeing") and Hongfeng's
> patch 1/4 ("mm/zsmalloc: add zs_free_batch()").
>
> I think Hongfeng could use Yosry's implementation, perhaps with
> a Co-developed-by tag for Hongfeng if appropriate.

Agreed. I will use Yosry's implementation for the overlapping part, and
move the prefetch into a separate patch with its own data.

> As for Yosry's patch 9/10 ("mm: zsmalloc: batch size class locking
> when freeing"), I think we still need more data from real-world
> workloads. We could collect some data on Android to help decide
> whether to keep this optimization in the series or drop it.

I will collect data on Android phones and report back before deciding
on patch 9/10.

Thanks,
Hongfeng
