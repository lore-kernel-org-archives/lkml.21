Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017325;
	b=vfBgfCoPXBZZ+yY/2qQFbGALS1OE41KrZ1sSyVjydlha5wGNYTlKbwNbXDuO6CCcY6NX
	 eX3IdJ0H1LfKaY6W/cB3Gm+cVrTUdxmF7GVmTjXVEhSO4yjLXxqigbpJVXSa1lXkxDVxB
	 3gPz+hUAR3b/wlJpALvHN+dU4953N8p/vli9IFLP/7VebzhUfWNS6WP6XUL5aryYa1B7g
	 pOwOcEQwhFzgKBPGkI9mvcAolwDrRApMDa7xUG/nEVSmX/74rXJ+y6HS2s05ALYB709Lj
	 UTVWavxfSwaug8zHDxryIlvxfxPf8cbtmUaN9epv9ztY6A8s6PHX7FHOg2z3ow7v8Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=vwF8OSLdm1f4Z818VxhwRjfZReVhvdw0KZc4SA3PC9g=;
	b=mKwFzxPusbUxmkyHSATx9xLHbC4WpCK3bBtTWpZU/BPPIfKddV25eX8Olbm8EP5MKbjr
	 wEjZvwVnrdqXSBx89G9/WT/nClfqfoCHi8IwsSdMIG440QgWTARf9x12hZj0lTT1YwGW2
	 R22XhEhFSdMyOb1WenQaPZiZOGSEK0H8qHTJGWRRp1WDxuxLf07vqwsKXmE1KCrgwoBMO
	 zj4nUea+W+/6UbRG8agAgpZ94MUq++p6YWcXEtF5kQSAE3zT3THrX1j22qwLH8LJs/Eu9
	 gAWCffkLO81QMCMw5/MAWMwUxgVgx2gYrStT0N//VI8D0XxdCYAo0/C+gyNEXgBJDwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GDLgZ8e+;
	arc=none smtp.remote-ip=209.85.218.69
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA12B606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:28:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA12B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GDLgZ8e+
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c5101fd59e3so54217066b.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:28:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797017323; x=1797622123; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vwF8OSLdm1f4Z818VxhwRjfZReVhvdw0KZc4SA3PC9g=;
        b=GDLgZ8e+EdjSS/pCuWl1tHR4uA3M1jbIVjLE5C2fS/CX55DajmCTiLQC51qiFtkMZs
         ngxTNpI6AhL/rtfEWA/SuC15JLdur/BXS7lkmrHfkMDMV45wWxjAvvYvr4dwgzFIAeHm
         zWRrsK8gGogjiBBLD2eK2uZ7/+LX+ST4YLLBeIFwGKxk4hyK/ub+zDiBLDIzIBvWZSWb
         yR1YsyDQN5MO8R6Hy6kV+3IE1schqlwfJYk9QEr9tOHJNPolK/CKsZwUXv8X4knXX4fM
         3yLMKxRZmqmoF/+bKVokN0TenZVU8DyDnXCIkX6uXweMB2+1taTwuW/Iz+h/QhcXxun3
         5YmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017323; x=1797622123;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vwF8OSLdm1f4Z818VxhwRjfZReVhvdw0KZc4SA3PC9g=;
        b=J2rmFT49kRPA0WYUzYVJ1undXLpkRigPA46Kjokasm0JYYj59Asb17I7Au8q99foAa
         3hAfesa6gf+GHQdaMV4O+bUFBX/Y/dR6E60ZD9aAIghb7lDmnsuiaa5cHpQs3Zhkp83E
         2odo5Vflr4UVrik5qFpWSiOiUGyyiaJM0y5OOs+1F+7j/lShT/G3Uedlq/OpfQ/1RvYo
         Cs3fqolJHrh4DO06OENfI6jNu8aJagCScySUqBonkMy7onN1xsAFFo+9q68wONVuU9dh
         Z9l/HZZ2uIjitoDOn6bmJZWJKbx1SgoH/N/Podl1Mh52YhTtK26WsLJJ4tgbQgBx7JK7
         2m3w==
X-Forwarded-Encrypted: i=1; AL+hErF+EMSvzc8UyzN93HCXA4oE5KfR/aQJy3QLqA4j1F3lJ1h57vRR4GJid4LhrmWcX5+nINdKgPNW2d+RXtc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+IB+eKj5by1iyHkMRtHWtN66pRJ0AiWWs2pDYR3l83MKg3dXs
	GfYW9+8KkxiAcpBfdlepQi4FwBN3kncjywlRJEnBKX6BNfeLWzwVM/PASLVqS4vN30SvOCzuitC
	U5w==
X-Received: from ejcwz10-n2.prod.google.com ([2002:a17:907:b04a:20b0:c44:174c:fa01])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:ea90:b0:c52:4f3a:bb15
 with SMTP id a640c23a62f3a-c55d112c252mr280074366b.19.1797017322671; Fri, 11
 Dec 2026 11:28:42 -0800 (PST)
Date: Fri, 11 Dec 2026 20:28:31 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAN5OHGsC/x3MSwqAMAwA0atI1gbaCP6uIi6KRg1qLQ2IULy7x
 eVbzCRQjsIKfZEg8i0ql8+wZQHT5vzKKHM2kKHakjW4O3UeVc5wMOouAZuGqGVHUzdXkLsQeZH nfw7j+34asG0qYwAAAA==
X-Change-Id: 20261210-kasan-simple-skip-77228ea2c9d3
X-Mailer: b4 0.14.3
Message-ID: <20261211-kasan-simple-skip-v1-1-975feb4d0c44@google.com>
Subject: [PATCH] mm/page_alloc: simplify should_skip_kasan_unpoison()
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, Harry Yoo <harry@kernel.org>, 
	Andrey Ryabinin <ryabinin.a.a@gmail.com>, Alexander Potapenko <glider@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, David Hildenbrand <david@kernel.org>, 
	kasan-dev@googlegroups.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Commit 53ae233c30a6 ("kasan, page_alloc: allow skipping unpoisoning for
HW_TAGS") introduced should_skip_kasan_unpoison() to guard a
void-returning kasan_unpoison_pages() using !kasan_hw_tags_enabled() and
init_tags (__GFP_ZEROTAGS), so it had to explicitly return false for
CONFIG_KASAN_GENERIC and CONFIG_KASAN_SW_TAGS first.

Since then:

- commit 6d05141a3930 ("mm: kasan: Skip page unpoisoning only if
  __GFP_SKIP_KASAN_UNPOISON") removed the init_tags check,
- commit 44383cef54c0 ("kasan: allow sampling page_alloc allocations for
  HW_TAGS") made kasan_unpoison_pages() return false when KASAN is off,
- commit 0a54864f8dfb ("kasan: remove PG_skip_kasan_poison flag") folded
  the sole call site in post_alloc_hook() into:

      if (!should_skip_kasan_unpoison(gfp_flags) &&
          kasan_unpoison_pages(page, order, init))

Furthermore, __GFP_SKIP_KASAN is already 0 when !IS_ENABLED(HW_TAGS).

Therefore, remove redundant guards from should_skip_kasan_unpoison():

- IS_ENABLED(CONFIG_KASAN_GENERIC) || IS_ENABLED(CONFIG_KASAN_SW_TAGS)
  is covered by "flags & __GFP_SKIP_KASAN" folding to 0,
- !kasan_hw_tags_enabled() is covered by kasan_unpoison_pages()
  returning false when !CONFIG_KASAN or !kasan_enabled().

This removes one redundant static branch in post_alloc_hook() under
HW_TAGS and keeps the assumption that __GFP_SKIP_KASAN is HW_TAGS-only
centralized in its macro definition.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
(Based on mm-unstable @ commit 6e0881316159)
---
 mm/page_alloc.c | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index aa1ed599c7c6..0bed264f4da4 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -1793,19 +1793,6 @@ static inline bool check_new_pages(struct page *page=
, unsigned int order)
=20
 static inline bool should_skip_kasan_unpoison(gfp_t flags)
 {
-	/* Don't skip if a software KASAN mode is enabled. */
-	if (IS_ENABLED(CONFIG_KASAN_GENERIC) ||
-	    IS_ENABLED(CONFIG_KASAN_SW_TAGS))
-		return false;
-
-	/* Skip, if hardware tag-based KASAN is not enabled. */
-	if (!kasan_hw_tags_enabled())
-		return true;
-
-	/*
-	 * With hardware tag-based KASAN enabled, skip if this has been
-	 * requested via __GFP_SKIP_KASAN.
-	 */
 	return flags & __GFP_SKIP_KASAN;
 }
=20

---
base-commit: 6e088131615932d9434d443b97ec29084b5e96c5
change-id: 20261210-kasan-simple-skip-77228ea2c9d3

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>

