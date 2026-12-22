Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956703;
	b=Q0Sb7f0fizmtgONU+AcTg9+GVJpzzuzDwIlqOy3FPGT1vSNWB08SNU2zycv72GMzcR7X
	 9JVgFeGX+MJ00EDwtP/c7JQcb9boqNFGDCcI9QvgDl+7PKGjlGPmJl9GGdWSUTZ/+2SEG
	 dkG3KGoKZM2qUaPha6iidJBaNaNEVADwxZ0iKKwRhRiHGukrdzZQcBPzVgQrBzhmsxcPF
	 vH3uyWq8FyrTkC5/Pur1Y2PoWlShmIH+8AswEv36kTYSplFQm0ShYUrTluIrE5U9ssx34
	 aJvRIqQUG6hylRZMZPfo65cdY40hzL6KnvdyKfeWANi9OMKYjAVZzMv+49uAp50OY4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8OGJ8QRxQiOexeuXjkUWuyt6aTfw7L7NFiL8sTf3TOM=;
	b=r5dQn+020wCQK957Qx9N1EdHLEZYI4Wgsg2VMrX1eJwT5kw5x3I4pFNaILN6vz4x1Jld
	 XHFEjnmcCTysG36lbvtO1tUKXo2zfcttu6T63Z641d4TkV+4h0jelDT5nCpnMK0p4kWjh
	 zecaq53NRq3BD7ZAaz14h+4tIj67uZiUYDYD+/zSMSpBUX3KDBWN7oI8F+bszT8HLstCO
	 q0BhWPjH5fnQiMysN1n8jUtIwKTW1P8GHqcOFW9uCfyigbzaSDZK9nNThJZ1ID7up6dCT
	 DI4BCxhCKe19h1TCvKfq24ANiE8LBc8Id6ccSJQkZiO4xyBi/Qhzi41uz62XadoUurw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=readmodwrite.com;
	spf=none smtp.mailfrom=readmodwrite.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Zpi19fdb;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C1EE606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:25:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C1EE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Zpi19fdb
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so695381f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:25:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797956702; x=1798561502; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8OGJ8QRxQiOexeuXjkUWuyt6aTfw7L7NFiL8sTf3TOM=;
        b=Zpi19fdbOMmz819WkMpYpqp5ugL7P8Yv12F9076dRDFShaN6ffXo8/qM2cLWR4v0lu
         fEWLNKqltEmWDnFcSEKMHAc5JV5p8b/f+IaK+sKNHuFq9PrTvaKXuioww+VuLInosE1X
         7MfwZtLtgHnNNirLadbK2nO7pL4pfEYBHsPSk6V4I9NviXN7lnmvzMTPd19DxPCmw0zR
         AtHfFMM9oN9/wt/X35zZGe5bkzW8En1sTPscSU4BvU5FALPbzu+1LS9sipndbSpAb5Rs
         H3omjpt5NeAMRBzrJB7wa14A4S+GMxc0nKwqeIhfbt/gsFCSqV3QAWMK10RG0GQ3zNI7
         +zcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797956702; x=1798561502;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8OGJ8QRxQiOexeuXjkUWuyt6aTfw7L7NFiL8sTf3TOM=;
        b=MC5dSfNfokJhNOoWqnpHqGY/stoYJsRs2Vw+u72xeiTbWEk9lsAaGNJavRhPfx63sa
         FqMmUmRTktdyMs+nvDQXwxNtuhRUXCVkEeq1HUjyCiZj1TgQWz/3BPWSWi/mN43dW7Nt
         DyZo7JpwYe9mPIO1pT+pP389PCKAbIo4cfuwytcD/Om6JaL8T2VOjfmG2vwhcsUUpubg
         k0g7bQDUzodNyLd78poQhAR4ak9DjQEvY8eUUr/2PqZWwh7+X/jSH1SgxmD3gcl1mfUO
         QPkAf121cRQH0JqBhVx7p7ldGbGPQUuQnWe0mvW8BjopuQmAvPh5r79dWNJYnCGGS9ck
         7FIg==
X-Forwarded-Encrypted: i=1; AL+hErEFt1B78bQQYz1gQdnOB9GMjT4gIv/YlKN1GMbXYtLXi2mjfxGDEi5UvAgAsBKOVjAwNfS/ZqhkI6AGA7k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEE90MH3Yuv5EsrPGoSUhUMIIOI0EllRPUu90zMIn8FsLqDO+Tx
	A60Kt9ngSqJ7LoU/9NNkvVKXwdgumqfWtLxlSMVFYCUCz9UfR1v1P3nAoNf+ZaEh0as=
X-Gm-Gg: AZFdTZcrFvtDQqUAkYdtqaPFyP2lXjB8RW4qg7q/SYWEPKc7fko96hBETskefI0t5dN
	GC/Uhi5xX0l7pN0LegfEGczhAbH6ivB08XH/YWfVIN9omRH7eq20XlrmBSIPEDX+2LoCj80bzq+
	xQ6n5wWMBFU68zNfcnzBNyrgF7sVEVnoiq645wPHzsPoLIVIsYQlb6SWi3Rij//hNcqDb3BwWVK
	qSwr1mZMFnsKpMwpLm36CypXOICVO/vHx1VvQ6WHwKUS5ejgCBjldtc2yyey8wK9FRFMPo2QQTa
	iTYvO+BZQm4AsDs3bYuU34GR5W4EvpHyskxYxUlDfj8BjzOZfvjfsp7dFwVO+mnYvB6bwa6zuH0
	ksrCenNuSbB1JSw1oGsbxaXF2pTcaKoT2gNThC89zVk4Cx/GJcpSIcpyFRrmpMeDtzsrwI21JJZ
	BwZrELEhFcu+WKqnq1wk8gLwNkD01HbSTx70BGO/k9pcsSf8kGnNhij3cA6UsVZyGdSM8VTJV6g
	aWsAlinLbQlI+yCNjLLBcbpDeIsn8zQuWqtrctsVTrCc7J74VWbnh0ocftfVqEl2qhDtGnoQWaZ
	WCYrk6vDPdPQN2o6kCLbaRU8b2BbdmGcVWrRlsxxyk5XSUg185rCZ5mnvtlPDt//gb0fNGgKbbU
	VqA==
X-Received: by 2002:a05:6000:22c2:b0:4eb:bbd5:4f22 with SMTP id ffacd0b85a97d-4f00dfeaa88mr4886840f8f.23.1797956701922;
        Tue, 22 Dec 2026 08:25:01 -0800 (PST)
Received: from mfleming-Dell-Pro-Max-14-Premium-MA14250.. ([2a09:bac6:37aa:278::3f:cf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm14470322f8f.42.2026.12.22.08.25.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:25:01 -0800 (PST)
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
Subject: [PATCH v6 05/10] mm/slub: use stack_depot_fetch_into() for owner tracking
Date: Tue, 22 Dec 2026 16:24:46 +0000
Message-ID: <20261222162451.986282-6-matt@readmodwrite.com>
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

From: Caleb Kan <ckan@cloudflare.com>

SLUB owner tracking stores allocation and free stacks as persistent stack
depot handles. Compressed frames must be decompressed before use, so
__kmem_obj_info() and the alloc_traces and free_traces debugfs files
cannot use stack_depot_fetch().

Use stack_depot_fetch_into() with TRACK_ADDRS_COUNT-sized local arrays.
This matches the save-side limit. Keep the existing KS_ADDRS_COUNT copy
limit and debugfs formatting unchanged. Continue
to copy or print no frames when the fetch returns zero.

Signed-off-by: Caleb Kan <ckan@cloudflare.com>
[mfleming: reworded for compressed frames]
Signed-off-by: Matt Fleming <mfleming@cloudflare.com>
---
 mm/slub.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/mm/slub.c b/mm/slub.c
index f6720b9901486..98c8bb4768354 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -8343,12 +8343,12 @@ void __kmem_obj_info(struct kmem_obj_info *kpp, void *object, struct slab *slab)
 #ifdef CONFIG_STACKDEPOT
 	{
 		depot_stack_handle_t handle;
-		unsigned long *entries;
+		unsigned long entries[TRACK_ADDRS_COUNT];
 		unsigned int nr_entries;
 
 		handle = READ_ONCE(trackp->handle);
 		if (handle) {
-			nr_entries = stack_depot_fetch(handle, &entries);
+			nr_entries = stack_depot_fetch_into(handle, entries, ARRAY_SIZE(entries));
 			for (i = 0; i < KS_ADDRS_COUNT && i < nr_entries; i++)
 				kpp->kp_stack[i] = (void *)entries[i];
 		}
@@ -8356,7 +8356,7 @@ void __kmem_obj_info(struct kmem_obj_info *kpp, void *object, struct slab *slab)
 		trackp = get_track(s, objp, TRACK_FREE);
 		handle = READ_ONCE(trackp->handle);
 		if (handle) {
-			nr_entries = stack_depot_fetch(handle, &entries);
+			nr_entries = stack_depot_fetch_into(handle, entries, ARRAY_SIZE(entries));
 			for (i = 0; i < KS_ADDRS_COUNT && i < nr_entries; i++)
 				kpp->kp_free_stack[i] = (void *)entries[i];
 		}
@@ -10046,12 +10046,14 @@ static int slab_debugfs_show(struct seq_file *seq, void *v)
 #ifdef CONFIG_STACKDEPOT
 		{
 			depot_stack_handle_t handle;
-			unsigned long *entries;
+			unsigned long entries[TRACK_ADDRS_COUNT];
 			unsigned int nr_entries, j;
 
 			handle = READ_ONCE(l->handle);
 			if (handle) {
-				nr_entries = stack_depot_fetch(handle, &entries);
+				nr_entries =
+					stack_depot_fetch_into(handle, entries,
+							       ARRAY_SIZE(entries));
 				seq_puts(seq, "\n");
 				for (j = 0; j < nr_entries; j++)
 					seq_printf(seq, "        %pS\n", (void *)entries[j]);
-- 
2.43.0

