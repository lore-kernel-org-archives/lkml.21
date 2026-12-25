Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798213044;
	b=NwStJ8tz+YhZeYMeUCrvG8Z5k3x+tGTs+rUZDw5Xbij8GYDDI7zXOEBn1qVgAe4s54gg
	 rMsoO0wHbH5GXUDMGRWLeupRIMAvJSVdd+TXo3K5ot5o1GuaWrqD4s859fNh1r/jihCpz
	 FgIhcJBnW0BV3GyBAb6/O2v+GROJV2wQ7VNMJemHS2W/XVC67HRgOLPs0yUfELDhSxCrD
	 YMuEzvQbc13T93WNLb9UEEFY+yeCVs2V9DRo9B3rCLIefF3CYhYT877qor8VYytbUb1dS
	 x1MzpmLFTPVfEj4z0x4i3HCGUxlwS4tyOoP2BO0FROBUXnTf05cV3dh405l9eQ3fYvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798213044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=fwdAkLejEqTT0fycxYECHVJlseqdIkRBh2tgo3tJEV0=;
	b=tAXIf4vdZWc0ZbRuI0maE897qNaMpinORo/ceN12AC3BNbW/OrpNjAX+YDkX9MJkFjFg
	 x+TIi+TW7DtYn8wdmlK66LAYcgOcbpAWn6toGDiIV8aXnNdLM/l03gt3gWIXwwgyYTl9y
	 N+XH924yFAcDKEgedyirIQgMUy3Ol8aC6LYj0i9wfc63KWlqOObQMpN0THwMfOdfwUHwi
	 FAtqep5oWZuZSvFH6O0wqGHz2s2SvS1ZJ1S8KY90DaJi/aY7jRtWLLhb8zlIlOAZwf4ul
	 NT4J/huUfSzkoOPUhD6T5TwBJscHRynwdA4idoAh1SCGrsaXaGZXsD1XT9RUTxix4HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--eagleshaw.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UqND+7I+;
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D325606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D325606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--eagleshaw.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UqND+7I+
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-954738da39bso313351685a.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:37:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798213043; x=1798817843; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fwdAkLejEqTT0fycxYECHVJlseqdIkRBh2tgo3tJEV0=;
        b=UqND+7I+O140PecyOco7L9vP9mScLHNWPT3oqUPb+hG+R+/ZEfTJM/JeXWxXteQvy9
         dHfU77OCCNlZ3Y/vvBd/bY1C7CJrSB0DrSd1XQEb5U+Zk/f84TflTsB0aVLT2ggiStsX
         SlXUQ968NmPgtn1t4kqBqHDDhLC5vhLgHoTZKAyH9bUBAx5ngImfkZv+jLpfzb0yotbh
         sOE+/x0M2gLOtA/5BRARJ2Wc/kijnyVoVVnaQgtm9ZlCLFKfkSuQarlfinGixhO9M2Pm
         Sur+9uiZ6kcYnVRsTxBdkFQYX+Gcsjnma+j59l+XzIu8keXRsNvFkkUsWan0x4Y1+jFV
         M7PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798213043; x=1798817843;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fwdAkLejEqTT0fycxYECHVJlseqdIkRBh2tgo3tJEV0=;
        b=wFqFifEZboFhJcvOpYFhDQYUuSv69ABQ0hfJIXx9/CC6jlBRO+dpo4X+ZMUMMeUkJg
         bz5iDa0AoWcJMZYaNSpEory1H8NWYfQ7+OH0kbYYoEj37TLWS0U3sWuSQYDbRnkkSyh/
         r65N63Z24hP/U3xSaF8tXouuc3sTpapRUvRhqBdaqzdBoEs4/EV5vonmYXnHKvirilKe
         DbJ48K8EL7UX6rrklqAxKZHVOy6UmfbYhWhBS/NZp9E+EYXCVpSpTYePU7modSJKTXgf
         rhsAqZGeUnsrJKiQIySmVHdrYZnQOR4aCYwjETzZmVrurWsOrVY7xAVY6F3DUKFv5nEB
         XQng==
X-Forwarded-Encrypted: i=1; AL+hErE3MafLW247G7aTE56Owo0kBhKKnTXlpgtd2/vtvIrRrPg5TT6ycYWPUfiMSw7LM+U+fIqBsnwdBHKaf0k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiitAMl+onEwqTKgBwO8sksxwoRd2hUBoYNuTnK6ffDljyrVgh
	ZzA6mjhWvkptCwmz4sRQZZxc/QysXaMYmND2EI1zxqpjbOmSsw9kwf19XFCTwU/xHLSvVQ7LbaD
	ED5p1ly3aQrDheMdkjA==
X-Received: from qkkd28.prod.google.com ([2002:a05:620a:159c:b0:94c:9602:f48b])
 (user=eagleshaw job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:258f:b0:94c:9f1b:829e with SMTP id af79cd13be357-9562983dfbemr2072197685a.4.1798213042965;
 Fri, 25 Dec 2026 07:37:22 -0800 (PST)
Date: Fri, 25 Dec 2026 15:37:21 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261225153721.3142512-1-eagleshaw@google.com>
Subject: [PATCH v3] dma-buf: heaps: system: zero pages after set_memory_decrypted()
From: Ying Xiao <eagleshaw@google.com>
To: Sumit Semwal <sumit.semwal@linaro.org>, 
	"=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>, Philipp Stanner <phasta@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-mm@kvack.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	linux-kernel@vger.kernel.org, "T . J . Mercier" <tjmercier@google.com>, 
	John Stultz <jstultz@google.com>, Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
	Brian Starkey <Brian.Starkey@arm.com>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	Jiri Pirko <jiri@nvidia.com>, Jason Gunthorpe <jgg@nvidia.com>, Jacob Moroni <jmoroni@google.com>, 
	Xuehao Hu <xuehaohu@google.com>, Ying Xiao <eagleshaw@google.com>
Content-Type: text/plain; charset="UTF-8"

system_heap_allocate() allocates pages via order_flags[] with __GFP_ZERO
while the direct map still has the memory encryption bit set. For the
system_cc_shared heap, set_memory_decrypted() subsequently clears the
encryption bit without re-zeroing, leaving ciphertext in DRAM on
confidential computing (CoCo) guests instead of plaintext zeros.

Keep __GFP_ZERO during alloc_pages() so private guest memory is zeroed
before becoming visible to the host on platforms whose
set_memory_decrypted() preserves page contents (e.g. arm64 pKVM and
s390), and zero the pages in system_heap_set_page_decrypted() after
set_memory_decrypted() succeeds. Call cond_resched() in the decryption
and zeroing loop to avoid soft lockups or RCU stalls on large
allocations.

Fixes: 78b30c50a7ac ("dma-buf: heaps: system: add system_cc_shared heap for explicitly shared memory")
Signed-off-by: Ying Xiao <eagleshaw@google.com>
---
Changes in v3:
- Call cond_resched() in the system_heap_allocate() decryption/zeroing loop
  to avoid soft lockups or RCU stalls on large allocations under cooperative
  preemption (reported by Sashiko AI review on v2).
- Link to v2: https://lore.kernel.org/all/20261223163412.2131173-1-eagleshaw@google.com/

Changes in v2:
- Drop the `flags &= ~__GFP_ZERO` optimization in alloc_largest_available()
  that skipped encrypted-side zeroing for cc_shared pages; on platforms
  whose set_memory_decrypted() preserves page contents without pre-zeroing
  (arm64 pKVM and s390), skipping __GFP_ZERO exposes unzeroed private guest
  pages to the host between set_memory_decrypted() and memset().
- Drop v1 Reviewed-by/Acked-by tags due to the allocation change.
- Link to v1: https://lore.kernel.org/all/20261117155431.1654298-1-eagleshaw@google.com/

 drivers/dma-buf/heaps/system_heap.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/dma-buf/heaps/system_heap.c b/drivers/dma-buf/heaps/system_heap.c
index c8959eadc71d..611d00ae5361 100644
--- a/drivers/dma-buf/heaps/system_heap.c
+++ b/drivers/dma-buf/heaps/system_heap.c
@@ -22,6 +22,7 @@
 #include <linux/module.h>
 #include <linux/pgtable.h>
 #include <linux/scatterlist.h>
+#include <linux/sched.h>
 #include <linux/slab.h>
 #include <linux/vmalloc.h>
 
@@ -72,11 +73,19 @@ static int system_heap_set_page_decrypted(struct page *page)
 	int ret;
 
 	ret = set_memory_decrypted(addr, nr_pages);
-	if (ret)
+	if (ret) {
 		pr_warn_ratelimited("dma-buf system heap: failed to decrypt page at %p\n",
 				    page_address(page));
+		return ret;
+	}
 
-	return ret;
+	/*
+	 * Clearing the encryption bit does not clear DRAM, leaving ciphertext
+	 * from when the page was encrypted. Zero it now that it is decrypted.
+	 */
+	memset((void *)addr, 0, (size_t)nr_pages << PAGE_SHIFT);
+
+	return 0;
 }
 
 static int system_heap_set_page_encrypted(struct page *page)
@@ -464,6 +473,7 @@ static struct dma_buf *system_heap_allocate(struct dma_heap *heap,
 			ret = system_heap_set_page_decrypted(sg_page(sg));
 			if (ret)
 				goto free_pages;
+			cond_resched();
 		}
 	}
 

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.98.0.rc2.307.g244b56dba8-goog

