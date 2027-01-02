Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798875345;
	b=mvMzW2oeNv47TmiL3QerMHVFiwzO4P998U/8SYSQrFJ4BIfnxBg3d1JW+LrfDJPzQXuJ
	 OjCt6JEp+PsWnVQZhDiT5ABKRVwAVGi6uOx3GISdP3xNQS5EJRLepZRzHWIvsbb8vI5ON
	 AyCLMnZTBxD50ewsXMUjpvTiRqbz2YB+g2/cD5aoxm7ZjAyr52daYoUuKLinG7Ns512IU
	 dZVKoje8zyPevOVclX5H+RcSIdqQ4sxbPwNHA/yfsRJ93uks+bsvLStQ/iKOrAhDLwBWx
	 IOo6i9KDKirCfgXjL/ALjBtn1c3rOpUMZKG2e34rcQicCJVlocWyqPMWAYWK+aNcuhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798875345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pUwwYD3/eDa2+x5b6h17vKj+fY3w5tuKRsGEnhH4FyQ=;
	b=nL+rQWt3a0iKarIVtz8cL9AeY/nWNcKIwD62kye8+Qy83xDppmpKJQzxcKygqmIlZ7dJ
	 GqtG+eACCh1OjGn4JSevrpBbIDSHpRco8rwEJDLRkSwE43aWz8pFU5i3Gl4CQtgjCTzOs
	 CH82f0DzpCLUoUlYNBOC5GJrzJ+urdYh7CSqLf9zWjvcyC4GaU+oSXR6sCF80odycLtQ+
	 /KCBVR2GGW8Vp1g6fESNkg0zxjhNhcXsBN1d75wHG1e3cSw3j32FyyRepv6yA6mWuEPJx
	 fHGOCu7Bd7oM8Wz68ksJOXfFmai5kxkqKys/KI9DkLUg7Il9REJRAv9rL2E01vDOI6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=bO3K5ANZ;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0C47606A684
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 07:35:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0C47606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=bO3K5ANZ
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38aa699ce1cso15834200eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 23:35:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1798875344; x=1799480144; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pUwwYD3/eDa2+x5b6h17vKj+fY3w5tuKRsGEnhH4FyQ=;
        b=bO3K5ANZlJRgw+i52/fqJ2i+qpG6QiQJPiFg2NMJTIFT1PmeN8WJ1tfChI7yMSu1o4
         EvwFZvto17hwPhPO5tyUnWk6q3FnJ8HDnfT5C/HyV7lEUWNdkn9ff9bvVYTGYwbsm+qF
         4RwtrSe8sRAYD8cZ54Z0DUpe3Ga4V22IdAXvV8B5NWcAuXJ2MnjybZ4ulygsu392/r2P
         Pt7+vz5b0VbuzbKKEpX1bHhgaJxYrUvIjR8QUhS4zkJ7gYQoASy6Vql3SJfg3biauqNH
         xjmer5b1EMcJlr+Ozg0I39BxZUhBADhLQoOoGmuH5E0xUI/bvMRqMvCRO7p3J4C8MJy8
         SyVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798875344; x=1799480144;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pUwwYD3/eDa2+x5b6h17vKj+fY3w5tuKRsGEnhH4FyQ=;
        b=HrKWd5DdNf/gO+MfKsq3pNj1+CLvQUkzQmAJKghi1hc+jxBdS23AoNKEJKl3nfJtbk
         U2uR5Fs5DqzWyaaEpOOwJcBPmsJU2oookUbKGih1B+MrdKCLFn5cUlZJpDUtC3dLpTKK
         exXANY+eTwCdb7k5pfwGdfZ1819QlWa0Z22C4m/Qbij4SDtPo7OED0T4FsPdGqH3ZTcC
         zaoZvXc2wlPFoTrwnYDS7wkjHFYD+J/IoGMUh+93eKKaA6gTeK8mkl9vsTW2JIy/oZc/
         x3PSVHCjxOJqNAhA+lKt8GRiTCd7p6+9Qrpg6Noc9ev2ZYYj8iDOPHKaTVGSKZ/h1adl
         RczA==
X-Forwarded-Encrypted: i=1; AL+hErH4oqyibvUoyUTN/xB/fI77fkK6aEOXV9cLljPgryT/s6KT8qR9/lGC4pKBOZp44IUu2n59RSBJHxpcVYI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfxzideZEhIP1ewvlcnUdTE+onpZeoHAmybtF1cJeT+8FwNQ2n
	Ky0fGeq8bUN2pyApGW1P1JN6NSRWHSEk6XX15YGjHSSIOTNfXU2NcqxiO5LApu6KHd0=
X-Gm-Gg: AZFdTZfQYL8Ziio17fTp1Z4RCOCvrW10kT34HxFI+YJ+DPSXAY4BqrruqDT9zZC5Q1M
	J6010sfpQIZUoszoVY34OJLQwb3yBf0AUgcemVwNhfl3ARDrKsG2kuDRC2s/rpHFXqp4kcevnaS
	8IF2iNIotKqsDWmTMjPfXcfhi/YNfbd869ODEpV4mipFFIpVS78oIaxC4DDyOQHVstenjL7Ym3O
	ShO6Nd0awKTyDIdClQUrRRdF679JLQaX53Z7uhkXygFHdKA9PCngUbefe/oKgeiw4X0dnJyU0Ze
	lIAReX3wU6aeCva6zUsVLQQ/IWHhWAbVxtUA0uYDY7AYJr6m71bvOW5WLvuZNl5N+/WpzV50B9G
	xyrQV4ScYwtZQsoy9gsN7YRBKcqXQZ0kJ4OOP+YJiLj0C6t8DsFCy42tnAGjBsDtjvv8QCpEFWN
	ubS73CxtkYiOGnr8pxJG7a/7mMXhXxG8vobLoUklOV+dV4ib4VE54knljf81sjze8LDdDpqGW9A
	lGhUT1P582H/L9DnKYb8aWTDNhJa2f7kRJA7cUMxVffRYUouf0zS/gi0Y1wS4jURMKeXbLZJjSG
	Xt2zb+sb4Jply1d8qzQHV8Wm6EhM/2v8qjvnRtObvXuLxNMYmE5q1Bt3uPAjX5LPOYUDEB+MWLv
	On+l6xNhBsipjQgEobdKLx7WIllMJSAbqTMa7FvVQCMX2cS2GgzEA7mnDYmt5PUGsJrCx6vnVD6
	BCvUVcHgbwsAjk2Fs=
X-Received: by 2002:a05:7300:72c3:b0:38a:b324:3aa8 with SMTP id 5a478bee46e88-38b27839c19mr47944649eec.11.1798875344175;
        Fri, 01 Jan 2027 23:35:44 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-20fc-6b41-4b2f-ea98.sta.dodo.net.au. [2403:4800:34cf:9200:20fc:6b41:4b2f:ea98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm90123891eec.8.2027.01.01.23.35.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 23:35:43 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Alexander Potapenko <glider@google.com>,
	Marco Elver <elver@google.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	linux-pm@vger.kernel.org,
	kasan-dev@googlegroups.com,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 1/2] mm: Let an architecture provide kernel_page_present() on its own
Date: Sat,  2 Jan 2027 18:35:25 +1100
Message-ID: <20270102073526.32191-2-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20270102073526.32191-1-8@tle.id.au>
References: <20270102073526.32191-1-8@tle.id.au>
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

kernel_page_present() tells the hibernation snapshot whether a page can
be read through the direct map. An architecture can only provide it by
selecting ARCH_HAS_SET_DIRECT_MAP; without that it is a stub that
returns true.

KFENCE takes pages out of the direct map on architectures that do not
have ARCH_HAS_SET_DIRECT_MAP, and the snapshot then reads them, faults,
and gets a KFENCE report for each. Selecting the option for that brings
in more than the answer to the question: vm_reset_perms() starts to
call set_direct_map_invalid_noflush() and
set_direct_map_default_noflush(), and SECRETMEM gets built.

Let an architecture define kernel_page_present() without the option,
the way can_set_direct_map() can be overridden with it.

The comment at safe_copy_page() said that the stub is what is used
without CONFIG_DEBUG_PAGEALLOC, which has not been so for a while; say
what decides it now.

hibernate_map_page() maps a page that is not present with
debug_pagealloc_map_pages() when the option is not selected, which does
nothing unless debug_pagealloc is on. So an architecture that does this
must only report pages as not present that the snapshot does not copy,
which is the case for reserved pages. Say so where the stub is.

Only an architecture with ARCH_HAS_SET_MEMORY can do it, since that is
what has asm/set_memory.h included.

Signed-off-by: Trung Lê <8@tle.id.au>
---
 include/linux/set_memory.h | 9 +++++++++
 kernel/power/snapshot.c    | 6 +++---
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/include/linux/set_memory.h b/include/linux/set_memory.h
index 27c32fbabfec..37bfda7aed47 100644
--- a/include/linux/set_memory.h
+++ b/include/linux/set_memory.h
@@ -134,10 +134,19 @@ static inline int set_direct_map_default_noflush(struct page *page,
 	return 0;
 }
 
+/*
+ * An architecture that takes pages out of the direct map without
+ * ARCH_HAS_SET_DIRECT_MAP, for KFENCE for example, can provide this. The
+ * hibernation snapshot cannot map a page for it then, so the pages that it
+ * reports as not present must be ones that the snapshot does not copy, such
+ * as reserved pages.
+ */
+#ifndef kernel_page_present
 static inline bool kernel_page_present(struct page *page)
 {
 	return true;
 }
+#endif
 #else /* CONFIG_ARCH_HAS_SET_DIRECT_MAP */
 /*
  * Some architectures, e.g. ARM64 can disable direct map modifications at
diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
index d5dba0e50b2e..a34466f3cad4 100644
--- a/kernel/power/snapshot.c
+++ b/kernel/power/snapshot.c
@@ -1444,9 +1444,9 @@ static inline bool do_copy_page(long *dst, long *src)
  * safe_copy_page - Copy a page in a safe way.
  *
  * Check if the page we are going to copy is marked as present in the kernel
- * page tables. This always is the case if CONFIG_DEBUG_PAGEALLOC or
- * CONFIG_ARCH_HAS_SET_DIRECT_MAP is not set. In that case kernel_page_present()
- * always returns 'true'. Returns true if the page was entirely composed of
+ * page tables. kernel_page_present() always returns 'true' unless
+ * CONFIG_ARCH_HAS_SET_DIRECT_MAP is set or the architecture provides its
+ * own. Returns true if the page was entirely composed of
  * zeros, otherwise it will return false.
  */
 static bool safe_copy_page(void *dst, struct page *s_page)
-- 
2.98.0

