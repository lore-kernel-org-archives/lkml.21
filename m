Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827809;
	b=vXmegkHhaCkk9SKMk1pyDWABSkFdqxwRK4cUX+bwkgqTZ/C51kvN7yNvES7WiaBmtCqW
	 MsPDwQX3Ni4i7vcHJwwGBQTDsW14JPuLXQXH04CEkna2ahK2CHm4qN6XVOSt9ngyhvLQ3
	 skkvQipkO6/O/9Z6Bl04UnOzZl9DOj3NI/lm6M2HccIR2LhrjhriTsrFWtfZn1qZCsylm
	 +fPe8c/zZ+lUQUJfuKPN3Dvt0++7hpO9wq0ZNo/hRGIX4WwwHoA8SYqwHi5Km3v9qqcAt
	 XW9UehJHTEh0WgNhJjobQe2+0P1VwDIBhLjeTwZeusCu1jULqz3BD/jRM3CUejTlpKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PuS+QyW2NE+4GektX0lIRUAgEjwQAdHVEv/w7jBv1IY=;
	b=S89XfzKGQSHvYBK+G058xyyY845OoLQWDgFePBuvtcRWfZ3ASzWaBztaKfLyXGuE7XV6
	 9h8+lXLcRTgEPTILo1EHfPjT0BTXVR4LHbSWko3N1tMjmCp06Az/yrSd6t6tS7HFj+RxD
	 HxlcFlxkT5U46yOsuwGTR+F/EOH8PNPNAizCJWTkCK4qHkRmMm4NFZ9OqPeK3v/FmRy3A
	 QUS6FvpuHQ9ZpLm1w4M0Ex8SLmdWa1C844nzHLvPhoDc+Ipkv/6rxrbmiQ3Kn/OEeYsVm
	 /FlD2gQNOozNJYE7NDhXH9S/gVK0AkSnpfMSnEBEMdBshkFI08FRSA/jNaf6/qjQe9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jXHceUnW;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2762606A68C
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 18:23:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2762606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jXHceUnW
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38af265f23cso19792664eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 10:23:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798827808; x=1799432608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PuS+QyW2NE+4GektX0lIRUAgEjwQAdHVEv/w7jBv1IY=;
        b=jXHceUnWg6DaiRQ+k5GmcEr4grnyowl104AbzwVSXMosSsZVtqwNYJCcywtWMnPX45
         gFezLa73Mz9TwXl2Es78xsMNq5sViQMtvktHZW6ieatjDue8geXm5x2+l7TnBTo9WRr4
         jmrZ2wS1EauNj1A+xdFVDqGyWu8I5wEo2FIXJFA/r3G7/yGRZN7f1OUscbruLxZ5Mqqs
         zbv3MFY/mILrDZJGhdInV+3XOJeRFjXErhuPbZCuqHRAaKym2hZpK9igk9+3DWrLhCHU
         y1yEi2hfFNFKRJ6U5OMZOXDwbKdZilWMN4Lr8GQJMjqVn6xwlVIMBWYIyVO+ptboepmm
         oUvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798827808; x=1799432608;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PuS+QyW2NE+4GektX0lIRUAgEjwQAdHVEv/w7jBv1IY=;
        b=Jk+pUhOoapQECTl5swpbTpCnXees12olD7/PnlXmni8umNhOVzpzd6ox6RHJVjJRFD
         vnMxvq8srQNv0zosuvZ965rZkcIK5xvIwdolX8Wjg5D3iAYqdCg/CE4wLS1RuqAKJnf2
         IUP6Gd9XDuOIAznJG5eK0E5e6vF0YIKHVYaUJpBOuMciryL1/NFJ2jdDWpd9JPwU2ly4
         MLhvBJqbivN+4nhVz01UmPASckPEWDgLtu6n308cYK6y3yCGsgAYKyYFHlekor+hRDWo
         vTgC2HynMV1GPxgYzQNaWnedYcnhP7wkT+QIUJANBPv2F5NlKJa1/lK9FgMXeq4UcizF
         WS7g==
X-Forwarded-Encrypted: i=1; AL+hErFBZp5wp3nwhiCvTUlNdu6WsnjZKlKkPZzKSPtjTCeZRG7oD3v6T8/A6/vpBaOj+ZsSf/Y2sYF7BOlVJ7U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWUbGmvfjid1oh5v3a+IIT8G36MAZ42VMnzs2maGywQUizCcqx
	avNKfpmf9gFsoFDPhYCQvT6wdRCCik+n5fMhHfdlHlC6MUqgKtMfYFHO
X-Gm-Gg: AZFdTZdvpjcdoF3rObFZL8AU+UW1t2XXjVIl/btjzwydwUkHKM7zGorJnsObofQ2fzF
	Hm01TEMvYg893hI+HVuXusNg8HwRlIFa1DjXyrD+ul4img2bFtu5Ee29dvV1ckDK8dsyecmMcfM
	G+PIC85m7fvELw/D9aFO+WL+rEQzLrFJmq8lrlss6J2vpQOR6TdJ9dhtZec4SyEdmBa7JNzEmtf
	vUXUeHFgoqT8hxjScU7WGNn18HHsM5IQSPvfJQC00dav6FD3XBjwYdiqBAqFwwuxCaL3POHTYzF
	b6Cue1koNHSxelzxJvK34m0IMvkdgud1Kz8CjSmgtt+OK4D6gADbdLkAnkOUTJ0vdT6Z83z2REN
	UKrSPw2l0NeWnP+hAgn1mEBod6rNRA5CZ2pIXZugvNADa9clUk4GPkmcqEdHRlC/+CZHotybrfS
	qlP29wYG6mDgAzBXtF8QrzOFm1z4Km/f+OuULDovqJAJ2tDeFhD6owCg5byAeYBCa4JmIRASM+5
	0LjO50W57mdlTkAc5ZLtbRGu0SolyHAvmUwOeWOH10xaMBG70bd1IS0vkjD0xT86frbvUlM0rSP
	+VooeNxLTw4SWsIT+kz4pIa2DwfC//VhTAhcg6WF7DYn2DBlC2FxyyR1oExws4YUCMXR7d2vhjy
	QGMjxWR3CjImTdO/3jKr540kBoyqxEr7jjbjTDPRRScC904pO8+ONmT44TmnuYPq8F/LlT00WBF
	cJKn5lvuaiNSIjtyQdqrVAo0aZ+fvE4yK0k1vpKXP5vqkaM8FF3vmrUXWpH+xRVbqmmq5iRwIa9
	NULPYxOz2SDMngLmCmobw==
X-Received: by 2002:a05:7300:6d08:b0:38d:13b:21d1 with SMTP id 5a478bee46e88-38d013b2501mr46750105eec.17.1798827807658;
        Fri, 01 Jan 2027 10:23:27 -0800 (PST)
Received: from JB-DELL ([70.9.97.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm81895974eec.27.2027.01.01.10.23.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:23:27 -0800 (PST)
From: Ievgen Bondarenko <sactransport2000@gmail.com>
To: Kees Cook <kees@kernel.org>,
	Marco Elver <elver@google.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Will Deacon <will@kernel.org>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-hardening@vger.kernel.org,
	rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/3] list: Check hlists with CONFIG_LIST_HARDENED
Date: Fri,  1 Jan 2027 10:22:43 -0800
Message-ID: <20270101182245.1976-2-sactransport2000@gmail.com>
X-Mailer: git-send-email 2.51.2.windows.1
In-Reply-To: <20270101182245.1976-1-sactransport2000@gmail.com>
References: <20270101182245.1976-1-sactransport2000@gmail.com>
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

From: Ievgen Bondarenko <hi@ibondarenko.com>

CONFIG_LIST_HARDENED checks the neighbours of an entry before list_add()
and list_del() write to them. But hlists are not covered, although most
hash tables, the timer wheel and the lists of tasks in struct pid use them.

hlist_del() writes n->next to *n->pprev. So if an object is freed while it
is still on a hlist, and its memory is reused, hlist_del() takes both the
value and the address from the new content. An attacker who controls this
content gets an arbitrary write.

Objects which stay on a hlist or are deleted twice are a common bug. A
recent example is commit 14acf9652e56 ("xfrm: defensively unhash xfrm_state
lists in __xfrm_state_delete"), where KASAN found a use-after-free write in
__hlist_del().

Add the same kind of checks for hlists. Before a node is removed, *pprev
must point to it, and the next node must point back to it. Before a node is
added, its two neighbours must point to each other, and it must not be one
of them. All of this memory is written right after the checks, so they
don't cause additional cache misses.

As for struct list_head, the checks are inline and only the report is out
of line. With CONFIG_DEBUG_LIST everything is out of line. For nodes from
hlist_add_fake(), *pprev doesn't point to the node. They are still valid,
but take the slow path. Functions which replace a node have no checks, as
list_replace().

Checks for hlists were proposed in 2008 [1] and 2009 [2] for
CONFIG_DEBUG_LIST, and in 2020 as part of a larger rework [3]. This was
before CONFIG_LIST_HARDENED and its cheap inline checks were added.

Link: https://lkml.iu.edu/hypermail/linux/kernel/0805.0/0866.html [1]
Link: https://lkml.iu.edu/hypermail/linux/kernel/0903.1/03494.html [2]
Link: https://lore.kernel.org/all/20200324153643.15527-12-will@kernel.org/ [3]
Signed-off-by: Ievgen Bondarenko <hi@ibondarenko.com>
---
 include/linux/list.h    | 88 +++++++++++++++++++++++++++++++++++++++++
 include/linux/rculist.h | 12 ++++++
 lib/list_debug.c        | 55 ++++++++++++++++++++++++++
 3 files changed, 155 insertions(+)

diff --git a/include/linux/list.h b/include/linux/list.h
index 90954c94f..361b86abd 100644
--- a/include/linux/list.h
+++ b/include/linux/list.h
@@ -1042,11 +1042,89 @@ static inline int hlist_empty(const struct hlist_head *h)
 	return !READ_ONCE(h->first);
 }
 
+#ifdef CONFIG_LIST_HARDENED
+/*
+ * Performs the full set of hlist corruption checks before a node is added.
+ * On corruption reports a warning, and returns false.
+ */
+bool __list_valid_slowpath __hlist_add_valid_or_report(struct hlist_node *new,
+						       struct hlist_node **pprev,
+						       struct hlist_node *next);
+
+/*
+ * Performs hlist corruption checks before @new is added between @pprev, which
+ * is the address of the pointer to @next, and @next. Returns false if a
+ * corruption is detected, true otherwise.
+ *
+ * With CONFIG_LIST_HARDENED only, the inline part leaves out the checks for
+ * NULL and for the poison values, since the dereference of these pointers
+ * results in a fault.
+ */
+static __always_inline bool __hlist_add_valid(struct hlist_node *new,
+					      struct hlist_node **pprev,
+					      struct hlist_node *next)
+{
+	bool ret = true;
+
+	if (!IS_ENABLED(CONFIG_DEBUG_LIST)) {
+		if (likely(*pprev == next && (!next || next->pprev == pprev) &&
+			   new != next && pprev != &new->next))
+			return true;
+		ret = false;
+	}
+
+	ret &= __hlist_add_valid_or_report(new, pprev, next);
+	return ret;
+}
+
+/*
+ * Performs the full set of hlist corruption checks before __hlist_del().
+ * On corruption reports a warning, and returns false.
+ */
+bool __list_valid_slowpath __hlist_del_valid_or_report(struct hlist_node *node);
+
+/*
+ * Performs hlist corruption checks before __hlist_del(). Returns false if a
+ * corruption is detected, true otherwise. Nodes from hlist_add_fake() are
+ * valid, but they always take the slow path.
+ */
+static __always_inline bool __hlist_del_valid(struct hlist_node *node)
+{
+	bool ret = true;
+
+	if (!IS_ENABLED(CONFIG_DEBUG_LIST)) {
+		struct hlist_node *next = node->next;
+
+		if (likely(*node->pprev == node &&
+			   (!next || next->pprev == &node->next)))
+			return true;
+		ret = false;
+	}
+
+	ret &= __hlist_del_valid_or_report(node);
+	return ret;
+}
+#else
+static inline bool __hlist_add_valid(struct hlist_node *new,
+				     struct hlist_node **pprev,
+				     struct hlist_node *next)
+{
+	return true;
+}
+static inline bool __hlist_del_valid(struct hlist_node *node)
+{
+	return true;
+}
+#endif
+
 static inline void __hlist_del(struct hlist_node *n)
 {
 	struct hlist_node *next = n->next;
 	struct hlist_node **pprev = n->pprev;
 
+	if (!__hlist_del_valid(n))
+		return;
+
 	WRITE_ONCE(*pprev, next);
 	if (next)
 		WRITE_ONCE(next->pprev, pprev);
@@ -1091,6 +1169,10 @@ static inline void hlist_del_init(struct hlist_node *n)
 static inline void hlist_add_head(struct hlist_node *n, struct hlist_head *h)
 {
 	struct hlist_node *first = h->first;
+
+	if (!__hlist_add_valid(n, &h->first, first))
+		return;
+
 	WRITE_ONCE(n->next, first);
 	if (first)
 		WRITE_ONCE(first->pprev, &n->next);
@@ -1106,6 +1188,9 @@ static inline void hlist_add_head(struct hlist_node *n, struct hlist_head *h)
 static inline void hlist_add_before(struct hlist_node *n,
 				    struct hlist_node *next)
 {
+	if (!__hlist_add_valid(n, next->pprev, next))
+		return;
+
 	WRITE_ONCE(n->pprev, next->pprev);
 	WRITE_ONCE(n->next, next);
 	WRITE_ONCE(next->pprev, &n->next);
@@ -1120,6 +1205,9 @@ static inline void hlist_add_before(struct hlist_node *n,
 static inline void hlist_add_behind(struct hlist_node *n,
 				    struct hlist_node *prev)
 {
+	if (!__hlist_add_valid(n, &prev->next, prev->next))
+		return;
+
 	WRITE_ONCE(n->next, prev->next);
 	WRITE_ONCE(prev->next, n);
 	WRITE_ONCE(n->pprev, &prev->next);
diff --git a/include/linux/rculist.h b/include/linux/rculist.h
index b50175d07..60abc26f9 100644
--- a/include/linux/rculist.h
+++ b/include/linux/rculist.h
@@ -696,6 +696,9 @@ static inline void hlist_add_head_rcu(struct hlist_node *n,
 {
 	struct hlist_node *first = h->first;
 
+	if (!__hlist_add_valid(n, &h->first, first))
+		return;
+
 	n->next = first;
 	WRITE_ONCE(n->pprev, &h->first);
 	rcu_assign_pointer(hlist_first_rcu(h), n);
@@ -732,6 +735,9 @@ static inline void hlist_add_tail_rcu(struct hlist_node *n,
 		last = i;
 
 	if (last) {
+		if (!__hlist_add_valid(n, &last->next, last->next))
+			return;
+
 		n->next = last->next;
 		WRITE_ONCE(n->pprev, &last->next);
 		rcu_assign_pointer(hlist_next_rcu(last), n);
@@ -761,6 +767,9 @@ static inline void hlist_add_tail_rcu(struct hlist_node *n,
 static inline void hlist_add_before_rcu(struct hlist_node *n,
 					struct hlist_node *next)
 {
+	if (!__hlist_add_valid(n, next->pprev, next))
+		return;
+
 	WRITE_ONCE(n->pprev, next->pprev);
 	n->next = next;
 	rcu_assign_pointer(hlist_pprev_rcu(n), n);
@@ -788,6 +797,9 @@ static inline void hlist_add_before_rcu(struct hlist_node *n,
 static inline void hlist_add_behind_rcu(struct hlist_node *n,
 					struct hlist_node *prev)
 {
+	if (!__hlist_add_valid(n, &prev->next, prev->next))
+		return;
+
 	n->next = prev->next;
 	WRITE_ONCE(n->pprev, &prev->next);
 	rcu_assign_pointer(hlist_next_rcu(prev), n);
diff --git a/lib/list_debug.c b/lib/list_debug.c
index ee7eeeb8f..a137d23bc 100644
--- a/lib/list_debug.c
+++ b/lib/list_debug.c
@@ -70,3 +70,58 @@ bool __list_del_entry_valid_or_report(struct list_head *entry)
 	return true;
 }
 EXPORT_SYMBOL(__list_del_entry_valid_or_report);
+
+__list_valid_slowpath
+bool __hlist_add_valid_or_report(struct hlist_node *new,
+				 struct hlist_node **pprev,
+				 struct hlist_node *next)
+{
+	if (CHECK_DATA_CORRUPTION(pprev == NULL, NULL,
+			"hlist_add corruption. pprev is NULL.\n") ||
+	    CHECK_DATA_CORRUPTION(pprev == LIST_POISON2, NULL,
+			"hlist_add corruption. pprev is LIST_POISON2 (%px). (next=%px).\n",
+			LIST_POISON2, next) ||
+	    CHECK_DATA_CORRUPTION(*pprev != next, pprev,
+			"hlist_add corruption. *pprev should be next (%px), but was %px. (pprev=%px).\n",
+			next, *pprev, pprev) ||
+	    CHECK_DATA_CORRUPTION(next && next->pprev != pprev, next,
+			"hlist_add corruption. next->pprev should be pprev (%px), but was %px. (next=%px).\n",
+			pprev, next->pprev, next) ||
+	    CHECK_DATA_CORRUPTION(new == next || pprev == &new->next, NULL,
+			"hlist_add double add: new=%px, pprev=%px, next=%px.\n",
+			new, pprev, next))
+		return false;
+
+	return true;
+}
+EXPORT_SYMBOL(__hlist_add_valid_or_report);
+
+__list_valid_slowpath
+bool __hlist_del_valid_or_report(struct hlist_node *node)
+{
+	struct hlist_node *next = node->next;
+	struct hlist_node **pprev = node->pprev;
+
+	/* See hlist_add_fake(). */
+	if (pprev == &node->next && !next)
+		return true;
+
+	if (CHECK_DATA_CORRUPTION(pprev == NULL, NULL,
+			"hlist_del corruption, %px->pprev is NULL\n", node) ||
+	    CHECK_DATA_CORRUPTION(next == LIST_POISON1, next,
+			"hlist_del corruption, %px->next is LIST_POISON1 (%px)\n",
+			node, LIST_POISON1) ||
+	    CHECK_DATA_CORRUPTION(pprev == LIST_POISON2, pprev,
+			"hlist_del corruption, %px->pprev is LIST_POISON2 (%px)\n",
+			node, LIST_POISON2) ||
+	    CHECK_DATA_CORRUPTION(*pprev != node, pprev,
+			"hlist_del corruption. *pprev should be %px, but was %px. (pprev=%px)\n",
+			node, *pprev, pprev) ||
+	    CHECK_DATA_CORRUPTION(next && next->pprev != &node->next, next,
+			"hlist_del corruption. next->pprev should be %px, but was %px. (next=%px)\n",
+			&node->next, next->pprev, next))
+		return false;
+
+	return true;
+}
+EXPORT_SYMBOL(__hlist_del_valid_or_report);
-- 
2.43.0

