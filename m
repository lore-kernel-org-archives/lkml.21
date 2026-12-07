Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638629;
	b=p1MAV0SqMrQiWAWA7uGTkypMm5EdR7oIWghQ30eeEaG1sjnYxp2kKlzirGfX5rIfoCaQ
	 zeDlZZACATLbphn5wkdykROe94X9nAwhWiBasCxZmCaS+SVDdXfBeBq+iKa0ZpuWvhvam
	 u8bOiiVK5i+ECI13Ok4WE4KzRmSEAVlwvBE+n3GqM8N5DgGZ0ri0tGC5GreVxUS3JFUYz
	 GLpvgwrPMKY8arljtEWDFNVJLVVFy1FcSrsV9Ob11gXDb6aw35rGejfQmP39B1Jvjhl/I
	 kBkq1Iq//FO05EHjIHrtS+p5sZxIukgO2L2qZWURUhjX6uaB7NYUKh5za7biena4zSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=iw+75pZgRraV43KGyiKRsPwd6jvw9VWDffnqOhvCa3A=;
	b=TFE9qXduhaJzY8XWweLtVoNg5QR9PlI9INWZuOymafn1ZQvwCGUcKgja0BmA98BIdVw/
	 P1XyiWtbbRXOsOpam6csJteK/kCQpG0jLYDzkmwp8UkCrfDTTemmPF5Hjy4GrkhRzkABm
	 UQpfAcZl7sfa3+HRuzLJt2SUVWB47QcSjYIie7g2kDcbd8f8KA2kRK4aUH+9SK3v+eaIE
	 9bjsg/sGHOIHUX0bmVTXinBDn1oNGZtYDtnojz+pBFDZmd5i/gBV12+ObaaXLRcdBZoDj
	 vhAJSTPN+wWDsLohleuV2sBAaB5r0uIyDhy1e36M88Gu5fY/2zzj374Heqru7GBqc9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CxmCHBmr;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51540606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51540606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CxmCHBmr
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f02f04a426so24327905ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:17:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796638628; x=1797243428; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iw+75pZgRraV43KGyiKRsPwd6jvw9VWDffnqOhvCa3A=;
        b=CxmCHBmrOqG9eJG1BIRnPL0E03EVCABalXIGpLqG0yjBqPX4ynzYoDxD3eTQhL9Tdv
         Md2zI3OjNCZuBnLMzg6LM8S8Qh0u5lnPayIK+8Qd+VtS6bIEJe3vuHL1y+8i2ftfbb+4
         VYW8esjJoRxwBMtmD/kPhzMpMjHDf0XbJBJ1I47lBHN5OALWvwMgTt3rqOb+GHBGgnaB
         yESYCHDwPffD+amcBhIhXkhlKFAcLAiyZfpqfxKd8JpOCc3YnimDtr/qdlYuyZWEC0ku
         +dqIhaN1SZEIX+gXRCVJgqULyoTcu/jDC31KbwCi3JAqqNaks6gJt9ecv+KYe4a45VYt
         /gSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638628; x=1797243428;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iw+75pZgRraV43KGyiKRsPwd6jvw9VWDffnqOhvCa3A=;
        b=DXImbduFaMNQMbKGmkS2S7518Hms4qJRIA/Qnkel+EYF1RN8wwOl6gsploXXBk6rYm
         f4maqNlgh6gbE09UCpmLhbmOjOXNEmcpbHcFPKLVj6iQSzkGOfZoNC0x0YrJ+2tt6ZfG
         4VVEVfi1x/ZruiTq/vuGNF1SjHzMPCefqKP+9Jnuve9kcge8/ow/jpwkUlmiOZh1xiNl
         LUdA7kRNjeQPlqNd8jqLteAgLGbYyBxeCi5qZ6M9yurzrhEqMAEKIhkc4DGrijayAR/z
         LGaermLIL3JWMqmN+g0mTILoMeEuD6Y7C43WK4er7BVS/O6v30yoq/lbqIhj299sSb4A
         UPRQ==
X-Forwarded-Encrypted: i=1; AL+hErFQQNj8qGdLI+fECNGmVo28DWifGavB91g5VG54jEURaK4BcqETP2AddgQz5NM9q8u+8HP0zhGQEbVMnhM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAIMXac19AEVc8dJwnvI98BjgEjxSnKX+Vj9KhAAr6eK5cFZ9t
	QqIAChivK5vWhjpNH+rRYBjdJgqk/H/Mu2ywc7EKHWReHCyS7sv6E+UX
X-Gm-Gg: AZFdTZcRxsdpYEr3UVIk5PI6vak7UnTNSEHIJpqwHerCRBbbWRa+4EScSnuJNJf3w1o
	MrDid6eEHstI2cziQDjgvNyzQaGrRasYuPc3wUkFPlQEIr/O/w2MwQgaAwsVOOWrg7/rphZ1AHk
	r0frtNDHZVfS5zReEIyMwQ1JOiAPJxx+xtMUTvC6s8+5FDW5jRJxJOfH2niI9cArnRuL1c9iYGz
	xFjE2/czbupK/zPuRDK0wXCc1sbuRvZdvqiLX5Azq9jCeokoYwPoO4soQ7NYnDUrOzpeMJ60AWv
	JYX/CZAeGiKxumVIhKCeX375DViqv0JvKK0MdDPVpd6Bzl1muw4P/8FUTUIeHi6iU49Q141HrbI
	S6BoB/KVbKithaO5OOWRZrF7PjEjgyuX5J6A1qhzo+mAv78V4mPM6hnERCADAS2/1YdiybZQ5uw
	4bEQDDyod/RZhJLWEswE7enM+VFBbSk4n05/7TOp9r+4l4hOGYvQ3IDQSl28vWWhhIL80kLVcjH
	gi8AfH3Wsw1ppI0ExyHvUrxsKj9DIIfkHhd8NRmyNajIMe68e6PbJsCbRk1QJufoAlPSDulAO1c
	dXPPzFdn68nC/ilZcAhNB5rvGOySBnlsPc9SRSD9Eh7kB6U=
X-Received: by 2002:a17:903:178e:b0:2f1:aae1:6e15 with SMTP id d9443c01a7336-2f1ba232233mr89695635ad.60.1796638628539;
        Mon, 07 Dec 2026 02:17:08 -0800 (PST)
Received: from zhangbo56-PC.mioffice.cn ([43.224.245.235])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78faa28sm46593155ad.19.2026.12.07.02.17.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:17:08 -0800 (PST)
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
Subject: Re: [RESEND RFC PATCH v5 4/4] mm: swap: allow direct reclaim for synchronous multi-page swapin
Date: Mon,  7 Dec 2026 18:17:00 +0800
Message-Id: <20261207101700.2842745-1-zhangbo56@xiaomi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-252069@kernel.org>
References: <sashiko-outbox-252069@kernel.org>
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

> Does setting __GFP_RECLAIM here override the THP defrag policy?
> With defrag=never or default defrag=madvise on non-MADV_HUGEPAGE VMAs,
> vma_thp_gfp_mask() returns GFP_TRANSHUGE_LIGHT to avoid stalling.  Adding
> __GFP_RECLAIM enables both direct reclaim and kswapd wakeups, running
> synchronous reclaim and direct compaction in the fault path.
[ ... ]
> Can unconditionally ORing __GFP_NORETRY regress order-2 swap-in for
> MADV_HUGEPAGE VMAs?
[ ... ]

Yes, this overrides the THP defrag policy, and that is intended. When a
large folio swap-in falls back to smaller folios, the data compressed as one
multi-page object can only be read or written partially, which is costly in
zram. So for these orders we want the allocation to succeed, and that needs
both direct reclaim and kswapd, hence __GFP_RECLAIM.

__GFP_NORETRY is not needed, so Nanzhe, I suggest dropping it. This also
avoids the regression for MADV_HUGEPAGE VMAs that the review points out.

> Should generic swap cache code hardcode order == 2 for zsmalloc multi-page
> compression?
[ ... ]

The swap layer cannot see the zram/zsmalloc macro. Nanzhe, I suggest using
"order <= PAGE_ALLOC_COSTLY_ORDER" instead of "order == 2", which matches
the maximum order zsmalloc supports.

> Why is the order-2 adjustment inside the else branch of if (mpol || !vmf)?
[ ... ]

This is only meant for anonymous memory. Nanzhe, I suggest stating that
explicitly in the comment and commit message. shmem is left unchanged, so
the NUMA=y / NUMA=n difference does not matter.
