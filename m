Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749336;
	b=lzz8KjeQZDVhFWb6Bj8omZXDUl4M8zS7wP1bAhRLgf4iToGmcFM2cHKsGNsaYmJ5ShZ1
	 OOz0xjFsGBuAI6LqLqpJ9omq9JKPC4J4KceSsL/7uDSqF11TiGyOXZWmLTyTW8FjJHTsj
	 h9fcSM6XMzC8rWrIp/Adn5oZphGp9y0fJWEcINNZK9a7X/cED0x+sThn4/Oi3Mv5hbd45
	 +m0SGFrC60+ZYku3Hh16zxy4zXA4CmLNSPymcZ1WpZFlpAG7NKnOc2JKa5yva9YNhGNGX
	 DHYYZEsFmD3mwqBxOqZTOsh5bx16nrrvdrLsC20Qt05z/X9ADxJnYCF8u1WgzQhI02g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=w453LNkfRbvTGkRW7rfROvJNR8qXqOybCF5HD9DKhD0=;
	b=NWhFF9/wmCX10i6pWlvib5ifE0KR6W4qisYjacxy3oisC98GuynpbEH+RQtyqFZthBNy
	 g3B/72u2IW+eqpaGFkEtkYmoT3ZooARckBVqV8htY+Yooc9q0htYpbwGJDFW56AlRoD2o
	 0U4fHUX9Up+2TA5pbH6f6ivMhR/phpXOrTJ7A5Sd2Y10LerVJz9EEHFYj15uKp8xAO0xz
	 OBW1mdXdzz5M3+nTr110c2Fe2UeYLCooFMEjXVNF11zlfO6LvFnuy8vCGixDOhrlx3aES
	 mSi23OUhAfFnRW0whDTWEbPwAIpUQs+Bz0eBWEZ/pYjziPHkj5a0fuvFIULy45CJ/3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eWHLzhZj;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE4A9606A336
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE4A9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eWHLzhZj
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5f9938cso5636243c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749335; x=1797354135; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w453LNkfRbvTGkRW7rfROvJNR8qXqOybCF5HD9DKhD0=;
        b=eWHLzhZjJd/e57S0AIdIR16RZui3RNQPRaoamPgQUPuO+GAbspx7axp2VAKvEAtP8B
         sO7TaFGs0HsNwBnbcm8N/zXYsouf/QLxCxVOrzk9SlcnRt87yN6vHu0nJuPm5UGjz5Yj
         Jyf1a6GCGiCL3fodonXRR16Iq/gh3g9oLUJNpSk9+MCoTmRPKvE2CZQGNixH6PKqb4bK
         gbr6N/5RkEAV8q7Q1Li8bJ1x48KcnnmFoFLPnp7ymzW9ZkdxWaGucvuFmu7kcqLoAyFy
         QEEWj1Id9AfgJS72uYpq42mNRRqIf2A5QZOQFn5MhBGIHlDwOFKyV495aNvmCvj6Aqbx
         aUVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749335; x=1797354135;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w453LNkfRbvTGkRW7rfROvJNR8qXqOybCF5HD9DKhD0=;
        b=bsBSFE9dixwMijsGePV6H4/qHfZC7SQ3OldifgYt4IGvGB216oUe0nNJafUhfGD8N2
         RBTvxh++3UbT+v19hU7cMhb10dJzLWILKdfGZdeZBQFDEgptwHQV37wWD6QlTu2qjzKH
         ep5wVZ+IQqxgZyUdnE5no2Rxmt7sseu8NupwsaYqVHttLmMlWuwdvnWHLX4yV3C8pfDq
         ds5rRwVKZgKc3ea6pO2mbDb+U+mBdfnsZ3+B/p5nqc0Gc6CY5z///E+ZsibzuEqPII9W
         WlTQi53FKhUqLPbNPuI9yA0Jy17piwEOzUX70evIe2NBJU1Kpq/TSClzh1v4WRSu1Oc8
         1zFA==
X-Forwarded-Encrypted: i=1; AL+hErHKiY/xmuCvAlCHziKsd9leGF74InO/r17NEkxRk1PP++skY3HjycZK8t+FOLGNoIAylVdoYbIKruxK1oE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9AV3QHlb0DguCJhPY72OU+Dw5f7lbzg1x702SkvyLahdq6m4XR
	V1S4hNZt5UsKbLDeBAPH8pdX8NO0vVd+pzI28LtlZYfzfGrBKKkOe17W
X-Gm-Gg: AZFdTZdTVnTr4iHdoi2VgL17V6S3yVP0Kp0mZ+Iq3rBZ1p74zqY7epNOy3tx7OAVPZS
	2+tOVx2MATKgMQd+mRUgqvsEB1eobrFgaVyn9VhMUETygFjTd7Y0XU/8lugHt1bsVkkr0eEa8J8
	LhkIdP4vDb0WuhBN2oj/kDNKIkJ1yMALEALEXKhEOOAxd8r/toHk5+hAYMUbgCICwsv/UabUCgK
	qc1h4EZYfKzlFvW6iwSIWw3lwsosHMA4zbHKAkBPTH3oOYpBIm/ifb+JVBEi/GeGcLcEUY/rbwG
	tiknSsXr43BfqiVBH1MSvNZPF68xX0FfZZLOM8Upa2CspejxqZk1sIoIwEXQLfPP1qsBHedsWOp
	lbS41HlKLfOAnBrHqgs2kwTLui++umPldF4Y/X+4Tv0LXt+XR0+hlDyVsJJ8eb9mXlX+E7dUCvi
	aNpQolP3XpvXCf5cSEpLv8KXKo0kWL8W5apWRGFIH1VFjGRitSQFKasU12lXSwt06IYlfCmUn4w
	4jl74XuSdUW+objoCP2kJXONnASR/DAVHwBX48WmXOBxETzNxQ54XiEpsVY+8703lDta51ubHgF
	KwBuCbDxCJiFBPTk3wkthXTYAParGXGO5pezyIpXqtMTn7+19I74ckSj5qk=
X-Received: by 2002:a05:701a:ccce:10b0:1b5:7148:95b5 with SMTP id a92af1059eb24-1b5d71033ddmr13211291c88.8.1796749334766;
        Tue, 08 Dec 2026 09:02:14 -0800 (PST)
Received: from [127.0.1.1] ([110.9.142.4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6451976sm42447117c88.10.2026.12.08.09.02.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:02:14 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Date: Wed, 09 Dec 2026 01:58:10 +0900
Subject: [PATCH RESEND v2 3/4] mm/slub: copy only the requested size in
 kvrealloc()
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-slub-calculate-sizes-dead-return-v2-3-cb6b2be5e5db@gmail.com>
References: <20261209-slub-calculate-sizes-dead-return-v2-0-cb6b2be5e5db@gmail.com>
In-Reply-To: <20261209-slub-calculate-sizes-dead-return-v2-0-cb6b2be5e5db@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>, Harry Yoo <harry@kernel.org>, 
 Vlastimil Babka <vbabka@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>, Danilo Krummrich <dakr@kernel.org>, 
 David Rientjes <rientjes@google.com>, Hao Li <hao.li@linux.dev>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Michal Hocko <mhocko@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
 Sang-Heon Jeon <ekffu200098@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796749321; l=4730;
 i=ekffu200098@gmail.com; s=20260723; h=from:subject:message-id;
 bh=3qUoCwMrbwIPvHaFShOChKrrszEO4jcyXxh33sSBAU4=;
 b=qB0ubSH93kSAPPe5HlYxn5CTDM1ut2iMrZGLTMhYd0gsfNtwwdwcxFCr08Xr0vpEiRFoWc9L8
 40fg73R/OGtDGiwDZuvX7xS2sZYe+YKbmtfXCSwKi2kdCq19ZoOgPgh
X-Developer-Key: i=ekffu200098@gmail.com; a=ed25519;
 pk=LAMITDi51RK/pAL8zOGzYEnuA92ed9a9bPklFCRuhf8=

If SLAB_STORE_USER is enabled, the requested size is tracked and
kzalloc() zeroes only the requested size.

But if kvrealloc() falls back to kvmalloc(), it copies the bytes beyond
the requested size up to ksize(p), which might be non-zero even if
__GFP_ZERO is set.

So factor out realloc_orig_size() from __do_krealloc() and use it in
kvrealloc(). Since realloc_orig_size() returns the size of big kmalloc
objects, remove the zero handling of orig_size as well.

Fixes: 590b9d576cae ("mm: kvmalloc: align kvrealloc() with krealloc()")
Suggested-by: Harry Yoo <harry@kernel.org>
Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
---
Tested with the module below, booting with slab_debug=U
kfence.sample_interval=0.

Before: repro: 10 non-zero bytes
After:  repro: 0 non-zero bytes

#include <linux/module.h>
#include <linux/slab.h>

static int __init repro_init(void)
{
	size_t i, cnt = 0;
	u8 *p;

	p = kzalloc(80, GFP_KERNEL);
	memset(p, 0xff, 80);
	kfree(p);

	p = kzalloc(70, GFP_KERNEL);
	p = kvrealloc(p, KMALLOC_MAX_SIZE + 1, GFP_KERNEL | __GFP_ZERO);

	for (i = 70; i < 80; i++)
		cnt += p[i] != 0;
	pr_info("repro: %zu non-zero bytes\n", cnt);

	kvfree(p);
	return 0;
}
module_init(repro_init);
MODULE_LICENSE("GPL");
---
 mm/slub.c | 60 ++++++++++++++++++++++++++++++++++++------------------------
 1 file changed, 36 insertions(+), 24 deletions(-)

diff --git a/mm/slub.c b/mm/slub.c
index 8e6e900fc39b..187d43372d0c 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -7029,12 +7029,36 @@ void kfree_nolock(const void *object)
 }
 EXPORT_SYMBOL_GPL(kfree_nolock);
 
+static __always_inline size_t realloc_orig_size(const void *p, struct kmem_cache **s)
+{
+	struct page *page;
+	struct slab *slab;
+
+	if (is_kfence_address(p))
+		return kfence_ksize(p);
+
+	page = virt_to_page(p);
+	slab = page_slab(page);
+	if (!slab) {
+		size_t size = page_size(page);
+
+		/* Big kmalloc object */
+		WARN_ON(size <= KMALLOC_MAX_CACHE_SIZE);
+		WARN_ON(p != page_address(page));
+		return size;
+	}
+
+	if (s)
+		*s = slab->slab_cache;
+
+	return get_orig_size(slab->slab_cache, (void *)p);
+}
+
 static __always_inline __realloc_size(2) void *
 __do_krealloc(const void *p, size_t new_size, unsigned long align, gfp_t flags, int nid, kmalloc_token_t token)
 {
 	void *ret;
-	size_t ks = 0;
-	int orig_size = 0;
+	size_t ks = 0, orig_size = 0;
 	struct kmem_cache *s = NULL;
 
 	if (unlikely(ZERO_OR_NULL_PTR(p)))
@@ -7044,23 +7068,11 @@ __do_krealloc(const void *p, size_t new_size, unsigned long align, gfp_t flags,
 	if (!kasan_check_byte(p))
 		return NULL;
 
-	if (is_kfence_address(p)) {
-		ks = orig_size = kfence_ksize(p);
-	} else {
-		struct page *page = virt_to_page(p);
-		struct slab *slab = page_slab(page);
-
-		if (!slab) {
-			/* Big kmalloc object */
-			ks = page_size(page);
-			WARN_ON(ks <= KMALLOC_MAX_CACHE_SIZE);
-			WARN_ON(p != page_address(page));
-		} else {
-			s = slab->slab_cache;
-			orig_size = get_orig_size(s, (void *)p);
-			ks = s->object_size;
-		}
-	}
+	orig_size = realloc_orig_size(p, &s);
+	if (s)
+		ks = s->object_size;
+	else
+		ks = orig_size;
 
 	/*
 	 * If reallocation is not necessary (e. g. the new size is less
@@ -7083,7 +7095,7 @@ __do_krealloc(const void *p, size_t new_size, unsigned long align, gfp_t flags,
 	/* Zero out spare memory. */
 	if (want_init_on_alloc(flags)) {
 		kasan_disable_current();
-		if (orig_size && orig_size < new_size)
+		if (orig_size < new_size)
 			memset(kasan_reset_tag(p) + orig_size, 0, new_size - orig_size);
 		else
 			memset(kasan_reset_tag(p) + new_size, 0, ks - new_size);
@@ -7103,10 +7115,10 @@ __do_krealloc(const void *p, size_t new_size, unsigned long align, gfp_t flags,
 
 alloc_new:
 	ret = __kmalloc_node_track_caller_noprof(PASS_KMALLOC_PARAMS(new_size, NULL, token), flags, nid, _RET_IP_);
-	if (ret && p) {
+	if (ret && !ZERO_OR_NULL_PTR(p)) {
 		/* Disable KASAN checks as the object's redzone is accessed. */
 		kasan_disable_current();
-		memcpy(ret, kasan_reset_tag(p), min(new_size, (size_t)(orig_size ?: ks)));
+		memcpy(ret, kasan_reset_tag(p), min(new_size, orig_size));
 		kasan_enable_current();
 	}
 
@@ -7272,10 +7284,10 @@ void *kvrealloc_node_align_noprof(const void *p, DECL_TOKEN_PARAMS(size, token),
 		if (!n)
 			return NULL;
 
-		if (p) {
+		if (!ZERO_OR_NULL_PTR(p)) {
 			/* We already know that `p` is not a vmalloc address. */
 			kasan_disable_current();
-			memcpy(n, kasan_reset_tag(p), min(size, ksize(p)));
+			memcpy(n, kasan_reset_tag(p), min(size, realloc_orig_size(p, NULL)));
 			kasan_enable_current();
 
 			kfree(p);

-- 
2.53.0

