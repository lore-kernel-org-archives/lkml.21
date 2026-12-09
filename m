Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816017;
	b=B47F7hbfBsWxHYtD1UUbfVTyVZulmDzvYkNXHDK2fu6guBGZI5g1MsTWva+mia5oOjXy
	 fRLiWw6V3KYHw+FQy/hzsW383B0Qu2B4pDinmmI8zikjcdVd0dGMUs/k8TnmdFV9fNzn3
	 u2gW371DaA/XTVIAfU20zkezKpyAAEQejex1WUBb5PhkDN7CCPBsa9bhJgdl5C+QIk/d2
	 lKtqmCQgFKQI+9c1dK4SeOnjxeJP9IeIBxISFZydAgs1QAnr3D4p79L0ZpnFtjM24GJiP
	 OtKXC7l5+2uzFw2aX0XGPBqXJYiY4FU3Jhzi+IvfLOB7k81jIl0VJvxBr/7Q4EkFFKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xE3AFWfFZ2r3fD82DmC9nFmSKCP3tP/QRwTrd+Zbu0M=;
	b=1zm8pjj0wjYC3omZ0Vyt6EVfaDTYHozEdQEq/5QRNYmGNtOfkDpggzp1E4YiQbIOeVWF
	 3AGuvy9JwgEU8hYE8isLFZOaYeHMOgXLGPTlxDXx4Ebg5f5QUJHHy5swUZpQhmEJrU3Fl
	 23dXzK6NBhGThgVN6uDS2x1MgpC5jOH4BqRLRktlTuvxJ2upXRZCbc/WjIAADo0Gbw2KL
	 4mt2kUsKsIwBbaud5wUu8h6Mm78jNTz92MTw5fhoN8behRBpX7o6nwdOmg6IVExwtI6ln
	 fIpQg1aX6IM8gNTyp/phKgBTDnmTA/tgIIWWuCQRvy9vP1ligj9egi+tX+njnvCTwuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=BuAfCdsC;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F0C606A338
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99F0C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=BuAfCdsC
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso9935165e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:33:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796816015; x=1797420815; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xE3AFWfFZ2r3fD82DmC9nFmSKCP3tP/QRwTrd+Zbu0M=;
        b=BuAfCdsCswIk7TuO8VcsFllzr24dcd+Ix43YKV0zQUyclVCqY6XlJVILBaF1mS8GxY
         iTDLNEq5gBymhYA3u/PuHo2xow6nMhBrFDu1B7yKLsdpaMK79ypckcv18i5J415CtMXs
         gKSmBETcqC8yuN9WUwv9738DOZHq9ok32cp2DYNykkCuBQGZv5AnQDbByPGdbAS6kXIh
         3RcV8B2ET955wshmFpVkY+D7uJgY9dmeOsAsobCvYipReuO+NrOiAcx8X20++PLQycsL
         LjxFpY2BaKci43n9bogbm2aohG9UgJCK3M6lqEIdyvtQaXL7ZqusXB+IbOzSF396ExKw
         IItQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816015; x=1797420815;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xE3AFWfFZ2r3fD82DmC9nFmSKCP3tP/QRwTrd+Zbu0M=;
        b=1TMUuCRsImtCWm2uuylVJ7rtJNlKoBJIBj3S7tE/CDzFpJNX++x1tItfdyI296t6CQ
         wDdzaa8zdo4QCTYjINdb0Q1ICJRiKkFNIQbVNUPIaDbcvHOTCxX/bomgKw9TWZdj8pk3
         51WF47e5LPoScbz7g30pq/PW4lj/z2A7IRGEeIPt6zXGIsGaiMGdY+Iqz1lc66P7eujt
         ED49j0a08Cjk1dIBwH889NXASXulLzxK6ioOgH5mxj5vQhfGfsBX3Dd8dVCJUfldjoJo
         2JbTfM1Z8VVMd3TtFywpGu6N+hH34WG0F5aIPIfP9D6AQbNsuxosy+3qjnlOUGBaSjsI
         Ivxg==
X-Forwarded-Encrypted: i=1; AL+hErFx5dloEmVZSwaCHtgJYNDUa95WAlp0JNKrnN1KHIC1AglPTnngU4esgmXwCbvjfn/u/vEsp3n6/TYkAQI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/pvaawf733Je25mD7AOKKHJKcSxHNJL1dR2h/mkMGpA7ym/EDU
	ONdmc/tVO5PvcXUUvQs8kUnShLESAqLtx+2/vA1zh/q96buxv6zdld10zbmgSrkBc2o=
X-Gm-Gg: AZFdTZflRsd/t1chQphLjmj8X7S4XsyH68Po5TzGj3QT80L9v08KlWTw8iK6Kt0TdiH
	YMU0vtxCwYccXPpxOFKMp3yD6Q25Jh033ovQyZk6vMiCXXq6hTdoEl2fa/eLkqPgTy3fEZr3T6/
	sd9XADAHtmwmEPRl4eJU73TSdziy3hGma+qhVnQsV0DmpP8spWsXsRrHC+cNVLXVpn5iZRm/yDs
	4Ez6mm+FmGKsTWJjfw48LvnYmlg2Wh9l61Boge/fS1eYqHaAzgUv2dzmz1GT3xo9UvVJqPWrHuF
	6a4TNyjeK2egQxJZQ7RIEVbEWR4Zp+zPdQeCba+TEatfYSTKBdEVFz4W0Gx1o143PeB5atVmZfl
	alEi3bKpC00iR0cSaLRvh9w3nzCd45WUlvbwtSiJC5rYbXu6000uvkJwvJui2YvjTlvUwMkKUlb
	lKT+n//ZnG0WQafr7OD997OTHZcCGI+ZF5wEJCk2HKlErpSZWBUPOJ2Q9V1QPkkR+Pxwl+x7AnG
	o5nvgGk4lMA5nGItba6Wj5CTgUHhCWjKWTLva6dYuNtJRkSb+u+IFx5+SehkduoD8ZBOvUVaUCU
	MjtHRt/LIGNtVzkqnXm0Nu0YtKaPoG4CVxpuOuG1s+5hczCzMVaERjgsREPEWd+/cyWSezyYZg=
	=
X-Received: by 2002:a05:600c:46cd:b0:4bc:8f7:5e5f with SMTP id 5b1f17b1804b1-4bc0ed5198cmr47417875e9.29.1796816014992;
        Wed, 09 Dec 2026 03:33:34 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm6083450f8f.54.2026.12.09.03.33.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:33:34 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Subject: [PATCH 1/4] drbd: remove the unused page chain helpers
Date: Wed,  9 Dec 2026 12:33:28 +0100
Message-ID: <20261209113331.1837009-2-christoph.boehmwalder@linbit.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209113331.1837009-1-christoph.boehmwalder@linbit.com>
References: <20261209113331.1837009-1-christoph.boehmwalder@linbit.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

struct drbd_page_chain and its accessors in drbd_transport.h have no
users in the kernel. On 32-bit configurations with a page size above
64 KiB (hexagon or 44x with 256 KiB pages) the struct still breaks the
build of every file that includes the header:

  drivers/block/drbd/drbd_transport.h:477:2: error: "won't work."

Remove the struct, its build-time size check and the accessors.

Fixes: 0139097a9837 ("drbd: add transport layer abstraction")
Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/drbd_transport.h | 79 -----------------------------
 1 file changed, 79 deletions(-)

diff --git a/drivers/block/drbd/drbd_transport.h b/drivers/block/drbd/drbd_transport.h
index 99a070a5f5f2..6a3e4ae42d08 100644
--- a/drivers/block/drbd/drbd_transport.h
+++ b/drivers/block/drbd/drbd_transport.h
@@ -435,85 +435,6 @@ void drbd_control_data_ready(struct drbd_transport *transport,
 void drbd_control_event(struct drbd_transport *transport,
 			enum drbd_tr_event event);
 
-/*
- * Some helper functions to deal with our page chains.
- */
-/* Our transports may sometimes need to only partially use a page.
- * We need to express that somehow.  Use this struct, and "graft" it into
- * struct page at page->lru.
- *
- * According to include/linux/mm.h:
- *  | A page may be used by anyone else who does a __get_free_page().
- *  | In this case, page_count still tracks the references, and should only
- *  | be used through the normal accessor functions. The top bits of page->flags
- *  | and page->virtual store page management information, but all other fields
- *  | are unused and could be used privately, carefully. The management of this
- *  | page is the responsibility of the one who allocated it, and those who have
- *  | subsequently been given references to it.
- * (we do alloc_page(), that is equivalent).
- *
- * Red Hat struct page is different from upstream (layout and members) :(
- * So I am not too sure about the "all other fields", and it is not as easy to
- * find a place where sizeof(struct drbd_page_chain) would fit on all archs and
- * distribution-changed layouts.
- *
- * But (upstream) struct page also says:
- *  | struct list_head lru;   * ...
- *  |       * Can be used as a generic list
- *  |       * by the page owner.
- *
- * On 32bit, use unsigned short for offset and size,
- * to still fit in sizeof(page->lru).
- */
-
-/* grafted over struct page.lru */
-struct drbd_page_chain {
-	struct page *next;	/* next page in chain, if any */
-#ifdef CONFIG_64BIT
-	unsigned int offset;	/* start offset of data within this page */
-	unsigned int size;	/* number of data bytes within this page */
-#else
-#if PAGE_SIZE > (1U<<16)
-#error "won't work."
-#endif
-	unsigned short offset;	/* start offset of data within this page */
-	unsigned short size;	/* number of data bytes within this page */
-#endif
-};
-
-static inline void dummy_for_buildbug(void)
-{
-	struct page *dummy;
-
-	BUILD_BUG_ON(sizeof(struct drbd_page_chain) > sizeof(dummy->lru));
-}
-
-#define page_chain_next(page) \
-	(((struct drbd_page_chain *)&(page)->lru)->next)
-#define page_chain_size(page) \
-	(((struct drbd_page_chain *)&(page)->lru)->size)
-#define page_chain_offset(page) \
-	(((struct drbd_page_chain *)&(page)->lru)->offset)
-#define set_page_chain_next(page, v) \
-	(((struct drbd_page_chain *)&(page)->lru)->next = (v))
-#define set_page_chain_size(page, v) \
-	(((struct drbd_page_chain *)&(page)->lru)->size = (v))
-#define set_page_chain_offset(page, v) \
-	(((struct drbd_page_chain *)&(page)->lru)->offset = (v))
-#define set_page_chain_next_offset_size(page, n, o, s)			\
-	(*((struct drbd_page_chain *)&(page)->lru) =			\
-		((struct drbd_page_chain){				\
-			.next = (n),					\
-			.offset = (o),					\
-			.size = (s),					\
-		}))
-
-#define page_chain_for_each(page) \
-	for (; page && ({ prefetch(page_chain_next(page)); 1; }); \
-			page = page_chain_next(page))
-#define page_chain_for_each_safe(page, n) \
-	for (; page && ({ n = page_chain_next(page); 1; }); page = n)
-
 #ifndef SK_CAN_REUSE
 /*
  * This constant was introduced by Pavel Emelyanov <xemul@parallels.com> on
-- 
2.56.0

