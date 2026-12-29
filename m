Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798515401;
	b=Csps9bJ2y/S7fg3267t4KoAhhdWtxrXFu7rIxYu4+ciBJQmFPZsKUpwnngSNfYjYnTV6
	 F9UHjEsDYmr0Aiov9GpnEVNBG/KuoMllgMFBJRn9Am9Yrd8YBFWFrANrCl5NAjOA/HLWt
	 N47lOSayPJKql5GY4r6AdzH8i0jzJCH3lbe/o9eNJGduuST4jFUP1nZ+55bbxXB3Bhj6D
	 tsZNjFh3xhUJDougd0KMvOfpvurJB6U/Po1W/5Yd+wNzFZoXhFmBgIGE6fXDjj2ckmOEl
	 yifLV2Xvhbj+zRaSTh7F3cQKmWZ13+s7eDlZC+mE8/zorDQEO7eLFwfQut5VXY1k63A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798515401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ao0LkGYGEcS64zY9WY3ZR88hGtZ4OTyNgnSxtTZMvgM=;
	b=bO8G3XbN4t6Ct6YC6FUfNyurSLbnINKlSswKwJKvyKIJPyEi3spazcbv1ONEOD62wJur
	 AwHlRrpcqFnwQzv1g4ljFNfDypAF1IOf7uPVgsslKBbARYNgR4f3P0fNODdOKCvNt7hms
	 qN+BcKaTM1/6ItIuKhI7/qNyw75JHVp5W6DIr98/OLq/wSezgxFz9vbZXsZjXI0hvNzWe
	 07TplZ7AJsN1EM2RQIn46wTCc6r00wdpAY4/jrszr9uR6l4zwfOjymOmuI+cp6W/VZEZT
	 Uj6r9qRzcxgSBsV2MOqRhh3R22hD/zFgINooiW1Xsk7LkaxIBCXge187EOHlFskGGiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OO5dXsOP;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 700C2606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 03:36:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 700C2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OO5dXsOP
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bba3afdf60so3146353a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 19:36:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798515401; x=1799120201; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ao0LkGYGEcS64zY9WY3ZR88hGtZ4OTyNgnSxtTZMvgM=;
        b=OO5dXsOPMPoA/IO7Z+/1dZ+KGxddFOtmVLuDBjnKMMupJs8yNQWYSGyEiPB4PEW8VU
         I7PLAobPQY7S4GW43Wo7V8ssBnNy1kUgUfAroB8nw/n2cQ+hJuki+5uo3NDGGtpHGU97
         2BmqaB92FAzWzL9dilsOf7Zb4+76m3fuhSVmcmdaF9i2nHsk1nDgAW0j2rI9Atnlb2fz
         SuaQfWOVm6pfU9uhGIU13Vl6aZF1ddWikE8ONWumsu0ynD40goS9dXmtQ9ACFuPTZR3I
         LyMpGlmWRTVYcUtkKE4R7izE5tEvF+XgVL2W+WeFNuGjvwiafhY+j4JRKhcp4ZWIzXr/
         3/qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798515401; x=1799120201;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ao0LkGYGEcS64zY9WY3ZR88hGtZ4OTyNgnSxtTZMvgM=;
        b=U+BXD4tAQtcgb19X000s1uI6WdPIty2zmsAwFM+KwsYpYcnuRL5nU455AO8JYpq7NX
         u/c/7WpmBA8I2CehKnoIZf4GZwN7mqpAl90AoPL9cqyD+N4RWvgCRQtF7TErkU31MavO
         K9M51hDnKxYXpmfe7Wc94fBjJNj8ufmqeXuJhHK/xSZyvQGmHf5RIVhh9VaqFtVD+kvK
         8so/8EZ+hjRLmi4wUlASt78XkApVgHGUSl1cWXoVQQsUM04GIVTq7UM09ltPOnhGUw93
         rNgDEDXVSKhcNlYQXkQoYpaKQUDU9t5G+Ir26TnxchDk7DhNjyp1wOVHSTECzVDHGLGY
         G6hQ==
X-Forwarded-Encrypted: i=1; AL+hErE2Z6WHWaXJWg+b9NJFXxew/c51XkaRic3bR8UUZKlQCqAX9KTbGyZUUH7CFY2Lu2y8p3AJvha4PcTnHlE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0QEhg7JUJrST70FkVUwGF3LTop97Ed2ivi6+fv4wYZjVNG9xN
	2IgBLfbSOnzT3+vaa91OXZBUlQ0bZsswfn/q8dVpmFZ7+t71Lfz/EFD6
X-Gm-Gg: AZFdTZcLq3h/tFR0smw8vN5JL81ZpBLXRrOn8kfVEdj2IcCZGPtIgrPjizLoA+a+hmv
	r+g+831sDjvC1eCqyBzSjokg71BYmv9+K2aCL+jZDfBusYcUdWhxYEPWAQ55xB4i2DbVvepfIX/
	1gsmCTxgNacfGZXXZC7iBVOnl4EW0cfeZSaEGu08vsBQNN7q/jg6BaXrq982zoY3oSg1eBRd2nA
	O3oAmN92VE7RnKUoC8lr6M2rcqoNUu4m8kBHOPt41imBNxtuX06wIC8nXIneGuKQU5ZFbDXijXl
	juGs0vwjFqBtqqy6vEhqx6It+1GgGjRZLqdC8eRvRB4dsS4Wt97hmhg0+JDNFFBV8F286srXbRx
	OIhDSbkdXXitNbyj0AJe9rIxMbw6zWKOVwZOmBMe0qU1L2Q45kXj+H98lAgbRx0vCs6NwPtl0zW
	FQbT68BE2DAOowOiJLmoGx79tbIZ2hjMzLr9YVCAX5eMSNoH5G1ukbxlUFOxLk0/3v3uCVgJ7r7
	T5JzO5Ri2KEWQN2uA4YvNsrxcTpBWyo0tNNl/WRmJBgCfu/K8NalAwmLBGwj2roD8KhWwA7wQfJ
	M905zL4E/W5jcPtFavsiyApt72MAFE06BUahc1zQruTn/HX0oudATPLqYODTqjQ=
X-Received: by 2002:a17:90b:55c8:b0:3b9:bd48:3322 with SMTP id 98e67ed59e1d1-3bbbb6bdc45mr14123230a91.51.1798515400629;
        Mon, 28 Dec 2026 19:36:40 -0800 (PST)
Received: from DaejunLaptop.localdomain ([112.150.6.156])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm1312751a91.7.2026.12.28.19.36.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 19:36:40 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: daejun7.park@samsung.com,
	Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Tejun Heo <tj@kernel.org>,
	=?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-mm@kvack.org,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Joanne Koong <joannelkoong@gmail.com>,
	=?utf-8?q?Tom=C3=A1s_Senart?= <ts@perfloop.ai>,
	Hao Jia <jiahao.kernel@gmail.com>,
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Subject: Re: [PATCH 1/2] mm: zswap: check memory.zswap.max again after writeback
Date: Tue, 29 Dec 2026 12:36:33 +0900
Message-ID: <20261229033633.1515190-1-pdaejun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAO9r8zNX9XKBkMfLoL3o-wnCt_F1hdcEutauzyLXsNg88JV-kA@mail.gmail.com>
References: <20261223-zswap-max-recheck-v1-0-4303ee403756@samsung.com> <20261223-zswap-max-recheck-v1-1-4303ee403756@samsung.com> <CAO9r8zNX9XKBkMfLoL3o-wnCt_F1hdcEutauzyLXsNg88JV-kA@mail.gmail.com>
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

On Wed, Dec 23, 2026 at 09:34:11AM -0800, Yosry Ahmed wrote:
> What if shrink_memcg() just returned the number of freed entries? We
> can compare that to the number of pages in the folio to that, and only
> proceed if shrink_memcg() >= nr_pages. This should be much cheaper
> than checking the limit again. WDYT?

Thanks, that is simpler. v2 will do that. It avoids the second flush,
and single pages behave as they do today.

I had measured the same rule on this base before v1. With a limit of 16M
and pages that all compress about the same, the peaks match v1: 17.1M
for 2M folios and 16.1M for 128K folios.

> It is possible that the written back pages were more compressible than
> the incoming folio, but that was also the case with order-0 folios
> before. We can revisit if large folios exacerbate that problem. We can
> also try to shrink more than what shrink_memcg() does by default, but
> that would add synchronous work to this path which I am also skeptical
> about. So let's just do the simple thing for now.

Large folios do make that worse, mainly at 128K. With one node, one call
writes back at most 32 entries, which is what a 128K folio adds. So
storing one never lowers the number of entries, and usage grows when the
new pages compress worse.

I swapped out 2G with a limit of 16M. The first 1G has 128 random bytes
per page, the second 1G is all random. Peak usage, where "entry count"
is your suggestion:

                 base   entry count      v1
  128K folios    379M          379M   16.1M
  64K folios     190M          189M   16.1M
  4K pages      16.0M         16.0M   16.0M

The 64K case comes back to the limit. The 128K case is still at 379M at
the end. Usage also stays high after the limit is lowered from 256M to
64M, even when all pages compress about the same. After another 1G of
reclaim with 128K folios it is still 256M, as on base, while v1 brings
it down to 64M.

These are single runs of synthetic tests. I will do the simple thing in
v2 as you suggest and mention both cases there.

Best regards,
Daejun
