Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909421;
	b=Qvq8ApZpjc9Fz4s8tRsL3mdyv2XnHvsk90YQkYsTdwDEADWqDZlTCAK1aIRpNV9Y1E66
	 B7QKxlO7bWAD1ieNed3TbK1mO6So23Ui6HY/XZ1iKg8QZvt5LE2GX4eAfPKEA5erWRXxn
	 t9sIABlxtFLel/LJadY1vscmNUvPzSSKgrdKWxu7VkZqXsmFimjiFB8ppJ/cwtbZ0vApu
	 zS0F0ktKTPgAa9kFFl+4s8xh66hsR+rbZUJnrBvp+0QWNxGPrwtpGW2xlFUvoKYj6f572
	 LQgNRnh8TUrgERpGD4jIfDe59GTsvkT2jEbiS2S+JDE1bqSODH405G8XQHulNWDz/QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909421;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kSNqJiU9rhRtXCP3nDblGEj/F57EGySJrL39rARl5Jo=;
	b=k5fCzdgSE/8ZG/7vEXoGL5MnBoH2U+QYfFDAlbZKoqyT5EDzKIDfi8xNU7/LBYhCqH0Q
	 0psv3KoHme5/d1eAwjBaqKqzHJdFOG02bfg9bAOoPaUR4QqQHrKRKXx1RQTQzK6Twf0I7
	 QoeFBMaMizhjwWi3M57k3kV6LjjS+XRrE3Ibsf1kT3bUO966E9sWbR6yT3KbcHycSyBv8
	 qQfILttu53qUTAjArKUgNGv6t1Wqzl5LbwqyWYyZugqze3c3/2ihMnI5loKnqN6ID8Flh
	 9DG3wZM9E+ZWcTZWZsTvka4xBmmOnOqP/+ihfDFhYDSQeVdta51cjrhDFzUGprWTQ4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mhgVDAbF;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31A19606A683
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31A19606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mhgVDAbF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=kSNqJiU9rhRtXCP3nDblGEj/F57EGySJrL39rARl5Jo=; b=mhgVDAbFWJqf/YEoZwNJl6ka4I
	S2wyVjlsHN1thaP1lbrg8LO8Pem8ZaBHAfZ51e1dkpT2iM4SPzzfeJ5moCTM8S5LciYsXnb5wnH/U
	WQ3B3b2omInyDIqw60jC5SJwS3jZKncJfvmTCzDCsu4nYfAHETB3/BkX+riEmsoF817DaqIHvJBKF
	oS7G/6ODBIt0xI5YKJ/xkRdLajYdwP1jJdA3tX0dPdvOIWhG1ckbiZ8JvYd6+ns0su7SAyWhBnvXq
	QSfR5uKVjNHP423HZU8a8hTM9xvWoNEnJlN7A5qb42infoBpSVT9frBwLhaETmHj5IkeUyXQVWfB0
	ML458acA==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfqN2-00000009YHl-1X0k;
	Tue, 22 Dec 2026 03:17:00 +0000
From: "Liam R. Howlett (Google)" <liam@infradead.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: maple-tree@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Pedro Falcato <pfalcato@suse.de>,
	David Hildenbrand <david@kernel.org>
Subject: [PATCH 02/45] tools/testing: build maple-shim and tests for the host's word size
Date: Mon, 21 Dec 2026 22:15:54 -0500
Message-ID: <20261222031645.121343-3-liam@infradead.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222031645.121343-1-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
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

maple-shim includes lib/maple_tree.c, which needs bit-length.h set to
create the right size nodes.  Without including bit-length.h, the 32bit
nodes will use 8 byte pointers and cause the nodes to be 512B, which
will disagree with objects that do include the generated header.

Include generated/bit-length.h in maple-shared.h and share the
maple-shim.o rule in shared.mk so both tools/testing/vma and
tools/testing/rbtree build with the host word size and depend on the
generated headers.

Signed-off-by: Liam R. Howlett (Google) <liam@infradead.org>
---
 tools/testing/rbtree/Makefile       | 2 +-
 tools/testing/shared/maple-shared.h | 1 +
 tools/testing/shared/shared.mk      | 4 ++--
 tools/testing/vma/Makefile          | 3 ++-
 4 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/tools/testing/rbtree/Makefile b/tools/testing/rbtree/Makefile
index d7bbae2af4c78..782f6fe692583 100644
--- a/tools/testing/rbtree/Makefile
+++ b/tools/testing/rbtree/Makefile
@@ -26,7 +26,7 @@ rbtree-shim.o: $(DEPS)
 rbtree_test.o:  ../../../lib/rbtree_test.c
 interval_tree-shim.o: $(DEPS)
 interval_tree-shim.o: CFLAGS += -DCONFIG_INTERVAL_TREE_SPAN_ITER
-interval_tree_test.o: 	../../../lib/interval_tree_test.c
+interval_tree_test.o: 	../../../lib/interval_tree_test.c $(SHARED_DEPS)
 interval_tree_test.o: CFLAGS += -DCONFIG_INTERVAL_TREE_SPAN_ITER
 
 clean:
diff --git a/tools/testing/shared/maple-shared.h b/tools/testing/shared/maple-shared.h
index 5f827709773a0..b83e095f0dfd4 100644
--- a/tools/testing/shared/maple-shared.h
+++ b/tools/testing/shared/maple-shared.h
@@ -5,6 +5,7 @@
 #define CONFIG_DEBUG_MAPLE_TREE
 #define CONFIG_MAPLE_SEARCH
 #define MAPLE_32BIT (MAPLE_NODE_SLOTS > 31)
+#include "generated/bit-length.h"
 #include "shared.h"
 #include <stdlib.h>
 #include <time.h>
diff --git a/tools/testing/shared/shared.mk b/tools/testing/shared/shared.mk
index 4d3c530617856..04d5c5e4c861c 100644
--- a/tools/testing/shared/shared.mk
+++ b/tools/testing/shared/shared.mk
@@ -58,8 +58,8 @@ idr.c: ../../../lib/idr.c
 xarray-shared.o: ../shared/xarray-shared.c ../../../lib/xarray.c \
 	../../../lib/test_xarray.c
 
-maple-shared.o: ../shared/maple-shared.c ../../../lib/maple_tree.c \
-	../../../lib/test_maple_tree.c
+maple-shim.o: CFLAGS += -include generated/bit-length.h
+maple-shim.o: $(SHARED_DEPS)
 
 generated/autoconf.h:
 	@mkdir -p generated
diff --git a/tools/testing/vma/Makefile b/tools/testing/vma/Makefile
index ef6cc558afe10..4720603b6ceed 100644
--- a/tools/testing/vma/Makefile
+++ b/tools/testing/vma/Makefile
@@ -12,7 +12,8 @@ TARGETS = vma
 # These can be varied to test different sizes.
 CFLAGS += -DNUM_VMA_FLAG_BITS=64 -DNUM_MM_FLAG_BITS=64
 
-main.o: main.c shared.c shared.h vma_internal.h tests/merge.c tests/mmap.c tests/vma.c ../../../mm/vma.c ../../../mm/vma_init.c ../../../mm/vma_exec.c ../../../mm/vma.h include/custom.h include/dup.h include/stubs.h
+main.o: main.c shared.c shared.h vma_internal.h tests/merge.c tests/mmap.c tests/vma.c ../../../mm/vma.c ../../../mm/vma_init.c ../../../mm/vma_exec.c ../../../mm/vma.h include/custom.h include/dup.h include/stubs.h $(SHARED_DEPS)
+shared.o: shared.c shared.h $(SHARED_DEPS)
 
 vma:	$(OFILES)
 	$(CC) $(CFLAGS) -o $@ $(OFILES) $(LDLIBS)
-- 
2.47.3

