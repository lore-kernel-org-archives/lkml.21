Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797667259;
	b=RUQBUjYWnutBfG7You8Ac9EoGGvets2BrizXoyd5P/ElKKOA0QvHt+sZMlTmTnSlqSK0
	 7uELyRcaNQ8MXOS0/30CCBCuBrrUrD5kHQO8JendPaPOiybANXSq8P8on1wv2HNfUxmwZ
	 ru1VojCRUQRCpkshqmEtCOBU9UEw0aiNM7znMU7WlmM+TBeoGkRwRgdb8R0TeloROuzFH
	 sgiXSD1cL4yhgrtG3NV+wvOx4YYVQj+M3KPPrxt8niWIua+9wBW597XX3+sOiZ8oCgbfA
	 +tTnTxhw9k0V0wKN5pbuac7OhOz9F6BdA3ZaOecOex42DGeBHGZ115hhkMYdCzpZZvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797667259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bCHxhrC5fKwP2UR81QeGhTMWq4bMzV05z+dNq+GH6n8=;
	b=MmfYZ1A/jkBgEHoKcmM8HSuBcG+Uw0uoFg4Z/a9MsY4UmGpOyN/rSIltNRMmGCsGrYZJ
	 KQvDjgTvjZJatARmD3zuajqIDwj6fOG7DiNwCdGl+WHFU0lQ+fEg96XAXEr4mGmpoAIPH
	 snV+Cb7AaLfmupMjD7YEXOO3ZnEe4UPbC5V5Hv1brJc+Sxm1/3R4iR9AiwiX+AbxyO8Ho
	 NipM3BCYcL7vw6rVNZIZdteR/Tx3qWssouWc4j15hTIN54XswoTasy6GxZAnsM+keb6JV
	 KEqUBxLtr51ynG6lalPgKWmvUtIJbTC+miJZI8GlY5TGRFeVxFRjk+YMCv21CZoI1Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FxJ4PqWp;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E34606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 08:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24E34606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FxJ4PqWp
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f55f911e36so9648695ad.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 00:00:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797667258; x=1798272058; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bCHxhrC5fKwP2UR81QeGhTMWq4bMzV05z+dNq+GH6n8=;
        b=FxJ4PqWp5/2BHYfJgYXKmGPsvwGFzYMF3eBQncFnd7WPMc+KRl6C40syZ/CWpdZ1EV
         TYSXuYQjGPoI51R8d+9RwDCrtzLqCRS7lXnlrKorxL6CUHLOtItUn45eLI/iF/sP+1Vk
         tZGiRXvQnIjbNGPgA1pXketmo9nqfPjM9UW70J7Ls9uErOIwS+dolW4iNP+9qsQSDkOA
         Oa4mJWr5RwRJKRE46HnL5KLrPBCv/DcDglj5Jp2CmgFQVjEIY3y0JzRY5M/P6cFnybew
         KG/vkgCvc+4nMr4Ds6xxae3OX+8qgxj72lJiz9AwhVbulpqh+Kxd8Jk55vyYD5WmPZtI
         2sbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797667258; x=1798272058;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bCHxhrC5fKwP2UR81QeGhTMWq4bMzV05z+dNq+GH6n8=;
        b=J8/VbQZPVNex/WoTc6JZhMtIIkVtEga0MF0cfvgjsuW1GRORtoamHhHTFuz356W/Cp
         fPGC8iZ6xTzBivhDyuT3UczNk6A5A9GQ5zd/zFXAUhtwjkZ3xsMnTFn/dH83ZfexIXRU
         LiL2U3mQP/5JbJcKPwLbBXGMo6c8LuMnG9ZAGrR0rjist3P+6abvBEJOp1DqmL9Swtf9
         39FMUlO0x5WNzjlSpMdT1VC7luoS2juddkJfTm4M/uCrbQ4bYpJA1tY+Mx6UvkAZZJp6
         IiU0gjC79aXi1dlm4sJhLkyKDubCIzzyqfq+1Mm+zArwUCBfn+3If9AGw5NLsKMjM9ee
         fJoQ==
X-Forwarded-Encrypted: i=1; AL+hErF7nzQFNubIOC8TvDZTEOK2xY0CsWEIN5fnkEE8g1lvT6Ez8AqdVwEgfJxIfBYJaugVkMZ9/JdhmDXUVUw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9Vc67XoY6LJW4i0E6fp4sY9dA3wTa+PoJ6OyQOausSNgHkvHo
	k/YU3b/kEOGDz6grsXLI73IUsx70w3Hc37VhHOk+un5iNEaCoxiYJj/1
X-Gm-Gg: AZFdTZd51FcUT3vV5YCbQVuWpYYfkbc0tKBl0r6iNURWDJedkK7Gidu91dE2vNwzr21
	B7OgQqS1rkDykgxljicQ8+Tr26rGL2U+qPEX8QJLPIBGx3OceQJdBCf7eSSiQ6JrMAqMdE/504G
	ojh5pXhId4lrXxmvEu4V0f8oIQAl5OM4xBm3uZwc5U9NPCw0MS53a8+gbVZYrcEet7qDGgb+26s
	kOVZnqK/fwFAO/ou4yAB4itNB3OkBtbpEm6MROyFs2Iy6kUfD7ejK22HDevOGByLtUX6ysgXmZa
	+yDb/BQWSe/dTtkxML5AHeK64eG68GWy3lW9g3rNY8LWoTzaRUpRObUJygCkHOVlXa3o9YpwVuN
	mt06RW9l7e4uQImhCajU+0h75xLcG3uume3DTjlqitfXwcVCayhieiaevxS509hz68632nfiDdz
	5wVutvRc1HElCv7i9fcAXJSG9j+cV0MFcDQN+znEimF51Uf7C62dOHtqKxuEF4kIf9thuy6g97R
	XLqMT8wKnn/usMTQ64o43WUjI0NC+FrahSj2YZPVATVl7jNVKQgEdRVfv0s7gPhKo0pk98i+GUQ
	eLYSpmgwo8y+2cmewA9exnA5e3nuYE837r0tF8+x0zeklbLT0G9LopbguF9IBMiLulV3vH1pNZt
	oY4L9sw==
X-Received: by 2002:a17:903:1252:b0:2f5:3199:472f with SMTP id d9443c01a7336-2f580875474mr15772625ad.6.1797667258314;
        Sat, 19 Dec 2026 00:00:58 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.7])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a19d09asm6850355ad.7.2026.12.19.00.00.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 00:00:57 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Minchan Kim <minchan@kernel.org>,
	Hongfeng Chen <hongfengchen@xiaomi.com>,
	Hongfeng Chen <chenhongfeng0212@gmail.com>,
	Barry Song <baohua@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when freeing
Date: Sat, 19 Dec 2026 16:00:22 +0800
Message-ID: <20261219080037.83640-1-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217114002.82045-1-lianux.mm@gmail.com>
References: <20261211163954.2782889-1-yosry@kernel.org> <20261211163954.2782889-10-yosry@kernel.org> <ayIjmOQFqxfKdU8x@google.com> <20261217114002.82045-1-lianux.mm@gmail.com>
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
Content-Transfer-Encoding: 8bit

Hi Sergey, Yosry and Barry,

On Thu, Dec 17, 2026 at 07:39:44PM +0800, Lian Wang wrote:
> For each range of slots being freed, I'll look at batches of up to
> 32 objects and count both the distinct size classes and the runs of
> consecutive objects in the same class.

We collected two 60-second traces of zram frees across four devices
in production. Both runs showed similar full batch coverage and
similar estimates of how many class lock acquisitions sorting
could save.

I reconstructed batches of up to 32 objects per zram pool within
each swapcache_free_entries() call, with and without requiring
consecutive slot numbers. The numbers below are from the first run.

32-object batches                  Consecutive slots   Gaps allowed
Number of batches                                263         11,317
Average number of size classes                   6.9           10.1
One class only           (A A A A)             29.3%          22.3%
Multiple classes grouped (A A B B)              1.9%           0.2%
Classes interleaved      (A B A B)             68.8%          77.5%

These results suggest that interleaved size classes are the most
likely pattern in full batches for this workload. Almost all the
other full batches contained just one class.

For consecutive slots, merging adjacent frees of the same class
would cut class lock acquisitions from 32 to 16.8 per full batch
on average. Sorting by class first would bring that down to 6.9.
With gaps allowed, the same comparison is 32 vs. 20.2 vs. 10.1.

Only 0.56% of objects were in full batches with consecutive slots,
compared with 24.13% with gaps allowed. Including short batches,
sorting would save an extra 1.06% of lock acquisitions in the
first case and 36.83% in the second.

I haven't measured the CPU cost of sorting yet.

Thanks,
Lian
