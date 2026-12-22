Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956707;
	b=jQAoC5yfun/sDsj3Oeh2dojT9LDh1JbEaYLbyhF43HhJURH/qhy2tYxUsQ5bJNReYwai
	 hCiZw51pPKuE0JwYCBGbYNggSxiaEUTmTdtu8Ch1NgQGGHSF6Uzn4A1pKe59v+tPi+Zda
	 GpeSY5sbMssehibKpypVfxeym2UOdlCDL8RCtZ6600nLiqGAc5g9w2Oj3tyCM3qA69rY9
	 iLS6WHl89hhs+DxwbZ1Mktgj6JYW2DpiaiCIDLTAx1FEagr8zyvSMNK1wUaBO5i41Fgk9
	 mB8TkrkMj3Jyd5XQoU/a3Ysu+h/I8a8qIqvr0XI48dY06ATpj35baZrwNh43bBBu9QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IPIgGCGkZsUomVZyozP+7IfyzuH5mtMUlIWom0R/4y8=;
	b=WlYvzbuen+Hgt6FajnS7R848pYu4ZPkfNBJtRp7acD/kJ1z1RnVH5Wh3HkwhWJAFkGNk
	 B9xVURUL91bsDvBay5ID9IwP+Hgpmlt2IgsGOVd9Fsn+mHorrq9AAxlbG2Bu96fDMwYXq
	 bmwPMkSjGEQrX47057ZcHp4THKD1Cm9OecVTxwtNNBnGr3IX8R2GXd/Ab4oG9N/dELV8T
	 7AUKpSo8HdSWyIAuHQx/lpF4L+JsYHgupOgvGmfIW9AcRJ3CGZc8+vFXr05UFvuA3eHmg
	 9UpxyCtfkfFwRyBuTKcLRUYJRYml7SdgJsrwqoQvLy3KOddo036uLLfMEEiNTnQKmjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=readmodwrite.com;
	spf=none smtp.mailfrom=readmodwrite.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ipZ2+5CB;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13250606A337
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13250606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ipZ2+5CB
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ef97ca265dso554407f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797956705; x=1798561505; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IPIgGCGkZsUomVZyozP+7IfyzuH5mtMUlIWom0R/4y8=;
        b=ipZ2+5CB7Rgg591hQgFNV0wFzqDNL12a3WckViIt/o+m2n2d5gL43sZQHelIb5JeP+
         Q9xpCDBhYHT2GZYQHe+XIrOGlFUOr/y/mmt5mSW7aPEoaJzgCUKIdH/EoWkJ6LWAnFlr
         +xDkfnqLYaOLIcx0G6A9RJdhjDsGe2MdlodjL4o8xMgkugJdN7oreGrGafl3tIRX9KmQ
         2yFLFFDk81FcTnlrxqmzg7CaGiTup4fL8SZNKS0i1kaJBK04rIKCQ+Y0+L6NQKW/GLWe
         F3GxPqkC2EpMmXi/SwJwXTE8GRxLELPT9RGV5klh5IO1IqZeFn2VSUDL2WxgoXguVpqK
         rcFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956705; x=1798561505;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IPIgGCGkZsUomVZyozP+7IfyzuH5mtMUlIWom0R/4y8=;
        b=RqY4RrB8UArIeZ+6DcRGLgWOAUJCfQ02Lt3SnQFq3kMuDzYKOpB8qBgelKqHV8FFLM
         aNeVaEXhO6FKWeLPVimefq0gtLBlZAJMn4kLvFma6UxKHfGIlfBhtLo0s0fI/W0+IkS7
         E0koRBdYLpnHzn4rymLlKi6rpKcUc6qcx37Dty9cMFDp7TjhUy8Ae+4AwQpshOWxmvwv
         G193bO0neO59tgWWRx6nbv/VnmsL3FZKbv35Ktr+zwUnKm5VXVd0fO3xChXFMqYqQcP4
         Zgv3KSRjsErpxXfNnnL/r229Zb2KgzhoC1ufAZ0jRIzvmsbiWx6chRvc8lplYYcs7vOx
         kt6Q==
X-Forwarded-Encrypted: i=1; AL+hErEloBVYs019cm0gu/hiRxN+vXARI6EK2Pp/Bzsma111LcgkqFZeIGXIG47mLtLanFGpxf0xYrIDfyTen7o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWf1dR5HwE4s5M13lN+f25C9vaVnXHJieeiQNdbNk3P52Lgtxe
	kl8HNd8vDVVpePPRHsvVSKyOG6tNgZNnPQLnvXZkR6ntx0N6c2nipt0kYU3nT2gUGF8=
X-Gm-Gg: AZFdTZedZB32cBQT8gBGm78DuQOw7wTdxgx5NI6E3TCIESMSpUwozjs0NsN4K3WwhW0
	+28r0uDJqv8JZ4QPDYT9aqDJ7YrmN1zOkJQrC5eyknnoUTfbAu99VK21QGooJJPNUvY3e5kWf2O
	28Y1iEfQfHzXJrEZLZLqMMfsDSbhz0/DsjDJVZs2LAJMbfbobhUIIC05YZNu2Afq58vVdaWgsYm
	gKTa0v8w7bM2+SlJCXxPrB6kNSrdaOvYjgIT17Vjbcqzn5DeY6gsKFaplJpbLZRJH/NaB2t/AJV
	Rv00k6aHnXm2DkE2AgwbUhfsRQMYU2uzVoFITfKfhv4ly7/JWZOLq4h99ra85g9Ivh68KDcl/tp
	0o/EZGUz50kMa0Va32GLTTy8lNynArLXN/89/GByP7blQZXPrZqcEAHc4OrQJ00uaEovcVuTgM+
	Qft6uLTHuueMuFpinWUkr9yVN0Dt/MN0iI3HqvIxm37oJHrZmeb4sBGieBEgKRbckPf12tRowhw
	R6xZFb+T1D+jD/ui0kJqhfdD/MdsNIqhLRe8P+9DSlazz9nnlp3beLiDtdcaTN22O9EBi1jzKX5
	CKP/dy8Ep11I7oHuSF8s1VH85IR1sBnRADJFzh+a3vFuNex3eKGVmyEG4EScCX3xPdvy92xMbJJ
	DwOhW2bVcvxePkqoUtfPjrbM=
X-Received: by 2002:a05:6000:40c9:b0:4ef:f7c7:a3ff with SMTP id ffacd0b85a97d-4f00dbfcee7mr4518629f8f.20.1797956705343;
        Tue, 22 Dec 2026 08:25:05 -0800 (PST)
Received: from mfleming-Dell-Pro-Max-14-Premium-MA14250.. ([2a09:bac6:37aa:278::3f:cf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm14470322f8f.42.2026.12.22.08.25.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:25:04 -0800 (PST)
From: Matt Fleming <matt@readmodwrite.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Marco Elver <elver@google.com>
Cc: Alexander Potapenko <glider@google.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Oscar Salvador <osalvador@suse.de>,
	Vlastimil Babka <vbabka@kernel.org>,
	Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Jani Nikula <jani.nikula@intel.com>,
	Jan Kiszka <jan.kiszka@siemens.com>,
	Kieran Bingham <kbingham@kernel.org>,
	Omar Sandoval <osandov@osandov.com>,
	Caleb Kan <calebkan1106@gmail.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kasan-dev@googlegroups.com,
	dri-devel@lists.freedesktop.org,
	kernel-team@cloudflare.com
Subject: [PATCH v6 07/10] mm/page_owner: Read stack traces with stack_depot_fetch_into()
Date: Tue, 22 Dec 2026 16:24:48 +0000
Message-ID: <20261222162451.986282-8-matt@readmodwrite.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222162451.986282-1-matt@readmodwrite.com>
References: <20261222162451.986282-1-matt@readmodwrite.com>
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

From: Matt Fleming <mfleming@cloudflare.com>

stack_print() reads stack_record->entries directly. A later patch
stores compressed frames inside struct stack_record, so rather than
decompressing those frames let's use stack_depot_fetch_into().

Copy the trace with stack_depot_fetch_into() into a stack-local buffer
with PAGE_OWNER_STACK_DEPTH elements, which is the maximum number of
frames page_owner saves.

Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
---
 mm/page_owner.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/mm/page_owner.c b/mm/page_owner.c
index cfc31c92d7657..16429e70e00df 100644
--- a/mm/page_owner.c
+++ b/mm/page_owner.c
@@ -1068,8 +1068,8 @@ static int stack_print(struct seq_file *m, void *v)
 {
 	int i, nr_base_pages;
 	struct stack *stack = v;
-	unsigned long *entries;
-	unsigned long nr_entries;
+	unsigned long entries[PAGE_OWNER_STACK_DEPTH];
+	unsigned int nr_entries;
 	struct stack_record *stack_record = stack->stack_record;
 	struct stack_print_ctx *ctx = m->private;
 
@@ -1083,8 +1083,8 @@ static int stack_print(struct seq_file *m, void *v)
 		return 0;
 
 	if (ctx->flags & STACK_PRINT_FLAG_STACK) {
-		nr_entries = stack_record->size;
-		entries = stack_record->entries;
+		nr_entries = stack_depot_fetch_into(stack_record->handle.handle,
+						    entries, ARRAY_SIZE(entries));
 		for (i = 0; i < nr_entries; i++)
 			seq_printf(m, " %pS\n", (void *)entries[i]);
 	}
-- 
2.43.0

