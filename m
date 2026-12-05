Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796442023;
	b=m6LzEvGHSMNTX8MaTHxg1/U82ZNIvtSBXN+K08Us87orYSemSmnMgyWzr7k91fEB2Mvc
	 7xuauGZ8tMqUEJGrLbxSHU9CP8dbcb/twXLW9Tl6UUYu/GDpQ5NqMr6/0ccwgaT8+xaQ3
	 tAv7RJgm5rDgMXNCvUVpx5Fby7MqDCHed4I8hHi3+yHrLWYlLDi4siDeFeEZTPKoX2vkR
	 TgSUGrBitf/H6RYnI8w08utr2PUCah2VypueK2RsyLqEDwr/d3MRUjXBTsJYKkIQC5C/9
	 +3FZ4dXnoqAZvRstwisJJgVmkfZcOgQrKkW82iCOPCsTNXFhOwJEgpTdA77NbJ9Qpbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796442023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G3VYR6cFcRsMyes3FEA59VLOVG3zsyjGATLKISLcEIY=;
	b=N9rS0dn/tsKsJLp+m7AFSapdAhw8QgLEzAgwjtfFhUOzQVSAxm9dZ++LABge5s9LJxBN
	 QfFc73+yF3+EITxtMWQa8kDU20mVx6sw3rrlUyOuIPyA3BJBlasBY6TOVqwYmLVssLxT6
	 hkq1VT9OwTaSZCcG9n+ZrzQAciezmWkCJZJPEbDDs4Z8ra6TnNVUICA2G3wWX9Xis/D4Z
	 q3Nn49v6PztKLp1nZeVJOem1RQpYoNmK5eTpoajvPAiYDnI5cQVZJ8dLFR5AG4rmghI/r
	 N4m3ThGTcwFtBlG3/Y/lNG59AfLl810prHHwGFkFU3sx7evFvqt0UNJj4GbBfVHjGaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QyORIX5V;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D319606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 03:40:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D319606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QyORIX5V
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b47c8930efso237484a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 19:40:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796442022; x=1797046822; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G3VYR6cFcRsMyes3FEA59VLOVG3zsyjGATLKISLcEIY=;
        b=QyORIX5V4UUtj2/5SjcL//wMKnQtwJ//ll/SG6dRJUlpT123JLUaCq5Sz+wTgssUEk
         AhhJwzqFyfQnmMA7ZBVEl+h2RYBjnAER5OiQhZKZW6+Z8WnXvc6nWChzJ/LH3ikzaVTQ
         nNoFiHv07Oit8dkKX3B2c3H8tbNv8rPHXE4MfCmjt0IPBiSvt/d/s8SWx5xllNjA9VpE
         QpGyPAxIioWPLUlm+K1sLf/Xl34euIOCohAURFvOcyEmTKo2fyU7GelG7m4o5hQlwys4
         jbjHmnVfdAMQUObZFjbTj91+ULwfzTkuxgZUjAjhfBZzGX/A4fTF2sUPQLXFjUk1dp9S
         rXiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796442022; x=1797046822;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G3VYR6cFcRsMyes3FEA59VLOVG3zsyjGATLKISLcEIY=;
        b=BWcxHt07ZOB1G/EaW33FGlSGVL5Lmtt+ptS4TTUe3y7vjKMrh1MqXV/CJgapqTtJ2y
         SgWaISqLHByD6ugHPDcZlrgxKftHKahLLrT3AwCaGcuE6Y1ffaN8+85iZ6PKPKnDo/Ss
         ddAQkYGQdK2dWR9calnIEe1jioFu6AxebgSpVrghkE2DdxFtQJhBqURjRQ9yOgIzf0ay
         xEJXJmH2x7zEWDQxMfODurlgEJcNBYUecbd3PW1ffVc98vbLGM5GEDYVBIsrlacQyIN4
         eAb4EJ/dnWBHnJ/m1kEWk0zk2IZGrTVVArwC+ta9mhU0A/YPyhWKLojtV5H4TLlQ19kE
         xgSA==
X-Forwarded-Encrypted: i=1; AL+hErFLf5uAinRX74ccOb3w6/cjnwM/t66gmcpomMabVCmrdGIfZ2lOJ9VHRhS2MxfhsKEDC5mjF3O5pDEiEMc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUYLdL8+H/7a9MDthHLA4ZsA6OfP45b9SnpZUWvSbys7iUVL24
	xTjgGiKzK1YH+fZO/zFhV7kSdP0ZrmvFiF+qc+irL4UMlf8K3LOXkbsM
X-Gm-Gg: AZFdTZfhNp+lLWtNYM0XrmARsE6hTxlvD4EgGjsGu4XOkirCy11Wklr6wQObGOFrMXB
	ZLb5g8Prt/PHFFXnzIEZhaHkD9zA7XWn7XFpTemVBdCi5DVRROat9ClIZR8JFosRy86669O/NQ9
	vUPadiOxF/4mHyQ22KYHH3+p184RTSP2GNaFAqAHKl4Wk0CWRK4m2MkectUxjRjrkfWbXKdmbsb
	riSI7FysH3+/vFbU1gX+LFVoeyB4dYMAEnzU0afbQHJKVG6cPW6tqAahH661YoBMU1gnx1Llv0R
	GYU+Dwfk9xY0mb8KvQAiMDRI5dyQE61xdxFWGcDMRuSUCCdvsPbsGycHdH2i0b/oxxoQOFEENtN
	2cJ9CZR6nnFkMhX7svNFH3bFlQ00GCFZT3NAAMOcSbEznODm1IIiWe2NTw8wRdcwKy6Xp2CaxjX
	9Daap3rZmhVERo+o/GJd6DI3i7xITAfUts5qKSO+JdZKVP3xbtqWhRNrbiMPUZQnSaudx3YjmWg
	o5B9VjC2vRQ7rVfmxBTDW7cisv5sPFMPuUb/VtsEs9p/ymrMuRqwYNZzFXag01sEdZDuiF0VI1Q
	RqgqJO9AEEZZxgaX8NbnaIpAQLV9Cj+IlWApitACbN9aGmoU+P4vbq9+rinII7g=
X-Received: by 2002:a17:903:2ce:b0:2f0:33d8:f88d with SMTP id d9443c01a7336-2f1e7fc1735mr23099045ad.0.1796442021717;
        Fri, 04 Dec 2026 19:40:21 -0800 (PST)
Received: from mi-ThinkCentre-M760t.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7941896sm21423225ad.52.2026.12.04.19.40.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:40:21 -0800 (PST)
From: Chuanhua Han <hanchuanhua802@gmail.com>
To: Suren Baghdasaryan <surenb@google.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Chuanhua Han <hanchuanhua@xiaomi.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Jann Horn <jannh@google.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Barry Song <baohua@kernel.org>,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/2] mm/mmap_lock: add try_lock_next_vma()
Date: Sat,  5 Dec 2026 11:39:50 +0800
Message-Id: <20261205033951.1811578-2-hanchuanhua802@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261205033951.1811578-1-hanchuanhua802@gmail.com>
References: <20261205033951.1811578-1-hanchuanhua802@gmail.com>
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

From: Chuanhua Han <hanchuanhua@xiaomi.com>

lock_next_vma() iterates VMAs under RCU and read-locks each, falling
back to mmap_lock when a VMA cannot be locked or the tree may have
changed under the iterator, so that no VMA is missed. Some callers
cannot take mmap_lock, or would rather skip a VMA than wait for it:
the BPF task_vma iterator can run in contexts that cannot sleep, and
open-codes such a loop on top of lock_vma_under_rcu().

Add try_lock_next_vma(), a variant of lock_next_vma() that never takes
mmap_lock. It continues a VMA iterator up to an end address, and
skips a VMA whose lock cannot be taken. A VMA being modified
concurrently may therefore be missed.

It read-locks the VMA found by the iterator directly with
vma_start_read(), instead of looking it up again from the root of the
tree, as lock_vma_under_rcu() does. vma_start_read() leaves the RCU
read side critical section on failure, so take a nested one around it,
and the caller's stays held. If the VMA has been reused by another mm,
vma_start_read() drops that mm with mmdrop_async() since
commit 44926897b6c2 ("mm/vma: drop mm asynchronously in
vma_start_read()"), so its failure path no longer runs __mmdrop() and
takes no lock such as pgd_lock. try_lock_next_vma() can therefore be
called in the caller's RCU read side critical section, in which the
iterator stays valid across calls.

The VMA locked may have changed between the lookup and the lock. Once
locked, it is still in the tree, so if it still covers the lowest
address of interest in the range it was found in, nothing can be
mapped between that address and its start, and it is returned, with
the iterator moved to its end if that has moved. Otherwise, for
example if it was split and another VMA now maps its start, that
range is looked up again, as when the VMA was detached. Only a VMA
whose lock cannot be taken, or mapped into a range already searched,
is missed.

The next patch converts the BPF task_vma iterator, which makes its
lookup and locking about 40% faster.

Suggested-by: Suren Baghdasaryan <surenb@google.com>
Suggested-by: Lorenzo Stoakes <ljs@kernel.org>
Signed-off-by: Chuanhua Han <hanchuanhua@xiaomi.com>
---
 include/linux/mmap_lock.h |  4 +++
 mm/mmap_lock.c            | 62 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 66 insertions(+)

diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
index bada7a03ddf4..792139aa4294 100644
--- a/include/linux/mmap_lock.h
+++ b/include/linux/mmap_lock.h
@@ -556,6 +556,10 @@ static inline void vma_rcu_iter_init(struct vma_rcu_iter *rvmi,
  */
 struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 				     unsigned long from_addr);
+struct vm_area_struct *try_lock_next_vma(struct mm_struct *mm,
+					 struct vma_iterator *vmi,
+					 unsigned long from_addr,
+					 unsigned long end);
 
 static inline void vma_assert_can_modify(struct vm_area_struct *vma)
 {
diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
index c7261f980cef..7d542f5d6d3f 100644
--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -522,6 +522,68 @@ struct vm_area_struct *lock_next_vma(struct vma_rcu_iter *rvmi,
 	return vma;
 }
 
+/**
+ * try_lock_next_vma() - Try to read-lock the next VMA, without mmap_lock.
+ * @mm: the mm_struct of the address space to search
+ * @vmi: VMA iterator on @mm, at or before @from_addr, used under RCU
+ * @from_addr: the lowest address of interest
+ * @end: the end of the range searched (exclusive)
+ *
+ * Unlike lock_next_vma(), never take mmap_lock: a VMA whose lock cannot be
+ * taken is skipped, and the search continues after it. So a VMA being
+ * modified, or mapped into a gap already searched, concurrently may be
+ * missed.
+ *
+ * Context: RCU read side critical section, which stays held. Does not sleep.
+ * Return: a read-locked VMA overlapping [@from_addr, @end), with @vmi at its
+ * end, or NULL.
+ */
+struct vm_area_struct *try_lock_next_vma(struct mm_struct *mm,
+					 struct vma_iterator *vmi,
+					 unsigned long from_addr,
+					 unsigned long end)
+{
+	struct vm_area_struct *vma, *locked;
+	unsigned long found_from;
+
+	RCU_LOCKDEP_WARN(!rcu_read_lock_held(), "no rcu read lock held");
+
+	while ((vma = vma_find(vmi, end))) {
+		/* the lowest address of interest where it was found */
+		found_from = max(from_addr, vma_iter_addr(vmi));
+
+		/* vma_start_read() leaves RCU on failure: keep the caller's */
+		rcu_read_lock();
+		locked = vma_start_read(mm, vma);
+		if (IS_ERR_OR_NULL(locked)) {
+			/* detached: look up what replaced it */
+			if (PTR_ERR(locked) == -EAGAIN)
+				vma_iter_set(vmi, found_from);
+			continue;
+		}
+		rcu_read_unlock();
+
+		/*
+		 * Stable now, and still in the tree, but it may have changed since
+		 * it was found. If it no longer covers @found_from, another VMA
+		 * may be there now: look it up again.
+		 */
+		if (unlikely(locked->vm_start > found_from ||
+			     locked->vm_end <= found_from)) {
+			vma_end_read(locked);
+			vma_iter_set(vmi, found_from);
+			continue;
+		}
+
+		/* it may have shrunk or grown at its end: resync @vmi */
+		if (unlikely(vma_iter_end(vmi) != locked->vm_end))
+			vma_iter_set(vmi, locked->vm_end);
+		return locked;
+	}
+
+	return NULL;
+}
+
 /*
  * Called with mmap write lock held after mm->mm_lock_seq just overflowed (and
  * therefore zero), with all VMA write locks now released.
-- 
2.34.1

