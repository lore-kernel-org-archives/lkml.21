Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650704;
	b=l/bbiIQ83OvhYRcEKfRrP7nC41o+NkBIOPBhNdtXnhaPvCMoC0ShLEmln/g/E/UTAvNw
	 VuhZ7lp32SkW25CM1Futz3TtsKwlAkSgMtOv1B7noHOnetFtvsABvvaNEch7KQ8e2BwMt
	 6Bc41KxGyr+Tt4TnGUaWXGW+RxjF1yomhasA6X3IlYLThjez3+mWAF8KnsvJsVMMxzNcF
	 bij/h0pz6EhYeT8aNPoI5Ps+syOZFYECN2WfaYwvV8jmpIjSLrYv0xCjFK1ck+DcRr1av
	 p6aJ9A9qH1OK15ZA8nWfbCXGbZVqWa4dT4YG2rodKk0KZcIJY0HXa3b6R6DOIDqG66g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5xWH9QkVlNL/69pXekrjPtbhvYWgn6Pj/OKz9wdAdLA=;
	b=iIqE+gb7bNgRhlfXUl5gJIiresOsGY1yF/rDunZZRx8JHXhIZSMHhN8HLf8ZZTh1d1MW
	 jSRt202lMcR+I7wTd9zjCxwwlnwms2fVQjjMJP2+OssQjGjTpR9ythCvNkhtw9oSOrlpn
	 k8wP+l0j+EEjwYTmnRw6W7UQvKZIzZ4ogTcOe5IyioYyr1+Sk6dMvsNDoSPyHx8CjjrRp
	 rdt9FbvirVEuTVJWQGZrQCSfNI3T8mUt0x9NfcizY9uqeWCo44s3oZee67YdWdntfYddA
	 w7KBU85uyqzkC+ibAI+nfvGElWaaq6D7vu3EkCYoziqamOEkJnCIAVUt6J52EfSLUow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=readmodwrite.com;
	spf=none smtp.mailfrom=readmodwrite.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rFOoRuL+;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 923AA606A33D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 923AA606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=readmodwrite.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rFOoRuL+
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso21673495e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:38:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1796650700; x=1797255500; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5xWH9QkVlNL/69pXekrjPtbhvYWgn6Pj/OKz9wdAdLA=;
        b=rFOoRuL+z6x1GxqyWX8fVy05MAgw12+jIcYhIya6eWrVaZto3bh5qojOmgXagzLhWc
         a9McE8rGRilx6LtndiX1H6cqq2UuopWC688v6rGsvAQDkYimM5/xolufK6GZowvnsCSD
         phnAt2ByCOsLYNJLNc1D+i6JRNNW+C1ix7nHYDfVdQMri3j9oCB+pSpsEg5cZr0bmvzG
         AF8QYFDCal6riiJLD/5Wu/HQEizTPiHCiMggDeF34WnJ8/AF/n4Mnqh3X457BFj1etj8
         n1FNrR3lVm9AZSVD48LO75UmduDK98FxAmVtSCmD9WcjZLsqZHwjjY+9jh8QB0DkOqmg
         jZxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650700; x=1797255500;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5xWH9QkVlNL/69pXekrjPtbhvYWgn6Pj/OKz9wdAdLA=;
        b=VioSQqBA4TdVifCfLMf9J6R/evalRvzKlJK/MpWOBsYOi9mhwnyRRF81lhrLBjAdC3
         2O7DPcPCDqcZ35obHu0qsZ2j0KaIG9RxgMdLGgKZ1EdQjFFoPSMXg+TtOQpURywwzChM
         rDV6oLvQMtn1tNNNyN+QBvo00kgtAqHY9MddbnZkBgMDJMj31kAu9KrldrB6o3iDTM0e
         Nje4CV8/lfew8M4ShsVi7+ARSK3+RRJhLntAHmeEKuRGpXBgt3v35CXqlvfZUV7VChLE
         ue98DZZ448g4HQateMm8DsopbOqLrm7D78TPt3YbaI31IgQAgqfFEZGThNy6sx3EbVj8
         87OQ==
X-Forwarded-Encrypted: i=1; AL+hErEyGdFhyxxPYLYDVrXhcixjOOkZIVrrWaCiySn9FSYlZE/qYy3kwNRf+klLjgDxlS0YsLi6CGXO2hndY74=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9xCnEplEs/jN1tGLCb2XGR3RdNguu3iTSmTlrGRBXXvJMH272
	vUeUtkOJEIBwD52LvBYqJ/hIzvqGkt+71PNUaccz9jmDGDL2iEytUalSP5HsOJhYsu8=
X-Gm-Gg: AZFdTZcW6S1YLwQGUEUVmMKRp2dL3pt9oz+QpMrgOh2iHCGIoFFDoroXsaFYgF3fGZY
	E1sawDAx5GF4WCCLG2x2dYAgomVrz7PijIzMj8g6SdZIaE/YHsG+Kji941HYwpO4aA3COjUIR8R
	05HVmVEIF9qWdxLgiH3llXXDq1PdeeDhgK7+Uck5KgclRt92Kbo9GwPGs9o4023NNtAfj+RBv1l
	7W9/9p/91fY9m92bZyQ5LpcNBkzJJ7LOUcTpOypWXwEMB3S9Ex2sR10l28lhIeIkmEjoNb6nSHj
	HzpMv27rCVw0Tp33mtYEa2Uq1Nn55RZmYVxCLhgiT2QOQWflI6ABZbOOBB9N7RkkBNvVCmmsH8o
	CITFie+vlIpFxWgbuqDEnt1lxetB3j2A5BYFjc1u0bZp/8syMODhItQ4O5M/w5JP3P3fQJQWm8+
	YrowatBnH2TOdAku7h5yYkysvq5yzsOrbcYENhnSI50ppGd91+zrixc8kfum3ei8vShkrldE9JV
	oowsdxB/vyNFlFifeJ3DiQS5goKWZDidcutlVEaT35KL7GPvto8NT2BRKxZL2+zhE46YGVF/KC/
	qya7qPcG4pgjLVnUm/Lzs+/ECw98tEE=
X-Received: by 2002:a05:600c:1f94:b0:4bb:5d39:95fa with SMTP id 5b1f17b1804b1-4bbeb8c9d32mr211666325e9.12.1796650700081;
        Mon, 07 Dec 2026 05:38:20 -0800 (PST)
Received: from matt-Precision-5490.. ([2a09:bac6:37a8:294b::41d:3e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad151sm23850474f8f.15.2026.12.07.05.38.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:38:19 -0800 (PST)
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
Subject: [PATCH v5 05/10] mm/slub: use stack_depot_fetch_into() for owner tracking
Date: Mon,  7 Dec 2026 13:38:02 +0000
Message-ID: <20261207133807.3175503-6-matt@readmodwrite.com>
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
index 5c33d1247060..2c4ab16c0fbb 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -8335,12 +8335,12 @@ void __kmem_obj_info(struct kmem_obj_info *kpp, void *object, struct slab *slab)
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
@@ -8348,7 +8348,7 @@ void __kmem_obj_info(struct kmem_obj_info *kpp, void *object, struct slab *slab)
 		trackp = get_track(s, objp, TRACK_FREE);
 		handle = READ_ONCE(trackp->handle);
 		if (handle) {
-			nr_entries = stack_depot_fetch(handle, &entries);
+			nr_entries = stack_depot_fetch_into(handle, entries, ARRAY_SIZE(entries));
 			for (i = 0; i < KS_ADDRS_COUNT && i < nr_entries; i++)
 				kpp->kp_free_stack[i] = (void *)entries[i];
 		}
@@ -10038,12 +10038,14 @@ static int slab_debugfs_show(struct seq_file *seq, void *v)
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

