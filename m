Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017923;
	b=rlsVQf35typ+eNzbYu4d6YQL+okYY60zRieKKZs2AmhslVTjNed4Rz7yBI3YxwZRqvKE
	 KGh0a23yhRlfOq2FCMBifnsnmTkCmKyMR8xj/X7zaqPg+uORwnIwn7As7hrQrP6XHw1/7
	 LdPxtBAaIv9yLp8EoY7rwim+I+m2Bc2DNjv2AwTwqJjY4IOXRUjReUHd0suNmBpicrWrE
	 ZkB+wq+T4G2nEI+sgOxB7/hJFcvAi91J01qbvzCwL4kJSPLW+CswK4WD0kGIiqYqSLJhS
	 zUsUzBEXjQxe5j4pyeIpPV8pXW7/ZgCgOxtwC7US6xxOsasF5L2p3cpREA6rSwbzp3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=+7KHZ/rIv075cQ8aqCpVDItqx7hbUwjQeb/CrEGBc8o=;
	b=ZijsVUlxLOcHb7rggpUKlewYkZoeiThHhOtcL5FaVfXrmjM7S+hWCiMLXnAUlbqTfTuS
	 VPtk0nBqJcRBDnh2jU+n/bso6O89efiZd12Zx8tQ7jeoDk2FLQ5jINgUnqGdeQ+YOsUHX
	 oO+nNL2Gu6REuEYcrCprW9Z595Zj05OJO5lZtoQkyJ1bkAiRE1Jgacix4yh+DaJcr45OI
	 xKIdb/jDUGh4syj4Xe+jYzNDXJc7BlKracDqtkkVQGlvmNStAvPbdgKmOOZGGfyDAAwyr
	 yxmWvM3IIn7ax0PgkmGkpldMs/Vy04MDgk7QNDr56VdgAPPuYDe3Suo/XV3YT/0d2qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SgwJmUAa;
	arc=none smtp.remote-ip=209.85.218.70
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED4A6606A330
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:38:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED4A6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SgwJmUAa
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c525e30e645so84021966b.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:38:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797017921; x=1797622721; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+7KHZ/rIv075cQ8aqCpVDItqx7hbUwjQeb/CrEGBc8o=;
        b=SgwJmUAaTh3kCNaam0MBqI79TBrFzChZd98XJo1artDao52hQneEV0C/67yAVO+fAh
         weFu0KgAnw2jQwmbacZytWRG6DR+v9b8muJeL8bb3W/MD5NNAu1DytWlFxRmVj0KqwX6
         hrzqc7LUz2mxODH8pp3LE6ZIHnEALaw0Ji6AmcORcLzVT9jKsDn2DNDaYz+5BpTQp2O3
         llNybIjnK8R+cSi8UWzw2RNh9TVtgH2ma3eoZpJpoB0ZTZ4UUpIdvSVnxTDgzFg5wN5z
         TVRH39iIVigpCp7hd4zHSrOLRRBr/Eaxp/vsA3E3vFkZ9pTDdBdTmoU42/26yF7icUEr
         h3dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017921; x=1797622721;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+7KHZ/rIv075cQ8aqCpVDItqx7hbUwjQeb/CrEGBc8o=;
        b=loBuLG0GVheqKEH7US1vkXGjKLvC9gYaX+aQj2BGvEs9D9J016JbglXbbv10V2+lON
         N2vMOZmdmf5uZ0hiNOW/Zn2aFQhubdOgCKwA5Gi4S8NUDnxWnSJQQAZsjT9iWRsB2xca
         +gkt8G9NmZYSj/AR9i0uNIU/iNwAxkJbxbgcNo5H9cT3+iKF8Ort8QH/jMurqTiXeQUP
         9YpGLCAijF5xt+kpj+etJJLM/wlrvWprFbLk2GKWmOLlnWUJpvWlVwBEdxnD9SwLA51A
         Z9NA/lYNLH1thxv1APfg6LXWCyoWNnCBA1XLtxXe63kc9KsdB9VKIenfo3k61a72TcRB
         qRYA==
X-Forwarded-Encrypted: i=1; AL+hErE4JfxvJrTE6s++BmkBAK6Yo2lhsNioIp/juqf2rhDIEShk+J3IHNjUMqrtMIXMUwhf/i+sJcf7aEl8Mdk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgEpJO93d39tPzXH920U5q086HurNjzgy2LD3ZCJWbD3GYmaei
	KY30fqc2fQrWFxq0qio+yUxhcr+NnNanlYtTVWfSpWt0Wv15DlHsXiejvH9Mq/cN3emIaa2b3Ug
	cZQ==
X-Received: from ejqk20.prod.google.com ([2002:a17:906:5794:b0:c55:9173:2d09])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:3f96:b0:c55:8af2:d1d5
 with SMTP id a640c23a62f3a-c55d1209954mr259303666b.39.1797017921353; Fri, 11
 Dec 2026 11:38:41 -0800 (PST)
Date: Fri, 11 Dec 2026 20:38:28 +0100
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
Message-ID: <20261211-mm-dedupe-init-on-free-v1-1-5cbb12ae5325@google.com>
Subject: [PATCH 1/2] mm: Fix user_alloc_needs_zeroing() comment & flow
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

The comment was introduced stale by commit c51a4f11e6d8 ("mm: use
clear_user_(high)page() for arch with special user folio handling"),
which referred to the polarity of alloc_zeroed(), the helper it was
replacing.

So fix the comment and split user_alloc_needs_zeroing() into its two
conceptually separate parts: either the user alloc needs zeroing because
of a hardware property (early return) or because of an allocator policy
(default return); no functional change intended.

Use want_init_on_alloc(0) instead of the open-coded equivalent.

This prepares for future changes to the helper.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 include/linux/mm.h | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index 3826e51b1bc5..f098b81f1d55 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -5672,12 +5672,12 @@ static inline bool user_alloc_needs_zeroing(void)
 	/*
 	 * for user folios, arch with cache aliasing requires cache flush and
 	 * arc changes folio->flags to make icache coherent with dcache, so
-	 * always return false to make caller use
-	 * clear_user_page()/clear_user_highpage().
+	 * make callers use clear_user_page()/clear_user_highpage().
 	 */
-	return cpu_dcache_is_aliasing() || cpu_icache_is_aliasing() ||
-	       !static_branch_maybe(CONFIG_INIT_ON_ALLOC_DEFAULT_ON,
-				   &init_on_alloc);
+	if (cpu_dcache_is_aliasing() || cpu_icache_is_aliasing())
+		return true;
+
+	return !want_init_on_alloc(0);
 }
=20
 int arch_get_shadow_stack_status(struct task_struct *t, unsigned long __us=
er *status);

--=20
2.56.1.987.g2ec0ab4260-goog

