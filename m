Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795890170;
	b=E+CJrdStoKIs3wgbHzg3OrpY1TYG6cwi3z7/O2KQ+35s/7djZ4OSxS6tLHt3INbWU7Pl
	 7IFQbiv68/qm+yhYkSmbqqjn7Ae3pCrDqEE64ZKE0mEshD9gAR8HZGDbiRbpwFmcZOKmA
	 UO1acqe9BlYBiNa0oiTYevR9FF7R6v19n6/t2fEnggZIqUPoXyiQ28mdyjLsqxIqNrYBy
	 sNMO6rd10fFU/gMHMrUoFWGInCshw66fsnj7EiwWO28GVOkJYFv7khh5+ieBMvSW9mUtr
	 2r51ltzsYsEDgaxZeMc53sJ1DXLWAzLfwLUQxlDa2Q5SIClSama5eVjJ6k93edLlymw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795890170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=aV005nlXwa4FadjJiJVdiBlTfLpXomA4NMKCwUnRk8c=;
	b=snMNG4/xCLRP0kkEmu3QCmU7yCzbOeEmUFv5FdAKlIOoDfi2nqgWyYLxlsz7OXu5fYyj
	 fLsAnlhYezPWdHzbHJaPnO/2HEIP1GiYmLplZQnzinOJE5NCMQol4QbpWXwFUSzezJ6k7
	 ug7Z7AEXgwkb1jsmyMMofjEr310w0cr2W9lSA7OjmCA1MaalFo0yZFQZ+yPFPzp3y+0EN
	 R7zQ1F8HAJtiypdKE6cyuY6uLCkxUdszv2kNexZcL5cw4II8Rdj/3Xf0xLFqTN+pqRl7W
	 Z+mIEe2pDiwxHmuENHTthmGS3owDoZ5YExfjh6AMuR3vEjhRpRuigbsmtuGrA+YAonw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gFQ3Zn08;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA779606A321
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 18:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA779606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gFQ3Zn08
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b503e2a87bso93227557b3.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 10:22:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795890169; x=1796494969; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aV005nlXwa4FadjJiJVdiBlTfLpXomA4NMKCwUnRk8c=;
        b=gFQ3Zn08Kt6gUMcglUm7ISwQT2MTsvnMA3TfVjqEOfUW9sPTB1x4mjJ79b3s10Uoba
         4/ZLLYtTiWiUG/ZB17NEjVMnxzoDwDHb4xakVhIjdm/4s4yTalXk57mkbHGCHxd8zWXY
         QaN5pNAyMYAGVPDqqcec4V3D1h0uG0IYliT5k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890169; x=1796494969;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aV005nlXwa4FadjJiJVdiBlTfLpXomA4NMKCwUnRk8c=;
        b=WJBRcqm4OIS5KhWjXq2K1NckYJ8vQTKa65aTKmvsp/d6uoTrk5ihGBhYQqqtuuEzgn
         X7NmDioGnX8tMgl+ol3z5LZjpHKn2PGmqCulOrPw4WQeIVxZVTBQhPBB1uI575amdmuW
         oa2b3KLGnl4G0kDB5LBqlX2hmQNIRVS9nVv8KCrm9wZF/T3sVSQ+mZgD4MThQG9HXzkf
         JrJ00bJkSlWehnf/PVlQa20kDVIcYArPtmVC9oWlV+L8/hpH+k2oHOvh+xUG8xngE9Cj
         dJ7sQfgi12KxSC3v9vaR+kpQ7OvUWrfEe43aq7HXa7k1v98BuIkjU//Dc4cz/sNYLYyG
         EWHw==
X-Forwarded-Encrypted: i=1; AL+hErGQ5DpOuTNxhAArDcmpUV0WZjppTiuvSyvIV5JoebqTQ0wW/CzHdKD6p3cR6LkLcEYb29emaLz7igXTOiA=@vger.kernel.org
X-Gm-Message-State: APuU4Z898W00hwKiMAaxrSWbbjs+OqwVD6U6/9w589rKuTQHj59hQS8X
	Xb3RAFwzl1zpzsQkC5rJ6KvtiQ1L8Kt435JtLJ/2xPhV7p5isN7/VsGR7ACVuj2vYzw=
X-Gm-Gg: AZFdTZchGKXqGk7fOUG+19f3R/NYqrs2xfDm9qc0RW1KTquDlTzKV7Eb/G9bmiIukzu
	XIYRyGjBW8bZZDacV6ougJ9utj+LX9V+tXksCbEZqqEt9mR0myNJbTW3AnUrsOAgJiCg2WPFnMo
	PMqcxzq6WcI2gG3yqLqJhg9OnkFmHefrzyGVbIXoQaRD3S7v5u7/M1XMQd/8YHUCcqpru7+dqhT
	Jkd6saTWunCcAd8Ze4cOtMzs3drY4Piq/qhfRdHLhonp8YdnsK2HoFcCdVMQk9KjANwg5xXKb6c
	NvcM+4+3JRd+WUaDsjLTDh5/9LX6cJA5RiPZHF4rC7rItLRJ4+5SXHOvGthDNfyyIaZebCcqiR6
	pxBVkLWCbyWszlN87VfoxXkvOWQxiMNP//5TVtcVYmbUtob9MUkDRqljXn81fH/rRLnfbdC4YaX
	reUwN6o23mgbcDnudEJT7Yu4vcZ5gD/gkULSes7Uu31gW4bEnEsDQLcMObm4T2uDKPkAU94idAX
	r4zGrv34s2IhV2mWbN1b05Xqrj3puKULZdiVwMlTfheD0hoiiFlwh6RealZUbOec80blSxRF+1r
	7dhwQpBqRh6V5eiYKTYrot9PBRoFVFWtL3VHJcvI5lwKXRT5EdatdC2YNGdmbUw1GR9SyAbV+8b
	fBqRGkILdFVaDSkfR56o75h1Uue+oBNP57iT4+NZJK9d42vrmFnhOvLr6NenlcBnn07Rm+H6K4q
	slw72Ln3o6Hs48aQMkMQE0r6DXyvpjsW6EuugR7giRxOUg2Gva+DSFsdb4Q60Mf2Q75f0443b2N
	cTBCslMo0gk8E97K6ChjNQ=
X-Received: by 2002:a05:690c:e3d2:b0:8b4:f326:c4e3 with SMTP id 00721157ae682-8b5204afe1amr116815887b3.39.1795890168721;
        Sat, 28 Nov 2026 10:22:48 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b520330e86sm110398447b3.38.2026.11.28.10.22.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:22:47 -0800 (PST)
Date: Sat, 28 Nov 2026 10:22:46 -0800
Message-ID: <aaa3dca721f847b40f0bd61f2f2fea9348bd77e3.1795889281.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2] kfence: don't allow static keys mode on x86
To: Alexander Potapenko <glider@google.com>,
    Marco Elver <elver@google.com>
Cc: Dmitry Vyukov <dvyukov@google.com>,
    Andrew Morton <akpm@linux-foundation.org>,
    Jonathan Corbet <corbet@lwn.net>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    kasan-dev@googlegroups.com,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    linux-doc@vger.kernel.org,
    kernel-team@meta.com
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
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

KFENCE can gate allocations by toggling a static key for each sample, or
by leaving the key enabled and checking an allocation gate. Static keys
mode saves a load and compare per allocation, but sends IPIs to all CPUs
each time it toggles the key, which is twice per sample interval.

On x86 the saving is too small to be worth that. In an 8 CPU x86 VM, a
kmem_cache_alloc()/kmem_cache_free() pair takes 8.0ns in static keys
mode, which is the same as with KFENCE off. With the dynamic branch it
takes 8.4ns. A kmalloc()/kfree() pair takes 13.3ns in all three.

So static keys mode saves about half a nanosecond per allocation at
best. At a million allocations a second on a CPU, that accounts for
0.05% of it. Toggling the key, on the other hand, takes milliseconds on
machines with hundreds of CPUs and can hurt tail latencies, which is why
commit 4f612ed3f748 ("kfence: default to dynamic branch instead of
static keys mode") made the dynamic branch the default.

Given this, let's stop offering CONFIG_KFENCE_STATIC_KEYS on x86. x86
configs that have it set will get the dynamic branch from now on. Other
architectures keep the option for now, because we don't have numbers for
them yet.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
v1 at https://lore.kernel.org/r/auA7FdubFEDVPB7v@chrisdown.name

v2: Drop the boot parameter and stop offering CONFIG_KFENCE_STATIC_KEYS
    on x86 instead (Marco)

 Documentation/dev-tools/kfence.rst | 3 ++-
 lib/Kconfig.kfence                 | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/dev-tools/kfence.rst b/Documentation/dev-tools/kfence.rst
index b03d1201ddae..88acca8a00e6 100644
--- a/Documentation/dev-tools/kfence.rst
+++ b/Documentation/dev-tools/kfence.rst
@@ -264,7 +264,8 @@ through the main allocator's fast-path by relying on static branches via the
 static keys infrastructure. The static branch is toggled to redirect the
 allocation to KFENCE. Depending on sample interval, target workloads, and
 system architecture, this may perform better than the simple dynamic branch.
-Careful benchmarking is recommended.
+Careful benchmarking is recommended. This option is not available on x86, where
+it saves too little to be worth the IPIs that toggling the static branch sends.
 
 KFENCE objects each reside on a dedicated page, at either the left or right
 page boundaries selected at random. The pages to the left and right of the
diff --git a/lib/Kconfig.kfence b/lib/Kconfig.kfence
index 6fbbebec683a..0b11010934b6 100644
--- a/lib/Kconfig.kfence
+++ b/lib/Kconfig.kfence
@@ -60,6 +60,7 @@ config KFENCE_DEFERRABLE
 config KFENCE_STATIC_KEYS
 	bool "Use static keys to set up allocations" if EXPERT
 	depends on JUMP_LABEL
+	depends on !X86 # Saves too little to be worth the IPI broadcasts
 	help
 	  Use static keys (static branches) to set up KFENCE allocations. This
 	  option is only recommended when using very large sample intervals, or

base-commit: 23cd682622886800b912219e307cf46a99f69c10
-- 
2.56.1

