Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017924;
	b=UxVReJEcBqZ+HKMVWm5tol3dtj18gxGElN685Q+7e61hGKKgNbagayZ+fR9F8daZgCIU
	 V7pxNpeYIra7ckyeBm8mSVIuyNknUyV4ejs4Xiu3xqN2VIzX0RCM5fKdSVfAd/uuNfjEi
	 1p8YqwIEyt2fZGtEqT5go0IeFX879mEpmTe7rGc7adodzJoFPlsI5pRYn2pbdLlD5Mc2u
	 hLefcrztIOH7VJQYgawJvXQmdu+1vFdswR1m7L4NfiWF6wt0L3CXDpZzsk0pOF5WvOe1z
	 SrmSgUAs3iSjI3NFQHCnslE1n+jdOYZ84ieNnGtsUitPeNNKy45+16vqx0kew+EBsyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=0/ZAM7+/sWreDQK5ZSs7bK/yz0g1WGxJvYavRUF2o54=;
	b=Ii6Qkx1FTnxxsAz57SIrocuqhgQI9fSNXFMwaRfx/8e1KShFweErGqUjVi93Y7o7LUYA
	 uEzDZ3B1TJ5UEDrGy7IPvZ6VnoyQJ7P0KZx5K2lZfWrGXAWXAG0v5KKiFqrI+NPgZWjZ/
	 jAzvsv9Omp62LRStCuSGQK2tVrGYQ+2CjzTO7KcsKNrPDe9wCvbln3LcM30OfygJUwVF/
	 E0vWYG4QL01QcRAzeoX7/y8gEsTZvfoXGZaRxEiNi1Q3Jur1vPTyUE5TYQfDp2ENveIU8
	 7ABdFbO5V8ZstsnqqAe/AWO6wxq3HRik3vNls1T90QEM64y5q/DXWTDGAV00LK7JJ6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hkRxAYu+;
	arc=none smtp.remote-ip=209.85.218.70
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ADA0606A33B
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:38:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ADA0606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hkRxAYu+
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c542cf1dd12so121197066b.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:38:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797017923; x=1797622723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0/ZAM7+/sWreDQK5ZSs7bK/yz0g1WGxJvYavRUF2o54=;
        b=hkRxAYu+QFQ/YiGgzSNHlV6ZFUdL5Y6OBSjHXGBXZnwIC4ly7iFEhvNVHXZrMvg3Jr
         ItSwvKRvlvRe2ryQcBAIpVHN9RZ+lJSyWx7Q0sCNCmsyccG82upTp6s7UhHBszLbfwoZ
         VaGYOu3d7aELXUnXcsemI8llDhIMVBcC9OuYIATlaTgeDoSiFqF0i1AZovzB8wc37dL5
         KXyL8Y3iJUpIiqxH4KbLu7PxLp3FTU99ujKNI31aoLfMAwXUdUxercbs43UvYI/xuJjb
         PX/NVYF3y4mnc6aY3hfJoc0S1DoD37TMKUEigTzL8K4KJeOkuyqK44osie/eXvxTXrPs
         4eXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017923; x=1797622723;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0/ZAM7+/sWreDQK5ZSs7bK/yz0g1WGxJvYavRUF2o54=;
        b=BB5S1sEc9WtcvpuHWD3PoNTL9uoMeYAlkpe7F7+E1gORXn404oMnTKYnAaz42nTf3R
         5APXLGiePvigLrsYR6cKj7o0NRTMNUQ0dWzisDcHDYEAUdp/D5P3tjcn8Jb6Vqzaf7t7
         myP2/i2I5vpBpYupzIp4rjQRIJGr5u9hPyPw3HKZsQCkoyhLa0S2SqBdY3X1wKHVOyOu
         kJ2I2yy6U33rAWTf7as7Sfu4h7zsosKKmIPz5iQUmBEt/x6I8AstQBoj4iRxhddqUTGe
         RHXIa0vrEnA1NS8B6bAbVMgU5ArI5vV6nkbOWG+8T3LiG4QqB9sp3eNUVbA5OiNRsFeR
         0IWA==
X-Forwarded-Encrypted: i=1; AL+hErHX59t9p8X4x/8Bp3QKO3nu/KB/AvzfQalchJgzpv92rkkVy6E4WcL4K/YkWEAd8MUKZHh7Qf5OPQgIcXA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3oUsOv7vH6eiupPERcFqTPKdtZKqV4QWVYdFJlFrfydCC5Ewf
	1kOZ29xR+DalrY+RT0wcZzAs+YRHRNYL3l4/dnru+izbHcbL+BJ5hfAgy9hBG1z8AULvfwkGKBg
	KYw==
X-Received: from edgd12-n2.prod.google.com ([2002:a05:6402:a50c:20b0:6ba:903e:952a])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:a6ce:10b0:6ba:5993:cec5
 with SMTP id 4fb4d7f45d1cf-6c16ce85262mr1875484a12.35.1797017922675; Fri, 11
 Dec 2026 11:38:42 -0800 (PST)
Date: Fri, 11 Dec 2026 20:38:29 +0100
In-Reply-To: <20261211-mm-dedupe-init-on-free-v1-0-5cbb12ae5325@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211-mm-dedupe-init-on-free-v1-0-5cbb12ae5325@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-mm-dedupe-init-on-free-v1-2-5cbb12ae5325@google.com>
Subject: [PATCH 2/2] mm: Skip zeroing user folios under init_on_free=1
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>
Cc: Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Alexander Potapenko <glider@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Barry Song <baohua@kernel.org>, Geert Uytterhoeven <geert+renesas@glider.be>, 
	Hugh Dickins <hughd@google.com>, Kees Cook <kees@kernel.org>, Kiryl Shutsemau <kas@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, "Liam R. Howlett" <liam@infradead.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Matthew Wilcox <willy@infradead.org>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Michal Hocko <mhocko@suse.com>, Mike Rapoport <rppt@kernel.org>, 
	Samridh <samridh@modal.com>, Usama Arif <usama.arif@linux.dev>, 
	Vlastimil Babka <vbabka@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

When init_on_free=3D1 is enabled, every page entering the buddy allocator
is expected to have been zeroed in __free_pages_prepare(), an invariant
which post_alloc_hook() already relies on when skipping zeroing (even
ignoring __GFP_ZERO) if want_init_on_free().

However, user_alloc_needs_zeroing() does not check it. As a result, its
callers unnecessarily re-zero already-zeroed user folios on fault when
init_on_free=3D1 is set. So extend it to check want_init_on_free(). This
change does not affect architectures with aliasing caches.

Note that order-0 folios were not affected by this bug on major
architectures providing their own vma_alloc_zeroed_movable_folio(), as
they feed __GFP_ZERO into post_alloc_hook() which already detected and
adapted to want_init_on_free(), as previously mentioned.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 include/linux/mm.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index f098b81f1d55..5ed148df78c5 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -5677,7 +5677,7 @@ static inline bool user_alloc_needs_zeroing(void)
 	if (cpu_dcache_is_aliasing() || cpu_icache_is_aliasing())
 		return true;
=20
-	return !want_init_on_alloc(0);
+	return !want_init_on_alloc(0) && !want_init_on_free();
 }
=20
 int arch_get_shadow_stack_status(struct task_struct *t, unsigned long __us=
er *status);

--=20
2.56.1.987.g2ec0ab4260-goog

