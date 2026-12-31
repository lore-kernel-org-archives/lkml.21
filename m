Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678470;
	b=zRmPZ4NlPX6o646SqwNkqL80uRjZLRA8GwSzcXdFmm0f0ZtsCNVbnYQVTu33YVCi/WdJ
	 pU00oVGykXzzlcbEcKyvcK3dHB21EZYOqtGo9MYU7nf6laPY7XI0IEGnAIMZ6t9oe7DHj
	 Ax51j0T3Rm4G9mtQqkctsRVvJk+yVJm0EDZrwP8ctvJzyKPZW0xioZueGr1TMNpj/YN2g
	 vAK+AHhPLJ95yK1jhXFyVOrc6w6nlXE4xDVX3Fm7ZHVc8E0YcGC0Q5Q37PreSmL6+0ZLm
	 WywyFSji+CNgyYU+DHs3694hGGnCJMfjhRbrjoWi4dz9k7jhixM5zqIMgKANFTBLp+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=8PumIblbFKoQgBMBsPT7pCCqKSlG7bouswh+nK8inN8=;
	b=LPQxOADFjEk9eWuTdLP/EWBuo3gz13s02N9XvAGHUQGfiY0+qOT1osIK0x7yyLXjnyca
	 gcIRYW0rvTYlxi2xsbPJmfH9zjkQI6GCZ6uWvgChoT+5ey35YDdIyHFDhHRJXKCXo6CHS
	 ahmbmgDYwK0tBfNn2CrU7BVixbLmA67OlrkF8BNNIpAxG80mHaxsnaPXITW8Vm+raXA5o
	 u6MR15GzBgHKSf8rBzQ5LfWJJbH6vzQMKGrvrWy3ou5bVDC1sPNpgWcvJPgSxY2GyycoT
	 f3Z8w+6sf7kQi4/eaHIA5HsG6CshIsXsg74avySogkvvmLWGZvHpt9h5qvE5N/T/Kcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OGNmPy0j;
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB3760A2603
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:54:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAB3760A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OGNmPy0j
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-586dfbe4e2fso4622330b6e.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:54:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678469; x=1799283269; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8PumIblbFKoQgBMBsPT7pCCqKSlG7bouswh+nK8inN8=;
        b=OGNmPy0jR9CfMhqFlUdVo43G1byLTr1/DnQjDJYYAMI2gReT/SIgYoKHPfLd1gjlQS
         auKPsO+wKqulBlQohogNlOXrkiY9IEsAmKhSRKbM5o9wUB5rshJRsoW3Wlev6J+IUhYL
         1uoOa07ichQKa5pSit/fzsAuXNdJYd3n3kNvLaTgKTNV/mBBV/FyYQxuVrcfYf9toJHE
         K7zd+u0GbPRrTHtWlUPzhcRh4RvC826ZVFIBa8iewW4vD8xbiCYNMjgzILxrBb8j3bnV
         CjZOBLdCHU2Av+Bm/xzYicCm2SeIzooSmWPwlRBcbJM4YC260rv+K/ZJZ22PARb4hLNn
         qYaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678469; x=1799283269;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8PumIblbFKoQgBMBsPT7pCCqKSlG7bouswh+nK8inN8=;
        b=GBnij6uh+cPbcaOJqHLp60l4GfJogHpWbo5Ku6Xc5IOOZrbUHeYmlGI3Lrd0DD2adc
         N8NhzevnJe3lPteatemMZ+gQAFuvkAve8ZCiwIkplpNW9XA8cTcnBbKs97X0Ri/1QKez
         N7quCS0Apoymhhm3vxH28KT8rAOOmgjGaRRw5EGn4KCJhI0btu0xhoURObjkxun3nlZ/
         ozVbeEa2hwlypY1rPGBAOZnY2eNq/xd8My3hJmVSFu30THQ+DIJT3Vr7GXODOzaGerlO
         PQQxMvYxdT7wZsDn+VtPeECthPEo/73DRu2+j6iaVg2e82biTSEjNI9BT/9EsB3yoBwS
         pxkw==
X-Forwarded-Encrypted: i=1; AL+hErG7usJ2DkGtiEp7cY5ZQgJJ+lIRRJplPsO7iJkXeV3hSoyGxe9j+3RQUkj38OAOQ/kOo1fIOrLzfqyAoIg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQLjj/s3a2BjvGnAJdQ8LcOTBIqcqV1DVAGCkt+nqaU5uvNA8L
	MBefI8566gUeDa1dqoQuwxDwP0j/r4wv+y9/gCswKXV+FR57GQoFeHZ6
X-Gm-Gg: AZFdTZfE3c/lvtMAytjccIiI1gANBBbMi4jamXJSdyAN7Vpsswdw3sleRX97bpgFPJI
	pL4KX5MvuqY8FKii4JBKuASrJnUa0U/h2kXcHWFOsq1cWQ37x+wG0xj5feRlcz/4ItgPz1U3Wn2
	33COV3EFFCX9AMSy6L0mNeU+nBkq7HrCNdhBnrZnjGUC3BPTDN6oStoIE2KiAsJ0/wDyM5o5ekK
	9dD2jioiIBgP7GV+J243OHWhbIIdPlXfm/h/GA0y0bcUyJwC4dcSj4Un5aPgrwAve6UI3zv/m3J
	DsVhLaw8uZjtmfFrKGvWPNAx2pmmjpHP8J2dQZE6VE8RO8Z5BMnNbSYe5a9T/kKyrOijPjnVCqr
	b9DklmqvEDVvdKYt3rVQfMwME5bdfTI3pCJ4mWaZPQijm7j8RxU83MtA+xTytwZI7EypuDmx8i3
	tcH33L+5GpbkW1HQA8couhKxJ34X0gLB3rgFC9zMjfPiaqtU0mCPmXrulsIeROQm8W0hSQafswo
	J+lFcjvZSXVjIjsQ9JHIgUjXzAFpFuo990GFIUjm9VOUDdCCDKQ6Vqs75qHJrosfy4p4XBJKzz5
	A6jWZYC9fF4avf+OormUlwjJvqOMibFuaQqFQ9uEFZm3NPf0xYt0x5c+uC9ANFRWbEyS6DcZRQw
	bVricS4MO748qkLsXO62/MT1hdsmFCz3bYggU3cY1uKacsV3VVDJb8TH7rk6RUyCtx4ob9HZs2i
	AOW6T5xAANVF9H/gfLWgPTBG2/6q5MVS08K5iybC8PAjbLQrJDjMQqv30GWUph94oD+AmvlHwiV
	WM=
X-Received: by 2002:a05:6808:2203:b0:580:45c3:124 with SMTP id 5614622812f47-5899b590af7mr25275579b6e.5.1798678468776;
        Wed, 30 Dec 2026 16:54:28 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:28 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:50 -0700
Subject: [PATCH v7 23/25] clk: Keep notifier chains on the clock they
 monitor
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-23-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>
X-Mailer: b4 0.17-dev

Each PRE, POST or ABORT walks the global list of notifier chains under
the prepare lock, including chains registered for unrelated clocks.
Aborting a change repeats that scan for every clock reached by PRE.

Keep a list on each clock core instead. Use an hlist so the head costs
one pointer per clock. Continue to insert new handles at the head and
keep each handle's own SRCU chain, callback argument and priority
ordering.

Move the notifier and lifetime counts into alignment holes so adding
the per-core hlist head keeps struct clk_core at 248 bytes (preserving
8 bytes of headroom in the 256-byte allocation class) on 64-bit systems
without debugfs, and 336 bytes with debugfs (still in the 512-byte
allocation class). On 32-bit systems, struct clk_core stays in the
192-byte allocation class (180 bytes without debugfs, 192 bytes with
debugfs).

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Russell King <linux@armlinux.org.uk>
---
 drivers/clk/clk.c   | 41 ++++++++++++++++++++---------------------
 include/linux/clk.h |  6 +++---
 2 files changed, 23 insertions(+), 24 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index e2e2873df229..37b53250537b 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -42,7 +42,6 @@ static DEFINE_HASHTABLE(clk_hashtable, CLK_HASH_BITS);
 
 static HLIST_HEAD(clk_root_list);
 static HLIST_HEAD(clk_orphan_list);
-static LIST_HEAD(clk_notifier_list);
 
 /* List of registered clks that use runtime PM */
 static HLIST_HEAD(clk_rpm_list);
@@ -110,6 +109,7 @@ struct clk_rate_change {
  * @parent:            Pointer to the current parent in the clock tree.
  * @parents:           Array of possible parents (for muxes/selectable parents).
  * @num_parents:       Number of possible parents.
+ * @notifier_count:    Number of notifiers registered for this clk.
  * @rate:              Current cached clock rate (Hz).
  * @req_rate:          The last rate requested by a call to clk_set_rate(). It's
  *                     initialized to clk_core->rate. It's also updated to
@@ -130,16 +130,16 @@ struct clk_rate_change {
  * @accuracy:          Accuracy of the clock rate (parts per billion).
  * @phase:             Current phase (degrees).
  * @duty:              Current duty cycle configuration (as ratio: num/den).
+ * @ref:               Reference count for structure lifetime management.
  * @children:          All of the children of this clk.
  * @child_node:        Node for linking as a child in the parent's list.
  * @hashtable_node:    Node for hash table that allows fast clk lookup by name.
  * @clks:              All of the clk consumers registered.
+ * @notifiers:         Notifier chains for this clock's consumer handles.
  * @notifier_change:   Saved rates for the innermost PRE notification.
- * @notifier_count:    Number of notifiers registered for this clk.
  * @dentry:            DebugFS entry for this clk.
  * @debug_node:        DebugFS node for this clk.
  * @base_rate_change:  Reusable rate proposal embedded when it fits the slab bucket.
- * @ref:               Reference count for structure lifetime management.
  *
  * Managed by the clk framework. Clk providers and consumers do not interact
  * with this structure directly. Instead, clk operations flow through the
@@ -159,6 +159,7 @@ struct clk_core {
 	struct clk_core		*failed_parent;
 	struct clk_parent_map	*parents;
 	u8			num_parents;
+	unsigned int		notifier_count;
 	unsigned long		rate;
 	unsigned long		req_rate;
 	struct clk_rate_change	*rate_change;
@@ -174,12 +175,13 @@ struct clk_core {
 	unsigned long		accuracy;
 	int			phase;
 	struct clk_duty		duty;
+	struct kref		ref;
 	struct hlist_head	children;
 	struct hlist_node	child_node;
 	struct hlist_node	hashtable_node;
 	struct hlist_head	clks;
+	struct hlist_head	notifiers;
 	struct clk_notifier_change *notifier_change;
-	unsigned int		notifier_count;
 #ifdef CONFIG_DEBUG_FS
 	struct dentry		*dentry;
 	struct hlist_node	debug_node;
@@ -187,7 +189,6 @@ struct clk_core {
 #ifdef CLK_CORE_EMBED_RATE_CHANGE
 	struct clk_rate_change	base_rate_change;
 #endif
-	struct kref		ref;
 };
 
 #define CREATE_TRACE_POINTS
@@ -2023,19 +2024,16 @@ static int __clk_notify(struct clk_core *core, unsigned long msg,
 	cnd.new_rate = new_rate;
 	cnd.context = clk_active_change;
 
-	list_for_each_entry(cn, &clk_notifier_list, node) {
-		if (cn->clk->core == core) {
-			cnd.clk = cn->clk;
-			if (msg != PRE_RATE_CHANGE) {
-				srcu_notifier_call_chain_all(&cn->notifier_head, msg, &cnd);
-				continue;
-			}
-
-			ret = srcu_notifier_call_chain(&cn->notifier_head, msg,
-					&cnd);
-			if (ret & NOTIFY_STOP_MASK)
-				return ret;
+	hlist_for_each_entry(cn, &core->notifiers, node) {
+		cnd.clk = cn->clk;
+		if (msg != PRE_RATE_CHANGE) {
+			srcu_notifier_call_chain_all(&cn->notifier_head, msg, &cnd);
+			continue;
 		}
+
+		ret = srcu_notifier_call_chain(&cn->notifier_head, msg, &cnd);
+		if (ret & NOTIFY_STOP_MASK)
+			return ret;
 	}
 
 	return ret;
@@ -5172,6 +5170,7 @@ __clk_register(struct device *dev, struct device_node *np, struct clk_hw *hw)
 #endif
 
 	INIT_HLIST_HEAD(&core->clks);
+	INIT_HLIST_HEAD(&core->notifiers);
 
 	/*
 	 * Don't call clk_hw_create_clk() here because it would systematically
@@ -5648,7 +5647,7 @@ int clk_notifier_register(struct clk *clk, struct notifier_block *nb)
 	clk_prepare_lock();
 
 	/* search the list of notifiers for this clk */
-	list_for_each_entry(cn, &clk_notifier_list, node)
+	hlist_for_each_entry(cn, &clk->core->notifiers, node)
 		if (cn->clk == clk)
 			goto found;
 
@@ -5669,7 +5668,7 @@ int clk_notifier_register(struct clk *clk, struct notifier_block *nb)
 	cn->clk = clk;
 	srcu_init_notifier_head(&cn->notifier_head);
 
-	list_add(&cn->node, &clk_notifier_list);
+	hlist_add_head(&cn->node, &clk->core->notifiers);
 
 found:
 	ret = srcu_notifier_chain_register(&cn->notifier_head, nb);
@@ -5704,7 +5703,7 @@ int clk_notifier_unregister(struct clk *clk, struct notifier_block *nb)
 
 	clk_prepare_lock();
 
-	list_for_each_entry(cn, &clk_notifier_list, node) {
+	hlist_for_each_entry(cn, &clk->core->notifiers, node) {
 		if (cn->clk == clk) {
 			ret = srcu_notifier_chain_unregister(&cn->notifier_head, nb);
 
@@ -5713,7 +5712,7 @@ int clk_notifier_unregister(struct clk *clk, struct notifier_block *nb)
 			/* XXX the notifier code should handle this better */
 			if (!cn->notifier_head.head) {
 				srcu_cleanup_notifier_head(&cn->notifier_head);
-				list_del(&cn->node);
+				hlist_del(&cn->node);
 				kfree(cn);
 			}
 			break;
diff --git a/include/linux/clk.h b/include/linux/clk.h
index 8f62204a5a58..b14cab1d9997 100644
--- a/include/linux/clk.h
+++ b/include/linux/clk.h
@@ -45,8 +45,8 @@ struct of_phandle_args;
 /**
  * struct clk_notifier - associate a clk with a notifier
  * @clk: struct clk * to associate the notifier with
- * @notifier_head: a blocking_notifier_head for this clk
- * @node: linked list pointers
+ * @notifier_head: SRCU notifier chain for this handle
+ * @node: link in the clock core's list of notifier chains
  *
  * A list of struct clk_notifier is maintained by the notifier code.
  * An entry is created whenever code registers the first notifier on a
@@ -56,7 +56,7 @@ struct of_phandle_args;
 struct clk_notifier {
 	struct clk			*clk;
 	struct srcu_notifier_head	notifier_head;
-	struct list_head		node;
+	struct hlist_node		node;
 };
 
 /**

-- 
2.53.0

