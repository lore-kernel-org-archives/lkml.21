Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006900;
	b=yiXAnEZcnMdTVEWNXAXm5NfHhUHl8e9/zdpSmYYoeWp0F8T9sWJg2BToGtx9DIrGgzCZ
	 xNqggzPFgeh4jPFzWo6WwvEEL5KGW6c92CCoDouC+/GXWZAWaVJmguXo1tf41ToFgOnvZ
	 O4tIOO2jlXp9lgxuoXcC4/n3GqEy8xj9S6FtIkWQR23HzJ33OF1IYJ3ASmZL6aNkl6UmY
	 jFDNCOZdLfxQtqVEyocYs+PWg1okLC3oiB0r6m/CylVVrEIOQDMzLKk0hh5YvQPxSmhv8
	 HtpXaZq8P07W5arGzs0b1ejr7kdY36fdMHlXJlNYo39UNnmY3yHiD1KTKiV6wN9MMqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O1G+RHKtOY8TkHB8612Ca72ZYU/3zBUF2IluxkSURbA=;
	b=rl1MhU2wi2jpCLwZUb7YxPWYal7jyCemvvXfjHmeQJrIYjDoM9UvH9QO77c2EeCuhNcH
	 awvK1jFeLQxycmFGuwwZJPLlz0hmKL+RDRQ27zbNX3irHtTugz++CUX3RWMzvHYPFbqhh
	 Oc2fksDIpZS/cje+SgyeVJKe0l0NObjPpQN48cvNFTVxlSYgJ4jg16WgFb1k122Fw4lr6
	 /P22v6FpZ9/0yTfeZvUWQ+3k73fJJdIkr9uKuBlLLLb5V7oRYUBG+r7TlmJ6OEELSIZWx
	 FcktxvHLVFtkY9yFroXG4zQHZGlryYFkuCfTE1bShbLiptrP5kXIDsXzFDNl33KL15A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A8GAorEp;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04592606A688
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04592606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A8GAorEp
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-85ac281604dso683748a34.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:34:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006899; x=1797611699; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O1G+RHKtOY8TkHB8612Ca72ZYU/3zBUF2IluxkSURbA=;
        b=A8GAorEpFLdE/IkQd38nhlCTzOdimhqp4RQLBy/T3HBzvYxxzFYYvZ7ADDtcMGMT7F
         FMmbjsc/x3vDobXFZPyeRoulQLY2pEzQh1sY1W1at+vVNgVthpDcM4DE4WHQ07/1U7e2
         t384Cpic7h67HXqOINKdyyYXNb4a2suk3blfCG0sjSX1eApM4dK9+COkRGLoqtrZp+VP
         ZuSZ9LxroxfEu1LW5VN/VnMG5KHiuvGRrhEzntpyF5J5qWLwM8d82908sCqQHfKjLLXt
         EdlJEEVkTfTNY9ESeA4RlEnEERurXa5X0wqg8t4zXr0OlBCaoSD1HMGld+HBZEm4PfNc
         Tc/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006899; x=1797611699;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O1G+RHKtOY8TkHB8612Ca72ZYU/3zBUF2IluxkSURbA=;
        b=Dp9JadNBqNhvT6i3VOtzFHNXSLuJUgEqRyNgPR6WUVB2U7lr2JBGhmnmQ6ZXaoNS+e
         Tvn8hcIxAZ+5kSBYPe4uZ8moDwEORZtozF7TcokQ/C1SKCayf+qHHuSQgNQrUVieSeBF
         jH6vMg4qF+m7QZf6eKBcxZn+k3ZfLNpCMAWDfQkXenUrS+4HYaYrfLmEAx7NCWv2ZEj+
         68OuutwCbIcV48u2Gu5nrgT+68d4985TULDxd1CRpWy7LJErs/Byi1jg6Z7pHktWvNo7
         BjEpVlffzxWJEA3nhfuhGhhOz9HSz1s2fOQZy1IBSXU3P5VvkWYsYLNiDQYtwTD3mPO7
         Yv/g==
X-Forwarded-Encrypted: i=1; AL+hErFXbiI6LiM70k8AmGtp5tTBpaaazfFepF7x7iS4JuOr9T6X66Ik3mpEYaaqSZyzX/cA8raKxdtkxwDx50w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/R8NeBUV1JsCfr5aYRK2vDip8swupJmkLT3z//O+qG89taWxrC
	OppE3BtcW5dOFZkeSvkDNFtqPXE9K7rT64Y3XeqfBhzPPw5gu0De/2A6
X-Gm-Gg: AZFdTZd/ExaYStO7T4ZfoHY7qqJNgsr4+9UDyx0o20PcgaAR8Gx63Wb4D23PzcpD+/3
	8Puoa53t4+WwhocxeT18eiwfUSLNi8xyvZBe5m15RjU9MgVQ2QYoYktUjNtn0O0yIj9/0vTOiAF
	vElpIJjJdy1wzUUT0IW9p1OS+qHSx2Z71XMxhLHFsqxVpau7pv5c6GJ2kx516O/rWrn236yS6+o
	iJd3nVsHm1o9+woSwiqgdixGZKrsEMeskPinnnTKMS4OvKvZbSoOO4Hxh8WkNTcJUDRzZq5xf5i
	jr8ovmFtN97Mzxr7YqXk1bTjcEtq4JGdA93IoLgmFh4QPw5v4L7zvm6fHERqDjT/VVzkXgTYYc5
	TCgqyBWEVlC4e5QcxcB3+/7tdFbcQzUBjb185aKRuKndlCx/qUTxL3ahHh6F9uO1tWIGQ9Ek8It
	9kiM44Ht5LA6EKIFk6FCOTRbbtODeEIkcErPO3T+C+aaFBsgbTIn5fZvDNsYu1rQjL4F5T3Y5Oa
	2bZfjQjCn9nC/O18EhGuXiyDYaj3FasftLPeJtvZJWJqVHVotqBQSHerHEFJ89/UR1IpLLUSydM
	RrNeLPBfwqQCynczLNYkPnYXyqUAWQIZYRvGpqSQfagIvsWJg+gaIJxNAw4=
X-Received: by 2002:a05:6830:438f:b0:862:c3f1:633e with SMTP id 46e09a7af769-8645be24c5dmr3899592a34.1.1797006898852;
        Fri, 11 Dec 2026 08:34:58 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86460cd42f9sm2003860a34.6.2026.12.11.08.34.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:34:58 -0800 (PST)
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Michal Hocko <mhocko@kernel.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>
Cc: Roman Gushchin <roman.gushchin@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Harry Yoo <harry@kernel.org>,
	Chris Down <chris@chrisdown.name>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Maarten Lankhorst <dev@lankhorst.se>,
	Maxime Ripard <mripard@kernel.org>,
	Natalie Vock <nat@pixelcluster.dev>,
	Tejun Heo <tj@kernel.org>,
	Oscar Salvador <osalvador@suse.de>,
	Balbir Singh <balbirs@nvidia.com>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH v10 2/7] mm/page_counter: introduce per-CPU stock
Date: Fri, 11 Dec 2026 08:34:49 -0800
Message-ID: <20261211163455.2088401-3-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261211163455.2088401-1-joshua.hahnjy@gmail.com>
References: <20261211163455.2088401-1-joshua.hahnjy@gmail.com>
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

Introduce a copy of the seven-slot per-CPU stock representation from
memcg in the page_counter layer. struct page_counter_stock_pcp preserves
everything from struct memcg_stock_pcp, but adds a new backpointer to
the base of the percpu stock, since there will be multiple percpu stock
base pointers later in the series (one for memory, one for memsw).

struct page_counter also gets a pointer to the base of the percpu stock,
as well as a struct cgroup_subsys_state pointer to pin its owning CSS
as long as the cached counter remains reachable.

Let's also copy over the drain, refill, and "flush required" functions,
preserving all behaviors from the memcg equivalent. In this patch they
are not connected.

No functional changes intended.

Suggested-by: Johannes Weiner <hannes@cmpxchg.org>
Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
 include/linux/page_counter.h |  38 +++++++++
 mm/page_counter.c            | 158 +++++++++++++++++++++++++++++++++++
 2 files changed, 196 insertions(+)

diff --git a/include/linux/page_counter.h b/include/linux/page_counter.h
index 2baf7a2b29b2e..9cec5b3aa3842 100644
--- a/include/linux/page_counter.h
+++ b/include/linux/page_counter.h
@@ -5,8 +5,36 @@
 #include <linux/atomic.h>
 #include <linux/cache.h>
 #include <linux/limits.h>
+#include <linux/percpu.h>
+#include <linux/local_lock.h>
+#include <linux/workqueue_types.h>
 #include <asm/page.h>
 
+/*
+ * The value of NR_PAGE_COUNTER_STOCK is selected to keep the cached counters
+ * and their nr_pages in a single cacheline. This may change in the future.
+ */
+#define NR_PAGE_COUNTER_STOCK 7
+#define PAGE_COUNTER_STOCK_BATCH 64UL
+struct cgroup_subsys_state;
+struct page_counter;
+
+/*
+ * Per-CPU stock of pre-charged pages. Each slot pins its counter's stock_css.
+ * Slots change under ->lock on the owning CPU, or once that CPU is offline.
+ * Remote CPUs read slots under RCU, so counters must be RCU-freed.
+ */
+struct page_counter_stock_pcp {
+	local_trylock_t lock;
+	u8 nr_pages[NR_PAGE_COUNTER_STOCK];
+	struct page_counter *cached[NR_PAGE_COUNTER_STOCK];
+
+	struct page_counter_stock_pcp __percpu *base;
+	struct work_struct work;
+	unsigned long flags;
+	u8 drain_idx;
+};
+
 struct page_counter {
 	/*
 	 * Make sure 'usage' does not share cacheline with any other field in
@@ -41,6 +69,9 @@ struct page_counter {
 	unsigned long high;
 	unsigned long max;
 	struct page_counter *parent;
+	/* Optional, see struct page_counter_stock_pcp */
+	struct page_counter_stock_pcp __percpu *stock;
+	struct cgroup_subsys_state *stock_css;
 } ____cacheline_internodealigned_in_smp;
 
 #if BITS_PER_LONG == 32
@@ -61,6 +92,8 @@ static inline void page_counter_init(struct page_counter *counter,
 	counter->parent = parent;
 	counter->protection_support = protection_support;
 	counter->track_failcnt = false;
+	counter->stock = NULL;
+	counter->stock_css = NULL;
 }
 
 static inline unsigned long page_counter_read(const struct page_counter *counter)
@@ -74,6 +107,11 @@ void page_counter_charge(struct page_counter *counter, unsigned long nr_pages);
 bool page_counter_try_charge(struct page_counter *counter,
 			     unsigned long nr_pages,
 			     struct page_counter **fail);
+void page_counter_refill_stock(struct page_counter *counter,
+			       unsigned long nr_pages);
+void page_counter_drain_stock_fully(struct page_counter_stock_pcp *stock);
+bool page_counter_stock_flush_required(struct page_counter_stock_pcp *stock,
+				       struct cgroup_subsys_state *root_css);
 void page_counter_uncharge(struct page_counter *counter, unsigned long nr_pages);
 void page_counter_set_min(struct page_counter *counter, unsigned long nr_pages);
 void page_counter_set_low(struct page_counter *counter, unsigned long nr_pages);
diff --git a/mm/page_counter.c b/mm/page_counter.c
index 5293460831f80..4d8c0751a55ad 100644
--- a/mm/page_counter.c
+++ b/mm/page_counter.c
@@ -7,6 +7,7 @@
 
 #include <linux/page_counter.h>
 #include <linux/atomic.h>
+#include <linux/cgroup.h>
 #include <linux/kernel.h>
 #include <linux/math64.h>
 #include <linux/string.h>
@@ -14,6 +15,14 @@
 #include <linux/bug.h>
 #include <asm/page.h>
 
+/*
+ * Watermarks for a charge stock slot, in the spirit of pcp->high and
+ * pcp->batch: PAGE_COUNTER_STOCK_HIGH is the high watermark at which a slot is
+ * trimmed down to PAGE_COUNTER_STOCK_LOW rather than emptied.
+ */
+#define PAGE_COUNTER_STOCK_LOW (PAGE_COUNTER_STOCK_BATCH / 2)
+#define PAGE_COUNTER_STOCK_HIGH PAGE_COUNTER_STOCK_BATCH
+
 static bool track_protection(struct page_counter *c)
 {
 	return c->protection_support;
@@ -127,6 +136,24 @@ void page_counter_charge(struct page_counter *counter, unsigned long nr_pages)
 	}
 }
 
+static void page_counter_drain_stock(struct page_counter_stock_pcp *stock,
+				     int i)
+{
+	struct page_counter *counter = stock->cached[i];
+	u8 nr_pages;
+
+	if (!counter)
+		return;
+
+	nr_pages = stock->nr_pages[i];
+	if (nr_pages) {
+		page_counter_uncharge(counter, nr_pages);
+		WRITE_ONCE(stock->nr_pages[i], 0);
+	}
+	WRITE_ONCE(stock->cached[i], NULL);
+	css_put(counter->stock_css);
+}
+
 /**
  * page_counter_try_charge - try to hierarchically charge pages
  * @counter: counter
@@ -192,6 +219,137 @@ bool page_counter_try_charge(struct page_counter *counter,
 	return false;
 }
 
+/**
+ * page_counter_drain_stock_fully - drain every slot of a per-CPU stock
+ * @stock: per-CPU stock to drain
+ *
+ * Context: @stock->lock held on its CPU, or that CPU is offline.
+ */
+void page_counter_drain_stock_fully(struct page_counter_stock_pcp *stock)
+{
+	int i;
+
+	for (i = 0; i < NR_PAGE_COUNTER_STOCK; i++)
+		page_counter_drain_stock(stock, i);
+}
+
+/**
+ * page_counter_stock_flush_required - check a stock for a subtree's pages
+ * @stock: per-CPU stock to check, possibly another CPU's
+ * @root_css: root of the subtree
+ *
+ * Reads @stock without its lock, so the result may be stale.
+ *
+ * Return: %true if @stock caches pages for @root_css or its descendants.
+ */
+bool page_counter_stock_flush_required(struct page_counter_stock_pcp *stock,
+				       struct cgroup_subsys_state *root_css)
+{
+	struct cgroup_subsys_state *css;
+	struct page_counter *counter;
+	bool flush = false;
+	int i;
+
+	rcu_read_lock();
+	for (i = 0; i < NR_PAGE_COUNTER_STOCK; i++) {
+		counter = READ_ONCE(stock->cached[i]);
+		if (!counter)
+			continue;
+		css = READ_ONCE(counter->stock_css);
+
+		if (READ_ONCE(stock->nr_pages[i]) &&
+		    cgroup_is_descendant(css->cgroup, root_css->cgroup)) {
+			flush = true;
+			break;
+		}
+	}
+	rcu_read_unlock();
+	return flush;
+}
+
+/**
+ * page_counter_refill_stock - return pages to a counter's stock
+ * @counter: counter to return pages to
+ * @nr_pages: number of pages to return
+ *
+ * If the stock cannot accept the pages, uncharge them from the hierarchy.
+ * The caller must hold a reference to @counter->stock_css.
+ */
+void page_counter_refill_stock(struct page_counter *counter,
+			       unsigned long nr_pages)
+{
+	struct page_counter_stock_pcp __percpu *stock = READ_ONCE(counter->stock);
+	struct page_counter_stock_pcp *pcp_stock;
+	struct page_counter *cached;
+	unsigned int stock_pages;
+	int empty_slot = -1;
+	int i;
+
+	/*
+	 * nr_pages[] is a u8 and a slot is capped at PAGE_COUNTER_STOCK_HIGH.
+	 * Raising PAGE_COUNTER_STOCK_BATCH beyond 127 would need careful
+	 * handling of nr_pages[] in struct page_counter_stock_pcp.
+	 */
+	BUILD_BUG_ON(PAGE_COUNTER_STOCK_BATCH > S8_MAX);
+	BUILD_BUG_ON(PAGE_COUNTER_STOCK_HIGH > U8_MAX);
+
+	if (unlikely(!stock || nr_pages > PAGE_COUNTER_STOCK_BATCH ||
+		     !local_trylock(&stock->lock))) {
+		/*
+		 * For a larger-than-batch refill or an unlikely failure to lock
+		 * the per-CPU stock, uncharge the hierarchy directly.
+		 */
+		page_counter_uncharge(counter, nr_pages);
+		return;
+	}
+
+	pcp_stock = this_cpu_ptr(stock);
+	for (i = 0; i < NR_PAGE_COUNTER_STOCK; i++) {
+		cached = pcp_stock->cached[i];
+		if (!cached && empty_slot == -1)
+			empty_slot = i;
+		if (counter != cached)
+			continue;
+
+		stock_pages = pcp_stock->nr_pages[i] + nr_pages;
+		if (unlikely(stock_pages > PAGE_COUNTER_STOCK_HIGH)) {
+			WRITE_ONCE(pcp_stock->nr_pages[i], PAGE_COUNTER_STOCK_LOW);
+			stock_pages -= PAGE_COUNTER_STOCK_LOW;
+		} else {
+			WRITE_ONCE(pcp_stock->nr_pages[i], stock_pages);
+			stock_pages = 0;
+		}
+		local_unlock(&stock->lock);
+
+		if (unlikely(stock_pages))
+			page_counter_uncharge(counter, stock_pages);
+		return;
+	}
+
+	cached = NULL;
+	stock_pages = 0;
+
+	i = empty_slot;
+	if (i == -1) {
+		i = pcp_stock->drain_idx++;
+		if (pcp_stock->drain_idx == NR_PAGE_COUNTER_STOCK)
+			pcp_stock->drain_idx = 0;
+
+		cached = pcp_stock->cached[i];
+		stock_pages = pcp_stock->nr_pages[i];
+	}
+	css_get(counter->stock_css);
+	WRITE_ONCE(pcp_stock->cached[i], counter);
+	WRITE_ONCE(pcp_stock->nr_pages[i], nr_pages);
+	local_unlock(&stock->lock);
+
+	if (unlikely(cached)) {
+		if (stock_pages)
+			page_counter_uncharge(cached, stock_pages);
+		css_put(cached->stock_css);
+	}
+}
+
 /**
  * page_counter_uncharge - hierarchically uncharge pages
  * @counter: counter
-- 
2.53.1-Meta

