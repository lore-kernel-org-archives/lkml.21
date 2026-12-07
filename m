Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650708;
	b=nAiKaCxwEy+2L8wrQsbKV6uuU8BRlbTdUwjwmoWRF6mM+OyRMDnK+NVbsnucrwn337Lh
	 RTn1krTO/jD36r3us0EEkQFq62tj/Q37Z8uw416aGmpxdD7B6+XJzEwlDhJUJo/xex+8m
	 2yB3hOaRA6p9xFcSoZ9vMyGHKrEAAqn8OkSK6IgMDetHZ28V7fjDubdYGEmBo0VC2NloA
	 Aza/j2EZUeoz8h2pJk5Tg/fGcietMiyI3lRtsoJHlWcMkrZD/sRYpT2oqRhOCv0FKFhhV
	 yC1qmpdSGIQAbgQDLaLEhugP8HW9/Bzr0VIY3FJxrFxdvuFJS8W8/jkomgTaA8JtXNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fcWwNEHkYlUPLQ8a1nsTOUqqcSFaeduCjApaxkKfvSQ=;
	b=qklSH4V8Ubw9xFh55m8dbZF3gZLk2Eyjy5seM3SX8P1ISLK+e9Eb3+7ZoehtKLyBwf3+
	 5KAjyeXlICsvtFLGmDjgImyu9JLKh6YyTE8AemssgXY27+6ufip2arolssIG3J2IuA5Fn
	 /49Nq6WxRnpNEILNMEahy2QVWH0AHd0DVP5DX5f5Q1FGDwW+BuBZqfBaEAvoGGsTQwrkp
	 Ii6XA+LkORBy/4joh/Um29gmCeCjx31Ke+/F16UcOQXxiz3g8DPOUU8SL8VqRQNgZkSVh
	 Tsz+8Ps85gLKgUvbP4s1+giirKZ5KLEJ3/rwxtkzbi3z70NN73bGO7mnDVva+89bdRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=readmodwrite.com;
	spf=none smtp.mailfrom=readmodwrite.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=W+2CvtKS;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A94A606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:38:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A94A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=W+2CvtKS
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5336a723adso282586866b.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:38:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1796650703; x=1797255503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fcWwNEHkYlUPLQ8a1nsTOUqqcSFaeduCjApaxkKfvSQ=;
        b=W+2CvtKSSv2H3xKN5KzfZ1c9ZJCJEuShFtCfvs9OdoAj2tdnzV4XJh/4QJ5ZENobK1
         egALC1RjyttW8D87oPJ4MEbEt8met3rH70lvibCdsT5lV37TrpYFTalPM2NofU/F3M9L
         pM47pzyZB2my17760cSKZHYlirC9AtMh86kzuWjL3SCnqIrZM/JU1hv12LPJARIpT1Vs
         dCt7+BK3FcO1r2yqYCTrN4LCZeJlbPQKL0UOFZ9QGTNVzwuLuDf3B6ojC05xTV5d88br
         Rb4K+vnnf/B/mj7yllyBqVvdyVRcH2hyP6N4BKyV1EMsbAImAyyMzuY0bMNVs13ji8DA
         onuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650703; x=1797255503;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fcWwNEHkYlUPLQ8a1nsTOUqqcSFaeduCjApaxkKfvSQ=;
        b=aK/K3SZklcyb4Kra4ErPsjquyPJN4fK0SiqGEHNbGiwVZY+W3SccTqguuRPBecue/v
         aL8r/b20ZfH39XPj/ZFRiWN4c/CrLM/E6Se7IYnBvTRz7YCtBU5AzcdYNcg1vbO8AqS7
         ejCfUY2vfAwj/+VLA2KdWeNxP/gWi9SBRv/ihkniM115m5wErXRAJqEoewok2Opc0bxj
         JxLqdRu1tpOTer4vzsQRZ/3I7xk3f776gKnd5cgBFmLlvOMsOjvwwttTXKxIJqWTn90l
         czu6wCUDCJPrvLFrZRyd4y9iKUykZwVgD+GW8zgpi0J+f+r9N9WFurkTBl7Vv3NDUpqb
         C6ug==
X-Forwarded-Encrypted: i=1; AL+hErEYh22+WwY8hbN66fn7P9MtULiwRW67Y+wSkzsXy3TUAhotHxM4Gr4YN23SD3vVYl7zs+oWGpFiXgiRSGo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/87NEanXifUtXBxpiWNijcGL5ClOtkfnhHD3+2ayvD3/XuwmXZ
	e74Zm1SCuIYjIXAYstVggRdntyBW7YEt0PMTr4LI3wo8oZmpfHOhA82wVhfipgPOwB8=
X-Gm-Gg: AZFdTZd/pgkg85zShistKJ91lDdrerSq6aIcFE0K/C/3DfItX+Y6BMhGEN1mqOqZCHP
	TssUSznxpUCoh+jDfSPwdasBdWwSWjT9bytwOX59rB7fNTd2Z288+B+McpokzTGotxtzfT0KwSL
	YE0sv6uzEOaI84ey2ohN9+8rt6M4UQfUjkcw5kHXnmy4EzK1MfDMhpT9VqvKuEOmWMt+5CDpaXj
	ehI4HwcCCP5PSVAdNrxcO9J1vvz7E6bmUro+I9zF95JqldzcfFTYoxd7vIL6Gl3hJBd9QhDtjX/
	QiXG6//pj/lYPx9GOlqEBGTRq9QvWlAJoB8+ItfC1zDWhz5OfN6Mr1zifD4UiM6IDJnFgUK2r6Z
	CDqaJPATw2wwrCcw/6096ai7+s53bbxr5n5G4+YsH/eanfd01vVeOBEWmVreA0WiS5LoX7ov/ii
	fWK8jjhnYOlGgNM6WgZwl/h1HuPYIKpCTxz+nmlJoN6sAfOLRkqIQWwVw/guZNuveCyrDTAUIoT
	7VEqvhkCQRyOjpE96HhERXkRVp84hNP5zuWQELiGV33BzsRuPTPAvBikSq5KpHk1fP+9obXs6Jn
	lYOOzVEkvd5FdxdqF54IQ/LX2lwiVjE=
X-Received: by 2002:a17:907:94c7:b0:c55:5645:dd03 with SMTP id a640c23a62f3a-c555645df56mr200100366b.37.1796650703483;
        Mon, 07 Dec 2026 05:38:23 -0800 (PST)
Received: from matt-Precision-5490.. ([2a09:bac6:37a8:294b::41d:3e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm23850474f8f.15.2026.12.07.05.38.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:38:22 -0800 (PST)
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
Subject: [PATCH v5 07/10] mm/page_owner: Read stack traces with stack_depot_fetch_into()
Date: Mon,  7 Dec 2026 13:38:04 +0000
Message-ID: <20261207133807.3175503-8-matt@readmodwrite.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207133807.3175503-1-matt@readmodwrite.com>
References: <20261207133807.3175503-1-matt@readmodwrite.com>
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
index cfc31c92d765..16429e70e00d 100644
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

